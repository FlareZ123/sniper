// Agent19: extend the pair-support lifted moment system with individualization-refinement.
// C++17; optional OpenMP. All orbit and matrix arithmetic exact.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
#include <unordered_map>
#include <limits>
using namespace std;
using Key=__uint128_t;
constexpr int MAX=11;
constexpr int MAXM=MAX*(MAX+1)/2;
int N,M;vector<int> masks={0};int enc[1<<MAX];int pop[MAXM+1];
struct KH{size_t operator()(Key x)const{uint64_t z=(uint64_t)x ^ (uint64_t)(x>>64)*0x9e3779b97f4a7c15ULL;z^=z>>30;z*=0xbf58476d1ce4e5b9ULL;z^=z>>27;z*=0x94d049bb133111ebULL;return z^(z>>31);}};
vector<vector<Key>> keys; vector<vector<int32_t>> children;
uint64_t fact(int n){uint64_t r=1;for(int i=1;i<=n;++i)r*=i;return r;}
struct Graph{
 array<int,MAX> singles{},deg{};array<array<uint8_t,MAX>,MAX> adj{};
 array<int,MAX> a{};int d=0;
 Graph(Key key){while(key){int z=key&127;assert(z>=1&&z<=M&&d<MAX);a[d++]=z;key>>=7;add(z);}}
 void add(int z){int s=masks[z];int i=__builtin_ctz(s);if(pop[z]==1)++singles[i];else{int j=__builtin_ctz(s&(s-1));++deg[i];++deg[j];++adj[i][j];++adj[j][i];}}
 void del(int z){int s=masks[z];int i=__builtin_ctz(s);if(pop[z]==1)--singles[i];else{int j=__builtin_ctz(s&(s-1));--deg[i];--deg[j];--adj[i][j];--adj[j][i];}}
 bool twin(int i,int j)const{if(singles[i]!=singles[j]||deg[i]!=deg[j])return false;for(int k=0;k<N;++k)if(k!=i&&k!=j&&adj[i][k]!=adj[j][k])return false;return true;}
};
struct Canon{
 const Graph& g; Key best=~Key(0);uint32_t aut=0;
 Canon(const Graph& x):g(x){
  array<int,MAX> c{},order{};iota(order.begin(),order.begin()+N,0);
  sort(order.begin(),order.begin()+N,[&](int i,int j){return 16*g.singles[i]+g.deg[i]<16*g.singles[j]+g.deg[j];});
  int t=0;for(int k=0;k<N;++k){if(k&&16*g.singles[order[k]]+g.deg[order[k]]!=16*g.singles[order[k-1]]+g.deg[order[k-1]])++t;c[order[k]]=t;}
  search(c,t+1,1);
 }
 void search(array<int,MAX> c,int t,uint32_t mult){
  array<int,MAX> ord{};iota(ord.begin(),ord.begin()+N,0);
  while(t<N){
   array<uint64_t,MAX> sig{};
   for(int i=0;i<N;++i){uint64_t s=uint64_t(c[i])<<48;for(int j=0;j<N;++j)s+=uint64_t(g.adj[i][j])<<(4*(MAX-1-c[j]));sig[i]=s;}
   sort(ord.begin(),ord.begin()+N,[&](int i,int j){return sig[i]<sig[j];});
   int u=0;array<int,MAX> nc{};
   for(int k=0;k<N;++k){if(k&&sig[ord[k]]!=sig[ord[k-1]])++u;nc[ord[k]]=u;}
   c=nc;++u;if(u==t)break;t=u;
  }
  if(t==N){
   array<int,MAX> b{};for(int k=0;k<g.d;++k){int s=masks[g.a[k]],z=0;while(s){int j=__builtin_ctz(s);z|=1<<c[j];s&=s-1;}b[k]=enc[z];}
   sort(b.begin(),b.begin()+g.d);Key q=0;for(int k=g.d-1;k>=0;--k)q=(q<<7)|b[k];
   if(q<best){best=q;aut=mult;}else if(q==best){aut+=mult;}return;
  }
  array<int,MAX> sizes{};for(int i=0;i<N;++i)++sizes[c[i]];
  int cell=-1;for(int k=0;k<t;++k)if(sizes[k]>1&&(cell<0||sizes[k]<sizes[cell]))cell=k;
  assert(cell>=0);array<int,MAX> v{};int z=0;for(int i=0;i<N;++i)if(c[i]==cell)v[z++]=i;
  bool alltw=true;for(int i=1;i<z;++i)if(!g.twin(v[0],v[i]))alltw=false;
  if(alltw){
   auto nc=c;for(int i=0;i<N;++i)if(nc[i]>cell)nc[i]+=z-1;for(int i=0;i<z;++i)nc[v[i]]=cell+i;
   search(nc,t+z-1,mult*fact(z));return;
  }
  array<bool,MAX> used{};
  for(int j=0;j<z;++j)if(!used[j]){
   int count=1;used[j]=true;for(int k=j+1;k<z;++k)if(!used[k]&&g.twin(v[j],v[k])){used[k]=true;++count;}
   auto nc=c;for(int i=0;i<N;++i)if(nc[i]>=cell)++nc[i];nc[v[j]]=cell;search(nc,t+1,mult*count);
  }
 }
};
void generate(){keys.resize(N+1);children.resize(N);keys[0]={0};
 for(int d=0;d<N;++d){auto st=chrono::steady_clock::now();auto&ks=keys[d+1];auto&ch=children[d];size_t sz=keys[d].size();ch.resize(sz*M);vector<Key> out(sz*M);
  #pragma omp parallel for schedule(dynamic,128)
  for(size_t i=0;i<sz;++i){Graph g(keys[d][i]);assert(g.d==d);array<int,MAX> twins{};for(int j=0;j<N;++j){twins[j]=j;for(int k=0;k<j;++k)if(g.twin(j,k)){twins[j]=twins[k];break;}}
   array<int,(MAX+1)*(MAX+1)> rep{};g.d=d+1;
   for(int z=1;z<=M;++z){int s=masks[z],j=__builtin_ctz(s),u=twins[j],v=MAX;if(pop[z]==2){int k=__builtin_ctz(s&(s-1));v=twins[k];if(u>v)swap(u,v);}int ix=u*(MAX+1)+v;
    if(rep[ix]){out[i*M+z-1]=out[i*M+rep[ix]-1];continue;}rep[ix]=z;
    g.a[d]=z;g.add(z);out[i*M+z-1]=Canon(g).best;g.del(z);
   }
  }
  unordered_map<Key,int,KH> ids;ids.reserve(sz*5);
  for(size_t i=0;i<out.size();++i){auto [it,newq]=ids.emplace(out[i],ks.size());if(newq)ks.push_back(out[i]);ch[i]=it->second;}
  cerr<<"degree "<<d+1<<" orbits "<<ks.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;
 }
}
void writeout(string path){ofstream f(path,ios::binary);auto w=[&](auto x){f.write((char*)&x,sizeof(x));};w((int32_t)N);w((int32_t)N);w((int32_t)M);for(int i=1;i<=M;++i)w((int32_t)masks[i]);for(int d=0;d<=N;++d)w((int32_t)keys[d].size());
 vector<int64_t> off(N+2);for(int d=0;d<=N;++d)off[d+1]=off[d]+keys[d].size();assert(off.back()<INT32_MAX);
 // No raw canonical key/children tables are needed by the LP verifier.
 vector<int32_t> o(off.back());vector<uint64_t> wt(off.back());
 for(int d=0;d<=N;++d){
  #pragma omp parallel for schedule(dynamic,128)
  for(size_t j=0;j<keys[d].size();++j){Graph g(keys[d][j]);Canon c(g);assert(c.best==keys[d][j]&&c.aut>0&&fact(N)%c.aut==0);int u=0,t=0;for(int k=0;k<d;++k){int s=masks[g.a[k]];t|=u&s;u|=s;}
   int v=0;if(u==(1<<N)-1){bool minimal=true;for(int k=0;k<d;++k)if(!(masks[g.a[k]]&~t))minimal=false;if(minimal)v=fact(N)/c.aut;}o[off[d]+j]=v;
   __uint128_t q=fact(N)/c.aut;q*=fact(d);for(int i=0;i<d;){int k=i+1;while(k<d&&g.a[k]==g.a[i])++k;q/=fact(k-i);i=k;}for(int k=0;k<d;++k)q*=pop[g.a[k]];assert(q<=UINT64_MAX&&q>0);wt[off[d]+j]=(uint64_t)q;
  }
 }
 f.write((char*)o.data(),o.size()*4);f.write((char*)wt.data(),wt.size()*8);
 vector<int32_t> ptr={0,1},indices={0};vector<int8_t> vals={1};
 array<array<int,MAX>,MAX> incident{};for(int i=0;i<N;++i){int k=0;for(int z=1;z<=M;++z)if(masks[z]&(1<<i))incident[i][k++]=z-1;assert(k==N);}
 for(int d=0;d<N;++d){auto&ch=children[d];for(size_t i=0;i<keys[d].size();++i){array<array<int,MAX>,MAX> eq{};int rows=0;
   for(int j=0;j<N;++j){array<int,MAX> a{};for(int k=0;k<N;++k)a[k]=ch[i*M+incident[j][k]];sort(a.begin(),a.begin()+N);bool duplicate=false;for(int k=0;k<rows;++k)if(a==eq[k])duplicate=true;if(duplicate)continue;eq[rows++]=a;
    indices.push_back(off[d]+i);vals.push_back(-1);for(int k=0;k<N;){int l=k+1;while(l<N&&a[l]==a[k])++l;indices.push_back(off[d+1]+a[k]);vals.push_back(l-k);k=l;}assert(indices.size()<INT32_MAX);ptr.push_back(indices.size());
   }
  }
 }
 w((int32_t)(ptr.size()-1));w((int32_t)indices.size());f.write((char*)ptr.data(),ptr.size()*4);f.write((char*)indices.data(),indices.size()*4);f.write((char*)vals.data(),vals.size());cerr<<"matrix rows "<<ptr.size()-1<<" nnz "<<indices.size()<<endl;
 ofstream cf(path+".children",ios::binary);cf.write((char*)wt.data(),wt.size()*8);
 for(auto&ch:children)cf.write((char*)ch.data(),ch.size()*4);
}
int main(int argc,char**argv){assert(argc==3);N=atoi(argv[1]);assert(N>=2&&N<=MAX);for(int s=1;s<(1<<N);++s)if(__builtin_popcount(s)<=2){enc[s]=masks.size();masks.push_back(s);pop[enc[s]]=__builtin_popcount(s);}M=masks.size()-1;generate();writeout(argv[2]);}
