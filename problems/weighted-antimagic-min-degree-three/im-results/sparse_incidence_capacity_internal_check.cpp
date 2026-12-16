#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <utility>
#include <vector>
using namespace std;
static uint64_t checked_graphs=0, checked_assignments=0;
static void check(int n, const vector<pair<int,int>>& es) {
  int m=es.size(); if(m>3*n/2) abort();
  vector<int> p3(max(n,m)+1,1); for(size_t i=1;i<p3.size();i++)p3[i]=3*p3[i-1];
  vector<unsigned char> attainable(p3[n]), bounded(p3[n]);
  vector<int> digit(m,0), sums(n,0); array<int,3> count={m,0,0}; int code=0;
  for(int it=0;it<p3[m];it++) {
    attainable[code]=1;
    if(*max_element(count.begin(),count.end())<=n)bounded[code]=1;
    if(it+1==p3[m])break;
    int e=0;
    while(e<m){
      int old=digit[e], neo=(old+1)%3; --count[old]; ++count[neo]; digit[e]=neo;
      for(int v:{es[e].first,es[e].second}){int oldsum=sums[v];sums[v]=(oldsum+1)%3;code+=(sums[v]-oldsum)*p3[v];}
      if(neo)break; ++e;
    }
  }
  for(int b=0;b<p3[n];b++)if(attainable[b]&&!bounded[b]){
    cerr<<"COUNTER n="<<n<<" m="<<m<<" target="<<b<<"\n";
    for(auto [u,v]:es)cerr<<u<<","<<v<<" ";cerr<<"\n";exit(1);
  }
  ++checked_graphs;checked_assignments+=p3[m];
}
int main(){
  for(int n=1;n<=5;n++){
    vector<pair<int,int>> all;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)all.emplace_back(u,v);
    for(unsigned mask=0;mask<(1u<<all.size());mask++){
      int m=__builtin_popcount(mask);if(m<=n||m>3*n/2)continue;
      vector<pair<int,int>> es;for(int e=0;e<(int)all.size();e++)if(mask>>e&1)es.push_back(all[e]);check(n,es);
    }
  }
  check(5,{{0,1},{1,2},{2,0},{0,3},{3,4},{4,0}});
  check(6,{{0,1},{1,2},{2,0},{3,4},{4,5},{5,3},{2,3}});
  check(7,{{0,1},{1,2},{2,0},{3,4},{4,5},{5,3},{2,6},{6,3}});
  mt19937 gen(145202612);
  for(auto [n,reps]:vector<pair<int,int>>{{6,100},{7,40},{8,10},{10,1}}){
    vector<pair<int,int>> all;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)all.emplace_back(u,v);
    for(int r=0;r<reps;r++){shuffle(all.begin(),all.end(),gen);vector<pair<int,int>> es(all.begin(),all.begin()+3*n/2);check(n,es);}
  }
  cout<<"{\"status\":\"PASS\",\"graphs\":"<<checked_graphs<<",\"residue_assignments\":"<<checked_assignments<<",\"scope\":\"internal author-team exact image equality; not independent persistent review or full theorem formalization\"}\n";
}
