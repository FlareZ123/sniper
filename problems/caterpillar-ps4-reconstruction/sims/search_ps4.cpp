#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;
using u64=uint64_t;using u128=__uint128_t;
constexpr u64 M=(1ULL<<61)-1;
inline u64 add(u64 a,u64 b){u64 x=a+b;return x>=M?x-M:x;}
inline u64 sub(u64 a,u64 b){return a>=b?a-b:a+M-b;}
inline u64 mul(u64 a,u64 b){u128 x=(u128)a*b;u64 z=(u64(x)&M)+u64(x>>61);return z>=M?z-M:z;}
inline u64 rev(u64 x){x=((x&0x5555555555555555ULL)<<1)|((x>>1)&0x5555555555555555ULL);x=((x&0x3333333333333333ULL)<<2)|((x>>2)&0x3333333333333333ULL);x=((x&0x0f0f0f0f0f0f0f0fULL)<<4)|((x>>4)&0x0f0f0f0f0f0f0f0fULL);return __builtin_bswap64(x);}
using V=array<u64,4>;
struct Entry{u64 h,mask;bool operator<(const Entry&o)const{return h<o.h;}};
V w[64];int N;vector<Entry> out;
inline u64 sum(const V&v){return add(add(v[0],v[1]),add(v[2],v[3]));}
inline V step(const V&v,u64 s,int a){return {mul(w[a][0],sub(s,v[0])),mul(w[a][1],sub(s,v[1])),mul(w[a][2],sub(s,v[2])),mul(w[a][3],sub(s,v[3]))};}
void dfs(int rem,int pos,const V&v,u64 mask){
  u64 s=sum(v);
  if(mask<= (rev(mask)>>(65-N)))out.push_back({sum(step(v,s,rem)),mask});
  for(int a=1;a<=rem-2;a++)dfs(rem-a,pos+a,step(v,s,a),mask|(1ULL<<(pos+a-1)));
}
void printcomp(u64 m){int p=0;cout<<"[";for(int i=1;i<N;i++)if(m>>(i-1)&1){cout<<i-p<<",";p=i;}cout<<N-p<<"]";}
int main(int argc,char**argv){
  if(argc<2)return 2;
  N=atoi(argv[1]);assert(N>=4 && N<=31);
  u64 x=argc>2?stoull(argv[2]):84718293076543211ULL;assert(x<M);
  V pow{1,x,mul(x,x),mul(mul(x,x),x)};u64 s=sum(pow);w[1]=pow;
  for(int a=2;a<=N;a++)for(int i=0;i<4;i++)w[a][i]=mul(w[a-1][i],sub(s,pow[i]));
  u64 count=((1ULL<<(N-3))+(1ULL<<((N-2)/2)))/2;
  out.reserve(count);out.push_back({sum(w[N]),0});
  for(int a=2;a<=N-2;a++)dfs(N-a,a,w[a],1ULL<<(a-1));
  assert(out.size()==count);
  cerr<<"N="<<N<<" canonical="<<out.size()<<" sort\n";sort(out.begin(),out.end());
  int hits=0;for(size_t i=1;i<out.size();i++)if(out[i].h==out[i-1].h){cout<<"hit ";printcomp(out[i-1].mask);cout<<" ";printcomp(out[i].mask);cout<<" hash="<<out[i].h<<"\n";hits++;}
  cerr<<"N="<<N<<" hits="<<hits<<"\n";return hits?1:0;
}
