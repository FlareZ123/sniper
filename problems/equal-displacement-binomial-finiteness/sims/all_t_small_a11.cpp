// Uniform all-t exclusion for bounded a. Exact modular and GMP tests.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=unsigned long; using Z=mpz_class; using I=__int128_t; using V=__uint128_t;
static_assert(sizeof(U)>=8);
static Z rise(const Z& x,U n){
  if(n<=24){Z r=1;for(U i=0;i<n;++i)r*=x+i;return r;} U h=n/2;return rise(x,h)*rise(x+h,n-h);
}
static int sign(const Z& l,const Z& r){int c=mpz_cmp(l.get_mpz_t(),r.get_mpz_t());return (c>0)-(c<0);}
struct Prime {
  U p,recip; std::vector<U> f,fi,inv,harm;
  Prime(U q):p(q),recip((V(1)<<64)/q),f(p),fi(p),inv(p),harm(p){
    f[0]=1; inv[1]=1;for(U i=1;i<p;++i){if(i>1)inv[i]=(p-(p/i)*inv[p%i]%p)%p;f[i]=f[i-1]*i%p;harm[i]=(harm[i-1]+inv[i])%p;}
    fi[p-1]=p-1;for(U i=p-1;i>0;--i)fi[i-1]=fi[i]*i%p;
    assert(f[p-1]==p-1&&fi[0]==1);
  }
  U mul(U a,U b)const{U z=a*b,q=U(V(z)*recip>>64),r=z-q*p;return r>=p?r-p:r;}
  U red(U x)const{assert(x<3*p);if(x>=p)x-=p;if(x>=p)x-=p;return x;}
  U rp(U x,U n)const{x=red(x);if(!n)return 1;if(!x||x+n>p)return 0;return mul(f[x+n-1],fi[x-1]);}
  U hs(U x,U n)const{x%=p;if(!n)return 0;assert(x&&x+n<=p);return (harm[x+n-1]+p-harm[x-1])%p;}
  U pow2(U n)const{U r=1,b=2;while(n){if(n&1)r=r*b%p;b=b*b%p;n>>=1;}return r;}
  bool possible(U a,U d,U s)const{
    const U x=a+d,m=a-s,l=a-d, h=(d-s+1)/2,k=(d-s)/2;
    assert(p>4*a+10);
    // Cancel common roots at t=-a-j, 0<=j<h, and universal t=0 root.
    const U C=mul(rp(a,d),pow2(h+k));
    U l0=rp(a+h,m+d-h),r0=mul(mul(C,rp(x,l)),rp(a+(p+1)/2,k));
    // If modular evaluation of F/t at zero is needed, the half-integer
    // block can wrap through 0 modulo p; p>4a+10 prevents this.
    assert(l0==r0&&l0);
    U dl=hs(a+h,m+d-h),dr=(2*hs(x,l)+hs(a+(p+1)/2,k))%p;
    if(dl==dr)return true;
    for(U t=1;t<p;++t){U L=rp(a+h+t,m+d-h),R=mul(mul(C,rp(x+2*t,l)),rp(a+t+(p+1)/2,k));if(L==R)return true;}
    return false;
  }
};
struct Stats{U pairs=0,upper=0,tail=0,sieved=0,exact=0,signs=0,roots=0,peaks=0,brackets=0;};
struct Pair {
 U a,d,s,x,m;Z lo,hi,C;Stats& S;
 Pair(U A,U D,U S_,Z L,Z H,Z C_,Stats& stat):a(A),d(D),s(S_),x(a+d),m(a-s),lo(L),hi(H),C(C_),S(stat){}
 int sg(const Z& t){++S.signs;return sign(C*rise(x+2*t,m),rise(a+t,m+d));}
 int inc(const Z& t)const{Z q=x+2*t;return sign((q+m)*(q+m+1)*(a+t),q*(q+1)*(a+t+m+d));}
 Z peak()const{if(lo==hi||inc(lo)<=0)return lo;if(inc(hi-1)>0)return hi;Z l=lo,h=hi-1;while(h-l>1){Z mid=(l+h)/2;if(inc(mid)>0)l=mid;else h=mid;}return h;}
 void hit(const Z& t){++S.roots;std::cout<<"HIT "<<a<<' '<<d<<' '<<s<<' '<<t<<std::endl;}
 void crossing(Z l,Z h,int sl,int sh){assert(l<h&&sl*sh<0);++S.brackets;while(h-l>1){Z mid=(l+h)/2;int v=sg(mid);if(v==0){hit(mid);return;}if(v==sl)l=mid;else h=mid;}}
 void run(){++S.exact;Z p=peak();int sp=sg(p);if(sp<0)return;if(sp==0){++S.peaks;hit(p);if(p<hi&&inc(p)==0)hit(p+1);return;}if(lo<p){int sl=sg(lo);if(sl==0)hit(lo);else if(sl<0)crossing(lo,p,sl,sp);}if(p<hi){int sh=sg(hi);if(sh==0)hit(hi);else if(sh<0)crossing(p,hi,sp,sh);}}
};
// Uniform analytic tail threshold: for a>=A(d), 2^(a-2)>(4a^2)^(d(d+1)).
static U threshold(U d){
  U D=d*(d+1),lo=std::max(8*d,4*D),hi=lo;
  auto good=[&](U a){Z lhs=Z(1)<<(a-2),b=Z(4)*a*a,r;mpz_pow_ui(r.get_mpz_t(),b.get_mpz_t(),D);return lhs>r;};
  if(good(lo))return lo;
  while(!good(hi))hi*=2;
  while(hi-lo>1){U mid=(lo+hi)/2;if(good(mid))hi=mid;else lo=mid;}
  assert(good(hi)&&!good(hi-1));return hi;
}
static bool isprime(U p){if(p<2)return false;for(U d=2;d<=p/d;++d)if(p%d==0)return false;return true;}
int main(int argc,char**argv){
 U amin=argc>1?std::stoul(argv[1]):2,amax=argc>2?std::stoul(argv[2]):288;Z lo=argc>3?Z(argv[3]):Z(707106782);U tries=argc>4?std::stoul(argv[4]):16;
 U dmax=argc>5?std::stoul(argv[5]):0;
 assert(amin>=2&&amax>=amin&&amax<=100000&&lo>=2&&tries>=1&&tries<=128&&dmax<=100);
 std::vector<U> Athresh(dmax+1);
 for(U d=1;d<=dmax;++d){Athresh[d]=threshold(d);std::cout<<"THRESHOLD "<<d<<" "<<Athresh[d]<<std::endl;}
 if(dmax)assert(amax<*std::max_element(Athresh.begin()+1,Athresh.end())||amax==*std::max_element(Athresh.begin()+1,Athresh.end()));
 Stats S;std::vector<Prime> primes;
 U next=4*amin+11;
 for(U a=amin;a<=amax;++a){
  // Generate primes slightly larger than 4a; retire obsolete ones.
  while(!primes.empty()&&primes.front().p<=4*a+10)primes.erase(primes.begin());
  next=std::max(next,4*a+11);while(primes.size()<tries){if(isprime(next))primes.emplace_back(next);++next;}
  Z C=1, upper=Z(1)<<a;
  // For W>=lo+x, R(W)>W^d. The loose bound (lo)^d <= 2^a (2a)^d
  // is monotone in d when lo>2a, allowing all larger d to be skipped.
  Z lowpower=1,highpower=upper;
  U end=dmax?std::min(dmax,a-1):a-1;
  for(U d=1;d<=end;++d){
   lowpower*=lo;highpower*=2*a;if(lo>2*a&&lowpower>highpower){S.upper+=2*(end-d+1);S.pairs+=2*(end-d+1);break;}
   C*=a+d-1;U x=a+d;
   if(dmax&&a>=Athresh[d]){S.tail+=2;S.pairs+=2;continue;}
   for(U s=0;s<2;++s){
    ++S.pairs;Z v=C<<(a-s),root;mpz_root(root.get_mpz_t(),v.get_mpz_t(),d);Z hi=root-x;
    if(hi<lo){++S.upper;continue;}
    bool allowed=true;for(const auto& p:primes)if(!p.possible(a,d,s)){allowed=false;break;}
    if(!allowed){++S.sieved;continue;}
    Pair(a,d,s,lo,hi,C,S).run();
   }
  }
  if(a%32==0||a==amax)std::cout<<"A="<<a<<" pairs="<<S.pairs<<" upper="<<S.upper<<" tail="<<S.tail<<" sieved="<<S.sieved<<" exact="<<S.exact<<" signs="<<S.signs<<" brackets="<<S.brackets<<" roots="<<S.roots<<std::endl;
 }
 assert(S.pairs==S.upper+S.tail+S.sieved+S.exact&&S.roots==0);
 std::cout<<"COMPLETE a="<<amin<<".."<<amax<<" t>="<<lo<<" primes="<<tries<<" dmax="<<dmax<<" pairs="<<S.pairs<<" upper="<<S.upper<<" tail="<<S.tail<<" sieved="<<S.sieved<<" exact="<<S.exact<<" signs="<<S.signs<<" roots="<<S.roots<<std::endl;
}
