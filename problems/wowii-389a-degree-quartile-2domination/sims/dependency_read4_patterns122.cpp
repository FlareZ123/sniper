// Exhaustive canonical multihypergraph augmentation, with final-level chunks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
#include <chrono>
using namespace std;
using Mask=uint16_t;
using Pat=vector<Mask>;
struct Hash { size_t operator()(Pat const& a) const {size_t h=0x9e3779b97f4a7c15ULL;for(auto x:a)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
int r,cap,support;
int pop(Mask m){return __builtin_popcount((unsigned)m);}
using Sig=vector<int>;
vector<int> colors(vector<Sig> const& s){vector<Sig> x=s;sort(x.begin(),x.end());x.erase(unique(x.begin(),x.end()),x.end());vector<int> c;for(auto const& t:s)c.push_back(lower_bound(x.begin(),x.end(),t)-x.begin());return c;}
Pat canonical(Pat const& p){
 vector<Sig> sig(r,Sig(r-1));
 for(auto e:p)for(int i=0;i<r;i++)if(e>>i&1)sig[i][pop(e)-2]++;
 auto c=colors(sig);
 while(true){
  int before=*max_element(c.begin(),c.end())+1;
  for(int i=0;i<r;i++){
   vector<Sig> es;
   for(auto e:p)if(e>>i&1){Sig t;for(int j=0;j<r;j++)if(j!=i&&(e>>j&1))t.push_back(c[j]);sort(t.begin(),t.end());es.push_back(t);}
   sort(es.begin(),es.end());sig[i]={c[i]};for(auto const& e:es){sig[i].push_back(-1);for(int x:e)sig[i].push_back(x);}
  }
  c=colors(sig);if(*max_element(c.begin(),c.end())+1==before)break;
 }
 int n=*max_element(c.begin(),c.end())+1;vector<vector<int>> gs(n);for(int i=0;i<r;i++)gs[c[i]].push_back(i);
 int perm[9]={};Pat best;bool init=false;
 auto go=[&](auto&& self,int k,int base)->void{
  if(k==n){Pat q;for(auto e:p){Mask x=0;for(int i=0;i<r;i++)if(e>>i&1)x|=Mask(1)<<perm[i];q.push_back(x);}sort(q.begin(),q.end());if(!init||q<best){best=move(q);init=true;}return;}
  auto g=gs[k];do{for(int j=0;j<(int)g.size();j++)perm[g[j]]=base+j;self(self,k+1,base+g.size());}while(next_permutation(g.begin(),g.end()));
 };
 go(go,0,0);return best;
}
bool connected(Pat const& p){Mask a=1;while(true){Mask b=a;for(auto e:p)if(a&e)b|=e;if(a==b)return a==((1<<r)-1);a=b;}}
int main(int argc,char** argv){
 assert(argc==5||argc==7);string dir=argv[1];cap=atoi(argv[2]);support=atoi(argv[3]);int R=atoi(argv[4]);assert(cap<=4&&R<=8);
 int chunk=argc==7?atoi(argv[5]):-1,chunks=argc==7?atoi(argv[6]):1;
 assert(chunks>0&&chunk<chunks);
 auto path=[&](bool all,int k,int ch){return dir+"/aug122_"+(all?"all_":"")+"c"+to_string(cap)+"_s"+to_string(support)+"_r"+to_string(k)+(ch<0?"":"_chunk"+to_string(ch))+".txt";};
 vector<Pat> old{Pat{}};int first=2;
 if(chunk>=0){first=R;ifstream f(path(true,R-1,-1));assert(f);int n;f>>n;assert(n>0);old.clear();for(int i=0;i<n;i++){int m;f>>m;Pat p(m);for(auto &x:p){int z;f>>z;x=z;}if(i*1LL*chunks/n==chunk)old.push_back(p);}assert(f.good()||f.eof());}
 for(r=first;r<=R;r++){
  auto t=chrono::steady_clock::now();unordered_set<Pat,Hash> out;Mask v=Mask(1)<<(r-1);uint64_t generated=0;
  for(auto const& p:old){
   vector<pair<Mask,int>> g;vector<int> spare(r-1,cap);for(auto e:p){if(g.empty()||g.back().first!=e)g.push_back({e,1});else g.back().second++;for(int i=0;i<r-1;i++)spare[i]-=(e>>i)&1;}
   Pat acc;
   auto pairgo=[&](auto&& self,int i,int left)->void{
    if(i==r-1){generated++;if(chunk<0||connected(acc))out.insert(canonical(acc));return;}
    int top=min(left,spare[i]);auto sz=acc.size();for(int k=0;k<=top;k++){self(self,i+1,left-k);acc.push_back(v|(Mask(1)<<i));}acc.resize(sz);
   };
   auto extend=[&](auto&& self,int j,int left)->void{
    if(j==(int)g.size()){pairgo(pairgo,0,left);return;}
    auto [e,m]=g[j];int top=pop(e)<support?min(m,left):0;auto sz=acc.size();
    for(int k=0;k<=top;k++){acc.resize(sz);for(int z=0;z<m-k;z++)acc.push_back(e);for(int z=0;z<k;z++)acc.push_back(e|v);self(self,j+1,left-k);}acc.resize(sz);
   };
   extend(extend,0,cap);
  }
  old.assign(out.begin(),out.end());sort(old.begin(),old.end());vector<Pat> conn;for(auto const& p:old)if(connected(p))conn.push_back(p);
  cerr<<"r="<<r<<" all="<<old.size()<<" connected="<<conn.size()<<" generated="<<generated<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;
  ofstream f(path(false,r,chunk));assert(f);f<<conn.size()<<"\n";for(auto const& p:conn){f<<p.size();for(auto e:p)f<<" "<<e;f<<"\n";}
  if(chunk<0){ofstream all(path(true,r,-1));assert(all);all<<old.size()<<"\n";for(auto const& p:old){all<<p.size();for(auto e:p)all<<" "<<e;all<<"\n";}}
 }
}
