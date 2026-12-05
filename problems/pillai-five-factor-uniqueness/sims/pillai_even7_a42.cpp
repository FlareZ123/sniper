// Exact fixed quotient search for seven distinct prime factors, n even.
// GMP 6.x, C++17, OpenMP optional. See accompanying mathematical proof.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <stdexcept>
#include <string>
#include <unordered_set>
#include <vector>
#ifdef _OPENMP
#include <omp.h>
#endif
using Z=mpz_class;
using U=unsigned long;
using V=unsigned __int128;
static_assert(sizeof(U)==8,"requires 64-bit unsigned long");
void require(bool b,const char* s){if(!b)throw std::runtime_error(s);}
Z gcd(const Z&a,const Z&b){Z g;mpz_gcd(g.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return g;}
Z pw(const Z&a,U e){Z z;mpz_pow_ui(z.get_mpz_t(),a.get_mpz_t(),e);return z;}
Z root(const Z&a){Z z;mpz_sqrt(z.get_mpz_t(),a.get_mpz_t());return z;}
Z mulmod(const Z&a,const Z&b,const Z&m){return (a*b)%m;}
Z powmod(const Z&a,const Z&b,const Z&m){Z z;mpz_powm(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t(),m.get_mpz_t());return z;}
U asU(const Z&z){require(z>=0&&mpz_fits_ulong_p(z.get_mpz_t()),"integer exceeds configured 64-bit range");return z.get_ui();}
std::vector<U> primes;
std::vector<bool> isp;
void sieve(U cap){require(cap>=1000&&cap<=1000000000,"sieve limit unsupported");isp.assign(cap+1,true);isp[0]=isp[1]=false;for(U i=2;i<=cap/i;i++)if(isp[i])for(U j=i*i;j<=cap;j+=i)isp[j]=false;for(U i=2;i<=cap;i++)if(isp[i])primes.push_back(i);}
U modmul(U a,U b,U n){return (V(a)*b)%n;}
U addmod(U a,U b,U n){return (V(a)+b)%n;}
U modpow(U a,U b,U n){U z=1%n;for(;b;b>>=1,a=modmul(a,a,n))if(b&1)z=modmul(z,a,n);return z;}
// All factor proposals are independently certified by Lucas below. The fast
// probable-prime routine is ONLY a proposal generator, not a proof.
thread_local std::mt19937_64 rng(0x4297c28c42ULL);
U brent64(U n){if(n%2==0)return 2;for(unsigned attempt=0;attempt<64;attempt++){
 U y=1+rng()%(n-1),c=1+rng()%(n-1),g=1,r=1,x=0,ys=0;
 auto f=[&](U a){return addmod(modmul(a,a,n),c,n);};
 while(g==1&&r<=(1UL<<25)){
  x=y;for(U i=0;i<r;i++)y=f(y);
  for(U k=0;k<r&&g==1;k+=128){ys=y;U q=1;for(U i=0;i<std::min<U>(128,r-k);i++){y=f(y);q=modmul(q,x>y?x-y:y-x,n);}g=std::gcd(q,n);}r*=2;
 }
 if(g==n){for(U i=0;i<128;i++){ys=f(ys);g=std::gcd(x>ys?x-ys:ys-x,n);if(g>1)break;}}
 if(g>1&&g<n)return g;
 }throw std::runtime_error("Brent64 failed: no completeness claim");}
Z brent(const Z&n){if(mpz_even_p(n.get_mpz_t()))return Z(2);if(mpz_fits_ulong_p(n.get_mpz_t()))return Z(brent64(n.get_ui()));
 for(unsigned attempt=0;attempt<64;attempt++){
  Z y=Z(rng())%(n-1)+1,c=Z(rng())%(n-1)+1,g=1,x=0,ys=0;
  U r=1;auto f=[&](const Z&a)->Z{return (a*a+c)%n;};
  while(g==1&&r<=(1UL<<25)){
   x=y;for(U i=0;i<r;i++)y=f(y);
   for(U k=0;k<r&&g==1;k+=128){ys=y;Z q=1;for(U i=0;i<std::min<U>(128,r-k);i++){y=f(y);q=(q*(x-y))%n;}g=gcd(q,n);}r*=2;
  }
  if(g==n){for(U i=0;i<128;i++){ys=f(ys);g=gcd(x-ys,n);if(g>1)break;}}
  if(g>1&&g<n)return g;
 }throw std::runtime_error("Brent GMP failed: no completeness claim");}
thread_local std::unordered_set<U> proven;
thread_local std::map<Z,bool> provenBig;
thread_local U fact_calls=0, lucas_calls=0;
void propose(Z n,std::map<Z,unsigned>&fs){
 if(n==1)return;require(n>1,"factor nonpositive");
 if(n<=isp.size()-1&&isp[n.get_ui()]){fs[n]++;return;}
 if(mpz_probab_prime_p(n.get_mpz_t(),25)>0){fs[n]++;return;}
 Z d=brent(n);require(d>1&&d<n&&n%d==0,"bad factor proposal");propose(d,fs);propose(n/d,fs);
}
bool certify(const Z&n);
std::map<Z,unsigned> factor(Z n){
 fact_calls++;require(n>0,"factor nonpositive");Z orig=n;std::map<Z,unsigned> fs;
 for(U p:primes){if(p>1000)break;if(Z(p)*p>n)break;while(mpz_divisible_ui_p(n.get_mpz_t(),p)){fs[Z(p)]++;n/=p;}}
 propose(n,fs);Z prod=1;for(auto& [p,e]:fs){require(certify(p),"uncertified factor");prod*=pw(p,e);}require(prod==orig,"factor product mismatch");return fs;
}
bool certify(const Z&n){
 if(n<2)return false;if(n<=isp.size()-1)return isp[n.get_ui()];
 bool small=mpz_fits_ulong_p(n.get_mpz_t());if(small&&proven.count(n.get_ui()))return true;if(!small&&provenBig.count(n))return true;
 if(mpz_probab_prime_p(n.get_mpz_t(),25)==0)return false;
 auto fs=factor(n-1);lucas_calls++;
 // Separate order witnesses for EACH distinct prime divisor of n-1.
 // Fermat and gcd conditions imply multiplicative group order >= n-1.
 for(auto& [p,e]:fs){bool ok=false;for(U a=2;a<=10000&&Z(a)<n;a++){
  Z b(a);if(powmod(b,n-1,n)!=1)return false;
  if(gcd(powmod(b,(n-1)/p,n)-1,n)==1){ok=true;break;}}
  require(ok,"Lucas witness search exhausted");
 }
 if(small)proven.insert(n.get_ui());else provenBig[n]=true;return true;
}
struct Task{Z A,B,d,K;std::array<U,5> ps;};
struct Search{
 U c,cap;std::vector<Task> tasks;std::array<U,7> ps{};std::array<U,7> nodes{};U maxq=0;Z width=0,maxwidth=0,maxB=0;
 void dfs(const Z&A,const Z&B,unsigned r){
  nodes[r]++;unsigned k=7-r;U prev=ps[k-1];Z D=(B<<r)-c*A;
  if(D<=0)return;Z m=Z(prev)+1;
  // Necessary because each remaining prime >= m and the function (2-1/q) increases.
  if(B*pw(2*m-1,r)>=c*A*pw(m,r))return;
  // Test the first r individually admissible primes. They lower bound any completion.
  Z Q=1,R=1;unsigned found=0;auto it=std::upper_bound(primes.begin(),primes.end(),prev);
  for(;it!=primes.end()&&found<r;++it){U q=*it;if(mpz_divisible_ui_p(B.get_mpz_t(),q)||gcd(c*A,2*Z(q)-1)!=1)continue;Q*=q;R*=2*Z(q)-1;found++;}
  // If the finite sieve cannot supply a full list, the bound is merely skipped.
  if(found==r&&B*R>=c*A*Q)return;
  if(r==2){
   require(D%2==0,"D not even");Z d=D/2;require(gcd(B,d)==1,"prefix gcd failed");require((B+1)%4==0,"even-n prefix parity failed");
   Z K=B*B-d*((B+1)/2);if(K<=0)return;
   Z lo=B/d+1;if(lo<m)lo=m;Z hi=(B+root(K-1))/d;if(hi<lo)return;
   width+=hi-lo+1;Z w=hi-lo+1;if(w>maxwidth)maxwidth=w;if(B>maxB)maxB=B;
   Task t{A,B,d,K,{}};std::copy_n(ps.begin(),5,t.ps.begin());tasks.push_back(std::move(t));return;
  }
  Z low=(B<<(r-1))/D+1;if(low<m)low=m;Z high=(r*(B<<(r-1))-1)/D;if(low>high)return;
  auto ok=[&](const Z&q){return B*pw(2*q-1,r)<c*A*pw(q,r);};
  if(!ok(low))return;Z a=low,b=high+1;
  while(b-a>1){Z md=(a+b)/2;if(ok(md))a=md;else b=md;}high=a;
  require(high<=cap,"prefix cap exceeded; do not claim exhaustion");maxq=std::max(maxq,asU(high));
  auto start=std::lower_bound(primes.begin(),primes.end(),asU(low)),end=std::upper_bound(primes.begin(),primes.end(),asU(high));
  for(auto j=start;j!=end;++j){U q=*j;if(mpz_divisible_ui_p(B.get_mpz_t(),q)||gcd(c*A,2*Z(q)-1)!=1)continue;ps[k]=q;dfs(A*q,B*(2*Z(q)-1),r-1);}
 }
};
struct Tot{U tasks=0,pairs=0,residue=0,integers=0,hits=0,factors=0,lucas=0;};
void test(const Task&t,U c,Tot&st){
 st.tasks++;auto fs=factor(t.K);std::vector<Z> divs{Z(1)};Z limit=root(t.K-1);
 // Divisors > sqrt(K-1) cannot produce the strictly smaller of x,y.
 for(auto& [p,e]:fs){std::size_t n=divs.size();Z f=1;for(unsigned j=1;j<=e;j++){f*=p;if(f>limit)break;for(size_t i=0;i<n;i++){Z u=divs[i]*f;if(u<=limit)divs.push_back(std::move(u));}}}
 for(const Z&u:divs){st.pairs++;if((u+t.B)%t.d!=0)continue;st.residue++;Z x=(u+t.B)/t.d;if(x<=t.ps[4]||mpz_even_p(x.get_mpz_t()))continue;
  Z v=t.K/u;require(v*u==t.K,"bad divisor");require((v+t.B)%t.d==0,"residue automaticity failed");Z y=(v+t.B)/t.d;require(y>x,"strict order failed");if(mpz_even_p(y.get_mpz_t()))continue;st.integers++;
  if(!certify(x)||!certify(y))continue;
  Z n=t.A*x*y;require(t.B*(2*x-1)*(2*y-1)+1==c*n,"false hit");st.hits++;
  #pragma omp critical
  {std::cout<<"HIT "<<c<<" n="<<n<<" prefix=";for(U p:t.ps)std::cout<<p<<",";std::cout<<x<<","<<y<<std::endl;}
 }
}
int main(int argc,char**argv){try{
 require(argc==3||argc==4,"usage: pillai_even7_a42 c sieve_cap [first_odd_prime] ");U c=std::stoul(argv[1]),cap=std::stoul(argv[2]);require(c==86||c==88||c==92||c==94,"only residual even-n branches");sieve(cap);Search s{c,cap};s.ps[0]=2;
 if(argc==3)s.dfs(Z(2),Z(3),6);else{U p=std::stoul(argv[3]);require(p>3&&p<isp.size()&&isp[p],"bad fixed odd prime");require(gcd(Z(2*c),2*Z(p)-1)==1,"incompatible first odd prime");s.ps[1]=p;s.dfs(Z(2)*p,Z(3)*(2*Z(p)-1),5);}
 std::cout<<"READY c="<<c<<" tasks="<<s.tasks.size()<<" maxq="<<s.maxq<<" width="<<s.width<<" maxwidth="<<s.maxwidth<<" maxB="<<s.maxB<<" nodes=";for(auto n:s.nodes)std::cout<<n<<",";std::cout<<std::endl;
 Tot all;std::atomic<bool> failed(false);std::atomic<U> progress(0);
 #pragma omp parallel
 {Tot st;
 #pragma omp for schedule(dynamic,32)
 for(size_t i=0;i<s.tasks.size();i++){
  if(failed.load())continue;
  try{test(s.tasks[i],c,st);U done=++progress;if(done%10000==0){
    #pragma omp critical
    std::cout<<"progress "<<done<<"/"<<s.tasks.size()<<std::endl;
   }}catch(const std::exception&e){failed=true;
    #pragma omp critical
    std::cerr<<"ERROR task "<<i<<": "<<e.what()<<std::endl;
   }
 }
 st.factors=fact_calls;st.lucas=lucas_calls;
 #pragma omp critical
 {all.tasks+=st.tasks;all.pairs+=st.pairs;all.residue+=st.residue;all.integers+=st.integers;all.hits+=st.hits;all.factors+=st.factors;all.lucas+=st.lucas;}
 }
 require(!failed&&progress==s.tasks.size()&&all.tasks==s.tasks.size(),"incomplete run");
 std::cout<<"COMPLETE c="<<c<<" tasks="<<all.tasks<<" pairs="<<all.pairs<<" residues="<<all.residue<<" odd_integral="<<all.integers<<" hits="<<all.hits<<" fact_calls="<<all.factors<<" lucas="<<all.lucas<<std::endl;
 }catch(const std::exception&e){std::cerr<<"FAILED: "<<e.what()<<std::endl;return 1;}}
