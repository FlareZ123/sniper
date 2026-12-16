// Exact polynomial residue / negative-lift census, F17.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
using namespace std;
constexpr int p=17;
int main(){
 int pw[p][5]{};
 for(int x=0;x<p;x++){pw[x][0]=1;for(int j=1;j<5;j++)pw[x][j]=pw[x][j-1]*x%p;}
 const int expected[2][4]={{28,21,15,10},{21,14,9,4}};
 int top=1;
 for(int d=1;d<=4;d++){
  top*=p; array<int,2> mn{999,999}; array<uint64_t,2> valid{}; uint64_t visited=0;
  array<array<int,5>,2> witness{};
  for(int code=top;code<top*p;code++){
   int a[5]{},c=code;for(int i=0;i<=d;i++){a[i]=c%p;c/=p;}assert(a[d]);
   int h[p]{},sum=0;for(int x=0;x<p;x++){int y=0;for(int i=0;i<=d;i++)y+=a[i]*pw[x][i];y%=p;++h[y];sum+=y;}
   ++visited;
   for(int j=0;j<2;j++){
    const int mass=p*(j+1);assert((sum-mass)%p==0);int n=(sum-mass)/p,neg=0;
    if(n<0){if(h[0]<-n)continue;}
    else{for(int r=p-1;r>0&&n;r--){int k=min(n,h[r]);neg+=k*(p-r);n-=k;}if(n)continue;}
    ++valid[j];
    if(neg<mn[j]){mn[j]=neg;copy(a,a+5,witness[j].begin());}
   }
  }
  assert(visited==uint64_t(top)*(p-1));
  for(int j=0;j<2;j++){
   assert(mn[j]==expected[j][d-1]);
   cout<<"mass "<<p*(j+1)<<" degree "<<d<<" polynomials "<<visited<<" liftable "<<valid[j]<<" min_negative "<<mn[j]<<" witness";
   for(int k=0;k<=d;k++)cout<<' '<<witness[j][k];cout<<'\n';
  }
 }
 const int cases[][2]={{12,8},{13,8},{14,8},{14,9},{14,10},{15,9},{15,10},{15,11},{16,11},{16,12},{17,13}};
 for(auto& eb:cases){int E=eb[0],b=eb[1],d=max(0,16-E);assert(!d||expected[0][d-1]>b);if(E>=13)assert(!d||expected[1][d-1]>b);}
 cout<<"PASS signed Radon bounds\n";
}
