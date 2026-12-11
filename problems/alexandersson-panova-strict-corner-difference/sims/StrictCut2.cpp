#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
int n,N; vector<int>a; long long areas;
void check(){
 vector<int> in(n),cuts(n); int edges=0;
 for(int i=0;i<n;++i) for(int j=1;j<=a[i];++j){
   in[(i+j)%n] |= 1<<i; ++edges;
   for(int z=1;z<=j;++z) ++cuts[(i+z)%n];
 }
 vector<int> dp(N,0);
 for(int m=1;m<N;++m){
   for(int p=m;p;p&=p-1){
     int v=__builtin_ctz((unsigned)p), old=m^(1<<v);
     dp[m]=max(dp[m],dp[old]+__builtin_popcount((unsigned)(in[v]&old)));
   }
 }
 assert(dp.back()==edges-*min_element(cuts.begin(),cuts.end()));
 ++areas;
}
void rec(int i){
 if(i==n){if(a[0]>=a.back()-1)check(); return;}
 for(int x=i?max(0,a[i-1]-1):0;x<n;++x){a[i]=x; rec(i+1);}
}
int main(int argc,char**argv){
 const int limit=argc>1?atoi(argv[1]):7; assert(limit>=1&&limit<=15);
 for(n=1;n<=limit;++n){N=1<<n;a.resize(n);areas=0;rec(0);
   cout<<n<<" "<<areas<<" PASS\n";
 }
}
