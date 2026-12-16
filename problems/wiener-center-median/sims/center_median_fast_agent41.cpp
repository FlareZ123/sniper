#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <climits>
#include <iostream>
#include <vector>
using namespace std;
using I=long long; const I NEG=-(1LL<<55);
int main(int argc,char**argv){
 int lo=argc>1?atoi(argv[1]):3,hi=argc>2?atoi(argv[2]):600,H=argc>3?atoi(argv[3]):INT_MAX;
 long long total=0,evenfail=0,oddfail=0,evenneed=0,oddneed=0; I ge=LLONG_MAX,go=LLONG_MAX;
 for(int n=lo;n<=hi;++n){
   vector<I>B(n,NEG),next(n,NEG),C(n,NEG);
   auto f=[&](int s){return (I)s*(n-s);};
   B[1]=n-1;
   for(int h=1;2*h<=n-1 && h<=H;++h){
     if(h>=2){
       // Schubr section 3: bad maximizer has offending center of degree two.
       I best=NEG, bad=NEG;
       for(int s=n/2+1;s<=n-1-h;++s) bad=max(bad,B[s]+B[n-1-s]);
       for(int s=(n-1)/2;s<=n/2;++s) if(s>=h&&n-1-s>=h) best=max(best,B[s]+B[n-1-s]);
       // If bad ties or exceeds the simplest balanced pair, compute true max
       // among all branches. In this case only need beat bad, not exact global.
       if(bad!=NEG){
         if(best<=bad){++evenneed;fill(C.begin(),C.end(),NEG);C[0]=0;
           for(int t=h;t<=n-1;++t){I v=t<=n-1-h?B[t]:NEG;for(int s=h;s<=min(n-1-h,t-h);++s)v=max(v,B[s]+C[t-s]);C[t]=v;}best=C[n-1];}
         if(best<=bad){++evenfail;cerr<<"FAIL EVEN "<<n<<" "<<2*h<<" "<<best<<" "<<bad<<"\n";return 1;}
         ge=min(ge,best-bad);
       }
       ++total;
       if(2*h+2<=n){
         // Nonmedian larger center is degree two, and its sole outward
         // branch has b>n/2. The smaller side can have arbitrarily many branches.
         int tmax=n-n/2-3;
         fill(C.begin(),C.begin()+max(1,tmax+1),NEG);C[0]=0;
         for(int t=h;t<=tmax;++t){I v=B[t];for(int s=h;s<=t-h;++s)v=max(v,B[s]+C[t-s]);C[t]=v;}
         I bad=NEG,best=NEG;
         for(int b=n/2+1;b<=n-h-2;++b) bad=max(bad,B[b]+C[n-b-2]+f(b+1));
         for(int s=n/2;s<=(n+1)/2;++s)if(s-1>=h&&n-s-1>=h)best=max(best,B[s-1]+B[n-s-1]+f(s));
         if(bad!=NEG){
           if(best<=bad){++oddneed;fill(C.begin(),C.end(),NEG);C[0]=0;
             for(int t=h;t<=n-h-2;++t){I v=B[t];for(int s=h;s<=t-h;++s)v=max(v,B[s]+C[t-s]);C[t]=v;}
             for(int s=h+1;s<=n-h-1;++s) best=max(best,C[s-1]+C[n-s-1]+f(s));
           }
           if(best<=bad){++oddfail;cerr<<"FAIL ODD "<<n<<" "<<2*h+1<<" "<<best<<" "<<bad<<"\n";return 1;}
           go=min(go,best-bad);
         }
         ++total;
       }
     }
     if(2*(h+1)>n-1 || h==H)break;
     int limit=n-2-h;
     if(h==1){for(int s=2;s<=limit;++s)next[s]=f(s)+(I)(s-1)*(n-1);}
     else for(int s=h+1;s<=limit;++s){I best=B[s-1];for(int a=h;a<=(s-1)/2;++a)best=max(best,B[a]+B[s-1-a]);next[s]=f(s)+best;}
     B.swap(next);
   }
   if(n%100==0||n==hi)cerr<<"through "<<n<<" checks="<<total<<" full="<<evenneed<<","<<oddneed<<" gaps="<<ge<<","<<go<<"\n";
 }
 cout<<"PASS "<<lo<<".."<<hi<<" h<="<<H<<" checks="<<total<<" full="<<evenneed<<","<<oddneed<<" gaps="<<ge<<","<<go<<"\n";
}
