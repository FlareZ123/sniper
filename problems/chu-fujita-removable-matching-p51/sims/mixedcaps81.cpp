#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Edge=pair<int,int>;
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){return __builtin_ctz(x);}
struct Color {Mask D,O; int bound,n;};
struct Search {
 int N,lim; Mask full; vector<Mask> adj; vector<Color> colors;
 unordered_set<string> seen; uint64_t raw=0,types=0,conn=0,assignments=0,maxSurvive=0;
 Search(int n,int l):N(n),lim(l),full((Mask(1)<<n)-1),adj(n){
  for(Mask D=0;D<=full;++D){Mask rem=full^D;
   for(Mask O=rem;;O=(O-1)&rem){int p=N-pc(D)-pc(O),n2=N+12*pc(D)+8*p;
    if(n2>=10 && n2<=lim)colors.push_back({D,O,(n2+23)/16,n2});
    if(!O)break;
   }
  }
 }
 string encode(const vector<int>& order)const{
  string s((N*(N-1)/2+7)/8,'\0');int k=0;
  for(int i=0;i<N;i++)for(int j=i+1;j<N;j++,k++)if(adj[order[i]]>>order[j]&1)s[k/8]=char(static_cast<unsigned char>(s[k/8])|(1<<(k%8)));
  return s;
 }
 void markOrbit(vector<int>& order,Mask used,int i){
  if(i==N){assert(int(order.size())==N);seen.insert(encode(order));return;}
  assert(i<int(order.size()));Mask newv=adj[order[i]]&~used;vector<int> a;
  for(Mask b=newv;b;b&=b-1)a.push_back(first(b));
  do{for(int j:a)order.push_back(j);markOrbit(order,used|newv,i+1);for(size_t j=0;j<a.size();j++)order.pop_back();}while(next_permutation(a.begin(),a.end()));
 }
 bool connectedAfter(Mask gone)const{
  Mask left=full^gone;if(!left)return true;Mask seen0=left&-left,todo=seen0;
  while(todo){int x=first(todo);todo&=todo-1;Mask a=adj[x]&left&~seen0;seen0|=a;todo|=a;}
  return seen0==left;
 }
 bool threeConnected()const{
  for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(!connectedAfter((Mask(1)<<i)|(Mask(1)<<j)))return false;
  return true;
 }
 vector<Edge> edges()const{vector<Edge> e;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(adj[i]>>j&1)e.emplace_back(i,j);return e;}
 vector<vector<Mask>> partitions(const vector<Edge>& e)const{
  const int m=e.size(),k=N/2+1;set<vector<Mask>> out;Mask mask=(Mask(1)<<k)-1;
  while(mask<(Mask(1)<<m)){
   vector<int> p(N);iota(p.begin(),p.end(),0);auto root=[&](int a){while(a!=p[a]){p[a]=p[p[a]];a=p[a];}return a;};
   bool tree=true;for(int j=0;j<m;j++)if(!(mask>>j&1)){auto [a,b]=e[j];a=root(a);b=root(b);if(a==b){tree=false;break;}p[a]=b;}
   if(tree){vector<Mask> a(N);for(int j=0;j<m;j++)if(mask>>j&1){auto [u,v]=e[j];a[u]|=Mask(1)<<v;a[v]|=Mask(1)<<u;}
    vector<Mask> path;Mask unseen=full;
    while(unseen){Mask comp=unseen&-unseen,todo=comp;int edges2=0;
     while(todo){int v=first(todo);todo&=todo-1;edges2+=pc(a[v]);Mask q=a[v]&~comp;comp|=q;todo|=q;}
     unseen&=~comp;if(edges2==2*(pc(comp)-1))path.push_back(comp);else assert(edges2==2*pc(comp));
    }
    assert(int(path.size())==N/2-1);sort(path.begin(),path.end());out.insert(path);
   }
   Mask lo=mask&-mask,hi=mask+lo;mask=hi|(((mask^hi)>>2)/lo);
  }
  vector<vector<Mask>> a(out.begin(),out.end());
  sort(a.begin(),a.end(),[](auto&x,auto&y){int sx=0,sy=0;for(auto m:x)sx+=pc(m)>1;for(auto m:y)sy+=pc(m)>1;return sx!=sy?sx>sy:x<y;});
  return a;
 }
 int leaf(const vector<Mask>& paths,const Color& c)const{
  int v=N/2+1;for(Mask m:paths)v+=((m&c.D)==m)-(pc(m&c.O)>=2);return v;
 }
 void process(){
  raw++;vector<int> order(N);iota(order.begin(),order.end(),0);if(seen.count(encode(order)))return;
  types++;for(int i=0;i<N;i++){vector<int> o{i};markOrbit(o,Mask(1)<<i,0);}if(!threeConnected())return;
  conn++;const auto e=edges();const auto paths=partitions(e);assert(!paths.empty());
  vector<int> live;live.reserve(colors.size()/10);
  for(int j=0;j<int(colors.size());j++)if(leaf(paths.front(),colors[j])>colors[j].bound)live.push_back(j);
  maxSurvive=max(maxSurvive,uint64_t(live.size()));
  for(size_t t=1;t<paths.size()&&!live.empty();t++){
   size_t w=0;for(int j:live)if(leaf(paths[t],colors[j])>colors[j].bound)live[w++]=j;live.resize(w);
  }
  assignments+=colors.size();
  if(!live.empty()){
   for(int j:live){const auto& c=colors[j];int best=N;for(auto& path:paths)best=min(best,leaf(path,c));
    cout<<"COUNTEREXAMPLE N="<<N<<" n="<<c.n<<" D="<<c.D<<" O="<<c.O<<" leaf="<<best<<" bound="<<c.bound<<" edges=";for(auto [a,b]:e)cout<<a<<","<<b<<";";cout<<"\n";
   }
  }
 }
 void row(int i,int frontier){
  if(i==N){assert(frontier==N);process();return;}if(i>=frontier)return;
  int need=3-pc(adj[i]);assert(need>=0);vector<int> a;
  for(int j=i+1;j<frontier;j++)if(pc(adj[j])<3)a.push_back(j);
  auto go=[&](auto&&self,int j,int k)->void{
   if(j==int(a.size())){
    if(frontier+k>N)return;
    for(int v=frontier;v<frontier+k;v++){adj[i]|=Mask(1)<<v;adj[v]|=Mask(1)<<i;}
    row(i+1,frontier+k);
    for(int v=frontier;v<frontier+k;v++){adj[i]^=Mask(1)<<v;adj[v]^=Mask(1)<<i;}
    return;
   }
   self(self,j+1,k);
   if(k){int v=a[j];adj[i]|=Mask(1)<<v;adj[v]|=Mask(1)<<i;self(self,j+1,k-1);adj[i]^=Mask(1)<<v;adj[v]^=Mask(1)<<i;}
  };
  go(go,0,need);
 }
 void run(){row(0,1);cout<<"N="<<N<<" raw="<<raw<<" types="<<types<<" 3conn="<<conn<<" colors="<<colors.size()<<" assignments="<<assignments<<" max_after_first="<<maxSurvive<<" orbit_codes="<<seen.size()<<"\n";}
};
int main(int argc,char**argv){int maxN=argc>1?atoi(argv[1]):12,lim=argc>2?atoi(argv[2]):102;for(int n=4;n<=maxN;n+=2){Search s(n,lim);s.run();}}
