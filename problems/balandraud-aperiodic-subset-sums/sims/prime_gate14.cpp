// Independent dominance-compressed replay of A94 prime affine-bin gate.
// All computations are integer; no approximate roots.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using I=std::int64_t;
I rt(I x){assert(x>=0);I l=0,r=x+1;while(r-l>1){I m=l+(r-l)/2;if(m<=x/m)l=m;else r=m;}return l;}
I F(I m){return 1+(m+1)*(m+1)/4;}
I Q(I c,I b){c=std::max(I(0),c);assert(b>=1);I t=c/b,r=c%b;return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1);}
I cap(I M,I h,I m){I B=std::min(h-1,(F(m)-1)/(M/h));assert(B>=1);return rt(4*B-1)-1;}
bool pay(I M,I h,I m,I a,I z){I q=M/h;return z>=q||q*F(a)+(h-F(a))*z>=F(m);}
bool prime(I x){if(x<2)return false;for(I p=2;p<=x/p;++p)if(x%p==0)return false;return true;}
std::vector<I> divs(I M){std::vector<I> d;for(I x=1;x<=M/x;++x)if(M%x==0){d.push_back(x);if(x*x!=M)d.push_back(M/x);}return d;}
I depth(I l,I aj,I L){for(I t=1;t<=L/2;++t)if(t*(L-t)+F(aj)>=l)return t;assert(false);return -1;}
I ceildiv(I x,I y){assert(y>0);return x>0?(x+y-1)/y:x/y;}
I checked=0, skipped=0, profiles=0, bad=0, minmargin=INT64_MAX;
void row(I M,I m,I l,I h,I a,I aj,I L,I t){
 I b=h/l*L;if(h%3==0)b=std::min(b,h/3+1);
 I z=Q(m-a-2*t,b);
 ++checked;
 if(!pay(M,h,m,a,z)){
  ++bad;if(bad<=20)std::printf("FAIL M%lld m%lld l%lld h%lld a%lld aj%lld L%lld t%lld z%lld\n",(long long)M,(long long)m,(long long)l,(long long)h,(long long)a,(long long)aj,(long long)L,(long long)t,(long long)z);
 }
 if(z<M/h)minmargin=std::min(minmargin,(M/h)*F(a)+(h-F(a))*z-F(m));
}
void profile(I M,I m,I l,I h,I a,I aj){
 I lo=rt(4*l-5)+1, hi=std::min(l,m-aj);
 if(hi<lo)return;
 ++profiles;
 I D=l-F(aj), tmax=depth(l,aj,lo);
 if(std::max(I(0),m-a-2*tmax)+1>=M/h){++skipped;return;}
 // Check all literal L in the former exceptional five-bin family.
 if(l==5&&h==5){for(I L=lo;L<=hi;++L)row(M,m,l,h,a,aj,L,depth(l,aj,L));return;}
 // Minimal depth t partitions the L interval: for t>1,
 // t(L-t)>=D and (t-1)(L-(t-1))<D, with L>=2t.
 I covered=0;
 for(I t=1;t<=tmax;++t){
   I left=std::max({lo,2*t,t+ceildiv(D,t)});
   I right=hi;
   if(t>1)right=std::min(right,(D-1)/(t-1)+t-1);
   if(left>right)continue;
   assert(depth(l,aj,left)==t&&depth(l,aj,right)==t);
   covered+=right-left+1;
   row(M,m,l,h,a,aj,right,t);
 }
 assert(covered==hi-lo+1);
}
int main(){
 I orders=0, cards=0;
 for(I M=57;M<10000;M+=6){
   auto ds=divs(M);std::vector<I> ps;
   for(I l:ds)if(prime(l))ps.push_back(l);
   if(ps.size()<2)continue;
   ++orders;I m0=1,mmax=rt(4*M-5);while(2*F(m0)<=M+1)++m0;
   for(I m=m0;m<=mmax;++m){++cards;
     for(I l:ps)if(l>=5)for(I h:ds)if(h<M&&h%l==0){
       I A=cap(M,h,m);
       if(h==l){for(I a=0;a<=A;++a)profile(M,m,l,h,a,a);}
       else{
          // Replacing a_J by zero only increases depth; retaining all a
          // and all L up to min(l,m) gives a superset of every original row.
          for(I a=0;a<=A;++a)profile(M,m,l,h,a,0);
       }
     }
   }
 }
 std::printf("orders=%lld cardinalities=%lld profiles=%lld skipped=%lld tested=%lld bad=%lld minmargin=%lld\n",
 (long long)orders,(long long)cards,(long long)profiles,(long long)skipped,(long long)checked,(long long)bad,(long long)minmargin);
 assert(bad==0);
}
