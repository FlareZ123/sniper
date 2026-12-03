// Exact local exposure-closure search. Agent39, 2026-12-03.
#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <algorithm>
#include <unordered_set>
#include <string>
#include <chrono>
#include <cstdlib>
using namespace std;
int N,B,K,E; int ix[12][12]; int aa[66],bb[66]; int state[66]; uint16_t incident[12]; uint64_t nodes=0;uint64_t hist[67]={}; bool aborting=false; double limit; chrono::steady_clock::time_point start;
struct M { array<int,5> e; int a,b;}; vector<M> ms;
void gen(int rem,int d,array<int,5>&es,int ex){if(!rem){if(d==K && __builtin_popcount((unsigned)ex)==2)ms.push_back({es,__builtin_ctz((unsigned)ex),31-__builtin_clz((unsigned)ex)});return;}int a=__builtin_ctz((unsigned)rem);rem^=1<<a;if(__builtin_popcount((unsigned)ex)<2)gen(rem,d,es,ex|1<<a);if(d<K)for(int r=rem;r;r&=r-1){int b=__builtin_ctz((unsigned)r);es[d]=ix[a][b];gen(rem^(1<<b),d+1,es,ex);}}
bool dfs(){++nodes;if(nodes%100000==0){if(chrono::duration<double>(chrono::steady_clock::now()-start).count()>limit){aborting=true;return true;}if(nodes%1000000==0)fprintf(stderr,"%llu nodes\n",(unsigned long long)nodes);}uint16_t forb[66]={},need[12]={}; for(auto &m:ms){unsigned used=0;bool ok=true;for(int z=0;z<K;z++){int c=state[m.e[z]];if(c<0||(used>>c&1)){ok=false;break;}used|=1<<c;}if(!ok)continue;unsigned missing=((1<<B)-1)^used;int k=ix[m.a][m.b];if(state[k]>=0&&(missing>>state[k]&1))return false;forb[k]|=missing;need[m.a]|=missing;need[m.b]|=missing;}int best[12],cnt=100,bc=-1;for(int v=0;v<N;v++){unsigned covered=0;for(int u=0;u<N;u++)if(u!=v&&state[ix[u][v]]>=0)covered|=1<<state[ix[u][v]];unsigned req=need[v]&~covered;for(;req;req&=req-1){int c=__builtin_ctz(req),cand[12],n=0;for(int u=0;u<N;u++)if(u!=v){int k=ix[u][v];if(state[k]<0&&!(forb[k]>>c&1))cand[n++]=k;}if(n<cnt){cnt=n;bc=c;copy(cand,cand+n,best);}if(!cnt){hist[0]++;return false;}}}if(bc<0){printf("COUNTER\n");for(int i=0;i<E;i++)if(state[i]>=0)printf("%d %d %d\n",aa[i],bb[i],state[i]);return true;}hist[cnt]++;for(int i=0;i<cnt;i++){state[best[i]]=bc;if(dfs())return true;state[best[i]]=-1;}return false;}
int main(int argc,char**argv){if(argc!=4)return 2;K=atoi(argv[1]);B=atoi(argv[2]);limit=atof(argv[3]);if(K<1||K>5||B<K||B>12||limit<=0)return 2;N=2*K+2;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){ix[a][b]=ix[b][a]=E;aa[E]=a;bb[E]=b;state[E++]=-1;}array<int,5> es{};gen((1<<N)-1,0,es,0);for(int i=0;i<K;i++)state[ix[2*i][2*i+1]]=i;start=chrono::steady_clock::now();bool result=dfs();printf("N=%d B=%d matchings=%zu nodes=%llu result=%s\n",N,B,ms.size(),(unsigned long long)nodes,aborting?"TIMEOUT":result?"COUNTER":"UNSAT");for(int i=0;i<N;i++)if(hist[i])printf("%d:%llu ",i,(unsigned long long)hist[i]);puts("");return aborting?2:result?1:0;}
