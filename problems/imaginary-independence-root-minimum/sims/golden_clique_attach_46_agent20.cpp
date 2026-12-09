// Integer projected support: input max_z max_h count atoms queries cap mode.
// mode 0 prints surviving query IDs and union of supported atom IDs.
// mode 1 prints one row per query: query ID then its supported atom IDs.
#include <algorithm>
#include <iostream>
#include <vector>
#include <cstdint>
#include <cassert>
using namespace std;
int main(){
 int B,K,d,A,Q,mode; int32_t cap; cin>>B>>K>>d>>A>>Q>>cap>>mode;
 assert(cap>=0&&cap<1000000000&&B>=0&&K>=0&&d>=1);
 struct Col{int z,h;int32_t s;}; vector<Col>C(A);
 for(auto&c:C){cin>>c.z>>c.h>>c.s;assert(c.s>=0&&c.s<=cap&&c.z>=0&&c.h>=0);}
 struct Query{int z,h;int32_t s;}; vector<Query>queries(Q);
 for(auto&x:queries){cin>>x.z>>x.h>>x.s;assert(x.z>=0&&x.z<=B&&x.h>=0&&x.h<=K&&x.s>=0&&x.s<=cap);}
 const int L=K+1; const int32_t INF=1000000000;
 assert(int64_t(B+1)*L<INT32_MAX);
 vector<int32_t>dp((B+1)*L,INF),nd(dp.size());dp[0]=0;
 vector<Col>unique=C;
 sort(unique.begin(),unique.end(),[](auto a,auto b){return a.z!=b.z?a.z<b.z:a.h!=b.h?a.h<b.h:a.s<b.s;});
 unique.erase(std::unique(unique.begin(),unique.end(),[](auto a,auto b){return a.z==b.z&&a.h==b.h;}),unique.end());
 for(int k=0;k<d-1;k++){
  fill(nd.begin(),nd.end(),INF);
  for(auto [z,h,s]:unique){
   for(int j=z;j<=B;j++){
    auto*src=&dp[(j-z)*L];auto*dst=&nd[j*L+h];
    for(int i=0;i<L-h;i++)dst[i]=min(dst[i],src[i]+s);
   }
  }
  swap(dp,nd);
 }
 vector<bool>alive(A); vector<int>qs;
 for(int j=0;j<Q;j++){
  auto q=queries[j];int count=0;if(mode)cout<<j;
  for(int i=0;i<A;i++){
   auto [z,h,s]=C[i];
   if(z<=q.z&&h<=q.h&&s+dp[(q.z-z)*L+q.h-h]<=q.s){
    alive[i]=true;count++;if(mode)cout<<" "<<i;
   }
  }
  if(mode)cout<<"\n";if(count)qs.push_back(j);
 }
 if(!mode){for(int j:qs)cout<<j<<" ";cout<<"\n";for(int i=0;i<A;i++)if(alive[i])cout<<i<<" ";cout<<"\n";}
}
