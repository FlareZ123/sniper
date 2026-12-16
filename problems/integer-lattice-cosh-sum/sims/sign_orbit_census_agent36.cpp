// Exact additive-subgroup census. Compile: g++ -std=c++17 -O3 sign_orbit_census_agent36.cpp -o census
// Run e.g. ./census 4 5. Ambient size must be <65536 and small enough for N^2 memory.
// Every finite subgroup is reached from zero by adjoining generators. The only skipped
// extensions are generators of the same cyclic subgroup of the current quotient.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
int main(int argc,char**argv){
  if(argc!=3)return 2;
  int q=stoi(argv[1]),n=stoi(argv[2]),N=1;if(q<2||n<1||n>15)return 2;
  for(int i=0;i<n;++i){if(N>65535/q)return 2;N*=q;}
  vector<vector<int>> dig(N,vector<int>(n));
  vector<int> key(N);vector<vector<int>> flip(1<<n,vector<int>(N));
  for(int x=0;x<N;++x){int v=x,p=1;for(int j=0;j<n;++j){int a=v%q;v/=q;dig[x][j]=a;key[x]+=p*min(a,q-a);p*=q;}
    for(int s=0;s<(1<<n);++s){p=1;for(int j=0;j<n;++j){int a=dig[x][j];if((s>>j)&1)a=(q-a)%q;flip[s][x]+=p*a;p*=q;}}
  }
  vector<vector<int>> add(N,vector<int>(N));for(int x=0;x<N;++x)for(int y=0;y<N;++y){int p=1;for(int j=0;j<n;++j){add[x][y]+=p*((dig[x][j]+dig[y][j])%q);p*=q;}}
  auto encode=[](const vector<int>&H){string s;for(int x:H){s.push_back(x&255);s.push_back(x>>8);}return s;};
  auto canonical=[&](const vector<int>&H){vector<int> best=H,tmp;for(int s=1;s<(1<<n);++s){tmp.clear();for(int x:H)tmp.push_back(flip[s][x]);sort(tmp.begin(),tmp.end());if(tmp<best)best=tmp;}return encode(best);};
  vector<vector<int>> queue{{0}};unordered_set<string> seen{encode(queue[0])};unordered_map<string,string> sigs;
  uint64_t tries=0;map<int,int> sizes;
  for(size_t qi=0;qi<queue.size();++qi){auto H=queue[qi];sizes[H.size()]++;
    vector<int> keys;for(int x:H)keys.push_back(key[x]);sort(keys.begin(),keys.end());string sig=encode(keys),canon=canonical(H);
    auto [it,ok]=sigs.emplace(sig,canon);if(!ok&&it->second!=canon){cerr<<"COLLISION q="<<q<<" n="<<n<<" size="<<H.size()<<"\n";for(int x:H)cerr<<x<<",";cerr<<"\n";for(size_t i=0;i<it->second.size();i+=2)cerr<<((unsigned char)it->second[i]+256*(unsigned char)it->second[i+1])<<",";cerr<<"\n";return 1;}
    vector<unsigned char> used(N);for(int x:H)used[x]=1;
    for(int x=1;x<N;++x){if(used[x])continue;vector<int>K=H;int jx=x,r=1;while(!binary_search(H.begin(),H.end(),jx)){for(int h:H)K.push_back(add[h][jx]);jx=add[jx][x];++r;}
      jx=x;for(int j=1;j<r;++j){if(gcd(j,r)==1)for(int h:H)used[add[h][jx]]=1;jx=add[jx][x];}
      sort(K.begin(),K.end());++tries;auto id=encode(K);if(seen.insert(id).second)queue.push_back(move(K));
    }
  }
  cout<<"q="<<q<<" n="<<n<<" subgroups="<<queue.size()<<" signatures="<<sigs.size()<<" extensions="<<tries<<" sizes";for(auto [k,v]:sizes)cout<<" "<<k<<":"<<v;cout<<" PASS\n";
}
