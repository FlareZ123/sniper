#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <numeric>
using namespace std;
constexpr int P=17, ND=P+1, N=P*P;
struct Mask {
  array<uint64_t,5> w{};
  void put(int i){w[i/64]|=1ULL<<(i%64);}
  bool meets(const Mask& b)const{for(int i=0;i<5;i++)if(w[i]&b.w[i])return true;return false;}
  Mask operator|(const Mask& b)const{Mask r;for(int i=0;i<5;i++)r.w[i]=w[i]|b.w[i];return r;}
  Mask operator&(const Mask& b)const{Mask r;for(int i=0;i<5;i++)r.w[i]=w[i]&b.w[i];return r;}
  int count()const{int n=0;for(auto x:w)n+=__builtin_popcountll(x);return n;}
};
array<vector<Mask>,ND> lines;
Mask sides;
uint64_t nodes=0, choices=0, found=0, cases=0;
int binom(int n,int k){if(k<0||k>n)return 0;int a=1;for(int j=1;j<=k;j++)a=a*(n-j+1)/j;return a;}
struct Family{int d,c;};
vector<Family> fam;
vector<pair<int,int>> selected;
// Exact branch on the family whose number of allowed subsets is smallest.
// A new line is prohibited at an already double-covered point or an already
// occupied triangle-side point. Lines in one family are disjoint.
bool dfs(unsigned todo,Mask once,Mask twice){
  ++nodes;
  if(!todo){++found;cerr<<"SURVIVOR";for(auto [d,i]:selected)cerr<<" "<<d<<":"<<i;cerr<<"\n";return true;}
  int best=-1, nb=1000000;vector<int> allowed;
  Mask bad=twice|(once&sides);
  for(int j=0;j<(int)fam.size();j++)if(todo>>j&1){
    vector<int> ok;for(int i=0;i<(int)lines[fam[j].d].size();i++)if(!lines[fam[j].d][i].meets(bad))ok.push_back(i);
    if((int)ok.size()<fam[j].c)return false;
    int n=binom(ok.size(),fam[j].c);if(n<nb){best=j;nb=n;allowed=move(ok);}
  }
  assert(best>=0);
  int d=fam[best].d,c=fam[best].c; bool any=false;
  auto choose=[&](auto&& self,int start,int k,Mask m)->void{
    if(k==0){++choices;if(dfs(todo^(1U<<best),once|m,twice|(once&m)))any=true;return;}
    for(int a=start;a+k<=(int)allowed.size();a++){
      selected.emplace_back(d,allowed[a]);self(self,a+1,k-1,m|lines[d][allowed[a]]);selected.pop_back();
    }
  };
  choose(choose,0,c,Mask{});return any;
}
bool sideDir(int d){return d==0||d==16||d==17;}
void runCase(vector<int> dirs,int idx,int left){
  if(idx==(int)dirs.size()){
    if(left)return;
    ++cases; dfs((1U<<fam.size())-1,Mask{},Mask{});return;
  }
  int minrest=0;for(int i=idx+1;i<(int)dirs.size();i++)minrest+=sideDir(dirs[i])?3:4;
  int lo=sideDir(dirs[idx])?3:4;
  for(int c=lo;c<=left-minrest;c++){
    fam.push_back({dirs[idx],c});runCase(dirs,idx+1,left-c);fam.pop_back();
  }
}
int main(int argc,char**argv){
  // B={(0,0),(1,0),(0,1)}; side directions 0,16,17 (vertical).
  Mask B; B.put(0);B.put(P);B.put(1);
  for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(x==0||y==0||(x+y)%P==1)sides.put(P*x+y);
  assert(sides.count()==48);
  for(int d=0;d<ND;d++)for(int b=0;b<P;b++){
    Mask l;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(d==P?x==b:(y-d*x-b+P*P)%P==0)l.put(P*x+y);
    assert(l.count()==P);if(!l.meets(B))lines[d].push_back(l);
  }
  int sum=0;for(int d=0;d<ND;d++){assert(lines[d].size()==(sideDir(d)?15:14));sum+=lines[d].size();}assert(sum==255);
  int h=argc>1?atoi(argv[1]):0;
  if(h==3||h==0){runCase({0,16,17},0,18);cout<<"h3 cases "<<cases<<" nodes "<<nodes<<" choices "<<choices<<" survivors "<<found<<endl;}
  if(h==4||h==0){for(int d=1;d<16;d++){if(argc>2&&d!=atoi(argv[2]))continue;auto n0=nodes,c0=cases,f0=found;runCase({0,16,17,d},0,18);cout<<"h4 dir "<<d<<" cases "<<cases-c0<<" nodes "<<nodes-n0<<" survivors "<<found-f0<<endl;}cout<<"h4 total cases "<<cases<<" nodes "<<nodes<<" choices "<<choices<<" survivors "<<found<<endl;}
  if(h==5||h==0){for(int d=1;d<16;d++){if(argc>2&&d!=atoi(argv[2]))continue;auto n0=nodes,c0=cases,f0=found;for(int e=d+1;e<16;e++)runCase({0,16,17,d,e},0,18);cout<<"h5 firstdir "<<d<<" cases "<<cases-c0<<" nodes "<<nodes-n0<<" survivors "<<found-f0<<endl;}cout<<"h5 total cases "<<cases<<" nodes "<<nodes<<" choices "<<choices<<" survivors "<<found<<endl;}
  return found?1:0;
}
