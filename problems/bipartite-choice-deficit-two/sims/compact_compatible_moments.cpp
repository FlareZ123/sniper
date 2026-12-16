#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Key=uint64_t;
using Mask=uint8_t;
int N,D,K,all,rankcap; vector<int> supp;
vector<vector<Key>> keys; vector<unordered_map<Key,int>> ids; vector<vector<int32_t>> children; vector<bitset<128>> lim1,lim2;
int pc[128];
int fact(int n){int a=1;for(int i=1;i<=n;++i)a*=i;return a;}
vector<Mask> decode(Key k){vector<Mask> a;while(k){a.push_back(k&127);k>>=7;}return a;}
// Canonicalization uses invariant vertex partitions, then exhaustive within-block permutations.
struct Canon {
 array<int,7> sig{},cls{},order{}; array<array<int,7>,7> pair{};
 vector<vector<int>> blocks; vector<Mask> a; Key best; int aut;
 Canon(const vector<Mask>& b):a(b){
  for(int s:b){int w=1<<(3*(pc[s]-1));for(int i=0;i<N;++i)if(s>>i&1){sig[i]+=w;for(int j=i+1;j<N;++j)if(s>>j&1)pair[i][j]+=w,pair[j][i]+=w;}}
  iota(order.begin(),order.begin()+N,0);sort(order.begin(),order.begin()+N,[&](int i,int j){return sig[i]<sig[j];});
  int t=0;for(int k=0;k<N;++k){if(k&&sig[order[k]]!=sig[order[k-1]])++t;cls[order[k]]=t;}
  for(int iter=0;iter<N&&t+1<N;++iter){
   array<array<int,8>,7> ref{};
   // Exact aggregate pair counts by current class and edge size. Each sum <=21.
   array<array<int,7>,7> agg{};
   for(int i=0;i<N;++i)for(int j=0;j<N;++j)if(i!=j){int p=pair[i][j]; for(int z=0;z<4;++z)agg[i][cls[j]]+=((p>>(3*z))&7)<<(5*z);}
   for(int i=0;i<N;++i){ref[i][0]=cls[i];for(int c=0;c<=t;++c)ref[i][c+1]=agg[i][c];}
   sort(order.begin(),order.begin()+N,[&](int i,int j){return ref[i]<ref[j];});
   int u=0;array<int,7> cl{};for(int k=0;k<N;++k){if(k&&ref[order[k]]!=ref[order[k-1]])++u;cl[order[k]]=u;}
   cls=cl;if(u==t)break;t=u;
  }
  blocks.resize(t+1);for(int i=0;i<N;++i)blocks[cls[i]].push_back(i);
  best=UINT64_MAX;aut=0;
  enumerate(0,0);
 }
 void enumerate(int k,int offset){
  if(k==(int)blocks.size()){
   int mapped[7];for(int j=0;j<N;++j)mapped[order[j]]=1<<j;
   Mask b[7];int d=a.size();for(int i=0;i<d;++i){int s=a[i],m=0;while(s){int j=__builtin_ctz((unsigned)s);m|=mapped[j];s&=s-1;}b[i]=m;}
   sort(b,b+d);Key q=0;for(int j=d-1;j>=0;--j)q=(q<<7)|b[j];
   if(q<best){best=q;aut=1;}else if(q==best)++aut;return;
  }
  auto &g=blocks[k];sort(g.begin(),g.end());do{copy(g.begin(),g.end(),order.begin()+offset);enumerate(k+1,offset+g.size());}while(next_permutation(g.begin(),g.end()));
 }
};
Key canon(const vector<Mask>& a){return Canon(a).best;}
bitset<128> available(const vector<Mask>& a){
 bitset<128> b=lim1[0];
 for(auto s:a)b&=lim1[s];
 if(N>=K+4)for(size_t i=0;i<a.size();++i)for(size_t j=0;j<i;++j)b&=lim2[a[i]|a[j]];
 return b;
}
void generate(){
 keys.resize(D+1);ids.resize(D+1);children.resize(D);
 keys[0]={0};ids[0][0]=0;
 for(int d=0;d<D;++d){
  auto st=chrono::steady_clock::now();auto &next=ids[d+1];auto &ks=keys[d+1];auto &ch=children[d];
  ch.resize(keys[d].size()*supp.size(),-1);
  for(size_t i=0;i<keys[d].size();++i){
   auto a=decode(keys[d][i]);auto avail=available(a);a.push_back(0);
   for(size_t j=0;j<supp.size();++j){int s=supp[j];if(!avail[s])continue;a.back()=s;Key q=canon(a);
    auto [it,ins]=next.emplace(q,ks.size());if(ins)ks.push_back(q);
    ch[i*supp.size()+j]=it->second;
   }
  }
  double sec=chrono::duration<double>(chrono::steady_clock::now()-st).count();cerr<<"degree "<<d+1<<" orbits "<<ks.size()<<" seconds "<<sec<<endl;
 }
}
void writeout(string path){
 ofstream f(path,ios::binary);auto w=[&](auto x){f.write((char*)&x,sizeof(x));};
 w((int32_t)N);w((int32_t)D);w((int32_t)supp.size());for(int s:supp)w((int32_t)s);
 for(int d=0;d<=D;++d)w((int32_t)keys[d].size());
 for(int d=0;d<=D;++d){f.write((char*)keys[d].data(),keys[d].size()*sizeof(Key));if(d<D)f.write((char*)children[d].data(),children[d].size()*sizeof(int32_t));}
 for(int d=0;d<=D;++d){int cnt=0;for(auto k:keys[d]){auto a=decode(k);int u=0,t=0;for(auto s:a)t|=u&s,u|=s;int v=0;if(u==all&&all_of(a.begin(),a.end(),[&](int s){return bool(s&~t);})){v=fact(N)/Canon(a).aut;++cnt;}w((int32_t)v);}cerr<<"objective degree "<<d<<" orbits "<<cnt<<endl;}
 for(int d=0;d<=D;++d)for(auto k:keys[d]){auto a=decode(k);uint64_t wgt=fact(N)/Canon(a).aut;wgt*=fact(d);for(size_t i=0;i<a.size();){size_t j=i+1;while(j<a.size()&&a[j]==a[i])++j;wgt/=fact(j-i);i=j;}for(auto s:a)wgt*=pc[s];w(wgt);}
}
void writepsd(string path){
 ofstream f(path,ios::binary);auto w=[&](auto x){f.write((char*)&x,sizeof(x));};
 vector<int> off(D+2,0);for(int d=0;d<=D;++d)off[d+1]=off[d]+keys[d].size();
 int m=supp.size()+1;int num=off[D-1];w((int32_t)num);w((int32_t)m);
 for(int d=0;d<=D-2;++d){
  auto st=chrono::steady_clock::now();vector<int32_t> row(m*(m+1)/2,-1);
  for(size_t i=0;i<keys[d].size();++i){
   auto a=decode(keys[d][i]);auto av=available(a);int k=0;
   row[k++]=off[d]+i;
   for(int j=1;j<m;++j){int idx=children[d][i*supp.size()+j-1];row[k++]=idx<0?-1:off[d+1]+idx;}
   for(int j=1;j<m;++j){int s=supp[j-1];if(!av[s]){for(int l=j;l<m;++l)row[k++]=-1;continue;}
    a.push_back(s);auto bv=available(a);a.push_back(0);
    for(int l=j;l<m;++l){int t=supp[l-1];if(!bv[t]){row[k++]=-1;continue;}a.back()=t;auto it=ids[d+2].find(canon(a));assert(it!=ids[d+2].end());row[k++]=off[d+2]+it->second;}
    a.pop_back();a.pop_back();
   }
   assert(k==(int)row.size());f.write((char*)row.data(),row.size()*sizeof(int32_t));
  }
  cerr<<"psd degree "<<d<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;
 }
}
int main(int argc,char**argv){
 assert(argc==6||argc==7);
 N=atoi(argv[1]);D=atoi(argv[2]);K=atoi(argv[3]);rankcap=atoi(argv[4]);
 assert(N>=2&&N<=7&&D==N&&K==3&&rankcap>=1&&rankcap<=4);
 all=(1<<N)-1;for(int i=0;i<=all;++i){pc[i]=__builtin_popcount((unsigned)i);if(i&&pc[i]<=rankcap&&pc[i]<=K+1)supp.push_back(i);}
 lim1.resize(all+1);lim2.resize(all+1);for(int u=0;u<=all;++u)for(int s:supp){if(pc[u|s]<=K+2)lim1[u].set(s);if(pc[u|s]<=K+3)lim2[u].set(s);}
 generate();writeout(argv[5]);if(argc>6)writepsd(argv[6]);
}
