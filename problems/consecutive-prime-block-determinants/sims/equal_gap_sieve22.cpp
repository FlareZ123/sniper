// Exact primality-aware congruence sieve for ALL sign patterns of equal-effective-order gap 2e.
// g++ -O3 -std=c++17 equal_gap_sieve22.cpp -lgmpxx -lgmp -o gap22
// ./gap22 LO HI R [SHARDS SHARD]  (inclusive e bounds, odd r <= R)
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using U=uint64_t;
using I=int64_t;
static int mod(I x,int p){int y=x%p;return y<0?y+p:y;}
static int powmod(int x,int a,int p){int y=1;while(a){if(a&1)y=(I)y*x%p;x=(I)x*x%p;a>>=1;}return y;}
static int chi2(int a){a%=8;return (a==1||a==7)?1:-1;}
static const int PRIMES[]={5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229,233,239,241,251};
static constexpr unsigned NWORD=16;
// sign patterns (s,t) = (-,-),(-,+),(+,-),(+,+), delta=t-s
static int sg(int i){return (i&2)?1:-1;}
static int tg(int i){return (i&1)?1:-1;}
static int dg(int i){return tg(i)-sg(i);}
struct Filter {
 int p,period; bool word;
 std::vector<uint8_t> allow;
 std::vector<U> masks;
 std::array<std::vector<uint16_t>,24> phase;
 Filter(int p_,bool word_,U R):p(p_),period(p*(p-1)),word(word_) {
  allow.assign((size_t)4*period*p,0);
  if(word)masks.assign((size_t)4*period*p,0);
  std::vector<int> inv(p);for(int x=1;x<p;x++)inv[x]=powmod(x,p-2,p);
  for(int s=0;s<period;s++) {
   int E=s%p,A=powmod(2,s%(p-1),p),h=2*E%p;
   for(int ti=0;ti<4;ti++){
    int t=tg(ti),d=dg(ti);auto row=allow.data()+((size_t)ti*period+s)*p;
    for(int K=0;K<p;K++){
     int P=(1+h*K)%p,Q=(P+h)%p;
     if(!P||!Q)continue;
     int r=mod((I)mod(A-t-(I)d*K*Q,p)*inv[P]*inv[Q],p);
     row[r]=1;
    }
    if(word){auto mr=masks.data()+((size_t)ti*period+s)*p;
     for(int start=0;start<p;start++){
      U bits=0;int rr=start;
      for(unsigned b=0;b<64;b++){bits|=(U)row[rr]<<b;rr=(rr+24)%p;}
      mr[start]=bits;
     }
    }
   }
  }
  if(word)for(int r0=1;r0<24;r0+=2){
   U nw=R<(U)r0?0:((R-r0)/24+1+63)/64;phase[r0].resize(nw);
   for(U w=0;w<nw;w++)phase[r0][w]=(r0+24*64*w)%p;
  }
 }
 const U* maskrow(U e,int ti)const{return masks.data()+((size_t)ti*period+e%period)*p;}
 const uint8_t* row(U e,int ti)const{return allow.data()+((size_t)ti*period+e%period)*p;}
};
static std::array<std::array<std::vector<int>,4>,24> wheel(){
 std::array<std::array<std::vector<int>,4>,24> ret;
 for(int E=0;E<24;E++){
  for(int ti=0;ti<4;ti++){
   int t=tg(ti),s=sg(ti),d=dg(ti);
   if(!(E&1)&&ti!=0)continue;
   for(int r=1;r<24;r+=2)for(int K=0;K<24;K++){
    int P=(1+2*E*K)%24,Q=(P+2*E)%24;
    if(std::gcd(P,24)!=1||std::gcd(Q,24)!=1)continue;
    if(chi2(P)!=(K%2?s:1)||chi2(Q)!=((K+1)%2?t:1))continue;
    if(mod((I)(r*P+d*K)*Q+t-(E&1?8:16),24)!=0)continue;
    ret[E][ti].push_back(r);break;
   }
  }
 }
 return ret;
}
static void selftest(const std::vector<Filter>& fs){
 // Independent exact equation enumeration at all states for p<=19, and
 // deterministic samples of 23 other states for every larger modulus.
 U tests=0;
 for(const auto& f:fs){int p=f.p;
  for(int s=0;s<f.period;s+=(p<=19?1:std::max(1,f.period/23))){
   int A=powmod(2,s%(p-1),p),h=2*(s%p)%p;
   for(int ti=0;ti<4;ti++){
    int t=tg(ti),d=dg(ti);auto row=f.row(s,ti);
    for(int r=0;r<p;r++){
     bool ok=false;
     for(int K=0;K<p;K++){
      int P=(1+h*K)%p,Q=(P+h)%p;
      if(P&&Q&&mod((I)(r*P+d*K)*Q+t-A,p)==0){ok=true;break;}
     }
     if(ok!=bool(row[r]))throw std::runtime_error("modular precomputation mismatch");
     tests++;
    }
    if(f.word){auto mr=f.maskrow(s,ti);for(int start=0;start<p;start++)for(int b=0;b<64;b++)if(((mr[start]>>b)&1)!=row[(start+24*b)%p])throw std::runtime_error("word mask mismatch");}
   }
  }
 }
 // Genuine large-cofactor witnesses must survive all small-prime masks.
 for(auto [e,K,t]:{std::array<int,3>{155,36,1},std::array<int,3>{557,3,-1}}){
  mpz_class a=1;mpz_mul_2exp(a.get_mpz_t(),a.get_mpz_t(),e);
  int P=1+2*e*K,Q=P+2*e;mpz_class m=(a+t)/P,n=(a-t)/Q,r=(m-n-2*t)/(2*e);
  for(const auto& f:fs)if(!f.row(e,t==1?1:2)[mpz_fdiv_ui(r.get_mpz_t(),f.p)])throw std::runtime_error("genuine witness rejected");
  auto w=wheel();int rr=mpz_fdiv_ui(r.get_mpz_t(),24);
  if(std::find(w[e%24][t==1?1:2].begin(),w[e%24][t==1?1:2].end(),rr)==w[e%24][t==1?1:2].end())throw std::runtime_error("wheel witness rejected");
 }
 std::cout<<"selftest_modular_cases="<<tests<<" genuine_witnesses=2 PASS\n";
}
int main(int argc,char** argv){
 U lo=argc>1?std::strtoull(argv[1],nullptr,10):4097;
 U hi=argc>2?std::strtoull(argv[2],nullptr,10):100000;
 U R=argc>3?std::strtoull(argv[3],nullptr,10):65535;
 U shards=argc>4?std::strtoull(argv[4],nullptr,10):1;
 U shard=argc>5?std::strtoull(argv[5],nullptr,10):0;
 if(lo<3||hi<lo||hi>100000000||R<1||R>10000000||!shards||shard>=shards||sizeof(unsigned long)<8)return 2;
 // All primes p <= 251 are checked for equal-order gap pairs with no cofactor bound.
 auto prime=[](int n){if(n<2)return false;for(int d=2;d*d<=n;d++)if(n%d==0)return false;return true;};
 auto effective=[](int p){int a=2%p,d=1;while(a!=1){a=2*a%p;d++;}return d%2?2*d:d;};
 unsigned small=0;
 for(int p=3;p<=251;p+=2)if(prime(p)){
  ++small;int h=effective(p),q=p+h;
  if(prime(q)&&effective(q)==h)throw std::runtime_error("small genuine prime pair");
 }
 for(int p:PRIMES)if(!prime(p))throw std::runtime_error("nonprime sieve modulus");
 std::cout<<"small_primes_p_le_251="<<small<<" all_r PASS\n";
 std::vector<Filter> fs;fs.reserve(sizeof(PRIMES)/sizeof(PRIMES[0]));
 for(unsigned i=0;i<sizeof(PRIMES)/sizeof(PRIMES[0]);i++)fs.emplace_back(PRIMES[i],i<NWORD,R);
 selftest(fs);
 const auto wh=wheel();
 U es=0,raw=0,wheel_count=0,word_count=0,final_count=0,square_count=0,arith_count=0,undecided=0;
 const auto start=std::chrono::steady_clock::now();
 const size_t nf=fs.size();std::vector<const uint8_t*> rows(nf);std::array<const U*,NWORD> masks;
 for(U e=lo;e<=hi;e++){
  if((e-lo)%shards!=shard)continue;
  es++;raw+=(e%2?4:1)*((R+1)/2);
  for(int ti=0;ti<4;ti++){
   int t=tg(ti),s=sg(ti),d=dg(ti);
   const auto& rr=wh[e%24][ti];if(rr.empty())continue;
   for(size_t f=0;f<nf;f++)rows[f]=fs[f].row(e,ti);
   for(size_t f=0;f<NWORD;f++)masks[f]=fs[f].maskrow(e,ti);
   for(int r0:rr){
    if(R<(U)r0)continue;
    U count=(R-r0)/24+1;wheel_count+=count;U words=(count+63)/64;
    for(U w=0;w<words;w++){
     U bits=~U(0);if(w+1==words && count%64)bits=(U(1)<<(count%64))-1;
     for(size_t f=0;f<NWORD&&bits;f++)bits&=masks[f][fs[f].phase[r0][w]];
     word_count+=__builtin_popcountll(bits);
     while(bits){unsigned b=__builtin_ctzll(bits);bits&=bits-1;U r=r0+24*(64*w+b);
      bool ok=true;for(size_t f=NWORD;f<nf;f++)if(!rows[f][r%fs[f].p]){ok=false;break;}
      if(!ok)continue;
      final_count++;
      // Exact GMP square and BOTH midpoint congruences; no probabilistic test.
      mpz_class a=1;mpz_mul_2exp(a.get_mpz_t(),a.get_mpz_t(),e);
      mpz_class D=mpz_class((unsigned long)e)*2*(unsigned long)r+d;
      mpz_class z=D*(unsigned long)e;
      mpz_class delta=z*z+z*(2*a-s-t)+(d/2)*(d/2);
      if(!mpz_perfect_square_p(delta.get_mpz_t()))continue;
      square_count++;mpz_class v;mpz_sqrt(v.get_mpz_t(),delta.get_mpz_t());
      mpz_class U1=v+d/2,U2=v-d/2;
      if(U1%D!=0||!mpz_divisible_ui_p(U2.get_mpz_t(),2*e))continue;
      mpz_class Y=U1/D,V=U2/(2*(unsigned long)e),P=Y-(unsigned long)e,Q=Y+(unsigned long)e;
      if(P<=251||mpz_fdiv_ui(P.get_mpz_t(),2*e)!=1)continue;
      if((a-s)%P!=0||(a-t)%Q!=0||V<=D/2||Q-P!=2*e)throw std::runtime_error("reconstruction error");
      arith_count++;
      std::cout<<"ARITHMETIC e="<<e<<" r="<<r<<" s="<<s<<" t="<<t<<" p="<<P<<" q="<<Q<<"\n";
      undecided++;
     }
    }
   }
  }
 }
 double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
 std::cout<<"lo="<<lo<<" hi="<<hi<<" R="<<R<<" shards="<<shards<<" shard="<<shard<<" e_count="<<es<<" raw="<<raw<<" wheel="<<wheel_count<<" word="<<word_count<<" exact_tests="<<final_count<<" squares="<<square_count<<" arithmetic="<<arith_count<<" undecided="<<undecided<<" sec="<<sec<<"\n";
 return undecided?1:0;
}
