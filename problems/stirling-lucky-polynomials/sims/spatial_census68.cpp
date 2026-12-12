// Exact pure-core spatial assignment multiset certificate, Agent 68.
// Build: g++ -O3 -march=native -std=c++17 spatial_census68.cpp -o spatial_census68
// Requires BMI2 for PDEP, replace selectbit with ordinary select on other CPUs.
// Args: t e h Kmin Kmax state_limit [shard shard_count]; limit=0 is exhaustive.
// Assertions must remain enabled. All group comparisons are exact integers.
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
using U=uint64_t; using V=__uint128_t;
struct Key {U odd; U even; bool operator==(const Key& k)const{return odd==k.odd&&even==k.even;}};
struct Hash {size_t operator()(const Key& k)const{U x=k.odd^(k.even*0x9e3779b97f4a7c15ULL);x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}};
int t,e,B=3,h,n,kmin,kmax,step_limit,shard=0,shards=1; vector<int> js; int q[32];U fac[21];
U states=0,visited=0,leaves=0,groups=0,fail=0;long double maxratio=0;Key maxkey{};vector<int> maxstate;U maxnum=0;bool stop=false;
unordered_map<Key,unsigned,Hash> table;
inline int selectbit(U mask,int i){assert(i>=0&&i<__builtin_popcountll(mask));return __builtin_ctzll(_pdep_u64(U(1)<<i,mask));}
inline U insertEven(U a,int v,int b){int xs[3]={int(a&31),int((a>>5)&31),int((a>>10)&31)};xs[b]=v;sort(xs,xs+b+1);return U(xs[0])|(U(xs[1])<<5)|(U(xs[2])<<10);}
inline U oddweight(U odd){U p=1;for(int s=0;s<t;s++){p*=fac[(odd>>(4*s))&15];}return p;}
void ranks(int i,int b,U mask,U odd,U ev,int K){
 if(b>B||b+i+1<B||K>kmax||K+i+1<kmin||t-1-i-K>t-kmin)return;
 if(i<0){if(b!=B||K<kmin||K>kmax)return;++leaves;U wt=oddweight(odd);if(wt==0)abort();table[Key{odd,ev}]++;return;}
 int j=js[i];
 int lim=b==B?0:q[i];
 for(int a=0;a<=lim;a++){
  int x=selectbit(mask,j+a),y=selectbit(mask,j+a+1);
  int d0=x-j,d1=y-j;assert(d0>=0&&d1>d0&&((d0^d1)&1));
  int od=(d0&1)?d0:d1;int ed=(d0&1)?d1:d0;assert(od>0&&ed>=0&&bool(ed)==bool(a));
  int s=(od-1)/2;assert(s<t);
  ranks(i-1,b+(a>0),mask^(U(1)<<x)^(U(1)<<y),odd+(U(1)<<(4*s)),a?insertEven(ev,ed/2,b):ev,K+(s>0));
 }
}
void visit(){
 ++states;if(states%shards!=(U)shard)return;if(step_limit&&visited>=(U)step_limit){stop=true;return;}++visited;
 table.clear();for(int i=0;i<t;i++)q[i]=2*i-js[i];
 ranks(t-1,0,(U(1)<<(2*t))-1,0,0,0);
 U target=fac[h];groups+=table.size();
 for(auto &[key,cnt]:table){U w=oddweight(key.odd);V v=V(w)*cnt;long double ratio=(long double)cnt*w/target;if(ratio>maxratio){maxratio=ratio;maxkey=key;maxstate=js;maxnum=cnt;}if(v>target){++fail;if(fail<=10){cerr<<"FAIL state";for(int j:js)cerr<<' '<<j;cerr<<" odd "<<key.odd<<" even "<<key.even<<" count "<<cnt<<" weight "<<w<<" ratio "<<ratio<<'\n';}}}
 if(visited%10000==0)cerr<<"PROGRESS "<<visited<<" / "<<states<<" leaves "<<leaves<<" groups "<<groups<<" fail "<<fail<<" max "<<maxratio<<'\n';
}
void states_rec(int j,int up,int down){if(stop)return;if(j==n){if(up==t&&down==t-e)visit();return;}if(up<t){js.push_back(j);states_rec(j+1,up+1,down);js.pop_back();}if(down<t-e&&down<up)states_rec(j+1,up,down+1);}
int main(int argc,char**argv){if(argc<7)return 1;t=atoi(argv[1]);e=atoi(argv[2]);h=atoi(argv[3]);kmin=atoi(argv[4]);kmax=atoi(argv[5]);step_limit=atoi(argv[6]);if(argc>=9){shard=atoi(argv[7]);shards=atoi(argv[8]);}assert(t<=15&&t>=B&&e>=0&&e<=t&&0<=kmin&&kmin<=kmax&&kmax<=t&&0<=h&&h<=20&&0<=shard&&shard<shards);n=2*t-e;fac[0]=1;for(int i=1;i<=20;i++)fac[i]=fac[i-1]*i;auto start=chrono::steady_clock::now();states_rec(0,0,0);cout<<"RESULT t,e,h,kmin,kmax,shard "<<t<<' '<<e<<' '<<h<<' '<<kmin<<' '<<kmax<<' '<<shard<<'/'<<shards<<" states "<<states<<" visited "<<visited<<" leaves "<<leaves<<" groups "<<groups<<" fail "<<fail<<" maxratio "<<maxratio<<" maxnum "<<maxnum<<" odd "<<maxkey.odd<<" even "<<maxkey.even<<" state";for(int j:maxstate)cout<<' '<<j;cout<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';return fail?2:0;}
