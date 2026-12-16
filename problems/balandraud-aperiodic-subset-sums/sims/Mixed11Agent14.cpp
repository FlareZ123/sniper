// Exact finite portions of BGGH at least prime 11. Do not define NDEBUG.
// g++ -O3 -std=c++17 -Wall -Wextra -Werror Mixed11Agent14.cpp -o check11
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <limits>
#include <vector>
using I=int64_t;
I isq(I n){assert(n>=0);I r=sqrtl((long double)n);while((r+1)*(r+1)<=n)++r;while(r*r>n)--r;return r;}
I F(I m){assert(m>=0);return 1+(m+1)*(m+1)/4;}
I Q(I c,I b){assert(c>=0&&b>=1);I t=c/b,r=c%b;return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1);}
I uppera(I M,I h,I m){I B=std::min(h-1,(F(m)-1)/(M/h));return B<1?-1:isq(4*B-1)-1;}
I densityMin(I M){I m=isq(2*M-2)-2;while(2*F(m)<=M+1)++m;return m;}
I minm(I m0,I q,I a){I m=std::max(m0,isq(4*q*F(a))-2);while(F(m)<=q*F(a))++m;return m;}
I floor_div(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
I quad_min(I A,I L,I C,I lo,I hi){assert(lo<=hi);auto v=[&](I s){return A*s*s+L*s+C;};I ans=std::min(v(lo),v(hi));if(A>0){I x=floor_div(-L,2*A);for(I y:{x,x+1})if(lo<=y&&y<=hi)ans=std::min(ans,v(y));}return ans;}
I proj(I c,I h,I l,I m){I b=h/l*isq(4*l-5),z=Q(c,b);if(m>=8*(l-1)){I e=std::min(c,l-2);z=std::max(z,Q(c-e,h/l)+e);}return z;}
I bound(I c,I h,I l,I m,I a){
 I b=h/l*isq(4*l-5);if(h==l)b=isq(4*(h-F(a))-1);
 I v=Q(c,b);
 if(m>=8*(l-1)){I d=l-2-std::max(I(0),a-h/l);if(h==l)d=l-2-a*a/4;if(d<0)return std::numeric_limits<I>::max()/4;I e=std::min(c,d);v=std::max(v,Q(c-e,h/l)+e);}
 return v;
}
int main(){
 constexpr I P=11,N=9000000;std::vector<int> spf(N+1);
 for(I i=2;i<=N;i++)if(!spf[i]){spf[i]=i;if(i*i<=N)for(I j=i*i;j<=N;j+=i)if(!spf[j])spf[j]=i;}
 I caprows=0,capQ=0,capmargin=std::numeric_limits<I>::max(),quarterrows=0,qmargin=std::numeric_limits<I>::max();
 for(I h:{11,13,17,19,23,29,31,37})for(I a=0;F(a)<h;a++){
  ++caprows;I b=isq(4*(h-F(a))-1),d=a+b+1,m=minm(densityMin(P*h),P,a);
  assert(m>d&&h>d+1);
  // Relaxed extraction difference increases strictly in m. If negative
  // at the initial integer, use exact balanced layers until it is nonnegative.
  for(I x=m;2*(h-d-1)*x+d*d-2*h*d+4*h-4<0;x++){
   ++capQ;I gap=h*Q(x-d,h)-F(x);capmargin=std::min(capmargin,gap);assert(gap>=0);
  }
  ++quarterrows;I A=9*h-16*b,L=-24*h*a+24*h*b-32*b,C=16*h*a*a-32*h*b*a+64*h*b-64*b;
  assert(A>0&&3*m>4*a);I z=std::max(m,floor_div(-L,2*A));I gap=quad_min(A,L,C,m,z+1);qmargin=std::min(qmargin,gap);assert(gap>0);
 }
 I smallDensity=0,smallBoundary=0,bmargin=std::numeric_limits<I>::max(),smallI=0,smallIshapes=0;
 std::vector<I> oddII;
 for(I M=P*P;M<196;M++)if(spf[M]>=P&&spf[M]!=M){I m=densityMin(M);assert(9*m*m>=16*M);++smallDensity;}
 for(I M=P*P;M<23*23;M++)if(spf[M]>=P&&spf[M]!=M){
  I s=isq(M)+1;assert(s<24);
  for(I C=s*(s-1)/2;C<=s*(s+1)/2-2;C++){
   I b=std::min(C,M-C),best=std::numeric_limits<I>::min();assert(b>0);
   for(I t=b;t<M;t++){I q=(t+1)%(2*s+2)-1;I gap=4*(s+1)*b*(t-b+1)-(s-2)*(t*(t+2*s+6)+q*(2*s-q-2));best=std::max(best,gap);}
   ++smallBoundary;bmargin=std::min(bmargin,best);assert(best>0);
  }
 }
 for(I k=11;k<41;k++){I M=k*k+1;if(spf[M]<P||spf[M]==M)continue;assert(M%2==1);++smallI;I N0=(M-1)/2,s=k-1;
  for(I a=2;a+s-1<N0;a++){++smallIshapes;std::vector<I>A{0};for(I x=a;x<a+s;x++){A.push_back(x);A.push_back(M-x);}std::vector<int>D(M);for(I x:A)for(I y:A)D[(x+y)%M]=1;I n=0;for(int z:D)n+=z;assert(n!=4*s+3);}
 }
 for(I k=11;k<249;k+=2){I M=k*k+k+1;if(spf[M]>=P&&spf[M]!=M)oddII.push_back(k);}
 assert((oddII==std::vector<I>{29,35,45,47,63,83,87,113,125,129,159,171,183,185,195,197,201,213,225,227,237,239,243}));
 I orders=0,rows=0,weak=0,weakclosed=0,compclosed=0,compres=0,compcases=0,compmargin=std::numeric_limits<I>::max();
 I trirows=0,coarsebad=0,refined=0,refinedbad=0,augrows=0,augmargin=std::numeric_limits<I>::max();
 I epcoarse=0,epnonfull=0,ephalf=0,epexact=0,epcheap=0,eprepair=0;
 for(I M=P*P;M<=N;M++){
  if(spf[M]<P||spf[M]==M)continue;
  ++orders;I k=isq(M),m0=densityMin(M),mmax=isq(4*M-5);assert(F(mmax-1)<M&&F(mmax)>=M);
  std::vector<I> ds{1};I rem=M;while(rem>1){I l=spf[rem],t=1;size_t old=ds.size();while(rem%l==0){rem/=l;t*=l;for(size_t i=0;i<old;i++)ds.push_back(ds[i]*t);}}
  for(I h:ds)if(h>1&&h<M){
   ++rows;I l=spf[h],q=M/h,c=std::max(I(0),m0/2-2-isq(m0*m0/q));
   if(proj(c,h,l,m0)<q){
    ++weak;bool nonfull=false;
    for(I a=0;F(a)<h;a++){I m=minm(m0,q,a);if(m>mmax)break;I c0=std::max(I(0),m/2-1-a);if(bound(c0,h,l,m,a)<q){nonfull=true;break;}}
    if(!nonfull){++weakclosed;if(h!=l)++compclosed;}
    else if(h!=l){
     assert(h==121&&(M==3509||M==3751));++compres;
     // Large origin in these two composite lifted cases itself pays for the
     // triangle, without requiring the invalid subset to span the lift.
     for(I m=m0;m<=mmax;m++)for(I a=0;a<=uppera(M,h,m);a++)for(I w=0;w<=a;w++)for(I s=m/2-1;s<=k-1;s++){
      if(w>s)continue;
      I z=bound(s-w,h,l,m,a);if(z>=q)continue;
      ++compcases;I gap=F(w)*z-(1+s*(s+1)/2);compmargin=std::min(compmargin,gap);assert(gap>=0);
     }
    }else{
     I B=(h+1)/2,b=isq(4*(h-B)-1);
     for(I m=m0;m<=mmax;m++){
      I amax=uppera(M,h,m),s0=m/2-1;if(s0>k-1)continue;assert(0<=amax&&amax<s0);++trirows;
      I A=B-2*b,L=2*b*B-2*B*amax-2*b,C=4*b*B+B*amax*amax-2*b*B*amax-4*b;
      if(quad_min(A,L,C,s0,k-1)>=0)continue;
      ++coarsebad;
      for(I a=1;a<=amax;a++){
       I B0=std::max(F(a),B);assert(B0<h);if(a<63&&(I(1)<<a)<B0)continue;
       I b0=isq(4*(h-B0)-1);
       for(I s=s0;s<=k-1;s++){
        I cc=s-a,z=Q(cc,b0);
        if(m>=8*(h-1)){I d=h-2-a*a/4;if(d<0)continue;I e=std::min(cc,d);z=std::max(z,Q(cc-e,1)+e);}
        ++refined;I target=1+s*(s+1)/2;if(B0*z>=target)continue;++refinedbad;
        for(I Lmax=1;Lmax<=std::min(cc,b0);Lmax++){
         ++augrows;I v=B0*Q(cc,Lmax);if(Lmax>=2)v+=std::min(h-B0,Lmax-1)*(Q(cc-Lmax,Lmax)+Lmax-2);
         I gap=v-target;augmargin=std::min(augmargin,gap);assert(gap>=0);
        }
       }
      }
     }
    }
   }
   // Endpoint projection: coarse check, then exact origin-conditioned
   // lower bounds for every admissible m in {2k-1,2k} and a.
   I me=std::min(2*k,mmax),ae=uppera(M,h,me),ce=std::max(I(0),k-1-ae);
   if(proj(ce,h,l,2*k-1)>=q)continue;
   ++epcoarse;I lower=q;
   for(I m=2*k-1;m<=2*k;m++)if(m0<=m&&m<=mmax)for(I a=0;a<=uppera(M,h,m);a++)lower=std::min(lower,bound(std::max(I(0),k-1-a),h,l,m,a));
   if(lower>=q)continue;
   ++epnonfull;assert(h==l);
   if(2*lower<=q+1){
    ++ephalf;assert(M==143&&(h==11||h==13)&&spf[q]==q);
    // Two disjoint halves together, not a false independent origin budget.
    for(I m=2*k-1;m<=2*k;m++)if(m0<=m&&m<=mmax)for(I a=0;a<=uppera(M,h,m);a++)for(I s=k-1;s<=k+1;s++)if(k-1<=m-s&&m-s<=k+1)for(I a1=0;a1<=std::min(a,s);a1++)for(I a2=0;a2<=std::min(a-a1,m-s);a2++){
     ++eprepair;assert(std::min(q,s-a1+1)+std::min(q,m-s-a2+1)>q+1);
    }
   }
   if(M==k*k+1||M==k*k+k+1||M==k*(k+2))++epexact;
   if(M==k*k+1|| (M==k*k+k+1&&k%2==1)){
    I n=isq(4*h-5)+1;assert(n<=(M==k*k+1?k-1:(k+2)/3));assert(4*n<=(M==k*k+1?2*k-1:2*k));++epcheap;
   }
  }
 }
 #define L(x) (long long)(x)
 printf("small cap %lld rows exact Q %lld min gap %lld; quarter %lld min scaled gap %lld\n",L(caprows),L(capQ),L(capmargin),L(quarterrows),L(qmargin));
 printf("small density %lld boundary %lld min numerator gap %lld endpoint I %lld shapes %lld\n",L(smallDensity),L(smallBoundary),L(bmargin),L(smallI),L(smallIshapes));
 printf("orders %lld divisors %lld coarse weak %lld refined closed %lld composite closed %lld residual %lld cases %lld min gap %lld\n",L(orders),L(rows),L(weak),L(weakclosed),L(compclosed),L(compres),L(compcases),L(compmargin));
 printf("triangle coarse %lld needs refinement %lld refined %lld needs augmented %lld augmented %lld min gap %lld\n",L(trirows),L(coarsebad),L(refined),L(refinedbad),L(augrows),L(augmargin));
 printf("endpoint coarse nonfull %lld refined nonfull %lld individual half exceptions %lld paired repairs %lld exact endpoints %lld cheap extractions %lld\n",L(epcoarse),L(epnonfull),L(ephalf),L(eprepair),L(epexact),L(epcheap));
 printf("small odd II:");for(I k:oddII)printf(" %lld",L(k));printf("\nPASS\n");
}
