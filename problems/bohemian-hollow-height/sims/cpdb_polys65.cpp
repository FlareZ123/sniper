#include <array>
#include <vector>
#include <set>
#include <iostream>
#include <cstdint>
using namespace std;
using Poly=array<int,10>;
const int N=7;
array<Poly,N+1> p;
array<set<Poly>,N+1> polys;
array<uint64_t,N+1> cnt{};
void go(int n){
 if(n>N)return;
 Poly q{};for(int k=0;k<n;k++)q[k+1]=p[n-1][k];
 const int tot=1<<(n-1);
 int old=0;
 for(int mask=0;mask<tot;mask++){
  if(mask){int g=mask^(mask>>1),d=g^old;int j=__builtin_ctz(d);int w=(g&d)?-2:2;for(int k=0;k<=j;k++)q[k]+=w*p[j][k];old=g;}
  p[n]=q;cnt[n]++;polys[n].insert(q);go(n+1);
 }
}
int main(){p[0][0]=1;polys[0].insert(p[0]);go(1);for(int n=0;n<=N;n++){cerr<<n<<" "<<cnt[n]<<" "<<polys[n].size()<<"\n";for(auto q:polys[n]){cout<<n;for(int k=0;k<=n;k++)cout<<","<<q[k];cout<<"\n";}}}
