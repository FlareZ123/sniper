// Exact finite high-excess exclusion for hybrid H19, 60<=q<1824.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
int main(){
 I rows=0,rreject=0;
 for(int q=60;q<1824;q++){
  if(q%19||q%4==0||gcd(q,255255)!=1)continue;
  int num=q%19==0?12*q-57:72*q-209, den=q%19==0?209:1254;
  vector<int> div;for(int j=1;j<=q;j++)if(q%j==0)div.push_back(j);
  vector<int> L(q,q);
  for(int c=1;c<q;c++)for(int j:div)L[c]=min(L[c],(2*((c+j-1)/j)-1)*j);
  for(int b=q/19+1;b<q/2;b++){
   for(int s=2*b+2;s<q;s++){
    int t=(I(num)*s+I(den)*b-1)/(I(den)*b);
    if(t>q-s||t>s-2*b)continue;
    int cmax=min(s-2*b+1,max(s-3*b+2,s-2*b-t+2));
    for(int c=t+1;c<=cmax;c++){
     rows++;int u=q-s;
     // Kneser and intersection of the t good-sum sets give
     // (|C-C|-1)*(2t-u)_+ <= c(c-1). The actual t is >= this t.
     assert(I(L[c]-1)*max(0,2*t-u)>I(c)*(c-1));
     rreject++;
    }
   }
  }
 }
 assert(rreject==rows);
 cout<<"rows="<<rows<<" difference-degree exclusions="<<rreject<<" survivors=0\n";
}
