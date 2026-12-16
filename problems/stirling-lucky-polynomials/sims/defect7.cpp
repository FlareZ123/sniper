// Exact all-coefficient transfer with coefficient-specific retained prefixes.
// C++17; GNU uint128, Boost fixed uint256, OpenMP. N<=36.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using U64=uint64_t;using U128=__uint128_t;using U256=boost::multiprecision::uint256_t;
using Mask=uint64_t;using std::vector;
static unsigned pc(Mask x){return __builtin_popcountll(x);}
static unsigned high(Mask x){return 64-__builtin_clzll(x);}
static unsigned low(Mask x){return 1+__builtin_ctzll(x);}
static Mask trim(Mask x,unsigned r){while(pc(x)>r)x^=Mask(1)<<(high(x)-1);return x;}
static U64 choose[64][64];
static U64 ballot(unsigned L,unsigned r){if(r>L/2)return 0;return choose[L][r]-(r?choose[L][r-1]:0);}
struct Ranker{
 unsigned split,hi,maxr; Mask lowmask;vector<U64> lo,up;
 Ranker(unsigned N):split(N/2),hi(N-split),maxr(N/2+1),lowmask((Mask(1)<<split)-1),lo(Mask(1)<<split),up((maxr+1)*(Mask(1)<<hi)){
  for(Mask x=1;x<lo.size();++x){unsigned p=high(x),j=pc(x);lo[x]=lo[x^(Mask(1)<<(p-1))]+ballot(p-1,j);}
  U64 width=Mask(1)<<hi;
  for(unsigned b=0;b<=maxr;++b)for(Mask x=1;x<width;++x){unsigned p=high(x),j=b+pc(x);up[b*width+x]=up[b*width+(x^(Mask(1)<<(p-1)))]+ballot(split+p-1,j);}
 }
 U64 operator()(Mask x)const{Mask a=x&lowmask;return lo[a]+up[(U64(pc(a))<<hi)+(x>>split)];}
};
// Dense colex blocks. No mask array proportional to the state space.
struct Job{unsigned L,r;Mask top;U64 at;};
static void splitJobs(unsigned L,unsigned r,Mask top,U64 at,vector<Job>& jobs){
 if(ballot(L,r)<=8192){jobs.push_back({L,r,top,at});return;}
 for(unsigned p=2*r;p<=L;++p){splitJobs(p-1,r-1,top|(Mask(1)<<(p-1)),at,jobs);at+=ballot(p-1,r-1);}
}
template<class F>static void leaves(unsigned L,unsigned r,Mask top,U64& at,F& f){
 if(!r){f(top,at++);return;}
 for(unsigned p=2*r;p<=L;++p)leaves(p-1,r-1,top|(Mask(1)<<(p-1)),at,f);
}
static unsigned pref(unsigned m,unsigned t,unsigned b){return std::min(m,std::min(t,b+1));}
// All exact arrays store inclusive cumulative sums in their unsigned ring.
// Point and interval subtraction MUST occur in the source width, before cast.
template<class T>static T interval(const vector<T>& v,U64 a,U64 len){
 assert(len&&a+len<=v.size());return T(v[a+len-1]-(a?v[a-1]:T(0)));
}
struct Mod{
 uint32_t p;U64 c;
 explicit Mod(uint32_t p):p(p),c((U64(1)<<32)-p){if(c>65536)throw std::runtime_error("modulus must be near 2^32");}
 uint32_t reduce(U64 x)const{U64 y=uint32_t(x)+c*(x>>32);assert(y<U64(p)*2);return y>=p?y-p:y;}
 uint32_t interval(const vector<uint32_t>& v,U64 a,U64 len)const{
  assert(len&&a+len<=v.size());U64 x=v[a+len-1],y=a?v[a-1]:0;return x>=y?x-y:x+p-y;
 }
};
// Both transfer modes use identical combinatorial indexing and grouping.
// Caller supplies point/interval lookups with the appropriate arithmetic.
template<class Acc,class A,class B>static Acc state(unsigned m,unsigned t,unsigned b,unsigned r,const Ranker& rank,Mask x,A&& asum,B&& bsum){
 unsigned h=x?low(x):2*m+1,last=x?high(x):0;
 Acc out=0;
 if(b<t){
  unsigned s=pref(m+1,t-1,b);
  if(!s)out+=asum(0,1)*h;
  else{Mask z=trim(x<<2,s-1)|(Mask(1)<<1);out+=asum(rank(z),h);}
 }
 if(b&&x){
  unsigned s=pref(m+1,t-1,b-1);
  if(!s){out+=bsum(0)*(2*m+1-h);return out;}
  Mask rem=x&(x-1), prev=~Mask(0);unsigned mult=0;
  auto emit=[&](Mask y,unsigned w){if(y==prev){mult+=w;return;}if(mult)out+=bsum(rank(prev))*mult;prev=y;mult=w;};
  for(unsigned g=h;g<last;++g){Mask z=(Mask(1)<<g)-1;emit(trim((rem&z)|((rem&~z)<<2)|(Mask(3)<<g),s),1);}
  if(s<=r-1)emit(trim(rem,s),2*m-last+1);
  else{assert(last==2*m);emit(trim(rem|(Mask(3)<<last),s),1);}
  if(mult)out+=bsum(rank(prev))*mult;
 }
 return out;
}
struct Exact{
 unsigned width=0;vector<U64> v64;vector<U128> v128;vector<U256> v256;
 void clear(){width=0;vector<U64>().swap(v64);vector<U128>().swap(v128);vector<U256>().swap(v256);}
 U64 size()const{return width==64?v64.size():width==128?v128.size():v256.size();}
};
template<class T>static void cumulate(vector<T>& a){T s=0;for(auto& x:a){s+=x;x=s;}}
// Dispatch at array granularity, not on every lookup.
template<class Cur,class AA,class BB>static void exactFill(unsigned m,unsigned t,unsigned b,const Ranker& rank,const vector<Job>& jobs,vector<Cur>& cur,const vector<AA>& av,const vector<BB>& bv){
 unsigned r=pref(m,t,b);
 #pragma omp parallel for schedule(dynamic,1)
 for(U64 j=0;j<jobs.size();++j){auto z=jobs[j];U64 i=z.at;
  auto f=[&](Mask x,U64 at){assert(rank(x)==at);auto a=[&](U64 k,U64 len)->Cur{if constexpr(sizeof(Cur)>sizeof(AA)){Cur z=0;for(U64 i=0;i<len;++i)z+=Cur(interval(av,k+i,1));return z;}else return Cur(interval(av,k,len));};auto bb=[&](U64 k)->Cur{return Cur(interval(bv,k,1));};cur[at]=state<Cur>(m,t,b,r,rank,x,a,bb);};
  leaves(z.L,z.r,z.top,i,f);assert(i==z.at+ballot(z.L,z.r));
 }
 cumulate(cur);
}
template<class Cur,class AA>static void dispatchB(unsigned m,unsigned t,unsigned b,const Ranker& rank,const vector<Job>& jobs,vector<Cur>& cur,const vector<AA>& av,const Exact& bv){
 if(bv.width==128)exactFill(m,t,b,rank,jobs,cur,av,bv.v128);
 else if(bv.width==256)exactFill(m,t,b,rank,jobs,cur,av,bv.v256);
 else exactFill(m,t,b,rank,jobs,cur,av,bv.v64);
}
template<class Cur>static void dispatchA(unsigned m,unsigned t,unsigned b,const Ranker& rank,const vector<Job>& jobs,vector<Cur>& cur,const Exact& av,const Exact& bv){
 if(av.width==128)dispatchB(m,t,b,rank,jobs,cur,av.v128,bv);
 else if(av.width==256)dispatchB(m,t,b,rank,jobs,cur,av.v256,bv);
 else dispatchB(m,t,b,rank,jobs,cur,av.v64,bv);
}
static vector<U256> solveExact(unsigned N){
 Ranker rank(N);vector<U256> upper(N+1,1);for(unsigned m=N;m-->0;)upper[m]=upper[m+1]*(2*m+1);
 vector<Exact> next(1);next[0].width=64;next[0].v64={1};const Exact empty;
 U64 total=1;auto begin=std::chrono::steady_clock::now();
 for(unsigned t=1;t<=N;++t){unsigned m=N-t;vector<Exact> cur(t+1);U64 layer=0;
  for(unsigned b=0;b<=t;++b){unsigned r=pref(m,t,b),L=m+r;U64 count=ballot(L,r);layer+=count;vector<Job> jobs;splitJobs(L,r,0,0,jobs);
   auto& a=b<t?next[b]:empty;auto& bb=b?next[b-1]:empty;auto& c=cur[b];
   if(upper[m]<=std::numeric_limits<U64>::max()){c.width=64;c.v64.resize(count);dispatchA(m,t,b,rank,jobs,c.v64,a,bb);}
   else if(upper[m]<(U256(1)<<128)){c.width=128;c.v128.resize(count);dispatchA(m,t,b,rank,jobs,c.v128,a,bb);}
   else{c.width=256;c.v256.resize(count);dispatchA(m,t,b,rank,jobs,c.v256,a,bb);}
   if(b)next[b-1].clear();
  }
  total+=layer;next=std::move(cur);if(N>=25)std::cerr<<"n="<<N<<" m="<<m<<" states="<<layer<<" elapsed="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
 }
 vector<U256> result(N+1);for(unsigned b=0;b<=N;++b){const auto& a=next[b];assert(a.size()==1);result[N-b]=a.width==64?U256(a.v64[0]):a.width==128?U256(a.v128[0]):a.v256[0];}
 U256 s=0;for(auto a:result)s+=a;assert(s==upper[0]);std::cerr<<"n="<<N<<" coefficient states="<<total<<"\n";return result;
}
static vector<uint32_t> solveMod(unsigned N,uint32_t p){
 Ranker rank(N);Mod mod(p);vector<vector<uint32_t>> next(1,vector<uint32_t>{1});const vector<uint32_t> empty;
 U64 total=1;auto begin=std::chrono::steady_clock::now();
 for(unsigned t=1;t<=N;++t){unsigned m=N-t;vector<vector<uint32_t>> cur(t+1);U64 layer=0;
  for(unsigned b=0;b<=t;++b){unsigned r=pref(m,t,b),L=m+r;U64 count=ballot(L,r);layer+=count;vector<Job> jobs;splitJobs(L,r,0,0,jobs);
   const auto& a=b<t?next[b]:empty;const auto& bb=b?next[b-1]:empty;auto& c=cur[b];c.resize(count);
   #pragma omp parallel for schedule(dynamic,1)
   for(U64 j=0;j<jobs.size();++j){auto z=jobs[j];U64 i=z.at;auto f=[&](Mask x,U64 at){assert(rank(x)==at);auto aa=[&](U64 k,U64 len)->U64{return mod.interval(a,k,len);};auto bs=[&](U64 k)->U64{return mod.interval(bb,k,1);};c[at]=mod.reduce(state<U64>(m,t,b,r,rank,x,aa,bs));};leaves(z.L,z.r,z.top,i,f);assert(i==z.at+ballot(z.L,z.r));}
   uint32_t s=0;for(auto& v:c){s=mod.reduce(U64(s)+v);v=s;}if(b)vector<uint32_t>().swap(next[b-1]);
  }
  total+=layer;next=std::move(cur);if(N>=25)std::cerr<<"n="<<N<<" p="<<p<<" m="<<m<<" states="<<layer<<" elapsed="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
 }
 vector<uint32_t> result(N+1);U64 s=0;for(unsigned b=0;b<=N;++b){assert(next[b].size()==1);result[N-b]=next[b][0];s+=next[b][0];}uint32_t u=1;for(unsigned m=0;m<N;++m)u=mod.reduce(U64(u)*(2*m+1));assert(mod.reduce(s)==u);std::cerr<<"n="<<N<<" p="<<p<<" coefficient states="<<total<<"\n";return result;
}
int main(int argc,char** argv){
 for(unsigned i=0;i<64;++i){choose[i][0]=choose[i][i]=1;for(unsigned j=1;j<i;++j)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];}
 if(argc<2)throw std::runtime_error("usage: defect7 N [prime ...]");unsigned N=std::stoul(argv[1]);if(N>36)throw std::runtime_error("N<=36");
 if(argc==2){auto a=solveExact(N);std::cout<<N<<":";for(auto x:a)std::cout<<" "<<x;std::cout<<"\n";}
 else for(int i=2;i<argc;++i){uint32_t p=std::stoul(argv[i]);auto a=solveMod(N,p);std::cout<<N<<" "<<p<<":";for(auto x:a)std::cout<<" "<<x;std::cout<<"\n"<<std::flush;}
}
