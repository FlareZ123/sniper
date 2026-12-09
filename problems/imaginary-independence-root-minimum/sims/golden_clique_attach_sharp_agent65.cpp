// Exact bounded slack partition engine.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using U=uint64_t;
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 int ns,nq;cin>>ns>>nq;vector<int>s(ns);for(auto& x:s)cin>>x;
 assert(!s.empty()&&s[0]==0&&is_sorted(s.begin(),s.end()));s.erase(s.begin());
 vector<pair<int,int>> q(nq);int B=0,K=0;
 for(auto&[x,k]:q){cin>>x>>k;assert(x>=0&&k>=0);B=max(B,x);K=max(K,k);}
 int N=B/64+1;vector<vector<U>> a(K+1,vector<U>(N));a[0][0]=1;
 auto bit=[&](int k,int x){return bool(a[k][x/64]>>(x%64)&1);};
 for(int k=1;k<=K;k++){
  a[k]=a[k-1];
  for(int z:s){
   if(z>B)break;assert(z>0);
   int j=z/64,h=z%64,L=N-j;
   U*dst=a[k].data()+j;const U*src=a[k-1].data();
   if(h==0){for(int i=0;i<L;i++)dst[i]|=src[i];}
   else{dst[0]|=src[0]<<h;for(int i=1;i<L;i++)dst[i]|=(src[i]<<h)|(src[i-1]>>(64-h));}
  }
 }
 vector<int> st;long long all=0;int hits=0;
 for(auto [x,k]:q){
  if(!bit(k,x))continue;hits++;long long cnt=0;
  auto walk=[&](auto&&self,int rem,int left,int hi)->void{
   if(rem==0){cout<<x;for(int z:st)cout<<' '<<z;cout<<'\n';cnt++;return;}
   if(!left||!bit(left,rem))return;
   hi=min(hi,int(upper_bound(s.begin(),s.end(),rem)-s.begin())-1);
   for(int i=hi;i>=0;i--){
    int z=s[i];if(1LL*z*left<rem)break;
    if(!bit(left-1,rem-z))continue;
    st.push_back(z);self(self,rem-z,left-1,i);st.pop_back();
   }
  };
  walk(walk,x,k,int(s.size())-1);assert(cnt);all+=cnt;
  cerr<<x<<" partitions "<<cnt<<'\n';
 }
 cerr<<"hits "<<hits<<" partitions "<<all<<'\n';
}
