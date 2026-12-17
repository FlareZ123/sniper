#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Solver {
  int n,m; vector<pair<int,int>> pairs; int idx[8][8]{};
  int row[8][8], avail[8], freq[8]{}; Mask direct, used=0; int cap; uint64_t nodes=0; mt19937 rng; uint64_t limit=30000;
  Solver(int n,Mask h,int retry=0,int cap=2):n(n),direct(h),cap(cap),rng(h*1234567u+retry*7654321u+42){
    for(int u=0;u<n;++u){avail[u]=((1<<n)-1)^(1<<u); for(int v=0;v<n;++v)row[u][v]=-1;}
    for(int u=0;u<n;++u)for(int v=u+1;v<n;++v){idx[u][v]=idx[v][u]=pairs.size();pairs.push_back({u,v});}
    m=pairs.size();
  }
  vector<pair<int,int>> choices(int k){
    auto [u,v]=pairs[k];vector<pair<int,int>> out;
    if(direct>>k&1){for(int a=0;a<n;++a)if(((avail[u]&avail[v])>>a&1)&&freq[a]<cap)out.push_back({a,a});}
    else for(int a=0;a<n;++a)if(avail[u]>>a&1)for(int b=0;b<n;++b)if(a!=b&&(avail[v]>>b&1)&&!(used>>idx[a][b]&1))out.push_back({a,b});
    return out;
  }
  bool solve(int left){
    if(++nodes>limit)return false;
    if(!left)return true;
    int best=-1;vector<pair<int,int>> opts;
    for(int k=0;k<m;++k){auto [u,v]=pairs[k];if(row[u][v]>=0)continue;auto ch=choices(k);if(ch.empty())return false;
      if(best<0||ch.size()<opts.size()){best=k;opts=move(ch);if(opts.size()==1)break;}}
    assert(best>=0);auto [u,v]=pairs[best];bool d=direct>>best&1;
    shuffle(opts.begin(),opts.end(),rng);
    for(auto [a,b]:opts){row[u][v]=a;row[v][u]=b;avail[u]^=1<<a;avail[v]^=1<<b;if(!d)used^=1u<<idx[a][b];else ++freq[a];
      if(solve(left-1))return true;
      if(!d)used^=1u<<idx[a][b];else --freq[a];
      avail[u]^=1<<a;avail[v]^=1<<b;row[u][v]=row[v][u]=-1;
      if(nodes>limit)return false;
    }return false;
  }
  bool verify(){
    Mask used2=0; int freq2[8]{};
    for(int u=0;u<n;++u){int a=0;for(int v=0;v<n;++v)if(u!=v){int c=row[u][v];if(c<0||c>=n||(a>>c&1))return false;a|=1<<c;}if(a!=(((1<<n)-1)^(1<<u)))return false;}
    for(int k=0;k<m;++k){auto [u,v]=pairs[k];int a=row[u][v],b=row[v][u];if(direct>>k&1){if(a!=b||++freq2[a]>cap)return false;}else{if(a==b)return false;Mask bit=1u<<idx[a][b];if(used2&bit)return false;used2|=bit;}}
    return true;
  }
};
bool degenerate2(int n,Mask h,const vector<pair<int,int>>&pairs){
  int adj[7]{};for(int k=0;k<(int)pairs.size();++k)if(h>>k&1){auto [u,v]=pairs[k];adj[u]|=1<<v;adj[v]|=1<<u;}
  int S=(1<<n)-1;while(S){int u=0;while(u<n&&(!(S>>u&1)||__builtin_popcount(adj[u]&S)>2))++u;if(u==n)return false;S^=1<<u;}return true;
}
int main(int argc,char** argv){
  if(argc==4 && (string(argv[1])=="--one"||string(argv[1])=="--wide")){
    bool wide=string(argv[1])=="--wide";int n=stoi(argv[2]);Mask h=stoul(argv[3]);if(wide?(n<3||n>8):(n<5||n>7))return 3;
    for(int retry=0;retry<1000;++retry){Solver s(n,h,retry,wide?4:2);if(wide)s.limit=200000;if(!s.solve(s.m))continue;if(!s.verify())return 2;
      for(int u=0;u<n;++u){for(int v=0;v<n;++v)cout<<s.row[u][v]<<' ';cout<<'\n';}return 0;}
    return 1;
  }
  for(int n=5;n<=7;++n){Solver seed(n,0);auto pairs=seed.pairs;int m=pairs.size();vector<vector<Mask>> maps;vector<int> p(n);iota(p.begin(),p.end(),0);do{vector<Mask> a;for(auto [u,v]:pairs)a.push_back(1u<<seed.idx[p[u]][p[v]]);maps.push_back(move(a));}while(next_permutation(p.begin(),p.end()));
  vector<unsigned char> seen(1u<<m);int reps=0,eligible=0,small=0,bad=0;uint64_t nodes=0,maxnodes=0,labeled=0;
  for(Mask h=0;h<(1u<<m);++h){if(seen[h])continue;++reps;vector<int> edges;for(int k=0;k<m;++k)if(h>>k&1)edges.push_back(k);
    int orbit=0;for(const auto&a:maps){Mask hh=0;for(int k:edges)hh|=a[k];if(!seen[hh]){seen[hh]=1;++orbit;}}
    if(!degenerate2(n,h,pairs)){++bad;continue;}if(edges.size()==1||edges.size()==2){++small;continue;}
    ++eligible;labeled+=orbit;bool ok=false;for(int retry=0;retry<1000;++retry){Solver s(n,h,retry); if(s.solve(m)){if(!s.verify())return 2;ok=true;nodes+=s.nodes;maxnodes=max(maxnodes,s.nodes);break;}}if(!ok){cerr<<"FAIL n="<<n<<" hmask="<<h<<"\n";return 1;}
  }
  cout<<"n="<<n<<" reps="<<reps<<" eligible="<<eligible<<" small="<<small<<" non2degenerate="<<bad<<" labeled="<<labeled<<" nodes="<<nodes<<" maxnodes="<<maxnodes<<endl;
}}
