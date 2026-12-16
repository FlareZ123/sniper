#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <unordered_map>
#include <vector>
#include <immintrin.h>
using namespace std;
using U=uint64_t;using V=__uint128_t;
struct Key{U lo,hi;uint16_t even;bool operator==(const Key& k)const{return lo==k.lo&&hi==k.hi&&even==k.even;}};
struct Hash{size_t operator()(const Key& k)const{U x=k.lo^(k.hi*0x9e3779b97f4a7c15ULL)^(U(k.even)*0x45d9f3bULL);x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}};
struct Entry{V wt=0;unsigned count=0;};
int t,e,h,n,kmin,kmax,step_limit,shard=0,shards=1,idle=0;constexpr int B=3;vector<int> js;int q[32],last[2][32],run[2][32];V fac[33];
U states=0,visited=0,leaves=0,groups=0,fail=0;long double maxratio=0;Key maxkey{};vector<int>maxstate;U maxnum=0;V maxweight=0;bool stop=false;
unordered_map<Key,Entry,Hash> table;
inline string str(V x){if(!x)return"0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
inline int selectbit(U mask,int i){assert(i>=0&&i<__builtin_popcountll(mask));return __builtin_ctzll(_pdep_u64(U(1)<<i,mask));}
inline unsigned insertEven(unsigned a,int v,int b){int xs[3]={int(a&31),int((a>>5)&31),int((a>>10)&31)};xs[b]=v;sort(xs,xs+b+1);return unsigned(xs[0])|(unsigned(xs[1])<<5)|(unsigned(xs[2])<<10);}
inline V oddweight(V odd){V p=1;while(odd){p*=fac[odd&31];odd>>=5;}return p;}
inline V evenweight(unsigned ev){int x=ev&31,y=(ev>>5)&31,z=(ev>>10)&31;assert(x&&x<=y&&y<=z);return fac[t-B+idle]/fac[idle]*(x==z?6:(x==y||y==z?2:1));}
inline int addchain(int pi,int s,int j,int d,int &l,int &r){l=last[pi][s];r=run[pi][s];int m=(l-j<=d)?r+1:1;last[pi][s]=j;run[pi][s]=m;return m;}
inline void restore(int pi,int s,int l,int r){last[pi][s]=l;run[pi][s]=r;}
void ranks(int i,int b,U mask,V odd,unsigned ev,int K,U d0,U d1){
 if(b>B||b+i+1<B||K>kmax||K+i+1<kmin||t-1-i-K>t-kmin)return;
 if(i<0){if(b!=B||K<kmin||K>kmax)return;++leaves;V w1=oddweight(odd),w0=evenweight(ev);assert(w1%d1==0&&w0%d0==0);auto &g=table[Key{U(odd),U(odd>>64),uint16_t(ev)}];g.wt+=min(w1/d1,w0/d0);g.count++;return;}
 int j=js[i],lim=b==B?0:q[i];
 for(int a=0;a<=lim;a++){
  int x=selectbit(mask,j+a),y=selectbit(mask,j+a+1),dx=x-j,dy=y-j;assert(dx>=0&&dy>dx&&((dx^dy)&1));
  int od=(dx&1)?dx:dy,ed=(dx&1)?dy:dx;assert(od>0&&ed>=0&&bool(ed)==bool(a));int s=(od-1)/2;assert(s<t);
  int l1,r1,l0=0,r0=0;int m1=addchain(1,s,j,od,l1,r1),m0=1;if(a)m0=addchain(0,ed/2,j,ed,l0,r0);
  ranks(i-1,b+(a>0),mask^(U(1)<<x)^(U(1)<<y),odd+(V(1)<<(5*s)),a?insertEven(ev,ed/2,b):ev,K+(s>0),d0*m0,d1*m1);
  restore(1,s,l1,r1);if(a)restore(0,ed/2,l0,r0);
 }
}
void visit(){++states;if(states%shards!=(U)shard)return;if(step_limit&&visited>=(U)step_limit){stop=true;return;}++visited;table.clear();for(int i=0;i<t;i++)q[i]=2*i-js[i];for(int pi=0;pi<2;pi++)for(int s=0;s<32;s++){last[pi][s]=1000;run[pi][s]=0;}
 ranks(t-1,0,(U(1)<<(2*t))-1,0,0,0,1,1);
 V target=fac[h];groups+=table.size();for(auto &[key,g]:table){long double ratio=(long double)g.wt/(long double)target;if(ratio>maxratio){maxratio=ratio;maxkey=key;maxstate=js;maxnum=g.count;maxweight=g.wt;}if(g.wt>target){++fail;if(fail<=10){cerr<<"FAIL state";for(int j:js)cerr<<' '<<j;cerr<<" odd "<<key.hi<<':'<<key.lo<<" even "<<key.even<<" count "<<g.count<<" weight "<<str(g.wt)<<" ratio "<<ratio<<'\n';}}}
 if(visited%10000==0)cerr<<"PROGRESS "<<visited<<" / "<<states<<" leaves "<<leaves<<" groups "<<groups<<" fail "<<fail<<" max "<<maxratio<<'\n';}
void states_rec(int j,int up,int down){if(stop)return;if(j==n){if(up==t&&down==t-e)visit();return;}if(up<t){js.push_back(j);states_rec(j+1,up+1,down);js.pop_back();}if(down<t-e&&down<up)states_rec(j+1,up,down+1);}
int main(int argc,char**argv){if(argc<7)return 1;t=atoi(argv[1]);e=atoi(argv[2]);h=atoi(argv[3]);kmin=atoi(argv[4]);kmax=atoi(argv[5]);step_limit=atoi(argv[6]);if(argc>=9){shard=atoi(argv[7]);shards=atoi(argv[8]);}if(argc>=10)idle=atoi(argv[9]);assert(t<=21&&t>=B&&e>=0&&e<=t&&0<=kmin&&kmin<=kmax&&kmax<=t&&0<=h&&h<=32&&0<=shard&&shard<shards&&idle>=0&&t+idle<=32);n=2*t-e;fac[0]=1;for(int i=1;i<=32;i++)fac[i]=fac[i-1]*i;auto start=chrono::steady_clock::now();states_rec(0,0,0);cout<<"RESULT t,e,h,kmin,kmax,idle,shard "<<t<<' '<<e<<' '<<h<<' '<<kmin<<' '<<kmax<<' '<<idle<<' '<<shard<<'/'<<shards<<" states "<<states<<" visited "<<visited<<" leaves "<<leaves<<" groups "<<groups<<" fail "<<fail<<" maxratio "<<maxratio<<" maxnum "<<maxnum<<" weight "<<str(maxweight)<<" odd "<<maxkey.hi<<':'<<maxkey.lo<<" even "<<maxkey.even<<" state";for(int j:maxstate)cout<<' '<<j;cout<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';}
