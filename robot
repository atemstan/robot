#include <stdio.h>
#define INF 1000000000


int cocanh(int u, int v, int trangthai[][2], int dothi[][100]) {
    
    int a1 = trangthai[u][0];
    int b1 = trangthai[u][1];

    
    int a2 = trangthai[v][0];
    int b2 = trangthai[v][1];

    
    if (b1 == b2 && dothi[a1][a2] > 0) {
        return 1;
    }

    if (a1 == a2 && dothi[b1][b2] > 0) {
        return 1;
    }

    return 0;
}



int dijiktra(int n, int dothi[][100], int s, int f)
{
    int visited[10000];
    int dist[10000];
    int prev[10000];

    for(int i=0;i<n;i++)
    {
        dist[i] = INF;
        prev[i] = -1;
        visited[i] = 0;
    }

    dist[s] = 0;

    while(1)
    {
        int u = -1;
        int minDist = INF;

        for(int i=0;i<n;i++)
        {
            if(!visited[i] && dist[i] < minDist)
            {
                minDist = dist[i];
                u = i;
            }
        }

        if(u == -1)
            break;
            
        visited[u] = 1;
        for(int v=0;v<n;v++)
        {
            if(dothi[u][v] != 0)
            {
                if(dist[v] > dist[u] + dothi[u][v])
                {
                    dist[v] = dist[u] + dothi[u][v];
                    prev[v] = u;
                }
            }
        }
    }
    return dist[f];
}

int thoaman(int r, int x, int y, int dothi[][100], int n){
   
    if(dijiktra(n, dothi, x, y) > r){
        return 1;
    } else {
        return 0;
    }
}

void bfs(int a,int b,int c, int d, int trangthai[][2],int dothi[][100],int n, int r)
{
    int parent[10000];
    int queue[10000];
    int front = 0;
    int rear = 0;
    int path[10000];
    int len = 0;
    int start=-1;
    int stop=-1;

    int dist[10000];
    for(int i=0;i<n*n;i++){
        if(trangthai[i][0]==a&&trangthai[i][1]==b){
            start=i;
        }
   }
   for(int i=0;i<n*n;i++){
       if(trangthai[i][0]==c&&trangthai[i][1]==d){
           stop=i;
       }
   }
   
    for(int i=0;i<n*n;i++)
{
    dist[i] = -1;
    parent[i] = -1;
}

    
    if (!thoaman(r, a, b, dothi, n) || !thoaman(r, c, d, dothi, n)) {
        printf("Không thể!\n");
        return;
    }
    
    for(int i=0;i<n;i++)
        dist[i] = -1;

    dist[start] = 0;

    queue[rear++] = start;

    while(front < rear)
    {
        int u = queue[front++];
        

        for(int v=0;v<n*n;v++)
        {
            int robotA = trangthai[v][0];
            int robotB = trangthai[v][1];

            if(dist[v] == -1 && cocanh(u, v, trangthai, dothi) && thoaman(r, robotA, robotB, dothi, n))
            {
                dist[v] = dist[u] + 1;
                parent[v] = u;
                queue[rear++] = v;
                if(v==stop){
                    for(int i=stop;i!=-1;i=parent[i]){
                        path[len++] = i;
                    }
                    for(int i = len-1; i >= 0; i--){
                        for(int j=0;j<2;j++){
                         printf("%d ", trangthai[path[i]][j]);
                        
                        }
                        if(i!=0){
                        printf("\n");
                        }
                    }
                    
                    return;
                }
            }
        }
    }
}



int main(){
   int u,v;
   int n,x,y,z,a,b,c,d,r,m;
   int count=0;

   int dothi[100][100]={0};
   int trangthai[10000][2];
   scanf("%d %d", &n,&m);
   for(int i=0;i<m;i++){
       scanf("%d %d", &x,&y);
       scanf("%d", &dothi[x][y]);
       dothi[y][x]=dothi[x][y];
   }
   scanf("%d %d", &a,&b);
   scanf("%d %d", &c,&d);
   scanf("%d", &r);
   for(int i=0;i<n;i++){
       for(int j=0;j<n;j++){
           trangthai[count][0]=i;
           trangthai[count][1]=j;
           count++;
       }
   }
   
   bfs(a,b,c,d,trangthai,dothi,n,r);
   
  
    return 0;
}
