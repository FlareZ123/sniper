// Exact seven-color reserve lemma. Agent39, 2026-12-03.
#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <algorithm>
#include <chrono>
#include <cstdlib>
#include <cassert>
using namespace std;
constexpr int N=12,E=66,MAXB=9;
int B=7,K=4,ALL,ix[N][N],aa[E],bb[E],dommax=9;long long nodes=0,prunes[10]={}; double limit; bool aborting=false; chrono::steady_clock::time_point start;
struct M{array<uint8_t,5> e; uint16_t exposed;}; vector<M> byedge[E];
struct State{array<uint16_t,E> dom{};array<int8_t,E> color{};array<uint16_t,N> covered{};array<uint8_t,N> deg{};array<array<uint8_t,MAXB>,N> cdeg{};};
void gen(int rem,int d,array<uint8_t,5>&es,int ex){if(!rem){if(d==K && __builtin_popcount((unsigned)ex)==N-2*K){M m{es,(uint16_t)ex};for(int i=0;i<K;i++)byedge[es[i]].push_back(m);}return;}int a=__builtin_ctz((unsigned)rem);rem^=1<<a;if(__builtin_popcount((unsigned)ex)<N-2*K)gen(rem,d,es,ex|1<<a);if(d<K)for(int r=rem;r;r&=r-1){int b=__builtin_ctz((unsigned)r);es[d]=ix[a][b];gen(rem^(1<<b),d+1,es,ex);}}
bool add(State &s,int k,int c){if(!(s.dom[k]>>c&1))return false;s.dom[k]=0;s.color[k]=c;int a=aa[k],b=bb[k];for(int v:{a,b}){s.covered[v]|=1<<c;s.deg[v]++;s.cdeg[v][c]++;if(s.deg[v]>dommax||s.cdeg[v][c]>3)return false;}for(auto&m:byedge[k]){int used=0;bool ok=true;for(int z=0;z<K;z++){int d=s.color[m.e[z]];if(d<0||(used>>d&1)){ok=false;break;}used|=1<<d;}if(!ok)continue;int miss=ALL^used;for(int i=m.exposed;i;i&=i-1){int u=__builtin_ctz((unsigned)i);for(int j=i&(i-1);j;j&=j-1){int v=__builtin_ctz((unsigned)j),q=ix[u][v];if(s.color[q]>=0&&(miss>>s.color[q]&1))return false;s.dom[q]&=~miss;}}}return true;}
bool aug(int c,int&seen,int loc[N],const int poss[MAXB]){int opts=poss[c]&~seen;while(opts){int v=__builtin_ctz((unsigned)opts);opts&=opts-1;if(seen>>v&1)continue;seen|=1<<v;if(loc[v]<0||aug(loc[v],seen,loc,poss)){loc[v]=c;return true;}}return false;}
bool prop(State &s){bool change=true;while(change){change=false;for(int v=0;v<N;v++){int missing=ALL^s.covered[v];if(s.deg[v]+__builtin_popcount((unsigned)missing)>dommax)return false;int poss[MAXB]={},available=0;for(int u=0;u<N;u++)if(u!=v){int k=ix[u][v],d=s.dom[k];if(!d)continue;int old=d;if(s.deg[v]==dommax)d=0;else {for(int c=0;c<B;c++)if(s.cdeg[v][c]==3)d&=~(1<<c);d&=~(s.covered[v]&s.covered[u]);}if(d!=old){s.dom[k]=d;change=true;}if(d){available|=1<<u;for(int x=d&missing;x;x&=x-1)poss[__builtin_ctz((unsigned)x)]|=1<<u;}}
int loc[N];fill(loc,loc+N,-1);for(int x=missing;x;x&=x-1){int c=__builtin_ctz((unsigned)x),seen=0;if(!aug(c,seen,loc,poss))return false;}
int reach[N],where[MAXB];fill(where,where+MAXB,-1);int free=available;for(int u=0;u<N;u++){reach[u]=1<<u;if(loc[u]>=0){reach[u]|=poss[loc[u]];free&=~(1<<u);where[loc[u]]=u;}}for(int w=0;w<N;w++)for(int u=0;u<N;u++)if(reach[u]>>w&1)reach[u]|=reach[w];
for(int x=available;x;x&=x-1){int u=__builtin_ctz((unsigned)x);if(reach[u]&free)continue;int k=ix[u][v],d=s.dom[k],newd=0;for(int y=d&missing;y;y&=y-1){int c=__builtin_ctz((unsigned)y);if(reach[u]>>where[c]&1)newd|=1<<c;}if(newd!=d){s.dom[k]=newd;change=true;}}
}}return true;}
bool dfs(State s){++nodes;if(nodes%100000==0){double elapsed=chrono::duration<double>(chrono::steady_clock::now()-start).count();if(nodes%1000000==0)fprintf(stderr,"%lld nodes %.2fs\n",nodes,elapsed);if(elapsed>limit){aborting=true;return true;}}if(!prop(s)){prunes[0]++;return false;}int best[12],cnt=100,bc=-1;for(int v=0;v<N;v++){int req=ALL^s.covered[v];for(;req;req&=req-1){int c=__builtin_ctz((unsigned)req),cand[12],n=0;for(int u=0;u<N;u++)if(u!=v&&(s.dom[ix[u][v]]>>c&1))cand[n++]=ix[u][v];if(n<cnt){cnt=n;bc=c;copy(cand,cand+n,best);}if(!cnt){prunes[1]++;return false;}}}if(bc<0){printf("COUNTER\n");for(int k=0;k<E;k++)if(s.color[k]>=0)printf("%d %d %d\n",aa[k],bb[k],s.color[k]);return true;}for(int i=0;i<cnt;i++){State t=s;if(add(t,best[i],bc)){if(dfs(t))return true;}else prunes[2]++;}return false;}
int main(int argc,char**argv){if(argc>1)limit=atof(argv[1]);else limit=600;if(argc>2)B=atoi(argv[2]);if(argc>3)K=atoi(argv[3]);if(B<1||B>MAXB||K<1||K>5||B<=K||limit<=0)return 2;dommax=B+2;ALL=(1<<B)-1;int e=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){ix[a][b]=ix[b][a]=e;aa[e]=a;bb[e]=b;e++;}array<uint8_t,5> es{};gen((1<<N)-1,0,es,0);printf("matchings per edge %zu\n",byedge[0].size());State s;s.color.fill(-1);s.dom.fill(ALL);for(int i=0;i<K;i++)assert(add(s,ix[2*i][2*i+1],i)); // normalize first unused color at first exposed vertex, all matched endpoints symmetric
assert(add(s,ix[2*K][0],K));start=chrono::steady_clock::now();bool result=dfs(s);printf("N=%d B=%d K=%d nodes=%lld prunes=%lld,%lld,%lld result=%s\n",N,B,K,nodes,prunes[0],prunes[1],prunes[2],aborting?"TIMEOUT":result?"COUNTER":"UNSAT");return aborting?2:result?1:0;}
