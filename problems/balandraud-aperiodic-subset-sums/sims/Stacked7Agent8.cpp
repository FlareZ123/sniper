#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <vector>
using I=int64_t;
I isq(I n){assert(n>=0);I r=sqrtl((long double)n);while((r+1)*(r+1)<=n)++r;while(r*r>n)--r;return r;}
I F(I m){assert(m>=0);return 1+(m+1)*(m+1)/4;}
I T(I s){return s*(s+1)/2;}
I g(I n,bool pr){return pr?T(n):F(n)-1;}
I Q(I c,I b,bool pr=false){assert(c>=0&&b>=1);I t=c/b,r=c%b;return 1+(b-r)*g(t,pr)+r*g(t+1,pr);}
// Known quotient-bin multiplicities v (possibly truncated by interior restrictions),
// with remaining total c and unknown multiplicities <= b. Nested layers have
// decreasing residual heights; balanced residual counts minimize the convex sum.
I stack(I c,I b,const std::vector<I>&v,bool pr){
 assert(c>=0&&b>=1); I t=c/b,r=c%b,n=b;for(I x:v){assert(x>=0);n=std::max(n,x);}
 // Sum piecewise-constant heights, rather than looping to a large b.
 std::vector<I> cuts{0,r,b,n};for(I x:v)cuts.push_back(x);std::sort(cuts.begin(),cuts.end());
 I z=1;for(size_t i=1;i<cuts.size();i++){I j=cuts[i-1],len=cuts[i]-j;if(!len)continue;I h=j<b?t+(j<r):0;for(I x:v)h+=(j<x);z+=len*g(h,pr);}return z;
}
I uppera(I M,I h,I m){I B=std::min(h-1,(F(m)-1)/(M/h));return B<1?-1:isq(4*B-1)-1;}
I densityMin(I M){I m=isq(2*M-2)-2;while(2*F(m)<=M+1)++m;return m;}
I minm(I m0,I q,I a){I m=std::max(m0,isq(4*q*F(a))-2);while(F(m)<=q*F(a))++m;return m;}
I floor_div(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
I quad_min(I A,I L,I C,I lo,I hi){assert(lo<=hi);auto v=[&](I s){return A*s*s+L*s+C;};I ans=std::min(v(lo),v(hi));if(A>0){I x=floor_div(-L,2*A);for(I y:{x,x+1})if(lo<=y&&y<=hi)ans=std::min(ans,v(y));}return ans;}
std::vector<int> spf,capcache;
std::vector<I> primes(I h){std::vector<I> r;while(h>1){I l=spf[h];r.push_back(l);while(h%l==0)h/=l;}return r;}
I cap(I h){if(capcache[h])return capcache[h];I b=h;for(I r=h;r>1;){I l=spf[r];b=std::min(b,h/l*isq(4*l-5));while(r%l==0)r/=l;}return capcache[h]=b;}
I bound(I c,I h,I m,I a,I B=0,bool primeQ=false){
 I b=cap(h);if(spf[h]==h)b=isq(4*(h-std::max(F(a),B))-1);
 I v=Q(c,b,primeQ);
 for(I r=h;r>1;){I l=spf[r];while(r%l==0)r/=l;if(m>=10*(l-1)){I d=l-2-std::max(I(0),a-h/l);if(h==l)d=l-2-a*a/4;if(d<0)return std::numeric_limits<I>::max()/4;I e=std::min(c,d);v=std::max(v,Q(c-e,h/l,primeQ)+e);}}
 return v;
}
I rect(I B,I b,I a,I lo,I hi){return quad_min(B-2*b,2*b*B-2*B*a-2*b,4*b*B+B*a*a-2*b*B*a-4*b,lo,hi);}
int main(int argc,char**argv){
 I N=argc>1?atoll(argv[1]):2250000;spf.resize(N+1);capcache.resize(N+1);
 for(I i=2;i<=N;i++)if(!spf[i]){spf[i]=i;if(i*i<=N)for(I j=i*i;j<=N;j+=i)if(!spf[j])spf[j]=i;}
 I sb=0,bmargin=999999999;
 for(I M=77;M<std::min(N+1,I(23*23));M++)if(spf[M]==7){I r=M;while(r%7==0)r/=7;if(r==1)continue;I s=isq(M)+1;for(I C=T(s-1);C<=T(s)-2;C++){I b=std::min(C,M-C),best=-999999999;assert(b>0);for(I t=b;t<M;t++){I q=(t+1)%(2*s+2)-1;I gap=4*(s+1)*b*(t-b+1)-(s-2)*(t*(t+2*s+6)+q*(2*s-q-2));best=std::max(best,gap);}++sb;bmargin=std::min(bmargin,best);assert(best>0);}}
 printf("small boundary %lld margin %lld\n",(long long)sb,(long long)bmargin);
 I orders=0,rows=0,weak=0,weakclosed=0,comprows=0,compcases=0,compmargin=999999999;
 I trirows=0,rectfail=0,refined=0,need=0,aug=0,oldonebad=0,newonebad=0,depthbad=0,twobad=0,amin=999999999,oldmin=999999999,newgain=0;
 I epcoarse=0,epnonfull=0,ephalf=0,eprepair=0,epgap=999999999;
 for(I M=77;M<=N;M++){
  if(spf[M]!=7)continue;
  I rem7=M;while(rem7%7==0)rem7/=7;if(rem7==1)continue;
  ++orders;I k=isq(M),m0=densityMin(M),mmax=isq(4*M-5);assert(F(mmax-1)<M&&F(mmax)>=M);
  std::vector<I> ds{1};I rem=M;while(rem>1){I l=spf[rem],t=1;size_t old=ds.size();while(rem%l==0){rem/=l;t*=l;for(size_t i=0;i<old;i++)ds.push_back(ds[i]*t);}}
  bool epflag=false;
  for(I h:ds)if(h>1&&h<M){
   ++rows;I l=spf[h],q=M/h,c=std::max(I(0),m0/2-2-isq(m0*m0/q));bool pr=spf[q]==q;
   if(bound(c,h,m0,0,0,pr)<q){
    ++weak;bool nonfull=false;
    for(I a=0;F(a)<h;a++){I m=minm(m0,q,a);if(m>mmax)break;I c0=std::max(I(0),m/2-1-a);if(bound(c0,h,m,a,0,pr)<q){nonfull=true;break;}}
    if(!nonfull)++weakclosed;
    else{
     bool hp=h==l;if(!hp)++comprows; I B=(h+1)/2,b=hp?isq(4*(h-B)-1):cap(h);
     for(I m=m0;m<=mmax;m++){
      I amax=uppera(M,h,m),s0=m/2-1;if(s0>k-1)continue;assert(0<=amax&&amax<s0);if(hp)++trirows;
      if(rect(B,b,amax,s0,k-1)>=0)continue;
      bool dedupPass=false;for(I l2:primes(h))if(m>=10*(l2-1)){I aa=amax+l2-2,bb=h/l2;if(aa<=s0&&rect(B,bb,aa,s0,k-1)>=0){dedupPass=true;break;}}
      if(dedupPass)continue;
      if(hp)++rectfail;
      for(I w=hp?1:0;w<=amax;w++){
       I B0=std::max(hp?T(w)+1:F(w),B);if(hp&&(B0>=h||(w<63&&(I(1)<<w)<B0)))continue;
       I b0=hp?isq(4*(h-B0)-1):b;
       for(I s=s0;s<=k-1;s++){
        I cc=s-w,z=bound(cc,h,m,w,hp?B0:0,pr),target=T(s)+1;
        if(!hp){if(z>=q)continue;++compcases;I gap=B0*z-target;compmargin=std::min(compmargin,gap);assert(gap>=0);continue;}
        ++refined;if(B0*z>=target)continue;++need;
        for(I L1=1;L1<=std::min(cc,b0);L1++){
         ++aug;I old=B0*Q(cc,L1,pr);if(L1>=2)old+=std::min(h-B0,L1-1)*(Q(cc-L1,L1,pr)+L1-2);if(old<target){++oldonebad;I oldbest=999999999;if(cc==L1)oldbest=old;
          for(I L2=1;L2<=std::min(L1,cc-L1);L2++){
           I oz=std::max(Q(cc,L1,pr),Q(cc-L1,L2,pr)+L1),ov=B0*oz;
           if(L1>=2){I d1=std::min(h-B0,L1-1);ov+=d1*(Q(cc-L1,L2,pr)+L1-2);
            if(L2>=2){I d2=std::min(h-B0,L1+L2-2)-d1;ov+=d2*(Q(cc-L1-L2,L2,pr)+L1+L2-4);}}
           oldbest=std::min(oldbest,std::max(old,ov));
          }
          assert(oldbest>=target);oldmin=std::min(oldmin,oldbest-target);
         }else oldmin=std::min(oldmin,old-target);
         I val=B0*stack(cc-L1,L1,{L1},pr);if(L1>=2)val+=std::min(h-B0,L1-1)*stack(cc-L1,L1,{L1-2},pr);
         assert(val>=old);newgain=std::max(newgain,val-old);
         if(val<target){++newonebad;
          I prev=0,vdeep=B0*stack(cc-L1,L1,{L1},pr);
          for(I d=1;2*d<=L1;d++){I gain=std::min(h-B0,d*(L1-d));vdeep+=(gain-prev)*stack(cc-L1,L1,{L1-2*d},pr);prev=gain;}
          assert(vdeep>=val);val=vdeep;
         }
         if(val<target){++depthbad;I best=999999999;if(cc==L1)best=val;
          for(I L2=1;L2<=std::min(L1,cc-L1);L2++){
           I rem=cc-L1-L2;I z=stack(rem,L2,{L1,L2},pr),v2=B0*z;
           if(L1>=2){I d1=std::min(h-B0,L1-1);v2+=d1*stack(rem,L2,{L1-2,L2},pr);if(L2>=2){I d2=std::min(h-B0,L1+L2-2)-d1;v2+=d2*stack(rem,L2,{L1-2,L2-2},pr);}}
           best=std::min(best,std::max(val,v2));
          }
          val=best;if(val<target){++twobad;if(twobad<=20)printf("FAIL M%lld h%lld m%lld w%lld s%lld L%lld gap%lld\n",(long long)M,(long long)h,(long long)m,(long long)w,(long long)s,(long long)L1,(long long)(val-target));}
         }
         amin=std::min(amin,val-target);
        }
       }
      }
     }
    }
   }
   I me=std::min(2*k,mmax),ae=uppera(M,h,me),ce=std::max(I(0),k-1-ae);
   if(bound(ce,h,2*k-1,0,0,pr)>=q)continue;
   ++epcoarse;I lower=q;for(I m=2*k-1;m<=2*k;m++)if(m0<=m&&m<=mmax)for(I a=0;a<=uppera(M,h,m);a++)lower=std::min(lower,bound(std::max(I(0),k-1-a),h,m,a,0,pr));if(lower>=q)continue;++epnonfull;if(2*lower<=q+1){++ephalf;epflag=true;}
  }
  if(epflag)for(I H:ds)if(H>1&&H<M){I qH=M/H;for(I m=2*k-1;m<=2*k;m++)if(m0<=m&&m<=mmax)for(I a=0;a<=uppera(M,H,m);a++)for(I s=k-1;s<=k+1;s++)if(k-1<=m-s&&m-s<=k+1){
   auto projmin=[&](I sz,I w){I lower=qH;for(I P:ds)if(P<M&&P%H==0){I q=M/P,lo=q;if(P==H)lo=std::min(q,bound(sz-w,H,m,a,0,spf[q]==q));else for(I ap=a;ap<=uppera(M,P,m);ap++)lo=std::min(lo,bound(std::max(I(0),sz-ap),P,m,ap,0,spf[q]==q));lower=std::min(lower,lo*(P/H));}return lower;};
   // Precompute independent period lifts for each half size and origin occupancy.
   std::vector<I> left,right;for(I w=0;w<=std::min(a,s);w++)left.push_back(projmin(s,w));for(I w=0;w<=std::min(a,m-s);w++)right.push_back(projmin(m-s,w));
   for(I w1=0;w1<=std::min(a,s);w1++)for(I w2=0;w2<=std::min(a-w1,m-s);w2++){if(spf[H]==H&&(T(w1)+1>=H||T(w2)+1>=H))continue;++eprepair;I gap=left[w1]+right[w2]-qH-1;epgap=std::min(epgap,gap);assert(gap>0);}
  }}
 }
 #define L(x) (long long)(x)
 printf("orders %lld divisors %lld coarse weak %lld refined closed %lld composite residual %lld cases %lld margin %lld\n",L(orders),L(rows),L(weak),L(weakclosed),L(comprows),L(compcases),L(compmargin));
 printf("prime rectangles %lld failed %lld refined %lld needs aug %lld aug %lld old one-bin bad %lld new one-bin bad %lld depth one-bin bad %lld two-bin bad %lld new margin %lld old exact margin %lld max gain %lld\n",L(trirows),L(rectfail),L(refined),L(need),L(aug),L(oldonebad),L(newonebad),L(depthbad),L(twobad),L(amin),L(oldmin),L(newgain));
 printf("endpoint coarse %lld nonfull %lld half exceptions %lld paired %lld margin %lld\n",L(epcoarse),L(epnonfull),L(ephalf),L(eprepair),L(epgap));assert(twobad==0);
}
