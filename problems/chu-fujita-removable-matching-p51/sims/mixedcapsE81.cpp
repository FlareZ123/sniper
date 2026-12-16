#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;using Edge=pair<int,int>;
int pc(Mask x){return __builtin_popcount(x);}int first(Mask x){return __builtin_ctz(x);}
struct Color{uint16_t D,O,E;uint8_t bound;};
struct Path{Mask mask;array<uint8_t,16> order;uint8_t len;};
struct Part{vector<Path> paths;array<Mask,3> special{};vector<Mask> key;};
struct Case{
 int N,lim,m;Mask full;vector<Edge> edges;array<Mask,16> adj{};vector<Color> colors;
 Case(int n,int l,vector<Edge> e):N(n),lim(l),m(e.size()),full((Mask(1)<<n)-1),edges(move(e)){
  for(auto[a,b]:edges){adj[a]|=Mask(1)<<b;adj[b]|=Mask(1)<<a;}
 }
 void getColors(){for(Mask R=0;R<=full;R++){Mask rem=full^R;int nr=pc(R);for(Mask O=rem;;O=(O-1)&rem){int p=N-nr-pc(O),n=N+12*nr+8*p;if(n>=10&&n<=lim){for(Mask D=R;;D=(D-1)&R){colors.push_back({uint16_t(D),uint16_t(O),uint16_t(R^D),uint8_t((n+23)/16)});if(!D)break;}}if(!O)break;}}}
 bool tree(Mask cot)const{array<int,16> p{};iota(p.begin(),p.end(),0);auto root=[&](int a){while(a!=p[a]){p[a]=p[p[a]];a=p[a];}return a;};for(int j=0;j<m;j++)if(!(cot>>j&1)){auto[a,b]=edges[j];a=root(a);b=root(b);if(a==b)return false;p[a]=b;}return true;}
 Part makepart(Mask cot)const{array<Mask,16> a{};for(int j=0;j<m;j++)if(cot>>j&1){auto[u,v]=edges[j];a[u]|=Mask(1)<<v;a[v]|=Mask(1)<<u;}Part part;Mask unseen=full;
  for(int v=0;v<N;v++)if(pc(a[v])==2){Mask stub=adj[v]^a[v];assert(pc(stub)==1);int w=first(stub);int j=pc(adj[v]&(stub-1));assert(j<3&&w!=v);part.special[j]|=Mask(1)<<v;}
  for(int v=0;v<N;v++)if(pc(a[v])<=1&&(unseen>>v&1)){Path path{};path.mask=0;int x=v;while(true){path.order[path.len++]=x;path.mask|=Mask(1)<<x;unseen&=~(Mask(1)<<x);Mask next=a[x]&unseen;if(!next)break;x=first(next);}part.paths.push_back(path);}
  assert((int)part.paths.size()==N/2-1);sort(part.paths.begin(),part.paths.end(),[](auto&x,auto&y){return x.len!=y.len?x.len<y.len:x.mask<y.mask;});
  for(auto&p:part.paths){Mask code=0; // 4-bit labels; use a delimiter word per path to preserve order
   part.key.push_back(p.len);for(int j=0;j<p.len;j++){code=p.order[j];part.key.push_back(code);}}
  return part;
 }
 int leaf(const Part&p,const Color&c,Mask special)const{
  int v=N/2+1;Mask O=c.O,D=c.D;for(auto& path:p.paths){Mask M=path.mask;
   if((M&D)==M){v++;continue;}
   if(pc(M&O)<2)continue;
   if(!(M&special)){v--;continue;}
   bool seen=false;for(int j=0;j<path.len;j++){Mask b=Mask(1)<<path.order[j];if(b&special)seen=false;else if(b&O){if(seen){v--;break;}seen=true;}}
  }return v;
 }
 Mask randomTree(mt19937&g)const{vector<int> order(m);iota(order.begin(),order.end(),0);shuffle(order.begin(),order.end(),g);array<int,16> p{};iota(p.begin(),p.end(),0);auto root=[&](int a){while(a!=p[a])a=p[a];return a;};Mask cot=(Mask(1)<<m)-1;for(int j:order){auto[a,b]=edges[j];a=root(a);b=root(b);if(a!=b){p[a]=b;cot^=Mask(1)<<j;}}assert(pc(cot)==N/2+1);return cot;}
 void run(int id){getColors();vector<Part> parts;set<vector<Mask>> seen;vector<Color> live;mt19937 g(81001+id);uint64_t initial=colors.size();vector<Part> firstParts;
  for(int j=0;j<128;j++){auto p=makepart(randomTree(g));if(seen.insert(p.key).second)firstParts.push_back(move(p));}
  sort(firstParts.begin(),firstParts.end(),[](auto&a,auto&b){auto sc=[](auto&x){int r=0;for(auto&p:x.paths)if(p.len>=2)r++;return r;};return sc(a)>sc(b);});
  live.swap(colors);size_t afterfirst=0;int used=0;for(auto&p:firstParts){size_t w=0;for(auto c:live)if(leaf(p,c,c.E)>c.bound)live[w++]=c;live.resize(w);if(!used)afterfirst=w;used++;parts.push_back(move(p));if(live.empty())break;}
  size_t afterrandom=live.size();if(!live.empty()){
   int k=N/2+1;Mask cot=(Mask(1)<<k)-1;
   while(cot<(Mask(1)<<m)){if(tree(cot)){auto p=makepart(cot);if(seen.insert(p.key).second){size_t w=0;for(auto c:live)if(leaf(p,c,c.E)>c.bound)live[w++]=c;live.resize(w);parts.push_back(move(p));if(live.empty())break;}}Mask lo=cot&-cot,hi=cot+lo;cot=hi|(((cot^hi)>>2)/lo);}
  }
  size_t worst=live.size();uint64_t orientations=0,fail=0;
  if(worst){ // Need every exact tree: random candidates not all used in worst case only if live survived every firstParts entry, which it did.
   for(auto c:live){auto rec=[&](auto&&self,Mask left,array<Mask,3> e)->void{if(left){Mask b=left&-left;for(int j=0;j<3;j++){e[j]|=b;self(self,left^b,e);e[j]^=b;}return;}orientations++;int best=100;for(auto&p:parts){Mask S=0;for(int j=0;j<3;j++)S|=e[j]&p.special[j];best=min(best,leaf(p,c,S));if(best<=c.bound)return;}fail++;cout<<"COUNTEREXAMPLE id="<<id<<" D="<<c.D<<" O="<<c.O<<" E="<<c.E<<" Eports="<<e[0]<<","<<e[1]<<","<<e[2]<<" ml="<<best<<" bound="<<(int)c.bound<<"\n";};rec(rec,c.E,{});}
  }
  cout<<"id="<<id<<" N="<<N<<" assignments="<<initial<<" first="<<afterfirst<<" random="<<afterrandom<<" pessimistic="<<worst<<" orientations="<<orientations<<" failures="<<fail<<" parts="<<parts.size()<<"\n";cout.flush();
 }
};
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]),lim=argc>3?atoi(argv[3]):102;int N,id=0;while(cin>>N){vector<Edge> e(3*N/2);for(auto&[a,b]:e)cin>>a>>b;int z=id++;if(z>=lo&&z<hi){Case s(N,lim,e);s.run(z);}}return 0;}
