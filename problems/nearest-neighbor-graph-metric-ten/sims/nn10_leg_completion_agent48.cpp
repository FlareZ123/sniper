#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int N=10,INF=100;
using Mask=uint64_t;
int l[N],L[N][N],W,T,ei[45],ej[45];Mask E[N][N],required;
long long roots=0,nodes=0,propagations=0,leaves=0,tsp_tests=0;
map<int,long long> root_count,solution_count;
set<Mask> sols;
void dist(Mask g,int D[N][N]){
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)D[i][j]=(i==j?0:((g&E[i][j])?1:INF));
 for(int k=0;k<N;k++)for(int i=0;i<N;i++)if(D[i][k]<INF)for(int j=0;j<N;j++)D[i][j]=min(D[i][j],D[i][k]+D[k][j]);
}
int tsp(int D[N][N],bool bound){
 ++tsp_tests;int dp[1<<(N-1)][N]; for(auto &row:dp)fill(row,row+N,999);dp[0][0]=0;
 for(int m=0;m<(1<<(N-1));m++)for(int v=0;v<N;v++)if(dp[m][v]<999)for(int u=1;u<N;u++)if(!(m&(1<<(u-1)))){
  int x=m|(1<<(u-1));dp[x][u]=min(dp[x][u],dp[m][v]+(bound?max(D[v][u],L[v][u]):D[v][u]));
 }
 int b=999;for(int v=1;v<N;v++)b=min(b,dp[(1<<(N-1))-1][v]+(bound?max(D[v][0],L[v][0]):D[v][0]));return b;
}
bool exact_upper(int D[N][N]){for(int i=0;i<N;i++)if(D[i][(i+1)%N]>l[i])return false;return true;}
void enum_subgraphs(Mask a,Mask f,int start){
 int D[N][N];dist(a,D);if(!exact_upper(D))return;int t=tsp(D,false);if(t>T)return;
 assert(W>=2*t); for(int i=0;i<N;i++)for(int j=0;j<N;j++)assert(D[i][j]>=L[i][j]);
 if(sols.insert(a).second){++solution_count[t];cout<<"solution "<<a<<" W="<<W<<" T="<<t<<" l=";for(int i:l)cout<<i;cout<<'\n';}
 assert(W==2*t);
 for(int k=start;k<45;k++)if((a&(1ULL<<k))&&!(f&(1ULL<<k)))enum_subgraphs(a^(1ULL<<k),f,k+1);
}
bool propagate(Mask &a,Mask &f,int D[N][N]){
 while(true){
  ++propagations;if((f&~a)!=0)return false;
  int F[N][N];dist(f,F);
  for(int x=0;x<N;x++)for(int y=0;y<N;y++)if(F[x][y]<L[x][y])return false;
  Mask remove=0;
  for(Mask z=a&~f;z;z&=z-1){int e=__builtin_ctzll(z),u=ei[e],v=ej[e];bool bad=false;
   for(int x=0;x<N&&!bad;x++)if(F[x][u]<INF)for(int y=0;y<N;y++)if(F[x][u]+1+F[v][y]<L[x][y]){bad=true;break;}
   if(bad)remove|=1ULL<<e;
  }
  a&=~remove;dist(a,D);if(!exact_upper(D))return false;
  // When the shortest allowed path already attains the exact requested
  // length, every edge on all shortest allowed paths is mandatory.
  Mask add=0;
  for(int i=0;i<N;i++){
   int j=(i+1)%N;if(D[i][j]!=l[i]||l[i]==1)continue;
   int ways1[N]={},ways2[N]={};ways1[i]=ways2[j]=1;
   for(int h=1;h<=l[i];h++)for(int u=0;u<N;u++){
    if(D[i][u]==h)for(int v=0;v<N;v++)if(D[i][v]==h-1&&(a&E[u][v]))ways1[u]+=ways1[v];
    if(D[j][u]==h)for(int v=0;v<N;v++)if(D[j][v]==h-1&&(a&E[u][v]))ways2[u]+=ways2[v];
   }
   assert(ways1[j]>0);
   for(Mask z=a&~f;z;z&=z-1){int e=__builtin_ctzll(z),u=ei[e],v=ej[e];
    if(D[i][u]+1+D[v][j]==l[i]&&ways1[u]*ways2[v]==ways1[j])add|=1ULL<<e;
    if(D[i][v]+1+D[u][j]==l[i]&&ways1[v]*ways2[u]==ways1[j])add|=1ULL<<e;
   }
  }
  if(!add)return true;f|=add;
 }
}
void solve(Mask a,Mask f){
 ++nodes;int D[N][N];if(!propagate(a,f,D))return;
 // Find a violating shortest path with minimum number of optional edges.
 vector<int> best;
 for(int x=0;x<N;x++){
  bool bad=false;for(int y=0;y<N;y++)bad|=D[x][y]<L[x][y];if(!bad)continue;
  int cost[N],pred[N];fill(cost,cost+N,100);cost[x]=0;
  for(int h=1;h<N;h++)for(int u=0;u<N;u++)if(D[x][u]==h)for(int v=0;v<N;v++)if(D[x][v]==h-1&&(a&E[u][v])){
   int c=cost[v]+((f&E[u][v])?0:1);if(c<cost[u]){cost[u]=c;pred[u]=v;}
  }
  for(int y=0;y<N;y++)if(D[x][y]<L[x][y]){
   if(cost[y]==0)return;
   if(!best.empty()&&cost[y]>=(int)best.size())continue;
   best.clear();for(int u=y;u!=x;u=pred[u])if(!(f&E[u][pred[u]]))best.push_back(__builtin_ctzll(E[u][pred[u]]));
   assert((int)best.size()==cost[y]);
  }
 }
 if(best.empty()){++leaves;enum_subgraphs(a,f,0);return;}
 // Every completion must omit >=1 optional edge on this violating path.
 // Partition by its first omitted edge, forcing all earlier ones.
 if(best.size()>1&&tsp(D,true)>T)return;
 for(int k:best){Mask b=1ULL<<k;solve(a^b,f);f|=b;}
}
int main(){int k=0;for(int j=1;j<N;j++)for(int i=0;i<j;i++){ei[k]=i;ej[k]=j;E[i][j]=E[j][i]=1ULL<<k;k++;}
 int bound;while(cin>>l[0]){for(int i=1;i<N;i++)cin>>l[i];cin>>W>>T>>bound;
  ++roots;root_count[T]++;
  Mask a=0,f=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
   int x=(i==0&&j==N-1)?max(l[i],l[N-1]):l[i];L[i][j]=L[j][i]=x;if(x==1)a|=E[i][j];
  }
  for(int i=0;i<N;i++)if(l[i]==1)f|=E[i][(i+1)%N];
  solve(a,f);
  if(roots%5000==0)cerr<<"progress "<<roots<<" nodes "<<nodes<<" leaves "<<leaves<<" solutions "<<sols.size()<<'\n';
 }
 for(auto [t,c]:root_count)cerr<<"roots "<<t<<' '<<c<<'\n';
 for(auto [t,c]:solution_count)cerr<<"solutions "<<t<<' '<<c<<'\n';
 cerr<<"FINAL roots="<<roots<<" nodes="<<nodes<<" propagations="<<propagations<<" leaves="<<leaves<<" tsp_tests="<<tsp_tests<<" solutions="<<sols.size()<<'\n';
}
