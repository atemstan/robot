#include <stdio.h>

void bfs(int start,int stop, char graph[][3],dothi[][100]
{
    int parent[10000];
    int queue[10000];
    int front = 0;
    int rear = 0;
    int path[10000];
    int len = 0;

    int dist[10000];
    for(int i=0;i<5757;i++)
{
    dist[i] = -1;
    parent[i] = -1;
}


    for(int i=0;i<5757;i++)
        dist[i] = -1;

    dist[start] = 0;

    queue[rear++] = start;

    while(front < rear)
    {
        int u = queue[front++];

        for(int v=0;v<5757;v++)
        {
            if(dothi[u][v] && dist[v] == -1)
            {
                dist[v] = dist[u] + 1;
                parent[v] = u;
                queue[rear++] = v;
                if(v==stop){
                    return dist[v];
                }
            }
        }
    }
}



int main(){
   int u,v;
   int n,x,y,Z,a,b,c,d,r;
   int graph[m][3];
   int dothi[100][100];
   int trangthai[n][3];
   scanf("%d %d", %n,&m);
   for(int i=0;i<n;i++){
       for(int j=0;j<3;j++){
       scanf("%d", &graph[i][j]);
       }
   }
   scanf("%d %d", &a,&b);
   scanf("%d %d", &c,&d);
   scanf("%d", &r);
   for(int i=0;i<n;i++){
       for(int j=0;j<n;j++){
           if(graph[i][2]!=0){
               dothi[graph[i][0]][graph[i][1]]=graph[i][2];
               dothi[graph[i][1]][graph[i][0]]=graph[i][2];
           }
       }
   }
   
   bfs(u,v,graph);
  
    return 0;
}
