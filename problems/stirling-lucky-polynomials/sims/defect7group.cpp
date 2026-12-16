// Grouped modular coefficient-specific horizon transfer, C++17 + OpenMP.
// N <= 36; moduli within 65536 below 2^32. No arbitrary-precision dependency.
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
using U64=uint64_t;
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
struct Job{unsigned L,r;Mask top;U64 at;};
static void splitJobs(unsigned L,unsigned r,Mask top,U64 at,vector<Job>& jobs){
 if(ballot(L,r)<=8192){jobs.push_back({L,r,top,at});return;}
 for(unsigned p=2*r;p<=L;++p){splitJobs(p-1,r-1,top|(Mask(1)<<(p-1)),at,jobs);at+=ballot(p-1,r-1);}
}
static unsigned pref(unsigned m,unsigned t,unsigned b){return std::min(m,std::min(t,b+1));}
struct Mod{
 uint32_t p;U64 c;
 explicit Mod(uint32_t p):p(p),c((U64(1)<<32)-p){if(c>65536)throw std::runtime_error("modulus must be near 2^32");}
 uint32_t reduce(U64 x)const{U64 y=uint32_t(x)+c*(x>>32);assert(y<U64(p)*2);return y>=p?y-p:y;}
 uint32_t interval(const vector<uint32_t>& v,U64 a,U64 len)const{
  assert(len&&a+len<=v.size());U64 x=v[a+len-1],y=a?v[a-1]:0;return x>=y?x-y:x+p-y;
 }
};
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
template<class F>static void firstBlocks(unsigned L,unsigned r,Mask top,U64& at,F& f){
 if(r<=1){unsigned len=r?L-1:1;f(top,L,r,at);at+=len;return;}
 for(unsigned p=2*r;p<=L;++p)firstBlocks(p-1,r-1,top|(Mask(1)<<(p-1)),at,f);
}
static void blockMod(unsigned m,unsigned t,unsigned b,unsigned r,const Ranker& rank,const Mod& mod,const vector<uint32_t>& av,const vector<uint32_t>& bv,vector<uint32_t>& cur,Mask rem,unsigned L,unsigned free,U64 at){
 // A job with no free positions is a singleton, otherwise all first highs
 // h=2..L share the same fixed rem and appear in ascending colex order.
 if(!free){assert(rank(rem)==at);auto aa=[&](U64 k,U64 len)->U64{return mod.interval(av,k,len);};auto bs=[&](U64 k)->U64{return mod.interval(bv,k,1);};cur[at]=mod.reduce(state<U64>(m,t,b,r,rank,rem,aa,bs));return;}
 assert(free==1&&L>=2);
 const unsigned sa=pref(m+1,t-1,b),sb=b?pref(m+1,t-1,b-1):0;
 U64 suffix=0;
 auto point=[&](Mask y)->U64{return mod.interval(bv,rank(y),1);};
 auto gap=[&](unsigned g)->U64{if(!sb)return bv[0];Mask z=(Mask(1)<<g)-1;return point(trim((rem&z)|((rem&~z)<<2)|(Mask(3)<<g),sb));};
 // Prefix above L is identical for every possible h.  For r=1, the
 // retained first position is the last; if truncated, sb=0.  Full-word
 // r=1 is only m=1, where the end gap is literal.
 if(b){
  if(!sb)suffix=U64(bv[0])*(2*m-L+1);
  else if(rem){
   unsigned last=high(rem);Mask prev=~Mask(0);unsigned mult=0;
   auto emit=[&](Mask y,unsigned w){if(y==prev){mult+=w;return;}if(mult)suffix+=point(prev)*mult;prev=y;mult=w;};
   for(unsigned g=L;g<last;++g){Mask z=(Mask(1)<<g)-1;emit(trim((rem&z)|((rem&~z)<<2)|(Mask(3)<<g),sb),1);}
   if(sb<=r-1)emit(trim(rem,sb),2*m-last+1);else{assert(last==2*m);emit(trim(rem|(Mask(3)<<last),sb),1);}
   if(mult)suffix+=point(prev)*mult;
  }else{assert(m==1&&L==2);suffix=gap(2);}
 }
 for(unsigned h=L;;--h){
  Mask x=rem|(Mask(1)<<(h-1));U64 pos=at+h-2;
  assert(rank(x)==pos);
  U64 out=suffix;
  if(b<t){if(!sa)out+=U64(av[0])*h;else{Mask z=trim(x<<2,sa-1)|(Mask(1)<<1);out+=U64(mod.interval(av,rank(z),h));}}
  cur[pos]=mod.reduce(out);
  if(h==2)break;
  if(b)suffix+=gap(h-1);
 }
}
static vector<uint32_t> solveMod(unsigned N,uint32_t p){
 Ranker rank(N);Mod mod(p);vector<vector<uint32_t>> next(1,vector<uint32_t>{1});const vector<uint32_t> empty;
 U64 total=1;auto begin=std::chrono::steady_clock::now();
 for(unsigned t=1;t<=N;++t){unsigned m=N-t;vector<vector<uint32_t>> cur(t+1);U64 layer=0;
  for(unsigned b=0;b<=t;++b){unsigned r=pref(m,t,b),L=m+r;U64 count=ballot(L,r);layer+=count;vector<Job> jobs;splitJobs(L,r,0,0,jobs);
   const auto& a=b<t?next[b]:empty;const auto& bb=b?next[b-1]:empty;auto& c=cur[b];c.resize(count);
   #pragma omp parallel for schedule(dynamic,1)
   for(U64 j=0;j<jobs.size();++j){auto z=jobs[j];U64 i=z.at;auto f=[&](Mask rem,unsigned L,unsigned free,U64 at){blockMod(m,t,b,r,rank,mod,a,bb,c,rem,L,free,at);};firstBlocks(z.L,z.r,z.top,i,f);assert(i==z.at+ballot(z.L,z.r));}
   uint32_t s=0;for(auto& v:c){s=mod.reduce(U64(s)+v);v=s;}if(b)vector<uint32_t>().swap(next[b-1]);
  }
  total+=layer;next=std::move(cur);if(N>=25)std::cerr<<"n="<<N<<" p="<<p<<" m="<<m<<" states="<<layer<<" elapsed="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
 }
 vector<uint32_t> result(N+1);U64 s=0;for(unsigned b=0;b<=N;++b){assert(next[b].size()==1);result[N-b]=next[b][0];s+=next[b][0];}uint32_t u=1;for(unsigned m=0;m<N;++m)u=mod.reduce(U64(u)*(2*m+1));assert(mod.reduce(s)==u);std::cerr<<"n="<<N<<" p="<<p<<" coefficient states="<<total<<"\n";return result;
}
int main(int argc,char** argv){
 for(unsigned i=0;i<64;++i){choose[i][0]=choose[i][i]=1;for(unsigned j=1;j<i;++j)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];}
 if(argc<3)throw std::runtime_error("usage: defect7group N modulus [modulus ...]");unsigned N=std::stoul(argv[1]);if(N>36)throw std::runtime_error("N<=36");
 for(int i=2;i<argc;++i){uint32_t p=std::stoul(argv[i]);auto a=solveMod(N,p);std::cout<<N<<" "<<p<<":";for(auto x:a)std::cout<<" "<<x;std::cout<<"\n"<<std::flush;}
}
