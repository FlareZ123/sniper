#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <string>
#include <filesystem>
#include <limits>
#include <map>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint32_t;using Key=uint64_t;constexpr int INF=1000000000;
struct Engine {
 int w; U M;vector<U> rev,init_id;vector<Key> states;unordered_map<Key,U> ids;
 vector<size_t> offsets;vector<U> edges;vector<int> terminal;
 Engine(int w_):w(w_),M((1u<<w)-1),rev(M+1){for(U x=0;x<=M;++x)for(int j=0;j<w;++j)rev[x]|=(x>>j&1)<<(w-1-j);}
 Key raw(U c,U d,U R,U P) const{return Key(c)|(Key(d)<<w)|(Key(R)<<(2*w))|(Key(P)<<(3*w));}
 Key encode(U c,U d,U R,U P) const{c &= M&~(d|((d<<1)&(d>>1))); return min(raw(c,d,R,P),raw(rev[c],rev[d],rev[R],rev[P]));}
 array<U,4> decode(Key x) const{return {U(x)&M,U(x>>w)&M,U(x>>(2*w))&M,U(x>>(3*w))&M};}
 U add(Key x){auto it=ids.find(x);if(it!=ids.end())return it->second; U id=states.size();ids.emplace(x,id);states.push_back(x);return id;}
 U undom(U c,U d) const{return M&~(d|c|(d<<1)|(d>>1));}
 int holes(U c,U d,U R,U e) const {
  if(R&~e)return -1;U a=M&~(c|d|e);
  U up=a&(d<<1)&~(d>>1), down=a&(d>>1)&~(d<<1);if(down&(up>>2))return -1;
  int h=__builtin_popcount(undom(c,d)&~e);return h<=1?h:-1;
 }
 Key next(U c,U d,U P,U e) const {
  U R2 = P&~(e|(e<<1)|(e>>1));
  R2 |= (M>>1)&~(e|(e<<1)|(d>>1)|(c>>1)|(d>>2))&(d|(e>>1));
  R2 |= (M^1)&~(e|(e>>1)|(d<<1)|(c<<1)|(d<<2))&(d|(e<<1));
  U P2=e&undom(c,d);return encode(d,e,R2&M,P2);
 }
 void build(){
  if(w==9){edges.reserve(120000000);ids.reserve(500000);} if(w==10){edges.reserve(650000000);ids.reserve(2500000);}
  for(U d=0;d<=M;++d)init_id.push_back(add(encode(0,d,0,0)));
  for(size_t i=0;i<states.size();++i){auto [c,d,R,P]=decode(states[i]);offsets.push_back(edges.size());terminal.push_back(holes(c,d,R,0));
   U optional=M^R;bool sym=states[i]==raw(rev[c],rev[d],rev[R],rev[P]);
   for(U x=optional;;x=(x-1)&optional){U e=x|R;if(!sym||e<=rev[e]){int h=holes(c,d,R,e);if(h>=0){U z=add(next(c,d,P,e));assert(z<(1u<<27));edges.push_back((z<<5)|(__builtin_popcount(e)<<1)|h);}}if(!x)break;}
  }
  offsets.push_back(edges.size());ids.clear();ids.rehash(0);
 }
 using Costs=vector<array<int,2>>;
 Costs init() const {Costs v(states.size(),{INF,INF});for(U d=0;d<=M;++d)v[init_id[d]][0]=__builtin_popcount(d);return v;}
 Costs step(const Costs& v) const {
  Costs z(states.size(),{INF,INF});
  for(size_t i=0;i<v.size();++i)if(v[i][0]<INF||v[i][1]<INF){int a=v[i][0],b=v[i][1];
   for(size_t j=offsets[i];j<offsets[i+1];++j){U E=edges[j],k=E>>5,c=(E>>1)&15,h=E&1;
    if(a<INF)z[k][h]=min(z[k][h],a+int(c));if(!h&&b<INF)z[k][1]=min(z[k][1],b+int(c));
   }
  }return z;
 }
 pair<int,int> finish(const Costs& v) const {int A=INF,L=INF;for(size_t i=0;i<v.size();++i){if(terminal[i]<0)continue;A=min(A,v[i][0]);if(!terminal[i]){A=min(A,v[i][1]);L=min(L,v[i][0]);}}return {A,L};}
 pair<uint64_t,int> signature(const Costs& v) const{int m=INF;for(auto a:v)m=min(m,min(a[0],a[1]));uint64_t h=1469598103934665603ull;for(auto a:v)for(int x:a){h^=x==INF?UINT32_MAX:U(x-m);h*=1099511628211ull;}return {h,m};}
 bool shift(const Costs& a,const Costs& b,int s) const {for(size_t i=0;i<a.size();++i)for(int j=0;j<2;++j){if(a[i][j]==INF||b[i][j]==INF){if(a[i][j]!=b[i][j])return false;}else if(b[i][j]-a[i][j]!=s)return false;}return true;}
 template<class T> void saveVec(ostream& o,const vector<T>&v){size_t n=v.size();o.write((char*)&n,sizeof(n));o.write((char*)v.data(),n*sizeof(T));assert(o);}
 template<class T> void loadVec(istream& i,vector<T>&v){size_t n;i.read((char*)&n,sizeof(n));assert(i);v.resize(n);i.read((char*)v.data(),n*sizeof(T));assert(i);}
 void run(int maxn,string dir){
  filesystem::create_directories(dir);string graph=dir+"/graph.bin";
  if(filesystem::exists(graph)){ifstream f(graph,ios::binary);loadVec(f,states);loadVec(f,init_id);loadVec(f,offsets);loadVec(f,edges);loadVec(f,terminal);cerr<<"loaded graph "<<states.size()<<" "<<edges.size()<<"\n";}
  else{build();cerr<<"width "<<w<<" states "<<states.size()<<" edges "<<edges.size()<<"\n";ofstream f(graph+".tmp",ios::binary);saveVec(f,states);saveVec(f,init_id);saveVec(f,offsets);saveVec(f,edges);saveVec(f,terminal);f.close();filesystem::rename(graph+".tmp",graph);}
  auto file=[&](int n){return dir+"/vec"+to_string(n)+".bin";};
  map<uint64_t,pair<int,int>>seen;int n=1;Costs v=init();
  while(filesystem::exists(file(n))){ifstream f(file(n),ios::binary);loadVec(f,v);auto[h,m]=signature(v);seen[h]={n,m};++n;}
  if(n>1)v=step(v);
  for(;n<=maxn;++n){auto[A,L]=finish(v);cout<<n<<" "<<A<<" "<<L<<endl;auto[h,m]=signature(v);auto it=seen.find(h);if(it!=seen.end()){auto[n0,m0]=it->second;Costs old;ifstream f(file(n0),ios::binary);loadVec(f,old);if(shift(old,v,m-m0)){cout<<"PERIOD "<<n0<<" "<<n-n0<<" "<<m-m0<<endl;return;}}
   {ofstream f(file(n)+".tmp",ios::binary);saveVec(f,v);f.close();filesystem::rename(file(n)+".tmp",file(n));}seen[h]={n,m};if(n<maxn)v=step(v);
  }cout<<"NO PERIOD"<<endl;
 }
};
int main(int argc,char**argv){if(argc<2)return 1;int w=stoi(argv[1]);assert(w>=1&&w<=10);Engine e(w);e.run(argc>2?stoi(argv[2]):200,argc>3?argv[3]:"/tmp/grid-snap-"+to_string(w));return 0;}
