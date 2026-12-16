#include <algorithm>
#include <cassert>
#include <climits>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using I=long long;
const I NEG=-(1LL<<55);
// B_h(s): one branch, s vertices, all leaves depth h, internal vertices
// above the parent-of-leaf level have <=2 children (Cambie et al., Lemma 6).
int main(int argc,char**argv){
 int lo=argc>1?atoi(argv[1]):3, hi=argc>2?atoi(argv[2]):600;
 long long checked=0,large=0; I gap=LLONG_MAX; int gn=0,gd=0;
 for(int n=lo;n<=hi;++n){
   vector<I>B(n,NEG),next(n,NEG),C(n,NEG),bad(n,NEG);
   auto f=[&](int s){return (I)s*(n-s);};
   B[1]=n-1;
   for(int h=1;2*h<=n-1;++h){
     int maxsize=n-1-h;
     // C(t): arbitrary number of full branches; at even center t=n-1.
     // h=1 can be handled directly; h>1 all B feasible for s>=h.
     fill(C.begin(),C.end(),NEG); C[0]=0;
     for(int t=h;t<=n-1;++t){
       if(t<=maxsize) C[t]=B[t];
       I best=C[t];
       int upper=min(maxsize,t-h);
       for(int s=h;s<=upper;++s) if(B[s]!=NEG&&C[t-s]!=NEG) best=max(best,B[s]+C[t-s]);
       C[t]=best;
     }
     fill(bad.begin(),bad.end(),NEG);
     for(int t=n/2+1;t<=n-1;++t){
       for(int q=n/2+1;q<=min(t,maxsize);++q){
         if(B[q]!=NEG&&C[t-q]!=NEG) bad[t]=max(bad[t],B[q]+C[t-q]);
       }
     }
     auto check=[&](int d,I best,I wrong){
       assert(best>NEG/2);
       if(wrong>NEG/2){
         if(best<=wrong){cerr<<"FAIL n="<<n<<" d="<<d<<" best="<<best<<" bad="<<wrong<<"\n";exit(1);}
         I g=best-wrong;if(g<gap){gap=g;gn=n;gd=d;}
       }
       ++checked;if(n>400&&d>28) ++large;
     };
     check(2*h,C[n-1],bad[n-1]);
     if(2*h+2<=n){
       I best=NEG,wrong=NEG;
       for(int s=h+1;s<=n-h-1;++s){
         int t=n-s;
         if(C[s-1]!=NEG&&C[t-1]!=NEG) best=max(best,C[s-1]+C[t-1]+f(s));
         if(bad[s-1]!=NEG&&C[t-1]!=NEG) wrong=max(wrong,bad[s-1]+C[t-1]+f(s));
       }
       check(2*h+1,best,wrong);
     }
     if(2*(h+1)>n-1) break;
     fill(next.begin(),next.end(),NEG);
     int limit=n-2-h; // max possible branch size at next even diameter
     if(h==1){for(int s=2;s<=limit;++s) next[s]=f(s)+(I)(s-1)*(n-1);}
     else{
       for(int s=h+1;s<=limit;++s){
         I best=B[s-1];
         for(int a=h;a<=(s-1)/2;++a) if(B[a]!=NEG&&B[s-1-a]!=NEG) best=max(best,B[a]+B[s-1-a]);
         if(best!=NEG) next[s]=f(s)+best;
       }
     }
     B.swap(next);
   }
   if(n%50==0||n==hi) cerr<<"through n="<<n<<" checks="<<checked<<" new-range="<<large<<" min-gap="<<gap<<" at "<<gn<<","<<gd<<"\n";
 }
 cout<<"PASS n="<<lo<<".."<<hi<<" checks="<<checked<<" new-range="<<large<<" min-gap="<<gap<<" at "<<gn<<","<<gd<<"\n";
}
