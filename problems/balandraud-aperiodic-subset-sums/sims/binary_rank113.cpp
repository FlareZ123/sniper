// Exact finite scalar certificate for the exponent-independent binary-rank cutoff.
// g++ -O3 -std=c++17 binary_rank113.cpp -o rank113 && ./rank113
// Keep assertions enabled. All square roots corrected by exact integers.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using I=int64_t;
I F(I m){assert(m>=0);return 1+(m+1)*(m+1)/4;}
I isqrt(I n){assert(n>=0);I x=sqrt((long double)n);while((x+1)*(x+1)<=n)++x;while(x*x>n)--x;return x;}
I csqrt(I n){I x=isqrt(n);return x+(x*x<n);}
I Q(I c,I L){assert(c>=0&&L>=1);I t=c/L,r=c%L;return 1+(L-r)*(F(t)-1)+r*(F(t+1)-1);}
I D(I h,I m,I d){return 4*h+(m-d)*(m-d)+2*h*(m-d)-m*m-2*m-4;}
vector<I> divisors(I M){vector<I> d{1};for(I p=2;p*p<=M;++p){if(M%p)continue;I power=1,n=d.size();while(M%p==0){M/=p;power*=p;for(I i=0;i<n;++i)d.push_back(d[i]*power);}}if(M>1){I n=d.size();for(I i=0;i<n;++i)d.push_back(d[i]*M);}return d;}
int main(){
 I pairrows=0,minpair=1LL<<60;
 // The small-cardinality large-R regime has m>=22. Pair extraction
 // excludes all lifts h>=8 by monotonicity and the analytic tail.
 for(I h=8;h<64;h+=2){I d=isqrt(4*h-5)+1;assert(d<=22&&d<h-1&&D(h,22,d)>=0);++pairrows;minpair=min(minpair,D(h,22,d));}
 // Before proving K<=4 for small m, exclude three independent
 // involution collision directions by a six-term extraction.
 I smallprofiles=0,smalllifts=0,smallorigins=0,smallFull=0,minSmall=1LL<<60;
 for(I m=22;m<64;++m){I fm=F(m),lo=F(m-1)+1;
  for(I R=32;R<=2*fm;R*=2){I hi=(fm-1)*R/(R-1);
   for(I M=(lo+R-1)/R*R;M<=hi;M+=R){if(M-R<m)continue;++smallprofiles;
    for(I h:divisors(M)){if(h>=M||h%8)continue;++smalllifts;I q=M/h;
     // |P[2]|>=8, and |T/(T intersect P)| divides q.
     I v=q&(-q), p2=max<I>(8,R/v);
     I am=min(h-p2,isqrt(4*min(h-1,(fm-1)/q)-1)-1);
     for(I a=0;a<=am;++a){++smallorigins;I c=max<I>(0,m-a-6),z=Q(c,h);
      if(z>=q){++smallFull;continue;}
      I margin=h*z+(q-z)*F(a)-fm;assert(margin>=0);minSmall=min(minSmall,margin);
     }
    }
   }
  }
 }
 cout<<"small pair rows "<<pairrows<<" min deficit "<<minpair<<"; small rank-three profiles "<<smallprofiles<<" lifts "<<smalllifts<<" origin rows "<<smallorigins<<" full "<<smallFull<<" min other margin "<<minSmall<<"\n";
 // Once K<=4, the selected pair can be chosen to give the order-two
 // lift, so the exact credit bound constrains every positive matching.
 // After sign flips eliminate full K-bins, K=4 requires m<=3*u_max.
 I k4profiles=0,k4nonempty=0;
 for(I m=22;m<64;++m){I fm=F(m),lo=F(m-1)+1;
  for(I R=32;R<=m+3;R*=2){I hi=(fm-1)*R/(R-1);
   for(I M=(lo+R-1)/R*R;M<=hi;M+=R){if(M-R<m||m*R>4*M)continue;++k4profiles;
    I umax=-1;
    for(I d=1;d<=m/2;++d)if(M/2+F(m-d-1)+F(d-1)-1<fm)umax=max(umax,m-2*d);
    if(umax>=0){++k4nonempty;assert(m>3*umax);}
   }
  }
 }
 cout<<"small order-four K profiles "<<k4profiles<<" nonempty matching rows "<<k4nonempty<<" zero survivors\n";
 // With K<=2, R>=32 and m<64, the capacity bound forces m>=60.
 // For m>=64 exclude every R>=16*k. The unbounded tail starts 2048.
 I profiles=0,lifts=0,robustLifts=0,fullLifts=0,creditLifts=0,exactorigins=0,exactFull=0,exactCredit=0,minmargin=1LL<<60;
 for(I m=60;m<=2047;++m){I fm=F(m),Mlo=F(m-1)+1;
  for(I R=16;R<=m+3;R*=2){I Mhi=(fm-1)*R/(R-1);
   for(I M=(Mlo+R-1)/R*R;M<=Mhi;M+=R){if(M-R<m)continue;auto ds=divisors(M);
    for(I k:{1,2,4}){if(m*R>k*M||R<16*k)continue;++profiles;
     I b0=k==4?4:k==2?2:0,ell=csqrt(4*k*(M/R))-1,b=ell+b0;
     assert(F(ell)>k*(M/R)&&F(ell-1)<=k*(M/R)&&b<m);
     I a2=isqrt(4*min(M/2-1,(fm-1)/2)-1)-1,w=m-a2-b0;
     int rank=0;for(I r=R;r>1;r/=2)++rank;
     // Uniform ell-subset of S minus reserved pairs: probability it
     // swallows all outside terms of a fixed index-two subgroup <=2^-w.
     // (R-1)*2^-w<1 if w>=rank. Thus one B preserves every index-two span.
     bool robust=2*ell<=m-b0&&w>=rank;
     for(I h:ds){if(h>=M||h%(2*k))continue;++lifts;I q=M/h;
      if(q==2&&robust){++robustLifts;continue;}
      // Each P coset has h/|P[2]| binary subcosets of occupancy <=k;
      // |P[2]|>=2k. Origin binary subcoset has occupancy zero.
      I am=min(h/2-k,isqrt(4*min(h-1,(fm-1)/q)-1)-1);if(am<0)continue;
      I c=max<I>(0,m-b-am),z=Q(c,h/2);
      if(z>=q){++fullLifts;continue;}
      I margin=(h-1)*z+q-fm;if(margin>=0){++creditLifts;minmargin=min(minmargin,margin);continue;}
      for(I a=0;a<=am;++a){++exactorigins;c=max<I>(0,m-b-a);z=Q(c,h/2);
       if(z>=q){++exactFull;continue;}
       margin=(h-F(a))*z+q*F(a)-fm;assert(margin>=0);++exactCredit;minmargin=min(minmargin,margin);
      }
     }
    }
   }
  }
 }
 cout<<"rank-cut profiles "<<profiles<<" lifts "<<lifts<<" robust index2 "<<robustLifts<<" full projection "<<fullLifts<<" origin baseline "<<creditLifts<<" exact origin rows "<<exactorigins<<" full "<<exactFull<<" credit "<<exactCredit<<" min credit margin "<<minmargin<<"\nPASS\n";
}
