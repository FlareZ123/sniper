// Independent exact tame-degree computation using only actual generators.
// Input: case count, then k n a_0 ... a_(k-1) per case, sorted a_0=n.
#include <algorithm>
#include <cassert>
#include <functional>
#include <iostream>
#include <map>
#include <queue>
#include <utility>
#include <vector>
using namespace std;
using ll=long long;
vector<int> tame(const vector<int>& a) {
  const int n=a[0], k=a.size();
  assert(k<30);
  const ll INF=1LL<<60;
  vector<ll> ap(n,INF); ap[0]=0;
  priority_queue<pair<ll,int>,vector<pair<ll,int>>,greater<pair<ll,int>>> pq;
  pq.push({0,0});
  while(!pq.empty()) {
    auto [s,r]=pq.top(); pq.pop(); if(s!=ap[r]) continue;
    for(int g:a) {int r2=(r+g)%n; if(s+g<ap[r2]) {ap[r2]=s+g; pq.push({s+g,r2});}}
  }
  ll F=*max_element(ap.begin(),ap.end())-n;
  assert(F<INF/2);
  int U=F+2*a.back();
  auto in=[&](int s){return s>=0 && ap[s%n]<=s;};
  // Shortest target-containing factorization length = 1 + minlen(s-a_j).
  vector<int> mn(U+1,1000000000); mn[0]=0;
  for(int s=1;s<=U;++s) for(int g:a) if(g<=s) mn[s]=min(mn[s],1+mn[s-g]);
  // At a missing-target bullet value s, exactly the allowed support atoms
  // have s-a_j-a_i outside the monoid. Group by this support mask.
  map<unsigned,vector<pair<int,int>>> group;
  for(int j=0;j<k;++j) for(int s=a[j];s<=U;++s) if(in(s-a[j])) {
    unsigned mask=0;
    for(int i=0;i<k;++i) if(i!=j && !in(s-a[j]-a[i])) mask|=1u<<i;
    if(mask) group[mask].push_back({s,j});
  }
  vector<int> ans(k);
  vector<int> mx(U+1);
  for(auto& [mask,pairs]:group) {
    fill(mx.begin(),mx.end(),-1000000000); mx[0]=0;
    vector<int> b; for(int i=0;i<k;++i) if(mask&(1u<<i)) b.push_back(a[i]);
    int last=0; for(auto [s,j]:pairs) last=max(last,s);
    for(int s=1;s<=last;++s) for(int g:b) if(g<=s) mx[s]=max(mx[s],1+mx[s-g]);
    for(auto [s,j]:pairs) if(mx[s]>0) {assert(mn[s-a[j]]<1000000000); ans[j]=max(ans[j],max(mx[s],1+mn[s-a[j]]));}
  }
  return ans;
}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int T;cin>>T;while(T--){int k,n;cin>>k>>n;vector<int>a(k);for(int&x:a)cin>>x;assert(a[0]==n);auto v=tame(a);for(int x:v)cout<<x<<' ';cout<<'\n';}}
