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
I T(I s){return s*(s+1)/2;}
I AQ(I c,I b){assert(c>=0&&b>=1);I t=c/b,r=c%b;return 1+(b-r)*T(t)+r*T(t+1);}
I uppera(I M,I h,I m){I B=std::min(h-1,(F(m)-1)/(M/h));return B<1?-1:isq(4*B-1)-1;}
I densityMin(I M){I m=isq(2*M-2)-2;while(2*F(m)<=M+1)++m;return m;}
I minm(I m0,I q,I a){I m=std::max(m0,isq(4*q*F(a))-2);while(F(m)<=q*F(a))++m;return m;}
I floor_div(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
I quad_min(I A,I L,I C,I lo,I hi){assert(lo<=hi);auto v=[&](I s){return A*s*s+L*s+C;};I ans=std::min(v(lo),v(hi));if(A>0){I x=floor_div(-L,2*A);for(I y:{x,x+1})if(lo<=y&&y<=hi)ans=std::min(ans,v(y));}return ans;}
std::vector<int> spf,capcache;
std::vector<I> primes(I h){std::vector<I> r;while(h>1){I l=spf[h];r.push_back(l);while(h%l==0)h/=l;}return r;}
I cap(I h){if(capcache[h])return capcache[h];I b=h;for(I r=h;r>1;){I l=spf[r];b=std::min(b,h/l*isq(4*l-5));while(r%l==0)r/=l;}return capcache[h]=b;}
I bound(I c,I h,I m,I a,I B=0,I primeQ=0){
 // a can be a lower origin count (the projection bound improves in a).
 I b=cap(h);if(spf[h]==h)b=isq(4*(h-std::max(F(a),B))-1);
 I v=primeQ?AQ(c,b):Q(c,b);
 for(I r=h;r>1;){I l=spf[r];while(r%l==0)r/=l;if(m>=10*(l-1)){I d=l-2-std::max(I(0),a-h/l);if(h==l)d=l-2-a*a/4;if(d<0)return std::numeric_limits<I>::max()/4;I e=std::min(c,d);v=std::max(v,(primeQ?AQ(c-e,h/l):Q(c-e,h/l))+e);}}
 return v;
}
int main(int argc,char**argv){
 I N=argc>1?atoll(argv[1]):2250000;spf.resize(N+1);capcache.resize(N+1);
 for(I i=2;i<=N;i++)if(!spf[i]){spf[i]=i;if(i*i<=N)for(I j=i*i;j<=N;j+=i)if(!spf[j])spf[j]=i;}
 I smallBoundary=0,bmargin=std::numeric_limits<I>::max();
 for(I M=77;M<std::min(N+1,I(23*23));M++)if(spf[M]==7){
  I r=M;while(r%7==0)r/=7;if(r==1)continue;
  I s=isq(M)+1;
  for(I C=T(s-1);C<=T(s)-2;C++){
   I b=std::min(C,M-C),best=std::numeric_limits<I>::min();assert(b>0);
   for(I t=b;t<M;t++){I q=(t+1)%(2*s+2)-1;I gap=4*(s+1)*b*(t-b+1)-(s-2)*(t*(t+2*s+6)+q*(2*s-q-2));best=std::max(best,gap);}
   ++smallBoundary;bmargin=std::min(bmargin,best);if(best<=0)printf("BOUNDARY %lld %lld %lld\n",(long long)M,(long long)C,(long long)best);assert(best>0);
  }
 }
 printf("small boundary %lld min gap %lld\n",(long long)smallBoundary,(long long)bmargin);fflush(stdout);
 I orders=0,rows=0,weak=0,weakclosed=0,compres=0,compcases=0,compbad=0,compmargin=std::numeric_limits<I>::max();
 I trirows=0,coarsebad=0,refined=0,refinedbad=0,augrows=0,augbad=0,augmargin=std::numeric_limits<I>::max();
 I epcoarse=0,epnonfull=0,ephalf=0,epbad=0,eprepair=0,epgap=std::numeric_limits<I>::max();
 for(I M=77;M<=N;M++){
  if(spf[M]!=7)continue;
  I rem7=M;while(rem7%7==0)rem7/=7;if(rem7==1)continue;
  ++orders;I k=isq(M),m0=densityMin(M),mmax=isq(4*M-5);assert(F(mmax-1)<M&&F(mmax)>=M);
  std::vector<I> ds{1};I rem=M;while(rem>1){I l=spf[rem],t=1;size_t old=ds.size();while(rem%l==0){rem/=l;t*=l;for(size_t i=0;i<old;i++)ds.push_back(ds[i]*t);}}
  bool epflag=false;
  for(I h:ds)if(h>1&&h<M){
   ++rows;I l=spf[h],q=M/h,primeQ=(spf[q]==q),c=std::max(I(0),m0/2-2-isq(m0*m0/q));
   if(bound(c,h,m0,0,0,primeQ)<q){
    ++weak;bool nonfull=false;
    for(I a=0;F(a)<h;a++){I m=minm(m0,q,a);if(m>mmax)break;I c0=std::max(I(0),m/2-1-a);if(bound(c0,h,m,a,0,primeQ)<q){nonfull=true;break;}}
    if(!nonfull){++weakclosed;}
    else if(h!=l){
     ++compres;I B=(h+1)/2,b=cap(h);
     for(I m=m0;m<=mmax;m++){
      I amax=uppera(M,h,m),s0=m/2-1;if(s0>k-1)continue;assert(0<=amax&&amax<s0);
      I A=B-2*b,L=2*b*B-2*B*amax-2*b,C=4*b*B+B*amax*amax-2*b*B*amax-4*b;
      if(quad_min(A,L,C,s0,k-1)>=0)continue;
      bool dedupPass=false;
      for(I l2:primes(h))if(m>=10*(l2-1)){
       I aa=amax+l2-2,bb=h/l2;
       if(aa<=s0 && quad_min(B-2*bb,2*bb*B-2*B*aa-2*bb,4*bb*B+B*aa*aa-2*bb*B*aa-4*bb,s0,k-1)>=0){dedupPass=true;break;}
      }
      if(dedupPass)continue;
      for(I w=0;w<=amax;w++)for(I s=s0;s<=k-1;s++){
       I z=bound(s-w,h,m,w,0,primeQ);if(z>=q)continue;
       ++compcases;I gap=std::max(F(w),B)*z-(1+s*(s+1)/2);compmargin=std::min(compmargin,gap);
       if(gap<0){if(compbad++<100)printf("COMP %lld %lld m%lld w%lld s%lld z%lld B%lld gap%lld\n",(long long)M,(long long)h,(long long)m,(long long)w,(long long)s,(long long)z,(long long)B,(long long)gap);}
      }
     }
    }else{
     I B=(h+1)/2,b=isq(4*(h-B)-1);
     for(I m=m0;m<=mmax;m++){
      I amax=uppera(M,h,m),s0=m/2-1;if(s0>k-1)continue;assert(0<=amax&&amax<s0);++trirows;
      I A=B-2*b,L=2*b*B-2*B*amax-2*b,C=4*b*B+B*amax*amax-2*b*B*amax-4*b;
      if(quad_min(A,L,C,s0,k-1)>=0)continue;
      bool dedupPass=false;
      for(I l2:primes(h))if(m>=10*(l2-1)){
       I aa=amax+l2-2,bb=h/l2;
       if(aa<=s0 && quad_min(B-2*bb,2*bb*B-2*B*aa-2*bb,4*bb*B+B*aa*aa-2*bb*B*aa-4*bb,s0,k-1)>=0){dedupPass=true;break;}
      }
      if(dedupPass)continue;
      ++coarsebad;
      for(I w=1;w<=amax;w++){
       I B0=std::max(T(w)+1,B);if(B0>=h)continue;if(w<63&&(I(1)<<w)<B0)continue;
       I b0=isq(4*(h-B0)-1);
       for(I s=s0;s<=k-1;s++){
        I cc=s-w,z=bound(cc,h,m,w,B0,primeQ);
        ++refined;I target=1+s*(s+1)/2;if(B0*z>=target)continue;++refinedbad;
        for(I Lmax=1;Lmax<=std::min(cc,b0);Lmax++){
         ++augrows;I v=B0*(primeQ?AQ(cc,Lmax):Q(cc,Lmax));if(Lmax>=2)v+=std::min(h-B0,Lmax-1)*((primeQ?AQ(cc-Lmax,Lmax):Q(cc-Lmax,Lmax))+Lmax-2);
         I gap=v-target;
         if(gap<0){
          // Condition on actual second largest bin. Interior of both yields
          // an additional CD lift beyond the single-bin interior count.
          I best=std::numeric_limits<I>::max();
          if(cc==Lmax)best=gap;
          for(I L2=1;L2<=std::min(Lmax,cc-Lmax);L2++){
           auto Q0=[&](I n,I b){return primeQ?AQ(n,b):Q(n,b);};
           I z=std::max(Q0(cc,Lmax),Q0(cc-Lmax,L2)+Lmax);
           I v2=B0*z;
           if(Lmax>=2){I d1=std::min(h-B0,Lmax-1);v2+=d1*(Q0(cc-Lmax,L2)+Lmax-2);
            if(L2>=2){I d2=std::min(h-B0,Lmax+L2-2)-d1;v2+=d2*(Q0(cc-Lmax-L2,L2)+Lmax+L2-4);}}
           best=std::min(best,std::max(gap,v2-target));
          }
          gap=best;
         }
         augmargin=std::min(augmargin,gap);if(gap<0){if(augbad++<100)printf("PRIME %lld %lld m%lld w%lld s%lld L%lld B%lld gap%lld\n",(long long)M,(long long)h,(long long)m,(long long)w,(long long)s,(long long)Lmax,(long long)B0,(long long)gap);}
        }
       }
      }
     }
    }
   }
   I me=std::min(2*k,mmax),ae=uppera(M,h,me),ce=std::max(I(0),k-1-ae);
   if(bound(ce,h,2*k-1,0,0,primeQ)>=q)continue;
   ++epcoarse;I lower=q;
   for(I m=2*k-1;m<=2*k;m++)if(m0<=m&&m<=mmax)for(I a=0;a<=uppera(M,h,m);a++)lower=std::min(lower,bound(std::max(I(0),k-1-a),h,m,a,0,primeQ));
   if(lower>=q)continue;
   ++epnonfull;
   if(2*lower<=q+1){++ephalf;epflag=true;}
  }
  if(epflag){
   // All original proper H: each half may have a different lifted period P>=H.
   for(I H:ds)if(H>1&&H<M){I qH=M/H;
    for(I m=2*k-1;m<=2*k;m++)if(m0<=m&&m<=mmax){
     for(I a=0;a<=uppera(M,H,m);a++)for(I s=k-1;s<=k+1;s++)if(k-1<=m-s&&m-s<=k+1){
      auto projmin=[&](I sz,I w){
       I lower=qH;
       for(I P:ds)if(P<M&&P%H==0){I q=M/P,lo=q;
        if(P==H)lo=std::min(q,bound(sz-w,H,m,a,0,spf[q]==q));
        else for(I ap=a;ap<=uppera(M,P,m);ap++)lo=std::min(lo,bound(std::max(I(0),sz-ap),P,m,ap,0,spf[q]==q));
        lower=std::min(lower,lo*(P/H));
       }
       return lower;
      };
      for(I w1=0;w1<=std::min(a,s);w1++)for(I w2=0;w2<=std::min(a-w1,m-s);w2++){
       if(spf[H]==H&&(T(w1)+1>=H||T(w2)+1>=H))continue;
       ++eprepair;I gap=projmin(s,w1)+projmin(m-s,w2)-qH-1;epgap=std::min(epgap,gap);
       if(gap<=0){if(epbad++<100)printf("EP %lld H%lld m%lld a%lld s%lld w1%lld w2%lld gap%lld\n",(long long)M,(long long)H,(long long)m,(long long)a,(long long)s,(long long)w1,(long long)w2,(long long)gap);}
      }
     }
    }
   }
  }
 }
 #define L(x) (long long)(x)
 printf("orders %lld divisors %lld coarse weak %lld refined closed %lld composite residual %lld cases %lld bad %lld min gap %lld\n",L(orders),L(rows),L(weak),L(weakclosed),L(compres),L(compcases),L(compbad),L(compmargin));
 printf("triangle coarse %lld needs refinement %lld refined %lld needs augmented %lld augmented %lld bad %lld min gap %lld\n",L(trirows),L(coarsebad),L(refined),L(refinedbad),L(augrows),L(augbad),L(augmargin));
 printf("endpoint coarse nonfull %lld refined nonfull %lld individual half exceptions %lld paired repairs %lld bad %lld min gap %lld\n",L(epcoarse),L(epnonfull),L(ephalf),L(eprepair),L(epbad),L(epgap));
 assert(compbad==0&&augbad==0&&epbad==0);
}
