// Agent 24: deterministic partial-factor census for the normalized t=13 equation.
// C++17 + GMP + OpenMP. All exclusions use exact integer arithmetic.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <utility>
#include <vector>
#include <gmpxx.h>
#include <omp.h>
using u64=uint64_t; using i64=int64_t; using u128=__uint128_t; using i128=__int128_t;
using P=std::pair<u64,unsigned>;
static constexpr uint32_t NIL=UINT32_MAX;
static std::string str(u128 v){if(!v)return "0";std::string s;while(v){s.push_back('0'+unsigned(v%10));v/=10;}std::reverse(s.begin(),s.end());return s;}
static mpz_class z128(u128 v){mpz_class z;u64 limbs[2]={u64(v),u64(v>>64)};mpz_import(z.get_mpz_t(),2,-1,sizeof(u64),0,0,limbs);return z;}
static mpz_class zs(i128 v){if(v<0)return -z128(u128(-v));return z128(u128(v));}
static u128 ufrom(const mpz_class& z){assert(z>=0&&mpz_sizeinbase(z.get_mpz_t(),2)<=128);u64 v[2]={0,0};size_t n=0;mpz_export(v,&n,-1,sizeof(u64),0,0,z.get_mpz_t());assert(n<=2);return u128(v[0])+(u128(v[1])<<64);}
static u64 modpow(u64 a,u64 n,u64 p){u64 r=1;for(;n;n>>=1,a=a*a%p)if(n&1)r=r*a%p;return r;}
static u64 rootof(u64 p,unsigned d){assert((p-1)%d==0);for(u64 a=2;a<p;++a){u64 r=modpow(a,(p-1)/d,p);if(d==12){if(modpow(r,6,p)==p-1 && modpow(r,4,p)!=1)return r;}else if(d==4){if(r*r%p==p-1)return r;}else if(d==3){if(r!=1 && modpow(r,3,p)==1)return r;}}std::abort();}
static u64 icbrt(u128 n){u64 lo=0,hi=1ULL<<43;while(hi-lo>1){u64 m=(lo+hi)/2;if(u128(m)*m<=n/m)lo=m;else hi=m;}assert(u128(lo)*lo*lo<=n);assert(u128(lo+1)*(lo+1)>n/(lo+1));return lo;}
static unsigned ceil_cbrt_small(u64 x){unsigned r=1;while(u64(r)*r*r<x)++r;return r;}
struct Node{uint32_t p,next;uint16_t e;};
struct Stats{
 u64 bases=0,opaque=0,full=0,splitEligible=0,divisors=0,kCandidates=0,cCandidates=0,jCandidates=0,squares=0,exactTests=0,dPass=0,bPass=0,hits=0;
 Stats& operator+=(const Stats& t){bases+=t.bases;opaque+=t.opaque;full+=t.full;splitEligible+=t.splitEligible;divisors+=t.divisors;kCandidates+=t.kCandidates;cCandidates+=t.cCandidates;jCandidates+=t.jCandidates;squares+=t.squares;exactTests+=t.exactTests;dPass+=t.dPass;bPass+=t.bPass;hits+=t.hits;return *this;}
};
static void dump(const Stats&s){std::cout<<"bases="<<s.bases<<" full="<<s.full<<" opaque="<<s.opaque<<" splitEligible="<<s.splitEligible<<" divisors="<<s.divisors<<" kCandidates="<<s.kCandidates<<" cCandidates="<<s.cCandidates<<" jCandidates="<<s.jCandidates<<" squares="<<s.squares<<" exactTests="<<s.exactTests<<" dPass="<<s.dPass<<" bPass="<<s.bPass<<" hits="<<s.hits<<"\n";}
struct Census {
 u64 lo,hi,L,sz;std::vector<uint8_t> active;std::vector<uint32_t> head,spf;std::vector<Node> nodes;
 std::vector<u64> q3,q4,q6;std::vector<u128> quart;
 u64 activeCount=0;
 Census(u64 l,u64 h):lo(l),hi(h),sz(h-l),active(sz),head(sz,NIL),spf(h+1),q3(sz),q4(sz),q6(sz),quart(sz){
  assert(2<=lo&&lo<hi&&hi<=(1ULL<<22));
  for(u64 i=2;i<=hi;i++)if(!spf[i]){spf[i]=i;if(i<=hi/i)for(u64 j=i*i;j<=hi;j+=i)if(!spf[j])spf[j]=i;}
  for(u64 x=lo;x<hi;++x){u64 r=x,p=spf[x];while(r%p==0)r/=p;if(r==1)continue;u64 i=x-lo;active[i]=1;activeCount++;u64 xx=x*x;q3[i]=xx+x+1;q4[i]=xx+1;q6[i]=xx-x+1;quart[i]=u128(xx)*xx-xx+1;}
  u128 xx=u128(hi-1)*(hi-1);L=icbrt(xx*xx-xx+1);assert(L>=hi);
  nodes.reserve(sz*12);
 }
 void put(u64 i,uint32_t p,unsigned e){assert(e>0&&e<256&&nodes.size()<NIL);uint32_t j=nodes.size();nodes.push_back({p,head[i],uint16_t(e)});head[i]=j;}
 template<class T> void apply(std::vector<T>& rem,uint32_t p,u64 r){
  assert(r<p);u64 x=lo+(r+p-lo%p)%p;
  for(;x<hi;x+=p){u64 i=x-lo;if(!active[i])continue;T& v=rem[i];unsigned e=0;while(v%p==0){v/=p;++e;}assert(e>0);put(i,p,e);}
 }
 void sieve(){
  // Complete Eratosthenes on odd integers, inclusive through L.
  std::vector<bool> composite(L/2+1,false);composite[0]=true;
  for(u64 p=3;p<=L/p;p+=2)if(!composite[p/2])for(u64 j=p*p;j<=L;j+=2*p)composite[j/2]=true;
  std::vector<uint32_t> p12,other;for(u64 p=3;p<=L;p+=2)if(!composite[p/2]){if(p%12==1)p12.push_back(p);else if(p<=hi)other.push_back(p);}
  std::cout<<"sieve bound="<<L<<" order12-primes="<<p12.size()<<" other-small="<<other.size()<<" active="<<activeCount<<std::endl;
  std::vector<uint32_t> roots(p12.size());
  #pragma omp parallel for schedule(dynamic,4096)
  for(i64 j=0;j<(i64)p12.size();++j)roots[j]=rootof(p12[j],12);
  std::cout<<"roots computed"<<std::endl;
  apply(q4,2,1);apply(q3,3,1);apply(q6,3,2);
  for(uint32_t p:other){if(p==3)continue;if(p%3==1){u64 r=rootof(p,3),s=r*r%p;apply(q3,p,r);apply(q3,p,s);apply(q6,p,p-r);apply(q6,p,p-s);}if(p%4==1){u64 r=rootof(p,4);apply(q4,p,r);apply(q4,p,p-r);}}
  for(size_t j=0;j<p12.size();++j){u64 p=p12[j],r=roots[j],r2=r*r%p,r3=r2*r%p,r4=r2*r2%p,r5=r4*r%p;
   assert(r!=r5&&r!=p-r5&&r!=p-r);apply(quart,p,r);apply(quart,p,r5);apply(quart,p,p-r);apply(quart,p,p-r5);
   if(p<=hi){u64 s=r4*r4%p;apply(q3,p,r4);apply(q3,p,s);apply(q6,p,p-r4);apply(q6,p,p-s);apply(q4,p,r3);apply(q4,p,p-r3);}
  }
  std::cout<<"factor extraction complete nodes="<<nodes.size()<<std::endl;
 }
 std::vector<P> common(u64 i,u128& U)const{
  std::vector<P> f;f.reserve(24);for(uint32_t j=head[i];j!=NIL;j=nodes[j].next)f.emplace_back(nodes[j].p,nodes[j].e);
  for(u64 v:{q3[i],q4[i],q6[i]})if(v>1){assert(v>hi);f.emplace_back(v,1);} // prime: no prime <=hi remains, each component <hi^2
  U=quart[i];if(U>1&&U<=u128(L)*L){assert(U>L);f.emplace_back(u64(U),1);U=1;} // at most one remaining prime
  return f;
 }
 std::vector<P> factors(std::vector<P> f,u64 linear)const{
  while(linear>1){u64 p=spf[linear];unsigned e=0;do{linear/=p;++e;}while(linear%p==0);f.emplace_back(p,e);}
  std::sort(f.begin(),f.end());size_t out=0;for(auto t:f){if(out&&f[out-1].first==t.first)f[out-1].second+=t.second;else f[out++]=t;}f.resize(out);return f;
 }
};
struct Branch {
 i64 a;u64 x,Q,H;u128 U,Cmax,Dmax,Jmax,lim;mpz_class N,R13;std::vector<P> f;Stats st;
 std::vector<std::vector<std::pair<u128,u128>>> powers; // (power, maximum prefix multiplier)
 Branch(i64 aa,u128 opaque,std::vector<P> fac):a(aa),x(aa>0?aa:-aa),Q(aa>0?x-1:x+1),U(opaque),f(std::move(fac)){
  H=(11*x*x*ceil_cbrt_small(x)+9)/10;Cmax=u128(x)*H+1;Dmax=u128(H)*Cmax;assert(Dmax<(u128(1)<<127));
  Jmax=U>1?Dmax/U:0;lim=U>1?std::max(Cmax,Jmax):u128(H);st.bases=1;if(U>1)st.opaque=1;else st.full=1;if(Jmax)st.splitEligible=1;
  u64 xx=x*x;N=z128(u128(xx)*xx-xx+1);N*=xx+x+1;N*=xx+1;N*=xx-x+1;N*=u64(a>0?x+1:x-1);R13=N*x+1;
  // Check exact reconstruction, including every opaque cofactor and repeated prime.
  mpz_class reconstructed=z128(U);for(auto [p,e]:f)for(unsigned j=0;j<e;j++)reconstructed*=p;assert(reconstructed==N);
  // Larger primes first for early pruning; every positive divisor <=lim is generated once.
  std::reverse(f.begin(),f.end());for(auto [p,e]:f){std::vector<std::pair<u128,u128>> v{{1,lim}};u128 t=1;for(unsigned j=0;j<e;j++){if(t>lim/p)break;t*=p;v.emplace_back(t,lim/t);}powers.push_back(std::move(v));}
 }
 bool qok(i128 k)const{i128 r=k%i128(Q);if(r<0)r+=Q;return ((r-4)*(r+3))%Q==0;}
 void test(i128 k){if(!k||k>i128(H)||k<-i128(H)||!qok(k))return;i128 B=1+i128(a)*(a-1)*k,C=i128(a)*k-1,d=k*C;assert(B&&C&&d);u128 ab=B<0?u128(-B):u128(B);if(ab%13!=1)return;
  st.exactTests++;u128 D=d<0?u128(-d):u128(d);mpz_class Dv=z128(D);if(!mpz_divisible_p(N.get_mpz_t(),Dv.get_mpz_t()))return;st.dPass++;
  mpz_class Bv=z128(ab);if(!mpz_divisible_p(R13.get_mpz_t(),Bv.get_mpz_t()))return;st.bPass++;
  mpz_class num=N/Dv-1-zs(i128(a-1)*(k-1)),den=zs(i128(a-1)*B);if(!mpz_divisible_p(num.get_mpz_t(),den.get_mpz_t()))return;
  mpz_class c=num/den,az=a,kz=zs(k),bz=zs(B);mpz_class lhs;mpz_pow_ui(lhs.get_mpz_t(),az.get_mpz_t(),13);mpz_class rhs=1+(a-1)*bz+(kz-1)*bz*(bz-1)+c*bz*(bz-1)*(bz-az);assert(lhs==rhs);
  #pragma omp critical
  {std::cout<<"HIT a="<<a<<" k="<<kz<<" c="<<c<<std::endl;}st.hits++;
 }
 void leaf(u128 v){st.divisors++;u64 r=u64(v%Q);
  if(v<=H){i128 t=i128(r);if((t-4)*(t+3)%Q==0){st.kCandidates++;test(i128(v));}if((t+4)*(t-3)%Q==0){st.kCandidates++;test(-i128(v));}}
  if(U==1)return;
  if(v<=Cmax){u64 s=u64(v%x);if(s==x-1){st.cCandidates++;test((i128(v)+1)/a);}if(s==1){st.cCandidates++;test((1-i128(v))/a);}}
  if(v<=Jmax){u64 rd=u64((U%Q)*r%Q);u64 target=a>0?12%Q:(Q-12%Q)%Q;if(rd==target){st.jCandidates++;u128 D=v*U;mpz_class disc=4*z128(D)*x+1;if(!mpz_perfect_square_p(disc.get_mpz_t()))return;st.squares++;mpz_class root;mpz_sqrt(root.get_mpz_t(),disc.get_mpz_t());i128 R=i128(ufrom(root));for(i128 n:{1+R,1-R})if(n%(2*a)==0)test(n/(2*a));}}
 }
 void dfs(size_t i,u128 v){if(i==powers.size()){leaf(v);return;}for(auto [p,b]:powers[i]){if(v>b)break;dfs(i+1,v*p);}}
 Stats run(){dfs(0,1);return st;}
};
int main(int argc,char**argv){if(argc<3||argc>4){std::cerr<<"usage: opaque13 LO HI [threads]\n";return 2;}u64 lo=std::stoull(argv[1]),hi=std::stoull(argv[2]);if(argc==4)omp_set_num_threads(std::stoi(argv[3]));Census c(lo,hi);c.sieve();
 Stats total;std::vector<Stats> per(omp_get_max_threads());std::vector<u64> done(omp_get_max_threads());
 #pragma omp parallel for schedule(dynamic,256)
 for(i64 i=0;i<(i64)c.sz;i++){if(!c.active[i])continue;u64 x=c.lo+i;u128 U;auto f=c.common(i,U);for(i64 a:{i64(x),-i64(x)}){auto fac=c.factors(f,a>0?x+1:x-1);Branch b(a,U,std::move(fac));per[omp_get_thread_num()]+=b.run();}done[omp_get_thread_num()]++;}
 for(auto&s:per)total+=s;assert(total.bases==2*c.activeCount);assert(std::accumulate(done.begin(),done.end(),u64(0))==c.activeCount);dump(total);std::cout<<"COMPLETE ["<<lo<<","<<hi<<")"<<std::endl;return total.hits?1:0;}
