// Exact arithmetic certificate for the mixed-order BGGH reduction at p>=31.
// Compile: g++ -O3 -std=c++17 -Wall -Wextra NearHalf31Agent14.cpp -o check14
// Do not define NDEBUG. All comparisons use integers; sqrt is a seed only.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <limits>
#include <numeric>
#include <vector>
using I = int64_t;
I isq(I n) { assert(n>=0); I r=std::sqrt((long double)n); while((r+1)*(r+1)<=n)++r; while(r*r>n)--r; return r; }
I F(I m) { assert(m>=0); return 1+(m+1)*(m+1)/4; }
I Q(I c,I b) { assert(c>=0&&b>=1); I t=c/b,r=c%b; return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1); }
I uppera(I M,I h,I m) { I B=std::min(h-1,(F(m)-1)/(M/h)); return B<1?-1:isq(4*B-1)-1; }
I proj(I c,I h,I l,I m) {
 I b=h/l*isq(4*l-5),z=Q(c,b);
 if(m>=8*(l-1)){I e=std::min(c,l-2); z=std::max(z,Q(c-e,h/l)+e);}
 return z;
}
I floor_div(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
I quad_min(I A,I L,I C,I lo,I hi){
 auto v=[=](I s){return A*s*s+L*s+C;}; I ans=std::min(v(lo),v(hi));
 if(A>0){I x=floor_div(-L,2*A);for(I y:{x,x+1})if(lo<=y&&y<=hi)ans=std::min(ans,v(y));}return ans;
}
int main(){
 constexpr I P=31,N=9000000; std::vector<int> spf(N+1);
 for(I i=2;i<=N;i++)if(!spf[i]){spf[i]=i;if(i*i<=N)for(I j=i*i;j<=N;j+=i)if(!spf[j])spf[j]=i;}
 I orders=0,rows=0,weak=0,weakmax=0,nonfull=0,ep_exact=0,ep_extract=0,coarse_rows=0,coarse_bad=0,refined_rows=0,refined_bad=0,aug_rows=0,aug_margin=std::numeric_limits<I>::max();
 for(I M=P*P;M<=N;M++){
  if(spf[M]<P||spf[M]==M)continue;
  ++orders; I k=isq(M),m0=isq(2*M-2)-2;
  while(2*F(m0)<=M+1)++m0;
  I mmax=isq(4*M-5); assert(F(mmax-1)<M&&F(mmax)>=M);
  std::vector<I> ds{1}; I rem=M;
  while(rem>1){I l=spf[rem],t=1;size_t old=ds.size();while(rem%l==0){rem/=l;t*=l;for(size_t i=0;i<old;i++)ds.push_back(ds[i]*t);}}
  for(I h:ds)if(h>1&&h<M){
   ++rows; I l=spf[h],q=M/h,c=std::max(I(0),m0/2-2-isq(m0*m0/q));
   // Every near-half nonfull projection must lift to one of these prime kernels.
   if(proj(c,h,l,m0)<q){
    ++weak; weakmax=M; assert(h==l);
    I b=isq(4*h-5),B=(h+1)/2;
    for(I m=m0;m<=mmax;m++){
     I amax=uppera(M,h,m),s0=m/2-1; if(s0>k-1)continue;
     assert(0<=amax&&amax<s0); ++coarse_rows;
     I A=B-2*b,L=2*b*B-2*B*amax-2*b,C=4*b*B+B*amax*amax-2*b*B*amax-4*b;
     if(quad_min(A,L,C,s0,k-1)>=0)continue;
     ++coarse_bad;
     for(I a=1;a<=amax;a++){
      I B0=std::max(F(a),B); assert(B0<h);
      if(a<63&&(I(1)<<a)<B0)continue; // origin support has at most 2^a points
      I t=isq(4*(h-B0)-1)+1,b0=b;
      if(4*(a+t)<=m)b0=std::min(b0,t-1); // origin-assisted extraction
      for(I s=s0;s<=k-1;s++){
       I cc=s-a,z=Q(cc,b0);
       if(m>=8*(h-1)){
        if(h-1-a<0)continue; // origin spends at least a-1 of the h-2 collision budget
        I e=std::min(cc,h-1-a);z=std::max(z,Q(cc-e,1)+e);
       }
       ++refined_rows; I target=1+s*(s+1)/2;
       if(B0*z>=target)continue;
       ++refined_bad;
       // Actual maximal nonzero bin; all interior bin cardinalities give
       // extra lifts, even if an affine H-coset already becomes full.
       for(I maxbin=1;maxbin<=std::min(cc,b0);maxbin++){
        ++aug_rows; I v=B0*Q(cc,maxbin);
        if(maxbin>=2)v+=std::min(h-B0,maxbin-1)*(Q(cc-maxbin,maxbin)+maxbin-2);
        I gap=v-target; aug_margin=std::min(aug_margin,gap);assert(gap>=0);
       }
      }
     }
    }
   }
   // Near endpoints: each half has projection size > (q+1)/2, enough
   // to exclude a unique quotient representation in Kemperman's theorem.
   I me=std::min(2*k,mmax),ae=uppera(M,h,me),ce=std::max(I(0),k-1-ae);
   I le=proj(ce,h,l,2*k-1);assert(2*le>q+1);
   if(le<q){
    ++nonfull;assert(h==l);
    if(M==k*k+1||M==k*k+k+1||M==k*(k+2))++ep_exact;
    // Only endpoints I and odd II need full projection of the complement
    // to finish a proper-direction run extraction. If not full, the lift
    // is prime, and a single sufficiently long run gives a cheap full coset.
    if(M==k*k+1){I n=isq(4*h-5)+1;assert(n<=k-1&&4*n<=2*k-1);++ep_extract;}
    if(M==k*k+k+1&&k%2==1){I n=isq(4*h-5)+1;assert(n<=(k+2)/3&&4*n<=2*k);++ep_extract;}
   }
  }
 }
 // Endpoint I cyclic interval estimates require k>=41.
 for(I k=31;k<41;k++){I M=k*k+1;assert(spf[M]<P||spf[M]==M);}
 // The only odd middle endpoint orders below the uniform simple-rectification
 // range k>=249. All with least prime>=41 have k>=163.
 std::vector<I> small;
 for(I k=31;k<249;k+=2){I M=k*k+k+1;if(spf[M]>=P&&spf[M]!=M){small.push_back(k);if(spf[M]>=41)assert(k>=163);}}
 assert((small==std::vector<I>{47,63,129,171,183,195,213,225,227}));
 std::printf("orders %lld divisor rows %lld near-half exceptions %lld max M %lld\n",(long long)orders,(long long)rows,(long long)weak,(long long)weakmax);
 std::printf("triangle coarse %lld failures %lld refined %lld failures %lld augmented %lld min margin %lld\n",(long long)coarse_rows,(long long)coarse_bad,(long long)refined_rows,(long long)refined_bad,(long long)aug_rows,(long long)aug_margin);
 std::printf("endpoint nonfull %lld exact endpoint %lld cheap-extraction rows %lld; all overlap tests PASS\n",(long long)nonfull,(long long)ep_exact,(long long)ep_extract);
 std::printf("small odd II:");for(I k:small)std::printf(" %lld",(long long)k);std::printf("\nPASS\n");
}
