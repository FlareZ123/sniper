#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
constexpr int N=12,M=8,U=5,E=N+1;
using P=array<uint8_t,N>; using Q=array<int,E>;
Q charts[M], inv[M];
P gs[M][M][326];
struct Gap{array<int,U> a{};int len=0,mask=0;};
vector<Gap> gaps;
void makegaps(Gap g){gaps.push_back(g);for(int x=0;x<U;x++)if(!(g.mask>>x&1)){Gap h=g;h.a[h.len++]=M+x;h.mask|=1<<x;makegaps(h);}}
P mul(const P&a,const P&b){P c;for(int x=0;x<N;x++)c[x]=a[b[x]];return c;}
P pinv(const P&a){P b;for(int x=0;x<N;x++)b[a[x]]=x;return b;}
int primecycle(const P&p){int cnt[N+1]={};int seen=0;for(int x=0;x<N;x++)if(!(seen>>x&1)){int y=x,k=0;do{seen|=1<<y;k++;y=p[y];}while(y!=x);cnt[k]++;}for(int q:{2,3,5,7})if(cnt[q]==1){bool ok=true;for(int k=2*q;k<=N;k+=q)if(cnt[k])ok=false;if(ok)return q;}return 0;}
bool transitive(const P*g,int k){int seen=1,queue[N]={0},end=1;for(int i=0;i<end;i++)for(int j=0;j<k;j++){int y=g[j][queue[i]];if(!(seen>>y&1)){seen|=1<<y;queue[end++]=y;}}return end==N;}
int root(int*a,int x){while(a[x]!=x)x=a[x];return x;}
bool primitive(const P*g,int k){for(int y=1;y<N;y++){int a[N];for(int i=0;i<N;i++)a[i]=i;int merges=0;pair<int,int> queue[N*N];int end=1;queue[0]={0,y};for(int z=0;z<end&&merges<N-1;z++){auto [v,w]=queue[z];int v0=root(a,v),w0=root(a,w);if(v0==w0)continue;a[v0]=w0;merges++;for(int i=0;i<k;i++)queue[end++]={g[i][v],g[i][w]};}if(merges!=N-1)return false;}return true;}
bool cert(const P*g,int k){if(!transitive(g,k))return false;if(!primitive(g,k))return false;for(int j=0;j<k;j++)if(primecycle(g[j]))return true;for(int j=0;j<k;j++)for(int i=0;i<j;i++){P a=mul(g[i],g[j]);if(primecycle(a))return true;P b=mul(g[i],pinv(g[j]));if(primecycle(b))return true;P c=mul(a,g[i]);if(primecycle(c))return true;}return false;}
P cur[M-1];int ord[M],gapord[M-1];uint64_t nodes[M]={},pruned[M]={};bool dfs(int k,int used,int um){nodes[k-1]++;if(k>=3 && cert(cur,k-1)){pruned[k-1]++;return true;}if(k==M){fprintf(stderr,"FAIL order ");for(int i=0;i<M;i++){fprintf(stderr,"%d ",ord[i]);if(i+1<M)for(int j=0;j<gaps[gapord[i]].len;j++)fprintf(stderr,"%d ",gaps[gapord[i]].a[j]);}fprintf(stderr,"\n");return false;}int i=ord[k-1];for(int j=0;j<M;j++)if(!(used>>j&1)){ord[k]=j;for(int h=0;h<(int)gaps.size();h++)if(!(gaps[h].mask&um)){gapord[k-1]=h;cur[k-1]=gs[i][j][h];if(!dfs(k+1,used|(1<<j),um|gaps[h].mask))return false;}}return true;}
int parity(const Q&a){int s=0;for(int i=0;i<E;i++)for(int j=i+1;j<E;j++)s^=a[i]>a[j];return s;}
int main(){makegaps({});assert(gaps.size()==326);
const Q fixed[M]={
 {12,7,4,10,2,0,6,5,11,3,8,1,9},
 {6,12,7,0,2,5,8,9,11,10,3,4,1},
 {8,6,12,2,3,1,5,7,9,11,0,4,10},
 {11,1,7,12,4,8,2,9,5,10,0,6,3},
 {2,6,7,9,12,11,8,3,4,1,0,10,5},
 {8,11,9,5,0,12,6,3,10,7,4,2,1},
 {11,0,10,6,1,8,12,9,4,3,2,5,7},
 {6,2,5,10,4,7,8,12,0,9,1,11,3}};
for(int i=0;i<M;i++){Q a=fixed[i],b=a;sort(b.begin(),b.end());for(int j=0;j<E;j++)assert(b[j]==j);assert(a[i]==N&&!parity(a));charts[i]=a;for(int j=0;j<E;j++)inv[i][a[j]]=j;}
for(int i=0;i<M;i++)for(int j=0;j<M;j++)if(i!=j)for(int h=0;h<(int)gaps.size();h++){auto gap=gaps[h];Q c;for(int x=0;x<E;x++)c[x]=x;int p=i;for(int z=0;z<gap.len;z++){c[p]=gap.a[z];p=gap.a[z];}c[p]=j;c[j]=i;assert(charts[i][c[inv[j][N]]]==N);P g;for(int x=0;x<N;x++){int y=charts[i][c[inv[j][x]]];assert(y<N);g[x]=y;}gs[i][j][h]=g;}
for(int i=0;i<M;i++){ord[0]=i;if(!dfs(1,1<<i,0))return 1;fprintf(stderr,"root %d done\n",i);}
for(int k=0;k<M;k++)printf("depth %d nodes %llu pruned %llu\n",k+1,(unsigned long long)nodes[k],(unsigned long long)pruned[k]);puts("PASS");}
