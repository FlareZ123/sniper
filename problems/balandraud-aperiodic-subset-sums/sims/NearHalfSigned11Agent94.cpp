// Exact near-half projection and triangle certificate. Agent 94.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <map>
#include <vector>
using I=int64_t;
I isq(I n){assert(n>=0);I r=std::sqrt((long double)n);while((r+1)*(r+1)<=n)++r;while(r*r>n)--r;return r;}
I F(I m){assert(m>=0);return 1+(m+1)*(m+1)/4;}
I T(I a){return a*(a+1)/2;}
I Q(I c,I b){assert(c>=0&&b>=1);I t=c/b,r=c%b;return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1);}
I amax(I M,I h,I m){I B=std::min(h-1,(F(m)-1)/(M/h));return B<1?-1:isq(4*B-1)-1;}
I at(I h){return (isq(8*h-15)-1)/2;}
I proj(I c,I h,I l,I m){I z=Q(c,(h/l*isq(4*l-5)+1)/2);if(m>=8*(l-1)){I e=std::min(c,l-2);z=std::max(z,Q(c-e,(h/l+1)/2)+e);}return z;}
I floor_div(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
I quad_min(I A,I L,I C,I lo,I hi){auto v=[=](I s){return A*s*s+L*s+C;};I ans=std::min(v(lo),v(hi));if(A>0){I x=floor_div(-L,2*A);for(I y:{x,x+1})if(lo<=y&&y<=hi)ans=std::min(ans,v(y));}return ans;}
int main(){
 constexpr I P=11,N=9000000;std::vector<int> spf(N+1);for(I i=2;i<=N;i++)if(!spf[i]){spf[i]=i;if(i*i<=N)for(I j=i*i;j<=N;j+=i)if(!spf[j])spf[j]=i;}
 I orders=0,rows=0,weak=0,weakmax=0,comp=0,compchecks=0,compbad=0,coarse_rows=0,coarse_bad=0,refined_rows=0,refined_bad=0,aug_rows=0,aug_bad=0,aug_margin=std::numeric_limits<I>::max(),overbad=0,nonfull=0,ep_exact=0,ep_extract=0,ep_bad=0;
 std::map<I,I> comp_hist,over_hist,aug_hist,ep_hist;
 for(I M=P*P;M<=N;M++){
  if(spf[M]<P||spf[M]==M)continue;
  ++orders;I k=isq(M),m0=isq(2*M-2)-2;while(2*F(m0)<=M+1)++m0;I mmax=isq(4*M-5);
  std::vector<I> ds{1};I rem=M;while(rem>1){I l=spf[rem],t=1;size_t old=ds.size();while(rem%l==0){rem/=l;t*=l;for(size_t i=0;i<old;i++)ds.push_back(ds[i]*t);}}
  for(I h:ds)if(h>1&&h<M){++rows;I l=spf[h],q=M/h,c=std::max(I(0),m0/2-2-isq(m0*m0/q));I z=proj(c,h,l,m0);
   if(z<q){++weak;weakmax=M;
    if(h!=l){++comp;for(I m=m0;m<=mmax;m++){++compchecks;I cc=std::max(I(0),m/2-1-amax(M,h,m));if(proj(cc,h,l,m)<q){++compbad;comp_hist[h]++;}}}
    else{
     I b=(isq(4*h-5)+1)/2,B=(h+1)/2;
     for(I m=m0;m<=mmax;m++){
      I a0=std::min(amax(M,h,m),at(h)),s0=m/2-1;if(s0>k-1)continue;
      assert(0<=a0&&a0<s0);++coarse_rows;
      I A=B-2*b,L=2*b*B-2*B*a0-2*b,C=4*b*B+B*a0*a0-2*b*B*a0-4*b;
      if(quad_min(A,L,C,s0,k-1)>=0)continue;
      ++coarse_bad;
      for(I a=1;a<=a0;a++){
       I B0=std::max(T(a)+1,B);assert(B0<h);
       if(a<63&&(I(1)<<a)<B0)continue;
       I t=isq(4*(h-B0)-1)+1,b0=b;
       if(4*(a+t)<=m)b0=std::min(b0,t/2);
       for(I s=s0;s<=k-1;s++){
        I cc=s-a,z0=Q(cc,b0);
        if(m>=8*(h-1)){if(h-1-a<0)continue;I e=std::min(cc,h-1-a);z0=std::max(z0,Q(cc-e,1)+e);}
        ++refined_rows;I target=T(s)+1;if(B0*z0>=target)continue;++refined_bad;
        for(I maxbin=1;maxbin<=std::min(cc,b0);maxbin++){
         ++aug_rows;I v=B0*Q(cc,maxbin);if(maxbin>=2)v+=std::min(h-B0,maxbin-1)*(Q(cc-maxbin,maxbin)+maxbin-2);
         I gap=v-target;aug_margin=std::min(aug_margin,gap);if(gap<0){++aug_bad;aug_hist[h]++;}
        }
       }
      }
     }
    }
   }
   I me=std::min(2*k,mmax),ae=amax(M,h,me);if(h==l)ae=std::min(ae,at(h));I ce=std::max(I(0),k-1-ae),le=proj(ce,h,l,2*k-1);
   if(2*le<=q+1){++overbad;over_hist[h]++;}
   if(le<q){++nonfull;if(M==k*k+1||M==k*k+k+1||M==k*(k+2)){++ep_exact;ep_hist[h]++;if(h!=l){++ep_bad;continue;}I n=isq(4*h-5)+1;if(M==k*k+1){++ep_extract;if(!(n<=k-1&&4*n<=2*k-1)){++ep_bad;}}if(M==k*k+k+1&&k%2==1){++ep_extract;if(!(n<=(k+2)/3&&4*n<=2*k)){++ep_bad;}}}}
  }
 }
 assert(compbad==0&&refined_bad==0&&aug_bad==0&&overbad==0&&ep_bad==0);
 for(I k=11;k<24;k++){I M=k*k+1;if(k%2==0)assert(spf[M]<P||spf[M]==M);}
 for(I k=11;k<20;k++){I M=k*k+1;if(k%2==0)assert(spf[M]<P||spf[M]==M);}
 for(I k=11;k<19;k++){I M=k*k+k+1;if(k%2==1)assert(spf[M]<P||spf[M]==M);}
 {I s=12,b=57;assert(b*(12*b-4*s*s+16)-(s-2)*(s-1)*(s-1)>0);}
 printf("P %lld orders %lld rows %lld weak %lld max %lld composite %lld checks %lld bad %lld\n",(long long)P,(long long)orders,(long long)rows,(long long)weak,(long long)weakmax,(long long)comp,(long long)compchecks,(long long)compbad);
 printf("triangle coarse %lld failures %lld refined %lld failures %lld\n",(long long)coarse_rows,(long long)coarse_bad,(long long)refined_rows,(long long)refined_bad);
 printf("overbad %lld; nonfull %lld; exact endpoint %lld extraction %lld bad %lld\n",(long long)overbad,(long long)nonfull,(long long)ep_exact,(long long)ep_extract,(long long)ep_bad);
 auto pr=[](const char*n,const std::map<I,I>&m){printf("%s %zu:",n,m.size());for(auto[h,c]:m)printf(" %lld:%lld",(long long)h,(long long)c);puts("");};pr("comp",comp_hist);pr("over",over_hist);pr("aug",aug_hist);pr("endpoint",ep_hist);puts("PASS");
}
