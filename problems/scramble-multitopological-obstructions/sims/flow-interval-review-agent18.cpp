#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
// Unmarked atoms: three two-label types and the all-label type.
int main(){uint64_t tests=0, eligible=0; int maxT=0;
const int types[4]={3,5,6,7};
for(int n=1;n<=10;n++) for(uint64_t a=0;a<(1ull<<(2*n));a++){
  vector<int> L(n);for(int i=0;i<n;i++)L[i]=types[(a>>(2*i))&3];
  vector<tuple<int,int,int>> I;int last[3]={-1,-1,-1}, h=0;
  for(int i=0;i<n;i++){
    if(L[i]==7){I.emplace_back(i,i,-1);h++;}
    for(int k=0;k<3;k++) if(L[i]&(1<<k)){
      if(last[k]>=0 && L[i]!=7 && L[last[k]]!=7 && L[i]!=L[last[k]]) I.emplace_back(last[k],i,k);
      last[k]=i;
    }
  }
  sort(I.begin(),I.end(),[](auto a,auto b){return tie(get<1>(a),get<0>(a))<tie(get<1>(b),get<0>(b));});
  vector<int> P;for(auto [l,r,k]:I)if(P.empty()||l>P.back())P.push_back(r);
  for(auto [l,r,k]:I)assert(any_of(P.begin(),P.end(),[&](int p){return l<=p&&p<=r;}));
  set<int>T;
  for(int p:P){
    if(L[p]==7){for(auto [l,r,k]:I)if(l<=p&&p<=r)assert(l==p&&r==p&&k==-1);continue;}
    T.insert(p);set<pair<int,int>> span;
    for(auto [l,r,k]:I)if(l<p&&p<r){assert(k>=0&&!(L[p]&(1<<k)));span.insert({l,r});}
    assert(span.size()<=1);if(!span.empty())T.insert(span.begin()->first);
  }
  assert((int)T.size()<=2*((int)P.size()-h));
  for(auto [l,r,k]:I)if(k>=0)assert(T.count(l)||T.count(r));
  tests++;if(P.size()<=4){eligible++;maxT=max(maxT,(int)T.size());assert(8*h+5*(int)T.size()<=40);}
}
cout<<"PASS sequences="<<tests<<" eligible="<<eligible<<" maxT="<<maxT<<"\n";
}
