#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint32_t;
constexpr int INF=1000000000;
struct Edge{U id; uint8_t holes,cost;};
struct Engine {
 int w; U M; vector<U> states; unordered_map<U,U> ids;
 vector<size_t> offsets; vector<Edge> edges; vector<int> terminal;
 Engine(int w_):w(w_),M((1u<<w)-1){}
 U encode(U c,U d,U R,U P) const{return c|(d<<w)|(R<<(2*w))|(P<<(3*w));}
 array<U,4> decode(U x) const{return {x&M,(x>>w)&M,(x>>(2*w))&M,(x>>(3*w))&M};}
 U add(U x){auto it=ids.find(x);if(it!=ids.end())return it->second; U id=states.size();ids.emplace(x,id);states.push_back(x);return id;}
 U undom(U c,U d) const{return M&~(d|c|(d<<1)|(d>>1));}
 int holes(U c,U d,U R,U e) const {
  if(R&~e)return -1;
  U a=M&~(c|d|e);
  U up=a&(d<<1)&~(d>>1), down=a&(d>>1)&~(d<<1);
  if(down&(up>>2))return -1;
  int h=__builtin_popcount(undom(c,d)&~e);return h<=1?h:-1;
 }
 U next(U c,U d,U P,U e) const {
  U R2 = P&~(e|(e<<1)|(e>>1));
  R2 |= (M>>1)&~(e|(e<<1)|(d>>1)|(c>>1)|(d>>2))&(d|(e>>1));
  R2 |= (M^1)&~(e|(e>>1)|(d<<1)|(c<<1)|(d<<2))&(d|(e<<1));
  U P2=e&undom(c,d);
  return encode(d,e,R2&M,P2);
 }
 void build(){
  for(U d=0;d<=M;++d)add(encode(0,d,0,0));
  for(size_t i=0;i<states.size();++i){
   auto [c,d,R,P]=decode(states[i]);offsets.push_back(edges.size());terminal.push_back(holes(c,d,R,0));
   U optional=M^R;
   for(U x=optional;;x=(x-1)&optional){U e=x|R;int h=holes(c,d,R,e);if(h>=0){U z=add(next(c,d,P,e));edges.push_back({z,(uint8_t)h,(uint8_t)__builtin_popcount(e)});}if(!x)break;}
  }
  offsets.push_back(edges.size());ids.clear();ids.rehash(0);
 }
 using Costs=vector<array<int,2>>;
 Costs init() const {Costs v(states.size(),{INF,INF});for(U d=0;d<=M;++d)v[d][0]=__builtin_popcount(d);return v;}
 Costs step(const Costs& v) const {
  Costs z(states.size(),{INF,INF});
  for(size_t i=0;i<v.size();++i)if(v[i][0]<INF||v[i][1]<INF){
   for(size_t j=offsets[i];j<offsets[i+1];++j){auto e=edges[j];
    if(v[i][0]<INF)z[e.id][e.holes]=min(z[e.id][e.holes],v[i][0]+e.cost);
    if(!e.holes&&v[i][1]<INF)z[e.id][1]=min(z[e.id][1],v[i][1]+e.cost);
   }
  }return z;
 }
 pair<int,int> finish(const Costs& v) const {int A=INF,L=INF;for(size_t i=0;i<v.size();++i){if(terminal[i]<0)continue;A=min(A,v[i][0]);if(!terminal[i]){A=min(A,v[i][1]);L=min(L,v[i][0]);}}return {A,L};}
 pair<uint64_t,int> signature(const Costs& v) const{int m=INF;for(auto a:v)m=min(m,min(a[0],a[1]));uint64_t h=1469598103934665603ull;for(auto a:v)for(int x:a){h^=x==INF?UINT32_MAX:U(x-m);h*=1099511628211ull;}return {h,m};}
 bool shift(const Costs& a,const Costs& b,int s) const {for(size_t i=0;i<a.size();++i)for(int j=0;j<2;++j){if(a[i][j]==INF||b[i][j]==INF){if(a[i][j]!=b[i][j])return false;}else if(b[i][j]-a[i][j]!=s)return false;}return true;}
 void run(int maxn){build();cerr<<"width "<<w<<" states "<<states.size()<<" edges "<<edges.size()<<"\n"; auto v=init();map<uint64_t,pair<int,int>> seen;
  for(int n=1;n<=maxn;++n){auto [A,L]=finish(v);cout<<n<<" "<<A<<" "<<L<<"\n";auto [h,m]=signature(v);auto it=seen.find(h);if(it!=seen.end()){auto [n0,m0]=it->second;auto old=init();for(int k=1;k<n0;++k)old=step(old);if(shift(old,v,m-m0)){cout<<"PERIOD "<<n0<<" "<<n-n0<<" "<<m-m0<<"\n";return;}}seen[h]={n,m};v=step(v);}
  cout<<"NO PERIOD\n";
 }
};
int main(int argc,char**argv){if(argc<2)return 1;int w=stoi(argv[1]);assert(w>=1&&w<=8);Engine e(w);e.run(argc>2?stoi(argv[2]):200);return 0;}
