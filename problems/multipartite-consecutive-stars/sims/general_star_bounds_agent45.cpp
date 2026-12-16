// Exact arithmetic sufficient bounds for Lee's consecutive-star problem.
// No graph census; all potential forbidden intervals after max-cut balancing.
// Build: g++ -O3 -std=c++17 general_star_bounds_agent45.cpp -o bounds
// Run: ./bounds 70 (default 20).
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
int main(int argc,char**argv){
 int K=argc>1?atoi(argv[1]):20; assert(K>=3 && K<=1000);
 long long intervals=0;
 for(int k=3;k<=K;k++){
  int C=k*(k-1);
  vector<int>B(C+2);
  for(int x=0;x<=C;x++) B[x+1]=B[x]+(x%k>x/k);
  assert(B[C]==C/2);
  for(int x=0;x<=C;x++) {
   int h=x/k,j=x%k;
   assert(B[x]==h*(k-1)-h*(h-1)/2+max(0,j-h-1));
   assert(2*B[x]>=x-1);
  }
  int best=0;
  for(int a=0;a<C;a++) for(int b=a;b<=C;b++){
   ++intervals;
   int r=b-a;
   if(2*(B[b+1]-B[a])<=r)continue;
   for(int e=-1;e<=1;e++){
    // ceil(x/2) for x>0, else take 0.
    int L=max(0,(3*a-b+e+1)/2);
    int d=a+b-L+e;
    if(L>a || L>=C || d-L<r || 2*r<d-L)continue;
    best=max(best,d);
   }
  }
  int D=best+1;
  assert(D<=k*k+3);
  cout<<k<<" D="<<D<<" maxcut_upper="<<2*D-1
      <<" tree_upper="<<k*k+9*k-14<<" best_upper="
      <<min({4*C-3,2*D-1,k*k+9*k-14})<<"\n";
 }
 cout<<"PASS "<<intervals<<" exact interval profiles\n";
}
