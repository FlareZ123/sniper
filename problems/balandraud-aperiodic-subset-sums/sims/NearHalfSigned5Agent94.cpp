// Exact finite least-prime-5 near-half certificate. Agent 94.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <set>
#include <vector>
using I=int64_t;
I isq(I n){assert(n>=0);I r=std::sqrt((long double)n);while((r+1)*(r+1)<=n)++r;while(r*r>n)--r;return r;}
I F(I m){assert(m>=0);return 1+(m+1)*(m+1)/4;}
I T(I a){return a*(a+1)/2;}
I Q(I c,I b){assert(c>=0&&b>=1);I t=c/b,r=c%b;return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1);}
I amax(I M,I h,I m){I B=std::min(h-1,(F(m)-1)/(M/h));return B<1?-1:isq(4*B-1)-1;}
I at(I h){return (isq(8*h-15)-1)/2;}
I cap(I M,I h,I l,I m){I a=amax(M,h,m);return h==l?std::min(a,at(h)):a;}
I smin_for(I M,I m){I k=isq(M);return m==2*k-1&&M!=k*k+1?k-1:m/2-1;}
bool bal(I M,I m){return m<=2*isq(M)-2&&M%125!=0;}
I capbal(I M,I h,I l,I m){I a=cap(M,h,l,m);if(bal(M,m)){if(M/h==5)a=std::min(a,(amax(M,h,m)+3)/2);if(h==25&&M%25==0)a=std::min(a,(amax(M,h,m)+1)/2);}return a;}
I projactual(I c,I h,I l,I m,I a,I origin=-1);
I proj(I c,I h,I l,I m){I z=Q(c,(h/l*isq(4*l-5)+1)/2);if(m>=8*(l-1)){I e=std::min(c,l-2);z=std::max(z,Q(c-e,(h/l+1)/2)+e);}return z;}
I projactual(I c,I h,I l,I m,I a,I origin){I z=proj(c,h,l,m);if(h==5&&(a==2||origin==2))z=std::max(z,Q(c,1));return z;}
I floor_div(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
I quad_min(I A,I L,I C,I lo,I hi){auto v=[=](I s){return A*s*s+L*s+C;};I ans=std::min(v(lo),v(hi));if(A>0){I x=floor_div(-L,2*A);for(I y:{x,x+1})if(lo<=y&&y<=hi)ans=std::min(ans,v(y));}return ans;}
bool coarse(I h,I l,I m,I a,I s0,I s1){if(s0>s1)return true;I B=(h+1)/2,b=(h/l*isq(4*l-5)+1)/2;
 if(a<s0){I A=B-2*b,L=2*b*B-2*B*a-2*b,C=4*b*B+B*a*a-2*b*B*a-4*b;if(quad_min(A,L,C,s0,s1)>=0)return true;}
 if(m>=8*(l-1)){I e=l-2,d=a+e;b=(h/l+1)/2;if(d<s0){I A=B-2*b,L=2*b*B-2*B*d-2*b,C=4*b*B*(1+e)+B*d*d-2*b*B*d-4*b;if(quad_min(A,L,C,s0,s1)>=0)return true;}}
 return false;
}
int main(){constexpr I N=9000000;std::vector<int> spf(N+1);for(I i=2;i<=N;i++)if(!spf[i]){spf[i]=i;if(i*i<=N)for(I j=i*i;j<=N;j+=i)if(!spf[j])spf[j]=i;}
 I orders=0,rows=0,weak=0,coarse_rows=0,refined_rows=0,aug_rows=0,aug_min=1000000,genchecks=0,overrows=0,pairrows=0,pairmargin=1000000;std::set<I> overorders;
 for(I M=25;M<=N;M+=5){if(spf[M]<5)continue;I n=M;while(n%5==0)n/=5;if(n==1)continue;
  ++orders;I k=isq(M),m0=isq(2*M-2)-2;while(2*F(m0)<=M+1)++m0;I mmax=isq(4*M-5);
  std::vector<I> ds{1};I rem=M;while(rem>1){I l=spf[rem],t=1;size_t old=ds.size();while(rem%l==0){rem/=l;t*=l;for(size_t i=0;i<old;i++)ds.push_back(ds[i]*t);}}
  for(I h:ds)if(h>1&&h<M){++rows;I l=spf[h],q=M/h,c=std::max(I(0),m0/2-2-isq(m0*m0/q)),z=proj(c,h,l,m0);
   for(I m=m0;m<=std::min(I(29),mmax);m++){++genchecks;assert(smin_for(M,m)>capbal(M,h,l,m));}
   if(z<q){++weak;I aa=cap(M,h,l,mmax),smin=m0/2-1;
    if(!coarse(h,l,m0,aa,smin,k-1))for(I m=m0;m<=mmax;m++){
      I a0=capbal(M,h,l,m),s0=smin_for(M,m);if(s0>k-1)continue;++coarse_rows;
      if(proj(std::max(I(0),s0-a0),h,l,m)>=q||coarse(h,l,m,a0,s0,k-1))continue;
      for(I s=s0;s<=k-1;s++)for(I a=0;a<=std::min(s,a0);a++){
        I B=std::max((h+1)/2,F(a));if(h==l)B=std::max((h+1)/2,T(a)+1);
        if(h==l&&a<63&&(I(1)<<a)<B)continue;
        I cc=s-a, b=(h/l*isq(4*l-5)+1)/2,z0=projactual(cc,h,l,m,a);
        if(h==l){I t=isq(4*(h-B)-1)+1;if(4*(a+t)<=m){b=std::min(b,t/2);z0=std::max(z0,Q(cc,b));}if(m>=8*(h-1)&&a<=h-1){I e=std::min(cc,h-1-a);z0=std::max(z0,Q(cc-e,1)+e);}}
        ++refined_rows;if(z0>=q||B*z0>=T(s)+1)continue;
        assert(h==7&&a==2&&B==4&&b==2&&cc>=2);
        for(I L:{1,2}){I g=B*Q(cc,L)+(L==2?Q(cc-2,2):0)-T(s)-1;++aug_rows;aug_min=std::min(aug_min,g);assert(g>=0);}
      }
    }
   }
   I me=std::min(2*k,mmax),ae=cap(M,h,l,me),ce=std::max(I(0),k-1-ae),le=proj(ce,h,l,2*k-1);
   if(2*le<=q+1){++overrows;overorders.insert(M);}
  }
 }
 // Enumerate both period lifts independently on the finitely many residual orders.
 for(I M:overorders){I k=isq(M),m0=isq(2*M-2)-2;while(2*F(m0)<=M+1)++m0;I mmax=isq(4*M-5);
  std::vector<I> ds;for(I h=5;h<M;h++)if(M%h==0)ds.push_back(h);
  for(I m:{2*k-1,2*k})if(m0<=m&&m<=mmax){
   std::vector<std::pair<I,I>> sizes=m==2*k-1?std::vector<std::pair<I,I>>{{k-1,k}}:std::vector<std::pair<I,I>>{{k,k},{k-1,k+1}};
   for(auto [s,t]:sizes)for(I h:ds)for(I p1:ds)if(p1%h==0)for(I p2:ds)if(p2%h==0){I q=M/h,l1=spf[p1],l2=spf[p2];
    for(I a1=0;a1<=std::min(s-1,cap(M,p1,l1,m));a1++)for(I a2=0;a2<=std::min(t-1,cap(M,p2,l2,m));a2++){
     bool same=p1==h&&p2==h;if(same&&a1+a2>amax(M,h,m))continue;
     I origin=same?a1+a2:-1;
     I b1=(p1/h)*std::min(M/p1,projactual(s-a1,p1,l1,m,a1,origin));
     I b2=(p2/h)*std::min(M/p2,projactual(t-a2,p2,l2,m,a2,origin));
     I g=b1+b2-q-2;++pairrows;pairmargin=std::min(pairmargin,g);assert(g>=0);
    }
   }
  }
 }
 for(I s=6;s<=12;s++){I b=(s*s-3*s+6)/2;assert(b*(12*b-4*s*s+16)-(s-2)*(s-1)*(s-1)>0);assert(24*b-4*s*s+16>0);}
 for(I s:{19,23}){I b=(s*s-5*s+6)/2;assert(b*(12*b-4*s*s+16)-(s-2)*(s-1)*(s-1)>0);assert(24*b-4*s*s+16>0);}
 printf("orders %lld rows %lld weak %lld coarse %lld refined %lld augment %lld min gap %lld generation %lld\n",(long long)orders,(long long)rows,(long long)weak,(long long)coarse_rows,(long long)refined_rows,(long long)aug_rows,(long long)aug_min,(long long)genchecks);
 printf("overlap coarse residual %lld orders %zu exact pairs %lld min gap %lld\n",(long long)overrows,overorders.size(),(long long)pairrows,(long long)pairmargin);puts("PASS");
}
