// Log-free two-sided prime-power sieve with 2-adic lifting, Agent28, 2026-12-06.
// g++ -O3 -march=native -std=c++20 -fopenmp cyclic_lift28.cpp -o cyclic_lift28
// OMP_NUM_THREADS=4 ./cyclic_lift28 [BMAX]
#include <algorithm>
#include <cassert>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <omp.h>
using U=uint64_t; using W=__uint128_t;
U powmod(U a,U e,U m){U r=1%m; a%=m;while(e){if(e&1)r=W(r)*a%m; e>>=1; if(e)a=W(a)*a%m;}return r;}
U pow64(U a,U e){U r=1;while(e){if(e&1)r*=a;e>>=1;if(e)a*=a;}return r;}
struct Montgomery{
 U m,minusInv;
 explicit Montgomery(U mm):m(mm){assert(m%2 && m<(U(1)<<40));U inv=1;for(int i=0;i<6;i++)inv*=2-m*inv;minusInv=0-inv;assert(m*minusInv==U(0)-1);}
 U convert(U a)const{return (W(a)<<64)%m;}
 U mul(U a,U bMont)const{W T=W(a)*bMont;U u=U(T)*minusInv;U r=(T+W(u)*m)>>64;return r>=m?r-m:r;}
};
struct Rule{unsigned p,q;U m;std::vector<U> roots;};
std::vector<unsigned> spf;
std::vector<Rule> rules;
std::vector<unsigned> powers(unsigned x){std::vector<unsigned> f;while(x>1){unsigned p=spf[x],q=1;do{q*=p;x/=p;}while(x%p==0);f.push_back(q);}return f;}
unsigned primitiveRoot(unsigned p){auto fs=powers(p-1);for(unsigned g=2;g<p;g++){bool ok=true;for(auto q:fs)if(powmod(g,(p-1)/spf[q],p)==1){ok=false;break;}if(ok)return g;}std::abort();}
void prepare(unsigned B,unsigned A){
 spf.resize(B+1);rules.resize(B+1);std::vector<unsigned> primes;
 for(unsigned p=2;p<=B;p++)if(!spf[p]){primes.push_back(p);for(unsigned x=p;x<=B;x+=p)if(!spf[x])spf[x]=p;}
 #pragma omp parallel for schedule(dynamic,8)
 for(unsigned j=0;j<primes.size();j++){
  unsigned p=primes[j],g=p==2?1:primitiveRoot(p);
  for(U q=p;q<=B;q*=p){Rule &R=rules[q];R.p=p;R.q=q;R.m=(p==2?4*q:p*q);
   if(p==2){R.roots={1};continue;}
   U h=powmod(g,q,R.m);Montgomery M(R.m);U hm=M.convert(h),z=1;
   // h has exact order p-1, since h mod p is the primitive root g.
   assert(powmod(h,p-1,R.m)==1);
   for(unsigned i=0;i<p-1;i++){if(z<=A)R.roots.push_back(z);z=M.mul(z,hm);}
   assert(z==1);std::sort(R.roots.begin(),R.roots.end());assert(std::adjacent_find(R.roots.begin(),R.roots.end())==R.roots.end());
  }
 }
}
// Sign is negative only for the a-variable constrained by the even c base.
bool allowed(U x,const Rule&R,bool neg=false){if(R.p==2)return x%R.m==(neg?R.m-1:1);return powmod(x,R.p-1,R.m)==1;}
U firstAtLeast(U z,U m,U lo){if(z>=lo)return z;return z+((lo-z+m-1)/m)*m;}
U count(const Rule&R,U lo,U hi,bool neg){if(lo>hi)return 0;U ct=0;if(R.p==2 && neg){U z=firstAtLeast(R.m-1,R.m,lo);return z<=hi?1+(hi-z)/R.m:0;}
 for(U z:R.roots){if(z>hi)break;U x=firstAtLeast(z,R.m,lo);if(x<=hi)ct+=1+(hi-x)/R.m;}return ct;}
unsigned cheapest(const std::vector<unsigned>&fs,U lo,U hi,bool neg){assert(!fs.empty());return *std::min_element(fs.begin(),fs.end(),[&](unsigned q,unsigned r){return count(rules[q],lo,hi,neg)<count(rules[r],lo,hi,neg);});}
template<class F> void enumerate(const Rule&R,U lo,U hi,bool neg,F f){if(lo>hi)return;if(R.p==2 && neg){for(U x=firstAtLeast(R.m-1,R.m,lo);x<=hi;x+=R.m)f(x);return;}
 for(U z:R.roots){if(z>hi)break;for(U x=firstAtLeast(z,R.m,lo);x<=hi;x+=R.m)f(x);}}
