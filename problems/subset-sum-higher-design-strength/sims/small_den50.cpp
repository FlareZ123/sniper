// Exact finite reduced-denominator cover, for bounds 2 <= w <= 64.
// C++17; no floating-point arithmetic, primality heuristics, or rank cutoffs
// beyond the proved bounds in the companion note.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <utility>
#include <vector>
using I=int64_t; using J=__int128_t;
using PF=std::vector<std::pair<I,int>>;
static std::vector<int> spf;
static I pwr(I a,int r,I cap){J x=1;while(r--){x*=a;if(x>=cap)return cap;}return I(x);}
static int val2(I a){int r=0;while(a%2==0){++r;a/=2;}return r;}
static PF factors(I x){assert(x>0 && x<(I)spf.size());PF out;while(x>1){I p=spf[x];int e=0;do{x/=p;++e;}while(x%p==0);out.push_back({p,e});}return out;}
static PF add(PF a,const PF&b){for(auto [p,e]:b){auto it=std::find_if(a.begin(),a.end(),[&](auto q){return q.first==p;});if(it==a.end())a.push_back({p,e});else it->second+=e;}return a;}
static std::vector<I> divisors(const PF& f,I cap=INT64_MAX){std::vector<I> a{1};for(auto [p,e]:f){size_t n=a.size();I q=1;for(int k=1;k<=e;++k){if(q>cap/p)break;q*=p;for(size_t j=0;j<n;++j)if(a[j]<=cap/q)a.push_back(a[j]*q);}}return a;}
static I mod(J a,I m){I x=a%m;return x<0?x+m:x;}
static I powmod(I a,int r,I m){I x=1%m;while(r--){x=mod(J(x)*a,m);}return x;}
struct Case{I w,R,a,d,Dmax,F,Fp; bool comp;};
struct Counts{uint64_t cases=0,z=0,t=0,b=0,c=0,D=0,profile=0,square_reject=0,unresolved=0;};
int main(int argc,char** argv){
 int lo=argc>1?std::atoi(argv[1]):2, hi=argc>2?std::atoi(argv[2]):64;
 int minR=argc>3?std::atoi(argv[3]):2;
 if(lo<2||hi>64||hi<lo||(minR!=2&&minR!=3))throw std::runtime_error("require 2 <= lo <= hi <= 64");
 std::vector<Case> cases;I maxA=0,maxN=0;
 // Rank cap 40: A^R < 72*w^3*R^3, and 2^41 > 72*64^3*41^3;
 // 2^R/R^3 is increasing for R>=4. The large-digit regime is proved first.
 assert((I(1)<<41)>72*I(64)*64*64*41*41*41);
 for(bool comp:{false,true})for(I w=lo;w<=hi;++w)for(I R=minR;R<=40;++R){
  I F=30+40*R*R+54*R,Fp=30+36*R*R+54*R;
  I Dmax=comp?6*w-1:std::max(I(3),w*Fp/15+1);
  if(Dmax*w*F<=200000*I(15))continue;
  I cap=2*Dmax*w*w*(3*R+6);
  for(I A=2;;++A){I W=pwr(A,R,cap);if(W>=cap)break;if(W%w)continue;
   I d=W/w;
   if(!(A%2)&&(R-1)*val2(A)>2+val2(w))continue;
   if(d/std::gcd(d,I(2))>=Dmax*w*(3*R+6))continue;
   for(I g:{1,2,4}){I a=g*A;if(std::gcd(a,I(4))!=g)continue;
    cases.push_back({w,R,a,d,Dmax,F,Fp,comp});
    maxA=std::max(maxA,a);I zmax=w*(3*R+3)-1;maxN=std::max(maxN,zmax*zmax-w*w);
   }
  }
 }
 // All factor calls are on |z^2-w^2|, t, a+B, a+4B, c, or |n|/t.
 // Complement c is at most (6w-2)(6w-3), upper c divides a+B.
 I bound=std::max(maxA+4*maxN,36*I(hi)*hi)+1;
 spf.assign(bound+1,0);
 for(I i=2;i<=bound;++i){if(spf[i])continue;spf[i]=i;if(i<=bound/i)for(I j=i*i;j<=bound;j+=i)if(!spf[j])spf[j]=i;}
 std::cerr<<"factor_bound="<<bound<<" case_count="<<cases.size()<<"\n";
 std::array<Counts,2> counts{};
 // Each case independent. Running one process per interval gives disjoint shards.
 for(const auto& P:cases){auto [w,R,a,d,Dmax,F,Fp,comp]=P;auto& C=counts[comp];++C.cases;
  I h=d/std::gcd(d,I(2)),W=d*w;
  I Dmin=std::max(I(3),200000*I(15)/(w*F)+1);
  I dcap=Dmax*w*F/(200000*I(15));
  for(I z0=1;z0<w*(3*R+3);++z0){if(std::gcd(z0,w)>1)continue;I n=z0*z0-w*w;assert(n);++C.z;
   auto ts=divisors(factors(std::abs(n)));
   for(I t:ts){if(std::gcd(t,W)>1)continue;++C.t;
    auto bs=divisors(factors(t));auto nf=factors(std::abs(n)/t);
    for(I B:bs){if(std::gcd(a,B)>1)continue;++C.b;I G=t/B;
     auto cs=comp?divisors(add(factors(a+B),factors(a+4*B)),(Dmax-1)*(Dmax-2)):divisors(factors(a+B));
     for(I c:cs){if(std::gcd(c,t)>1||std::gcd(c,a)>1)continue;++C.c;
      I N=c*(n/t); // safe: c<=a+B in upper, c<36w^2 in complement
      auto ds=divisors(add(factors(c),nf),dcap);
      for(I k:ds){I delta=N>0?k:-k;I X=N/delta-delta;if(X%(2*w))continue;I D=X/(2*w);
       if(D<Dmin||D>Dmax||!(D%2)||std::gcd(D,a)>1||std::gcd(D,std::abs(delta))>1||(D-1)*(D-2)%c)continue;
       I y=D*w+delta;if(y<=0||std::gcd(y,w)>1)continue;
       if(mod(J(D)*D*t-c,d))continue;
       if(mod(J(D)*z0-y,h)&&mod(-J(D)*z0-y,h))continue;
       ++C.D;
       I b=comp?D*D*B:B,M=a+b;if(M%c||std::gcd(a,M)>1)continue;I K=M/c;
       J v=comp?J(K)*G:J(D)*D*G*K;
       if(v<=200000||v-1<4*R*R||15*(v-1)*std::abs(delta)>=J(D)*w*(D==3?F:Fp))continue;
       if(D>=5&&M>=w*(6*D-8))continue;
       if((v-1)%a)continue;
       J p=1+J(M)*((v-1)/a);
       if(p%2==0||std::gcd(mod(p,D),D)>1||p<=v+1)continue;
       I s=(R%2)?-1:1;
       if(mod(y-s*w*(3*D-4),M))continue;
       if(mod(J(delta)*powmod(mod(p,D),R,D)+4*w*(comp?1:s),D))continue;
       // We use only exact necessary conditions; any survivor would be unresolved.
       ++C.profile;
       I witness=0;
       for(I q:{3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97}){
        I pp=mod(p,q),mm=mod(J(D)*powmod(pp,R-1,q),q);
        I x=mod(J(c)*c*powmod(pp,2*R,q)+J(4)*c*t*(mm-2)*((pp+1)*mm-2),q);
        bool square=false;for(I j=0;j<q;++j)if(j*j%q==x){square=true;break;}
        if(!square){witness=q;break;}
       }
       if(witness){++C.square_reject;continue;}
       ++C.unresolved;
       std::cout<<"SURVIVOR "<<comp<<" "<<w<<" "<<R<<" "<<a<<" "<<D<<" "<<b<<" "<<c<<" "<<t<<" "<<z0<<" "<<y<<"\n";
      }
     }
    }
   }
  }
 }
 for(int i=0;i<2;++i){auto C=counts[i];std::cout<<(i?"comp":"upper")<<" "<<lo<<".."<<hi<<" minR="<<minR<<" cases="<<C.cases<<" z="<<C.z<<" t="<<C.t<<" b="<<C.b<<" c="<<C.c<<" D="<<C.D<<" profile="<<C.profile<<" square_reject="<<C.square_reject<<" unresolved="<<C.unresolved<<"\n";}
 return counts[0].unresolved||counts[1].unresolved;
}
