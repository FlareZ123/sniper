// g++ -O3 -std=c++17 penney_fixed_gap_agent44.cpp -lgmpxx -lgmp -o gap && ./gap 2 8
#include <gmpxx.h>
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <set>
#include <stdexcept>
#include <tuple>
#include <vector>
using U=unsigned long; using W=__uint128_t;
static_assert(sizeof(U)==8,"requires 64-bit unsigned long");
using Z=mpz_class;
Z f(U d,U x){Z a;mpz_bin_uiui(a.get_mpz_t(),2*x+d,x);return a;}
void step(Z& z,U d,U x){z*=2*x+d+1;z*=2*x+d+2;z/=(x+1)*(x+d+1);}
Z sh(Z a,U n){mpz_mul_2exp(a.get_mpz_t(),a.get_mpz_t(),n);return a;}
Z prod(U a,U b){ // half-open, balanced product
 if(b-a<24){Z z=1;for(U i=a;i<b;++i)z*=i;return z;}
 U m=a+(b-a)/2;return prod(a,m)*prod(m,b);
}
struct Compare{
 U d,q; const Z& fa; const Z& fb; Z den;
 W llo,lhi; U calls=0,exact=0;
 Compare(U D,U Q,const Z& a,const Z& b):d(D),q(Q),fa(a),fb(b),den(sh(a,2*Q)){
  Z num=sh(fb,64), quot,rem;mpz_tdiv_qr(quot.get_mpz_t(),rem.get_mpz_t(),num.get_mpz_t(),den.get_mpz_t());
  if(quot<0 || !quot.fits_ulong_p())throw std::runtime_error("expected 0 < L/4^q < 1");
  llo=quot.get_ui();lhi=llo+(rem!=0);
 }
 int operator()(U x){
  ++calls;
  if(x+q< (1UL<<60)){
   const W S=W(1)<<64;W lo=S,hi=S;U K=(d+1)*(d-2);
   for(U j=x;j<x+q;++j){W n=2*W(j)-K,dd=4*W(j+1)*(j+d+1);
    // r(j)/4=1-n/dd. Directed rounding, no floating point.
    lo-=(lo*n+dd-1)/dd;hi-=hi*n/dd;
   }
   if(lo>lhi)return 1;if(hi<llo)return -1;
  }
  ++exact;
  if(x> (std::numeric_limits<U>::max()-d-2*q-2)/2)throw std::overflow_error("exact product endpoints exceed unsigned long");
  Z left=prod(2*x+d+1,2*x+d+2*q+1)*fa;
  Z right=prod(x+1,x+q+1)*prod(x+d+1,x+d+q+1)*fb;
  return cmp(left,right);
 }
};
long double lr(U d,U x,U q){
 // Only proposes an integer bracket; every accepted bracket is checked by exact comparisons.
 if(q>=50 && x<1000000000UL){long double y=x,v=q,D=d;return lgammal(2*y+D+2*v+1)-lgammal(2*y+D+1)-lgammal(y+v+1)+lgammal(y+1)-lgammal(y+D+v+1)+lgammal(y+D+1)-v*logl(4);}
 long double s=0,K=(d+1)*(d-2);for(U j=x;j<x+q;++j){long double y=j;s+=log1pl((K-2*y)/(4*(y+1)*(y+d+1)));}return s;
}
using Pair=std::tuple<U,U,U>; // A,A',C'
void solve(U d,U start=0,U stop=~0UL){
 U T=d*(d+1);std::vector<Z> small(3*T+1);small[0]=1;for(U x=0;x<3*T;++x){small[x+1]=small[x];step(small[x+1],d,x);}
 std::set<Pair> collisions;U maxB=0,lowTests=0,tailTests=0,crossings=0,fallback=0,intervalCalls=0,exactCalls=0,maxHi=0;
 for(U a=start;a<std::min(T,stop);++a){
  const Z& fa=small[a];
  // p_D(b)^2 >= p_D(a)^2/2, necessary. p_D strictly decreases for b>=T.
  auto good=[&](U b){Z z=f(d,b);return 2*z*z>=sh(fa*fa,4*(b-a));};
  U B=T-1,hi=T;
  if(good(hi)){U lo=hi;do{if(hi>10000000)throw std::runtime_error("B exceeds implementation limit");hi*=2;}while(good(hi));while(hi-lo>1){U mid=lo+(hi-lo)/2;if(good(mid))lo=mid;else hi=mid;}B=lo;}
  maxB=std::max(maxB,B);
  Z fb=fa, f2=fa; long double target=0;
  for(U b=a+1;b<=B;++b){U q=b-a;step(fb,d,b-1);step(f2,d,2*b-a-2);step(f2,d,2*b-a-1);
   long double j=b-1,K=(d+1)*(d-2);target+=log1pl((K-2*j)/(4*(j+1)*(j+d+1)));
   for(U x=b;x<T;++x){++lowTests;if(small[x+q]*fa==small[x]*fb)collisions.emplace(a,b,x);}
   Z den=sh(fa,2*q);if(fb>=den)continue;
   U low=std::max(b,T);++tailTests;
   Z l=(low==b?f2:small[low+q])*fa,r=(low==b?fb:small[low])*fb;
   if(l>r)continue;if(l==r){collisions.emplace(a,b,low);continue;}
   ++crossings;
   Compare compare(d,q,fa,fb);
   // Bernoulli bound: product r/4 >= 1-q/(2(x+1)); this gives a strict upper bracket.
   Z upper=Z(q)*den/(2*(den-fb))+1;
   if(!upper.fits_ulong_p())throw std::overflow_error("upper bracket exceeds unsigned long");
   U high=std::max(low+1,upper.get_ui());
   if(high>(1UL<<60)-q)throw std::overflow_error("upper bracket exceeds interval implementation limit");
   // Floating point is just a proposal; exact checking and exact bisection fallback.
   U lo=low,h=high;
   while(h-lo>1){U mid=lo+(h-lo)/2;if(lr(d,mid,q)<target)lo=mid;else h=mid;}
   int ch=compare(h),cl=(lo==low?-1:compare(lo));
   if(cl>=0 || ch<0){++fallback;
    if(cl>=0){h=lo;ch=cl;lo=low;}
    else{lo=h;h=high;ch=compare(h);if(ch<=0)throw std::logic_error("strict upper bound failed");}
    while(h-lo>1){U mid=lo+(h-lo)/2;int c=compare(mid);if(c<0)lo=mid;else{h=mid;ch=c;}}
   }
   if(ch==0)collisions.emplace(a,b,h);
   maxHi=std::max(maxHi,h);intervalCalls+=compare.calls;exactCalls+=compare.exact;
  }
 }
 std::cout<<"D="<<d<<" T="<<T<<" maxB="<<maxB<<" small="<<lowTests<<" tail="<<tailTests<<" crossings="<<crossings<<" fallback="<<fallback<<" interval_calls="<<intervalCalls<<" exact_calls="<<exactCalls<<" maxX="<<maxHi<<" collisions="<<collisions.size()<<"\n";
 for(auto [a,b,x]:collisions){U m=a+d+x+b-a;std::cout<<"  "<<m<<" "<<a<<","<<d<<","<<x+b-a<<" = "<<b<<","<<d<<","<<x<<"\n";}
 std::cout<<std::flush;
}
int main(int argc,char**argv){U a=argc>1?std::stoul(argv[1]):2,b=argc>2?std::stoul(argv[2]):a;for(U d=a;d<=b;++d){if(d<2||d>100)throw std::invalid_argument("D range 2..100");solve(d,argc>3?std::stoul(argv[3]):0,argc>4?std::stoul(argv[4]):~0UL);}}
