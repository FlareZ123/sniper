#include <array>
#include <algorithm>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#include <cstdlib>
#include <cstdint>
using namespace std;
// 6 bits per rank; each fiber contains at most 32 distinct masks.
int n,B,w[5],card[32]; uint64_t visits=0;
map<vector<uint64_t>,vector<int>> profiles;
void visit(){
  int sum[32]={}; pair<int,int> x[32]; x[0]={0,0};
  for(int m=1;m<(1<<n);m++){int b=__builtin_ctz(m);sum[m]=sum[m&(m-1)]+w[b];x[m]={sum[m],card[m]};}
  sort(x,x+(1<<n)); vector<uint64_t> v; uint64_t p=0; int prev=-1;
  for(int i=0;i<(1<<n);i++){if(x[i].first!=prev){if(p)v.push_back(p);p=0;prev=x[i].first;}p+=uint64_t(1)<<(6*x[i].second);}
  v.push_back(p);sort(v.begin(),v.end());
  profiles.try_emplace(v,w,w+n);++visits;
}
void rec(int i,int low){if(i==n){visit();return;}for(w[i]=low;w[i]<=B;++w[i])rec(i+1,w[i]);}
int main(int argc,char**argv){n=atoi(argv[1]);B=atoi(argv[2]);for(int i=0;i<(1<<n);i++)card[i]=__builtin_popcount(i);rec(0,1);cerr<<"tuples "<<visits<<", profiles "<<profiles.size()<<"\n";for(auto& [p,w]:profiles){for(int a:w)cout<<a<<' ';cout<<":";for(auto x:p)cout<<' '<<x;cout<<'\n';}}
