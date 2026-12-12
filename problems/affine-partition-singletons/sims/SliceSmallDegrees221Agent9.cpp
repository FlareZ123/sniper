// Exact minima for nonconstant row residue polynomials of degree <=5.
// At most one negative row of weight -1, all other lifts nonnegative.
#include <algorithm>
#include <cassert>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
int md(int x){x%=17;return x<0?x+17:x;}
int main(){int expected[]={0,119,102,68,51,51};
 for(int d=1;d<=5;++d){bool seen[17]={};int mn=999;
  for(int a=1;a<17;++a)if(!seen[a]){
   for(int x=1;x<17;++x){int y=1;for(int k=0;k<d;++k)y=y*x%17;seen[a*y%17]=true;}
   vector<int>p(d+1);p[d]=a;p[d-1]=0;
   function<void(int)>rec=[&](int i){if(i<d-1){for(int c=0;c<17;++c){p[i]=c;rec(i+1);}return;}
    int s=0;bool neg=false;for(int x=0;x<17;++x){int r=0;for(int j=d;j>=0;--j)r=md(r*x+p[j]);s+=r;neg|=r==16;}mn=min(mn,s-(neg?17:0));
   };
   // For degree one, translation makes constant zero; same normalization.
   rec(0);
  }
  cout<<d<<' '<<mn<<'\n';assert(mn==expected[d]);
 }
}
