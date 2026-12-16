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
constexpr int Q=32,N=256;
int mul[Q][Q],inv[Q];
int pi(int a,int b){return (a>>1)+16*(b>>1);}
struct Pair {uint8_t r,m,a;};
struct Sig {int8_t count=0;Pair x[4];};
Sig sig[65536];
int p(int u,int w){return u|(w<<8);}
struct S {uint16_t dom[32]={0};uint8_t mr[32]={0},rm[32]={0};uint32_t mask[32]={0};int size=1,low=0,trip=0,score=0;};
vector<int> multi,rep2,rep3;
int targetDim,targetScore,maxTrip,maxLow,mode;
uint64_t nodes[6],trials[6],solutions=0;int best=0;bool stopfirst=false;
void init(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){int x=a,y=b,z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&Q)x^=37;}mul[a][b]=z;}for(int a=1;a<Q;a++){for(int b=1;b<Q;b++)if(mul[a][b]==1){assert(!inv[a]);inv[a]=b;}assert(inv[a]);}
for(int u=1;u<N;u++)sig[p(u,0)].count=sig[p(0,u)].count=sig[p(u,u)].count=-1;
for(int r=2;r<Q;r++)for(int x=0;x<Q;x++)for(int y=0;y<Q;y++)if(x||y){int u=pi(x,y),w=pi(mul[r][x],mul[r][y]);if(!u)continue;Sig &s=sig[p(u,w)];if(!x||!y||x==y){s.count=-1;continue;}if(s.count<0)continue;int m=mul[y][inv[x]];assert(m>=2);assert(s.count<4);s.x[s.count++]={(uint8_t)r,(uint8_t)m,(uint8_t)x};}
for(int z=1;z<65536;z++)if(sig[z].count>=2)multi.push_back(z);
// Calculate orbits under independent binary row/column basis changes and field Frobenius.
auto sw=[](int u){return (u>>4)|((u&15)<<4);};auto add=[](int u){return u^(u>>4);};auto sq=[](int u){int a=2*(u&15),b=2*(u>>4);return pi(mul[a][a],mul[b][b]);};
bool seen[65536]={};for(int z:multi)if(!seen[z]){vector<int> orbit{z};seen[z]=true;for(size_t j=0;j<orbit.size();j++){int v=orbit[j],u=v&255,w=v>>8;int ys[]={p(sw(u),sw(w)),p(add(u),add(w)),p(w,u),p(u^w,w),p(sq(u),sq(w))};for(int y:ys){assert(sig[y].count==sig[z].count);if(!seen[y]){seen[y]=true;orbit.push_back(y);}}}if(sig[z].count==2)rep2.push_back(z);else{assert(sig[z].count==3);rep3.push_back(z);}}
fprintf(stderr,"multi=%zu, double reps=%zu, triple reps=%zu\n",multi.size(),rep2.size(),rep3.size());}
inline bool merge(S&s,int z){const Sig&a=sig[z];if(a.count<0)return false;if(mode==2&&a.count==3)return false;s.low+=max(0,2-a.count);s.trip+=(a.count==3);s.score+=a.count;if(s.low>maxLow||s.trip>maxTrip)return false;for(int j=0;j<a.count;j++){auto x=a.x[j];int r=x.r,m=x.m;if((s.mr[r]&&s.mr[r]!=m)||(s.rm[m]&&s.rm[m]!=r))return false;s.mr[r]=m;s.rm[m]=r;s.mask[r]|=1u<<x.a;if(__builtin_popcount(s.mask[r])>3)return false;}return true;}
inline bool extend(S&s,int z,bool canonical){int len=s.size;for(int i=0;i<len;i++){int v=z^s.dom[i];if(!v)return false;if(canonical&&v<z&&sig[v].count>=2)return false;if(!merge(s,v))return false;s.dom[len+i]=v;}s.size*=2;return true;}
void dfs(const S&s,int start){int d=__builtin_ctz(s.size);nodes[d]++;if(d==targetDim){best=max(best,s.score);int complete=0;for(int r=2;r<32;r++)complete+=__builtin_popcount(s.mask[r])==3;if(3*complete>=targetScore){solutions++;fprintf(stderr,"solution score %d, trip %d, low %d, span",s.score,s.trip,s.low);for(int i=0;i<s.size;i++)fprintf(stderr," %u",s.dom[i]);fprintf(stderr,"\n");if(stopfirst)exit(0);}return;}
for(int j=start;j<(int)multi.size();j++){int z=multi[j];if(mode==2&&sig[z].count!=2)continue;trials[d]++;S t=s;if(!extend(t,z,true))continue;dfs(t,j+1);}}
int main(int argc,char**argv){targetDim=atoi(argv[1]);targetScore=atoi(argv[2]);mode=atoi(argv[3]);stopfirst=argc>4&&atoi(argv[4]);maxTrip=mode==2?0:(targetDim==4?6:8);maxLow=2*((1<<targetDim)-1)+maxTrip-targetScore;assert(maxLow>=0);init();const vector<int>&reps=mode==2?rep2:rep3;int begin=argc>5?atoi(argv[5]):0,end=argc>6?atoi(argv[6]):(int)reps.size();for(int i=begin;i<min(end,(int)reps.size());i++){S s;assert(extend(s,reps[i],false));dfs(s,0);}fprintf(stderr,"target dim %d score %d mode %d, nodes",targetDim,targetScore,mode);for(int i=0;i<=targetDim;i++)fprintf(stderr," %llu",(unsigned long long)nodes[i]);fprintf(stderr,"; trials");for(int i=0;i<=targetDim;i++)fprintf(stderr," %llu",(unsigned long long)trials[i]);fprintf(stderr,"; best %d; solutions %llu\n",best,(unsigned long long)solutions);}