// Lift a root of a unit power or mixed exponential equation one bit at a time.
// Arithmetic is always in the ring Z/(2^64); mask handles the full word.
U mask(unsigned n){assert(n<=64);return n==64?~U(0):(U(1)<<n)-1;}
U invodd(U b){assert(b&1);U x=1;for(int i=0;i<6;i++)x*=2-b*x;assert(x*b==1);return x;}
template<class F> void progression(U z,U m,U lo,U hi,F f){if(lo>hi)return;if(!m){if(z>=lo&&z<=hi)f(z);return;}U x=firstAtLeast(z,m,lo);for(;x<=hi;){f(x);if(m>hi-x)break;x+=m;}}
struct Counts{U braw=0,bc=0,par=0,a2=0,ac=0,modpass=0,nonprimitive=0;};
Counts work(unsigned b){Counts N;auto fb=powers(b);auto qb=cheapest(fb,2,b-1,false);enumerate(rules[qb],2,b-1,false,[&](U cc){unsigned c=cc;N.braw++;
 for(auto q:fb)if(q!=qb && !allowed(c,rules[q]))return;
 assert(std::gcd(b,c)==1);N.bc++;
 auto fc=powers(c);U lo=std::max<U>(b+1,c==2?2*b+1:0),hi=2*U(b)*(std::bit_width(b)+1);U Y=pow64(b,c);
 auto test=[&](U a){N.a2++;
  if(b%2==0){if(a%2==0 || c%8!=1)return;}
  else if(c%2==0){if(a%8!=7)return;}
  else {if(a%2!=0 || b%8!=1)return;}
  for(auto q:fc)if(!allowed(a,rules[q],true))return;
  N.ac++;
  #pragma omp critical
  std::cout<<"FINAL "<<a<<' '<<b<<' '<<c<<'\n';
  if(pow64(a,b)+Y!=pow64(c,a))return;
  if(std::gcd(a,U(b))!=1 || std::gcd(a,U(c))!=1){N.nonprimitive++;return;}
  N.modpass++;
  #pragma omp critical
  std::cout<<"SURVIVOR "<<a<<' '<<b<<' '<<c<<'\n';
 };
 if(b%2==0){ // a,c odd; solve a^b = c^a (mod 2^(t*c)).
  if(c%8!=1)return;
  N.par++;unsigned t=std::countr_zero(b),J=std::min<unsigned>({t*(c-1),64-t,unsigned(std::bit_width(hi))+1});assert(J>=2&&J<=63);
  for(U z:{U(1),U(3)}){if((pow64(z,b)-pow64(c,z))&mask(t+2))continue;
   for(unsigned j=2;j<J;j++){if((pow64(z,b)-pow64(c,z))&(U(1)<<(t+j)))z+=U(1)<<j;assert(((pow64(z,b)-pow64(c,z))&mask(t+j+1))==0);if(z>hi)break;}
   if(z<=hi)progression(z,U(1)<<J,lo,hi,test);
  }
 }else if(c%2==0){ // a,b odd, a^b = -b^c (mod 2^(t*a)).
  N.par++;unsigned t=std::countr_zero(c),J=std::min<unsigned>({t*(b+1),64,unsigned(std::bit_width(hi))+1});
  U z=pow64(U(0)-Y,invodd(b))&mask(J);progression(z,J==64?0:U(1)<<J,lo,hi,test);
 }else{ // a even: solve (c^2)^x=b^c (mod 2^b), x=a/2.
  if(b%8!=1)return;N.par++;unsigned J=std::min<unsigned>(b,64),w=std::countr_zero(U(c)*c-1);U g=U(c)*c;
  if((Y-1)&mask(std::min(w,J)))return;
  if(w>=J){progression(0,2,lo,hi,test);return;}
  U z=0;unsigned K=J-w; // w>=3, hence K<=61.
  for(unsigned j=0;j<K;j++){if((pow64(g,z)-Y)&(U(1)<<(w+j)))z+=U(1)<<j;assert(((pow64(g,z)-Y)&mask(w+j+1))==0);if(z>hi/2)break;}
  if(z<=hi/2)progression(2*z,U(1)<<(K+1),lo,hi,test);
 }
 });return N;}
int main(int argc,char**argv){unsigned B=argc==2?std::atoi(argv[1]):359999;assert(B>=3 && B<=359999);unsigned A=40*B;double start=omp_get_wtime();prepare(B,A);std::cerr<<"root tables prepared in "<<omp_get_wtime()-start<<"s\n";
 U braw=0,bc=0,par=0,a2=0,ac=0,modpass=0,nonprimitive=0;
 #pragma omp parallel for reduction(+:braw,bc,par,a2,ac,modpass,nonprimitive) schedule(dynamic,16)
 for(unsigned b=3;b<=B;b++){auto n=work(b);braw+=n.braw;bc+=n.bc;par+=n.par;a2+=n.a2;ac+=n.ac;modpass+=n.modpass;nonprimitive+=n.nonprimitive;}
 std::cout<<"bound="<<B<<" braw="<<braw<<" bc="<<bc<<" parity_pairs="<<par<<" a2="<<a2<<" ac="<<ac<<" modpass="<<modpass<<" nonprimitive="<<nonprimitive<<" seconds="<<omp_get_wtime()-start<<'\n';return modpass?1:0;}
