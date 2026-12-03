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
using namespace std;
using Key=uint64_t;
constexpr int MAX=10;
int N,M;vector<int> masks={0};int enc[1<<MAX];int pop[64];
vector<vector<Key>> keys; vector<unordered_map<Key,int>> ids;vector<vector<int32_t>> children;
uint64_t fact(int n){uint64_t r=1;for(int i=1;i<=n;++i)r*=i;return r;}
vector<int> decode(Key k){vector<int>a;while(k){a.push_back(k&63);k>>=6;}return a;}
struct Canon{
 array<int,MAX> sig{},cls{},order{},mapped{};array<array<int,MAX>,MAX> adj{};
 vector<vector<int>> blocks;vector<int>a;Key best=UINT64_MAX;int aut=0;
 Canon(const vector<int>& b):a(b){
  for(int z:b){int s=masks[z];int i=__builtin_ctz(s);if(pop[z]==1)sig[i]+=32;else{int j=__builtin_ctz(s&(s-1));++sig[i];++sig[j];++adj[i][j];++adj[j][i];}}
  iota(order.begin(),order.begin()+N,0);sort(order.begin(),order.begin()+N,[&](int i,int j){return sig[i]<sig[j];});
  int t=0;for(int k=0;k<N;++k){if(k&&sig[order[k]]!=sig[order[k-1]])++t;cls[order[k]]=t;}
  for(int iter=0;iter<N&&t+1<N;++iter){
   array<array<int,MAX+1>,MAX>ref{};
   for(int i=0;i<N;++i){ref[i][0]=cls[i];for(int j=0;j<N;++j)ref[i][cls[j]+1]+=adj[i][j];}
   sort(order.begin(),order.begin()+N,[&](int i,int j){return ref[i]<ref[j];});int u=0;array<int,MAX>cl{};
   for(int k=0;k<N;++k){if(k&&ref[order[k]]!=ref[order[k-1]])++u;cl[order[k]]=u;}cls=cl;if(u==t)break;t=u;
  }
  blocks.resize(t+1);for(int i=0;i<N;++i)blocks[cls[i]].push_back(i);
  enumerate(0,0,1);
 }
 void enumerate(int k,int offset,int mult){
  if(k==(int)blocks.size()){
   int b[MAX];int d=a.size();for(int i=0;i<d;++i){int s=masks[a[i]],m=0;while(s){int j=__builtin_ctz(s);m|=mapped[j];s&=s-1;}b[i]=enc[m];}
   sort(b,b+d);Key q=0;for(int j=d-1;j>=0;--j)q=(q<<6)|b[j];
   if(q<best){best=q;aut=mult;}else if(q==best)aut+=mult;return;
  }
  auto&g=blocks[k];bool twins=true;
  // Same singleton count follows from the invariant signature. Pairwise
  // transpositions are automorphisms when all other incidences agree.
  for(int a:g)for(int b:g)if(a!=b)for(int j=0;j<N;++j)if(j!=a&&j!=b&&adj[a][j]!=adj[b][j])twins=false;
  sort(g.begin(),g.end());do{for(int j=0;j<(int)g.size();++j)mapped[g[j]]=1<<(offset+j);enumerate(k+1,offset+g.size(),mult*(twins?fact(g.size()):1));if(twins)break;}while(next_permutation(g.begin(),g.end()));
 }
};
Key canon(const vector<int>&a){return Canon(a).best;}
void generate(){keys.resize(N+1);ids.resize(N+1);children.resize(N);keys[0]={0};ids[0][0]=0;
 for(int d=0;d<N;++d){auto st=chrono::steady_clock::now();auto&next=ids[d+1];auto&ks=keys[d+1];auto&ch=children[d];ch.resize(keys[d].size()*M);
  for(size_t i=0;i<keys[d].size();++i){auto a=decode(keys[d][i]);a.push_back(0);for(int j=1;j<=M;++j){a.back()=j;Key q=canon(a);auto[it,ins]=next.emplace(q,ks.size());if(ins)ks.push_back(q);ch[i*M+j-1]=it->second;}}
  cerr<<"degree "<<d+1<<" orbits "<<ks.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;
 }
}
void writeout(string path){ofstream f(path,ios::binary);auto w=[&](auto x){f.write((char*)&x,sizeof(x));};w((int32_t)N);w((int32_t)N);w((int32_t)M);for(int i=1;i<=M;++i)w((int32_t)masks[i]);for(int d=0;d<=N;++d)w((int32_t)keys[d].size());
 for(int d=0;d<=N;++d){f.write((char*)keys[d].data(),keys[d].size()*8);if(d<N)f.write((char*)children[d].data(),children[d].size()*4);}
 for(int d=0;d<=N;++d)for(auto k:keys[d]){auto a=decode(k);int u=0,t=0;for(int z:a){int s=masks[z];t|=u&s;u|=s;}int v=0;if(u==(1<<N)-1&&all_of(a.begin(),a.end(),[&](int z){return bool(masks[z]&~t);})){v=fact(N)/Canon(a).aut;}w((int32_t)v);}
 for(int d=0;d<=N;++d)for(auto k:keys[d]){auto a=decode(k);uint64_t wt=fact(N)/Canon(a).aut;wt*=fact(d);for(size_t i=0;i<a.size();){size_t j=i+1;while(j<a.size()&&a[j]==a[i])++j;wt/=fact(j-i);i=j;}for(int z:a)wt*=pop[z];w(wt);}
}
int main(int argc,char**argv){assert(argc==3);N=atoi(argv[1]);assert(N>=2&&N<=MAX);for(int s=1;s<(1<<N);++s)if(__builtin_popcount(s)<=2){enc[s]=masks.size();masks.push_back(s);pop[enc[s]]=__builtin_popcount(s);}M=masks.size()-1;generate();writeout(argv[2]);}
