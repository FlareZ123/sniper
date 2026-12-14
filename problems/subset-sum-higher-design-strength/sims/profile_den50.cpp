// Exact profile-first cover of a reduced-denominator interval (65..1861).
// Rank two is covered by the inherited all-prime D<=35000 theorem.
// All bounds are proved in the companion manuscript. No primality heuristics.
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
static I mod(J a,I m){I x=a%m;return x<0?x+m:x;}
static I powmod(I a,int r,I m){I x=1%m;while(r--){x=mod(J(x)*a,m);}return x;}
static I inv(I a,I m){if(m==1)return 0; I b=m,x=1,y=0;a=mod(a,m);while(b){I q=a/b,r=a%b; a=b;b=r;I z=mod(J(x)-J(q)*y,m);x=y;y=z;}assert(a==1);return x;}
static PF factors(I x){assert(x>0 && x<(I)spf.size());PF out;while(x>1){I p=spf[x];int e=0;do{x/=p;++e;}while(x%p==0);out.push_back({p,e});}return out;}
static PF add(PF a,const PF&b){for(auto [p,e]:b){auto it=std::find_if(a.begin(),a.end(),[&](auto q){return q.first==p;});if(it==a.end())a.push_back({p,e});else it->second+=e;}return a;}
static std::vector<I> divisors(const PF& f){std::vector<I> a{1};for(auto [p,e]:f){size_t n=a.size();I q=1;for(int k=1;k<=e;++k){q*=p;for(size_t j=0;j<n;++j)a.push_back(a[j]*q);}}return a;}
static PF smallFactors(I x){PF f;for(I q=2;q*q<=x;++q)if(x%q==0){int k=0;do{x/=q;++k;}while(x%q==0);f.push_back({q,k});}if(x>1)f.push_back({x,1});return f;}
static I rootDivisor(I w,int R){I d=1;for(auto [q,e]:smallFactors(w))for(int i=0;i<(e+R-1)/R;++i)d*=q;return d;}
static void buildSieve(I n){spf.assign(n+1,0);for(I i=2;i<=n;++i){if(spf[i])continue;spf[i]=i;if(i<=n/i)for(I j=i*i;j<=n;j+=i)if(!spf[j])spf[j]=i;}}
struct Case{I w,R,a,d,Dmin,Dmax,F,Fp; bool comp;};
struct Counts{uint64_t cases=0,D=0,digitbase=0,divisor=0,defect=0,affine=0,square=0,profile=0,unresolved=0;};
// Check one affine displacement, after the profile's divisibility gates.
static void finish_delta(const Case& P,Counts& C,I D,I b,I c,I t,I v,I delta){
 auto [w,R,a,d,Dmin,Dmax,F0,Fp,comp]=P;I M=a+b,s=R%2?-1:1,h=d/std::gcd(d,I(2));
 if(!delta||std::gcd(D,std::abs(delta))>1) return;
 I y=D*w+delta;if(y<=0||std::gcd(w,y)>1)return;
 J N=J(delta)*(2*J(D)*w+delta);if(N%c)return;
 ++C.affine;
 I zmax=w*(3*R+3)-1;
 J zz=J(w)*w+J(t)*(N/c);if(zz<=0||zz>J(zmax)*zmax||zz==J(w)*w)return;
 // Integer square root by bisection; no floating-point arithmetic.
 I low=1,high=zmax;while(low<high){I mid=(low+high+1)/2;if(J(mid)*mid<=zz)low=mid;else high=mid-1;}
 I z=low;if(J(z)*z!=zz||std::gcd(w,z)>1)return;
 if(mod(J(D)*z-y,h)&&mod(-J(D)*z-y,h))return;
 ++C.square;
 J p=1+J(M)*((v-1)/a);if(p%2==0||p<=v+1||std::gcd(mod(p,D),D)>1)return;
 if(mod(J(delta)*powmod(mod(p,D),R,D)+4*J(w)*(comp?1:s),D))return;
 ++C.profile;
 I witness=0;
 for(I q:{3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199}){
  I pp=mod(p,q),mm=mod(J(D)*powmod(pp,R-1,q),q);
  I x=mod(J(c)*c*powmod(pp,2*R,q)+J(4)*c*t*(mm-2)*((pp+1)*mm-2),q);
  bool sq=false;for(I j=0;j<q;++j)if(j*j%q==x){sq=true;break;}if(!sq){witness=q;break;}
 }
 if(witness)return;
 ++C.unresolved;std::cout<<"SURVIVOR "<<comp<<" w="<<w<<" R="<<R<<" a="<<a<<" D="<<D<<" b="<<b<<" c="<<c<<" t="<<t<<" v="<<v<<" z="<<z<<" y="<<y<<"\n";
}
static void finish(const Case& P,Counts& C,I D,I b,I c,I t,I v,I F){
 auto [w,R,a,d,Dmin,Dmax,F0,Fp,comp]=P;I M=a+b,s=R%2?-1:1;
 if(v<=200000||v-1<4*R*R||(v-1)%a||std::gcd(c,t)>1)return;
 if(D>=5&&M>=w*(6*D-8))return;
 if(mod(J(D)*D*t-c,d))return;
 ++C.defect;
 I cap=(J(D)*w*F-1)/(15*J(v-1));if(!cap)return;
 I res=mod(J(w)*(s*(3*D-4)-D),M);
 I first=-cap+mod(J(res)+cap,M);
 for(I delta=first;delta<=cap;delta+=M)finish_delta(P,C,D,b,c,t,v,delta);
}
// All divisors of gcd(x,F(D)), where the prime support of F(D) is known.
static std::vector<I> restrictedDivisors(I x,const PF& fp){
 PF f;for(auto [q,e]:fp){int k=0;while(k<e&&x%q==0){++k;x/=q;}if(k)f.push_back({q,k});}
 return divisors(f);
}
int main(int argc,char** argv){
 I lo=argc>1?std::atoi(argv[1]):65,hi=argc>2?std::atoi(argv[2]):128;
 int minR=argc>3?std::atoi(argv[3]):3;
 if(lo<2||hi>1861||hi<lo||minR<2||minR>3)throw std::runtime_error("require 2 <= lo <= hi <= 1861 and minR 2 or 3");
 assert((I(1)<<57)>72*I(1861)*1861*1861*57*57*57);
 assert(1861*282/15+1<35000); // rank-two F'_2=282/15
 std::vector<Case> cases;I sieveBound=2;
 for(bool comp:{false,true})for(I w=lo;w<=hi;++w)for(I R=minR;R<=56;++R){
  I F=30+40*R*R+54*R,Fp=30+36*R*R+54*R;
  I Dmax=comp?6*w-1:std::max(I(3),w*Fp/15+1);
  if(J(Dmax)*w*F<=200000*I(15))continue;
  I cap=2*Dmax*w*w*(3*R+6),root=rootDivisor(w,R);
  for(I A=std::max(I(2),root);;A+=root){I W=pwr(A,R,cap);if(W>=cap)break;assert(W%w==0);I d=W/w;
   if(!(A%2)&&(R-1)*val2(A)>2+val2(w))continue;
   I h=d/std::gcd(d,I(2));
   I Dmin=std::max({I(3),200000*I(15)/(w*F)+1,h/(w*(3*R+6))+1});
   if(Dmin>Dmax)continue;
   if(!(Dmin%2))++Dmin;
   for(I g:{1,2,4}){I a=g*A;if(std::gcd(a,I(4))!=g)continue;
    cases.push_back({w,R,a,d,Dmin,Dmax,F,Fp,comp});
    sieveBound=std::max({sieveBound,Dmax,w*F/(15*Dmin)+2});
   }
  }
 }
 buildSieve(sieveBound);std::cerr<<"factor_bound="<<sieveBound<<" case_count="<<cases.size()<<"\n";
 std::array<Counts,2> counts{};
 for(const auto& P:cases){auto [w,R,a,d,Dmin,Dmax,F0,Fp,comp]=P;auto& C=counts[comp];++C.cases;
  for(I D=Dmin;D<=Dmax;D+=2){if(std::gcd(D,a)>1)continue;
   I F=D==3?F0:Fp;I d2=D*D;I vcap=(J(D)*w*F+14)/15; if(vcap<=200000)continue;
   ++C.D;I FD=(D-1)*(D-2);
   if(!comp){
    I Lmin=200000/d2+1,Lmax=vcap/d2;if(Lmin>Lmax)continue;
    I r=inv(mod(d2,a),a),first=Lmin+mod(J(r)-Lmin,a);
    if(first>Lmax)continue;
    auto fd=add(factors(D-1),factors(D-2));auto cs=divisors(fd);
    I dm=d/std::gcd(d,a),r0=w*((R%2?-1:1)*(3*D-4)-D);
    for(I L=first;L<=Lmax;L+=a){I v=d2*L,n=(v-1)/a;++C.digitbase;
     // d | a(c*n-D^2*G). Since D^2*G is a unit modulo d,
     // n must be a unit modulo dm. Precompute the c residue.
     if(std::gcd(n,dm)>1)continue;
     I ci=mod(J(d2)*inv(mod(n,dm),dm),dm);
     I cap=(J(D)*w*F-1)/(15*J(v-1));
     // Invert the affine congruence when the displacement interval is small.
     // M | (r0-delta), K | L; gcd(w,delta)=1 ensures r0-delta !=0.
     if(cap<=32){
      for(I delta=-cap;delta<=cap;++delta){
       if(!delta||std::gcd(D,std::abs(delta))>1||std::gcd(w,std::abs(delta))>1)continue;
       I Q=std::abs(r0-delta);assert(Q);
       for(I K:divisors(factors(std::gcd(L,Q)))){I G=L/K,cr=mod(J(ci)*G,dm);
        for(I c:restrictedDivisors(Q/K,fd)){
         if(c%dm!=cr||std::gcd(c,a)>1||std::gcd(c,G)>1)continue;
         I M=c*K,b=M-a;if(b<=0||(D>=5&&M>=w*(6*D-8)))continue;
         ++C.divisor; ++C.defect;finish_delta(P,C,D,b,c,G*b,v,delta);
        }
       }
      }
     }else{
      auto ks=divisors(factors(L));
      for(I K:ks){I G=L/K,cr=mod(J(ci)*G,dm);
       for(I c:cs){if(c%dm!=cr||std::gcd(c,a)>1||std::gcd(c,G)>1)continue;
        I M=c*K,b=M-a;if(b<=0||(D>=5&&M>=w*(6*D-8)))continue;
        ++C.divisor;finish(P,C,D,b,c,G*b,v,F);
       }
      }
     }
    }
   }else{
    I Bmax=D==3?(2*vcap-a)/d2:(w*(6*D-8)-1-a)/d2;if(Bmax<1)continue;
    for(I B=1;B<=Bmax;++B){if(std::gcd(B,a)>1)continue;
     I b=d2*B,M=a+b;auto cs=divisors(smallFactors(std::gcd(FD,M)));
     for(I c:cs){if(std::gcd(c,a)>1)continue;I K=M/c;
      I Hmin=200000/K+1,Hmax=vcap/K;if(Hmin>Hmax)continue;
      // H=K^{-1} modulo a, H=c*b^{-1} modulo d; both units.
      if(std::gcd(K,a)>1||std::gcd(b,d)>1)continue;
      I modulus=std::max(a,d),r=modulus==a?inv(mod(K,a),a):mod(J(c)*inv(mod(b,d),d),d);
      I first=Hmin+mod(J(r)-Hmin,modulus);
      for(I H=first;H<=Hmax;H+=modulus){++C.digitbase;
       if(std::gcd(c,H)>1||std::gcd(D,H)>1)continue;
       ++C.divisor;finish(P,C,D,b,c,B*H,K*H,F);
      }
     }
    }
   }
  }
 }
 for(int i=0;i<2;++i){auto C=counts[i];std::cout<<(i?"comp":"upper")<<" "<<lo<<".."<<hi<<" minR="<<minR<<" cases="<<C.cases<<" D="<<C.D<<" digitbase="<<C.digitbase<<" divisor="<<C.divisor<<" defect="<<C.defect<<" affine="<<C.affine<<" square="<<C.square<<" profile="<<C.profile<<" unresolved="<<C.unresolved<<"\n";}
 return counts[0].unresolved||counts[1].unresolved;
}
