#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <chrono>
#include <cassert>
using namespace std;
constexpr int QMAX=32,NMAX=256;
int q,h,n,k,poly,skip=0;int mul[QMAX][QMAX],inv[QMAX];
int p(int a,int b){return (a>>1)+k*(b>>1);}
int U[QMAX][QMAX],R[QMAX][QMAX][QMAX];
struct Pair {uint8_t r,m,a;};struct Sig{int8_t count=0;Pair x[4];};Sig sig[NMAX][NMAX];
struct S {uint16_t out[NMAX];uint8_t dom[NMAX];uint8_t mr[QMAX],rm[QMAX];uint32_t mask[QMAX];int sz=1;S(){fill(out,out+NMAX,65535);out[0]=0;dom[0]=0;memset(mr,0,sizeof(mr));memset(rm,0,sizeof(rm));memset(mask,0,sizeof(mask));}};
uint64_t nodes[9],sol[9];int maxCompleted[9],maxAssigned[9];bool normalize=true;uint64_t rootBegin=0,rootEnd=~uint64_t(0),rootIndex=0,rootDone=0;
inline bool merge(S&s,const Sig&a){if(a.count<0)return false;for(int j=0;j<a.count;++j){auto x=a.x[j];int r=x.r,m=x.m;if((s.mr[r]&&s.mr[r]!=m)||(s.rm[m]&&s.rm[m]!=r))return false;s.mr[r]=m;s.rm[m]=r;s.mask[r]|=1u<<x.a;if(__builtin_popcount(s.mask[r])>(r==skip?1:3))return false;}return true;}
inline bool extend(S&s,int u,int w){if(s.out[u]!=65535)return s.out[u]==w;int len=s.sz;for(int i=0;i<len;i++){int v=u^s.dom[i],z=w^s.out[s.dom[i]];if(!merge(s,sig[v][z]))return false;s.dom[len+i]=v;s.out[v]=z;}s.sz*=2;return true;}
vector<pair<int,int>> H;vector<int> reps;
void init(int hh,int pp){h=hh;q=1<<h;k=q/2;n=k*k;poly=pp;assert(q<=QMAX);for(int a=0;a<q;a++)for(int b=0;b<q;b++){int x=a,y=b,z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&q)x^=poly;}mul[a][b]=z;}for(int a=1;a<q;a++){for(int b=1;b<q;b++)if(mul[a][b]==1){assert(!inv[a]);inv[a]=b;}assert(inv[a]);}
for(int u=1;u<n;u++)sig[u][0].count=sig[u][u].count=-1;
for(int r=2;r<q;r++)for(int x=0;x<q;x++)for(int y=0;y<q;y++)if(x||y){int u=p(x,y),w=p(mul[r][x],mul[r][y]);if(!u)continue;Sig&s=sig[u][w];if(!x||!y||x==y){s.count=-1;continue;}if(s.count<0)continue;int m=mul[y][inv[x]];assert(m>=2);assert(s.count<4);s.x[s.count++]={(uint8_t)r,(uint8_t)m,(uint8_t)x};}
for(int r=2;r<q;r++)for(int m=2;m<q;m++)for(int a=1;a<q;a++){U[m][a]=p(a,mul[m][a]);R[r][m][a]=p(mul[r][a],mul[r][mul[m][a]]);}
for(int a=1;a<q;a++)for(int b=a+1;b<q;b++)if(b<(a^b))H.push_back({a,b});
for(int m=2;m<q;m++){int a=inv[m],b=m^1,c=inv[b];int least=min({m,a,b,c,a^1,c^1});if(m==least)reps.push_back(m);}}
void dfs(const S&s){int d=__builtin_ctz(s.sz);++nodes[d];int complete=0,assigned=0;for(int r=2;r<q;r++){int c=__builtin_popcount(s.mask[r]);assert(c==0||c==1||c==3);complete+=(c==3);assigned+=(c!=0);}maxCompleted[d]=max(maxCompleted[d],complete);maxAssigned[d]=max(maxAssigned[d],assigned);
// Crucial change: accept at ANY dimension when all normal subspaces are complete.
if(complete==q-2-(skip!=0)){++sol[d];return;}if(s.sz==n)return;
int r0=0,m0=0,a0=0,best=QMAX;
for(int r=2;r<q;r++)if(r!=skip&&__builtin_popcount(s.mask[r])==1){int m=s.mr[r],a=__builtin_ctz(s.mask[r]);int cnt=0;for(int b=1;b<q;b++)if(b!=a&&b<(a^b)){int u=U[m][b],w=R[r][m][b];if(s.out[u]==65535&&sig[u][w].count>=0)cnt++;}if(cnt<best){best=cnt;r0=r;m0=m;a0=a;}if(!cnt)return;}
if(r0){for(int b=1;b<q;b++)if(b!=a0&&b<(a0^b)){int u=U[m0][b],w=R[r0][m0][b];if(s.out[u]!=65535||sig[u][w].count<0)continue;S t=s;if(extend(t,u,w))dfs(t);}return;}
for(int r=2;r<q;r++)if(r!=skip&&!s.mask[r]){r0=r;break;}assert(r0);
for(int m=2;m<q;m++)if(!s.rm[m]&&(d||!normalize||find(reps.begin(),reps.end(),m)!=reps.end()))for(auto[a,b]:H){int u=U[m][a],w=R[r0][m][a],v=U[m][b],z=R[r0][m][b];if(s.out[u]!=65535||s.out[v]!=65535||s.out[u^v]!=65535)continue;if(sig[u][w].count<0||sig[v][z].count<0||sig[u^v][w^z].count<0)continue;if(!d){uint64_t i=rootIndex++;if(i<rootBegin||i>=rootEnd)continue;++rootDone;}S t=s;if(extend(t,u,w)&&extend(t,v,z))dfs(t);}}
int main(int argc,char**argv){int h=argc>1?atoi(argv[1]):5;init(h,h==3?11:h==4?19:37);rootBegin=argc>2?strtoull(argv[2],nullptr,10):0;rootEnd=argc>3?strtoull(argv[3],nullptr,10):~uint64_t(0);normalize=!(argc>4&&atoi(argv[4]));skip=argc>5?atoi(argv[5]):0;dfs(S());printf("q=%d, skip=%d, roots=%llu, processed=%llu\n",q,skip,(unsigned long long)rootIndex,(unsigned long long)rootDone);for(int d=0;d<=2*h-2;d++)printf("d=%d nodes=%llu complete-max=%d assigned-max=%d all-complete=%llu\n",d,(unsigned long long)nodes[d],maxCompleted[d],maxAssigned[d],(unsigned long long)sol[d]);}
