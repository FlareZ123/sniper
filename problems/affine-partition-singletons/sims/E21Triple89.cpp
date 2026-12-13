#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <numeric>
#include <set>
using namespace std;
constexpr int P=17, ND=P+1, N=P*P;
struct Mask {
  array<uint64_t,5> w{};
  void put(int i){w[i/64]|=1ULL<<(i%64);}
  bool meets(const Mask& b)const{for(int i=0;i<5;i++)if(w[i]&b.w[i])return true;return false;}
  Mask operator|(const Mask& b)const{Mask r;for(int i=0;i<5;i++)r.w[i]=w[i]|b.w[i];return r;}
  Mask operator&(const Mask& b)const{Mask r;for(int i=0;i<5;i++)r.w[i]=w[i]&b.w[i];return r;}
  Mask operator-(const Mask& b)const{Mask r;for(int i=0;i<5;i++)r.w[i]=w[i]&~b.w[i];return r;}
  bool operator==(const Mask& b)const{return w==b.w;}
  int count()const{int n=0;for(auto x:w)n+=__builtin_popcountll(x);return n;}
};
struct Line{int d,b;Mask m;};
array<vector<Line>,ND> lines;
vector<Line> missingOrbits;
Mask sides, cap1, cap3, missing;
int md,mb;
uint64_t nodes=0, choices=0, found=0, cases=0;
bool stopAtOne=true;
int binom(int n,int k){if(k<0||k>n)return 0;int a=1;for(int j=1;j<=k;j++)a=a*(n-j+1)/j;return a;}
struct Family{int d,c;};
vector<Family> fam;
vector<pair<int,int>> selected;
bool dfs(unsigned todo,Mask once,Mask twice,Mask thrice){
  ++nodes;
  if(!todo){++found;cout<<"SURVIVOR M="<<md<<":"<<mb;for(auto [d,i]:selected)cout<<" "<<d<<":"<<i;cout<<endl;return true;}
  int best=-1, nb=1000000;vector<int> allowed;
  Mask bad=thrice|(twice-cap3)|(once&cap1);
  for(int j=0;j<(int)fam.size();j++)if(todo>>j&1){
    vector<int> ok;for(int i=0;i<(int)lines[fam[j].d].size();i++)if(!(lines[fam[j].d][i].d==md&&lines[fam[j].d][i].b==mb)&&!lines[fam[j].d][i].m.meets(bad))ok.push_back(i);
    if((int)ok.size()<fam[j].c)return false;
    int n=binom(ok.size(),fam[j].c);if(n<nb){best=j;nb=n;allowed=move(ok);}
  }
  assert(best>=0);
  int d=fam[best].d,c=fam[best].c; bool any=false;
  auto choose=[&](auto&& self,int start,int k,Mask m)->void{
    if(any&&stopAtOne)return;
    if(k==0){++choices;if(dfs(todo^(1U<<best),once|m,twice|(once&m),thrice|(twice&m)))any=true;return;}
    for(int a=start;a+k<=(int)allowed.size();a++){
      selected.emplace_back(d,lines[d][allowed[a]].b);self(self,a+1,k-1,m|lines[d][allowed[a]].m);selected.pop_back();if(any&&stopAtOne)return;
    }
  };
  choose(choose,0,c,Mask{});return any;
}
bool sideDir(int d){return d==0||d==16||d==17;}
int minSize(int d){return (sideDir(d)?3:4)+(d==md);}
bool runCase(vector<int> dirs,int idx,int left){
  if(idx==(int)dirs.size()){
    if(left)return false;
    ++cases; return dfs((1U<<fam.size())-1,Mask{},Mask{},Mask{});
  }
  int minrest=0;for(int i=idx+1;i<(int)dirs.size();i++)minrest+=minSize(dirs[i]);
  int lo=minSize(dirs[idx]);
  bool any=false;
  for(int c=lo;c<=left-minrest;c++){
    fam.push_back({dirs[idx],c});if(runCase(dirs,idx+1,left-c))any=true;fam.pop_back();if(any&&stopAtOne)return true;
  }
  return any;
}
int mod(int a){a%=P;return a<0?a+P:a;}
int inv(int a){assert(a%P);for(int i=1;i<P;i++)if(mod(i*a)==1)return i;assert(false);return 0;}
array<int,3> canon(int d,int b){
  // Coefficients of x,y,z (x+y+z=1): y-dx-b=0 or x-b=0.
  array<int,3> a=d==P?array<int,3>{mod(1-b),mod(-b),mod(-b)}:array<int,3>{mod(-d-b),mod(1-b),mod(-b)};
  for(int x:a)assert(x); sort(a.begin(),a.end()); array<int,3> best={P,P,P};
  do{array<int,3> v={1,mod(a[1]*inv(a[0])),mod(a[2]*inv(a[0]))};best=min(best,v);}while(next_permutation(a.begin(),a.end()));
  return best;
}
int main(int argc,char**argv){
  Mask B; B.put(0);B.put(P);B.put(1);
  for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(x==0||y==0||(x+y)%P==1)sides.put(P*x+y);
  assert(sides.count()==48);
  set<array<int,3>> seen;
  for(int d=0;d<ND;d++)for(int b=0;b<P;b++){
    Mask l;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(d==P?x==b:mod(y-d*x-b)==0)l.put(P*x+y);
    assert(l.count()==P);if(!l.meets(B)){Line L={d,b,l};lines[d].push_back(L);if(seen.insert(canon(d,b)).second)missingOrbits.push_back(L);}
  }
  cout<<"M orbits "<<missingOrbits.size()<<endl;
  int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):missingOrbits.size();
  if(argc>3&&atoi(argv[3])==0)stopAtOne=false;
  for(int i=first;i<last;i++){
    auto M=missingOrbits[i];md=M.d;mb=M.b;missing=M.m;cap1=sides-missing;cap3=missing-sides;
    auto n0=nodes,c0=cases,f0=found;
    if(runCase({0,16,17},0,19)&&stopAtOne)return 1;
    for(int d=1;d<16;d++)if(runCase({0,16,17,d},0,19)&&stopAtOne)return 1;
    for(int d=1;d<16;d++)for(int e=d+1;e<16;e++)if(runCase({0,16,17,d,e},0,19)&&stopAtOne)return 1;
    cout<<"M "<<i<<" "<<md<<":"<<mb<<" cases "<<cases-c0<<" nodes "<<nodes-n0<<" survivors "<<found-f0<<endl;
  }
  cout<<"total cases "<<cases<<" nodes "<<nodes<<" choices "<<choices<<" survivors "<<found<<endl;
  return found?1:0;
}
