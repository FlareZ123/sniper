#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <limits>
using namespace std;
// Exact min-plus unbounded knapsack with cyclic residue state.
int main(){
 int B,M,K,t; if(!(cin>>B>>M>>K>>t))return 1;
 assert(B>=0&&M>0&&K>0&&t>=0&&t<M);
 struct A{int s,q;int64_t g;}; vector<A>a(K);
 const int64_t INF=numeric_limits<int64_t>::max()/4;
 for(auto &x:a){cin>>x.s>>x.q>>x.g;assert(x.s>0&&x.s<=B&&x.q>=0&&x.q<M);assert((__int128)(B+1)*x.g<INF&&(__int128)(B+1)*x.g>-INF);}
 vector<int64_t> dp((size_t)(B+1)*M,INF);dp[0]=0;
 for(int b=1;b<=B;b++)for(const auto &x:a)if(x.s<=b){
  auto p=&dp[(size_t)(b-x.s)*M],q=&dp[(size_t)b*M];
  for(int j=0;j<M;j++)if(p[j]!=INF){int k=j+x.q;if(k>=M)k-=M;int64_t v=p[j]+x.g;if(v<q[k])q[k]=v;}
 }
 auto val=dp[(size_t)B*M+t];if(val==INF)cout<<"unreachable\n";else cout<<val<<'\n';
}
