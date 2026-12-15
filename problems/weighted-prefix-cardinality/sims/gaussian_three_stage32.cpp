// Exact all-simplex certificate: marked A32 stock, three positive recognition times.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <tuple>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using u64=uint64_t; using u128=__uint128_t;
using boost::multiprecision::cpp_int;
// Every operation returns a dyadic upper bound, using integer arithmetic only.
// Value is m*2^e, m==0 or 2^63<=m<2^64.
struct Up {
 u64 m=0; int e=0;
 static Up norm(u128 x,int e=0){
  if(!x)return {};
  u64 hi=x>>64;
  if(!hi){u64 lo=x;int k=__builtin_clzll(lo);return {lo<<k,e-k};}
  int k=64-__builtin_clzll(hi);
  u128 q=(x>>k)+((x&((u128(1)<<k)-1))!=0);
  if(q>>64)return {u64(1)<<63,e+k+1};
  return {u64(q),e+k};
 }
 static Up ratio(u64 n,u64 d){assert(d);u128 x=u128(n)<<64;return norm(x/d+(x%d!=0),-64);}
 static Up integer(u64 n){return norm(n);}
 double approx()const{return ldexp(double(m),e);}
 friend bool operator<(Up a,Up b){return a.m==0?b.m!=0:b.m==0?false:a.e!=b.e?a.e<b.e:a.m<b.m;}
 friend Up operator+(Up a,Up b){
  if(!a.m)return b;if(!b.m)return a;
  if(a.e<b.e)swap(a,b);int k=a.e-b.e;
  u64 t=k>=64?1:k==0?b.m:(b.m>>k)+((b.m&((u64(1)<<k)-1))!=0);
  u128 x=u128(a.m)+t;
  if(x>>64){u128 q=(x>>1)+(x&1);if(q>>64)return {u64(1)<<63,a.e+2};return {u64(q),a.e+1};}
  return {u64(x),a.e};
 }
 friend Up operator*(Up a,Up b){
  if(!a.m||!b.m)return {};
  u128 x=u128(a.m)*b.m;
  int k=(x>>127)?64:63;u128 q=(x>>k)+((x&((u128(1)<<k)-1))!=0);
  if(q>>64)return {u64(1)<<63,a.e+b.e+k+1};
  return {u64(q),a.e+b.e+k};
 }
 Up times(unsigned n)const{return norm(u128(m)*n,e);}
 static Up rational(u128 n,u64 d){return norm(n)*ratio(1,d);}
};
Up power(Up a,int n){Up r=Up::integer(1);while(n){if(n&1)r=r*a;n>>=1;if(n)a=a*a;}return r;}
cpp_int ipow(cpp_int a,int n){cpp_int r=1;while(n){if(n&1)r*=a;n>>=1;if(n)a*=a;}return r;}
static const u64 ROOTSCALE=u64(1)<<48;
map<tuple<u64,u64,int>,Up> rootcache;
Up root(u64 n,u64 d,int N){
 if(!n)return {};if(n==d)return Up::integer(1);assert(n<d);
 u64 g=gcd(n,d);n/=g;d/=g;
 auto key=make_tuple(n,d,N);auto it=rootcache.find(key);if(it!=rootcache.end())return it->second;
 // Floating estimate only proposes a dyadic root; exact integer comparison certifies it.
 u64 r=min(ROOTSCALE,u64(ceil(powl((long double)n/d,1.L/N)*ROOTSCALE)));
 cpp_int target(n);target<<=48*N;
 auto ok=[&](u64 q){return ipow(cpp_int(q),N)*d>=target;};
 if(!ok(r)){u64 lo=r+1,hi=ROOTSCALE;while(lo<hi){u64 m=lo+(hi-lo)/2;if(ok(m))hi=m;else lo=m+1;}r=lo;}
 assert(ok(r));Up ans=Up::norm(r,-48);rootcache.emplace(key,ans);return ans;
}
constexpr int DIM=5, NC=6, Q=4096, NV=1<<DIM;
const int constants[4]={7,8,10,12};
const Up threshold=Up::ratio(1013,1024); // exact dyadic <0.99
u64 binom(int n,int j){if(j<0||j>n)return 0;u64 r=1;for(int k=1;k<=j;k++)r=r*(n-k+1)/k;return r;}
vector<pair<int,int>> words(){istringstream ss("1 1000 1001 00001 00101 10100 10101 10110 001001 010001 010101 0000101 0010101 0101001 00101001 01000101 10100001 10101000 10110000 11000001 11001000 000000000");string w;vector<pair<int,int>>v;while(ss>>w)v.emplace_back(w.size(),count(w.begin(),w.end(),'1'));return v;}
const auto C=words();
long long stock(int m,int j){long long z=binom(m,j);for(auto [d,b]:C)z-=binom(m-d,j-b);return z;}
u64 multinomial(array<int,6> a){int M=accumulate(a.begin(),a.end(),0);u128 r=1;for(int k:a){r*=binom(M,k);M-=k;}assert(r<=numeric_limits<u64>::max());return r;}
using Key=array<int,11>;
struct Term{Key key;array<Up,NC> coeff;int ep,R,slack;Up inv;};
vector<Term> prep(int N){
 map<Key,array<Up,NC>> mp;
 auto add=[&](int k,array<int,6> counts,int e,u128 num,u64 den,int dX,int dY){
  if(!num)return;
  array<int,6> x;for(int i=0;i<6;i++)x[i]=counts[i]*(N-i%3-1);
  auto [a,b,c,d,f,g]=x;
  Key key={a+b+c-dX,d+f+g-dY,a,b+c,b,c,d,f+g,f,g,e};
  for(int z:key)assert(z>=0);
  mp[key][k]=mp[key][k]+Up::rational(num,den);
 };
 array<int,6>a{};
 auto dfs=[&](auto&&self,int rem,int i)->void{
  if(i==6){
   if(rem>=3)return;
   int M=accumulate(a.begin(),a.end(),0),J=a[3]+a[4]+a[5];assert(M>=2);
   long long z=stock(M,J),B=binom(M,J);u64 mult=multinomial(a);
   if(z<0){assert(M==8&&J==3&&z==-1);add(4,a,rem,u128(11)*mult,28,N,0);add(5,a,rem,u128(11)*mult,28,0,N);}
   else assert(7*z*M*(M-1)>=B*(M-J)*J);
   for(int k=0;k<4;k++){
    long long delta=(M-J)*B-constants[k]*z*M;
    if(delta>0)add(k,a,rem,u128(delta)*mult,M*B,N,0);
   }
   return;
  }
  int d=i%3+1;for(int k=0;k*d<=rem;k++){a[i]=k;self(self,rem-k*d,i+1);}
 };
 dfs(dfs,N,0);
 for(int i=0;i<3;i++)for(int j=0;j<3;j++){
  a.fill(0);a[i]++;a[j]++;add(4,a,0,1,1,N,0);
  a.fill(0);a[i+3]++;a[j+3]++;add(5,a,0,1,1,0,N);
 }
 vector<Term> terms;
 for(auto&[key,co]:mp){int ep=key[10]?N-key[10]:0,P=ep+accumulate(key.begin(),key.begin()+10,0),R=max(1,(P+N-1)/N);terms.push_back({key,co,ep,R,N*R-P,Up::ratio(1,N*R)});}
 return terms;
}
struct Box {array<int,DIM>lo{},hi{};array<int,DIM>depth{};};
array<u64,3> cont(array<int,DIM>t){auto [X,s,u,r,v]=t;return {1,u64(X)*(Q-s)+u64(Q-X)*(Q-r),u64(X)*(Q-s)*(Q-u)+u64(Q-X)*(Q-r)*(Q-v)};}
int pass(int N,const vector<Term>&terms,const Box&b,Up&best){
 array<int,DIM>mid;for(int j=0;j<DIM;j++)mid[j]=(b.lo[j]+b.hi[j])/2;
 auto cm=cont(mid);assert(cm[1]&&cm[2]);
 array<array<Up,2>,DIM> rat0,rat1;
 vector<vector<Up>> table(10);array<vector<Up>,3>ctab;
 for(int j=0;j<DIM;j++){
  int mx0=0,mx1=0;for(auto&t:terms){mx0=max(mx0,t.key[2*j]);mx1=max(mx1,t.key[2*j+1]);}
  for(int k=0;k<2;k++){
   int z=k?b.hi[j]:b.lo[j];rat0[j][k]=Up::ratio(z,mid[j]);rat1[j][k]=Up::ratio(Q-z,Q-mid[j]);
   auto&tab=table[2*j+k];int mx=k?mx1:mx0;tab.resize(mx+1);tab[0]=Up::integer(1);Up rt=root(k?Q-mid[j]:mid[j],Q,N);for(int i=1;i<=mx;i++)tab[i]=tab[i-1]*rt;
  }
 }
 for(int e=1;e<3;e++){ctab[e].resize(N-e+1);ctab[e][0]=Up::integer(1);Up rt=root(cm[e],u64(1)<<(12*(e+1)),N);for(int i=1;i<=N-e;i++)ctab[e][i]=ctab[e][i-1]*rt;}
 array<array<Up,NV>,3> crat;
 for(int v=0;v<NV;v++){
  array<int,DIM>t;for(int j=0;j<DIM;j++)t[j]=(v>>j&1)?b.hi[j]:b.lo[j];auto c=cont(t);
  for(int e=1;e<3;e++)crat[e][v]=Up::ratio(c[e],cm[e]).times(N-e);
 }
 array<array<Up,NV>,NC> sums{};unsigned active=(1u<<NC)-1;
 for(auto&t:terms){
  unsigned use=0;for(int k=0;k<NC;k++)if((active>>k&1)&&t.coeff[k].m)use|=1u<<k;if(!use)continue;
  Up base=Up::integer(1);array<array<Up,2>,DIM>rr;
  for(int j=0;j<DIM;j++){
   int a=t.key[2*j],bb=t.key[2*j+1];base=base*table[2*j][a]*table[2*j+1][bb];
   for(int k=0;k<2;k++)rr[j][k]=rat0[j][k].times(a)+rat1[j][k].times(bb);
  }
  int e=t.key[10];if(e)base=base*ctab[e][t.ep];
  Up sl=Up::integer(t.slack);array<Up,NC>co;for(int k=0;k<NC;k++)if(use>>k&1)co[k]=base*t.coeff[k];
  array<Up,4>l;array<Up,8>r;
  for(int v=0;v<4;v++)l[v]=sl+rr[0][v&1]+rr[1][v>>1&1];
  for(int v=0;v<8;v++)r[v]=rr[2][v&1]+rr[3][v>>1&1]+rr[4][v>>2&1];
  for(int v=0;v<NV&&use;v++){
   Up z=l[v&3]+r[v>>2];if(e)z=z+crat[e][v];z=power(z*t.inv,t.R);
   for(int k=0;k<NC;k++)if(use>>k&1){
    sums[k][v]=sums[k][v]+co[k]*z;
    if(!(sums[k][v]<threshold)){active&=~(1u<<k);use&=~(1u<<k);}
   }
  }
  if(!active)return -1;
 }
 int chosen=-1;for(int k=0;k<NC;k++)if(active>>k&1){Up mx=*max_element(sums[k].begin(),sums[k].end());if(chosen<0||mx<best){best=mx;chosen=k;}}
 return chosen;
}
void certify(int N){
 assert(8<=N&&N<=26);
 rootcache.clear();auto terms=prep(N);Box b;b.hi.fill(Q);vector<Box>todo{b};array<u64,NC>leaves{};u64 nodes=0,volume=0;int deepest=0;Up maxbound{};
 while(!todo.empty()){
  b=todo.back();todo.pop_back();nodes++;Up best{};int k=pass(N,terms,b,best);
  if(k>=0){leaves[k]++;u64 v=1;for(int j=0;j<DIM;j++){v*=b.hi[j]-b.lo[j];deepest=max(deepest,b.depth[j]);}volume+=v;if(maxbound<best)maxbound=best;continue;}
  int j=min_element(b.depth.begin(),b.depth.end())-b.depth.begin();assert(b.hi[j]-b.lo[j]>=4);int mid=(b.lo[j]+b.hi[j])/2;b.depth[j]++;Box c=b;c.lo[j]=mid;b.hi[j]=mid;todo.push_back(c);todo.push_back(b);
 }
 assert(volume==(u64(1)<<60));
 cout<<"PASS N="<<N<<" terms="<<terms.size()<<" nodes="<<nodes<<" leaves=";for(auto x:leaves)cout<<x<<",";cout<<" max-depth="<<deepest<<" exact-bound="<<maxbound.m<<"*2^"<<maxbound.e<<" approx="<<maxbound.approx()<<endl;
}
int main(int argc,char**argv){
 for(int M=0;M<=26;M++)for(int J=0;J<=M;J++){auto z=stock(M,J);if(M==8&&J==3)assert(z==-1);else assert(z>=0);}
 if(argc==1)for(int N=8;N<=26;N++)certify(N);else for(int i=1;i<argc;i++)certify(stoi(argv[i]));
}
