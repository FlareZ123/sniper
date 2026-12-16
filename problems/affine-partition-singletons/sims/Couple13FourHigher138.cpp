// Exact coupled search for first nonzero homogeneous moment k=5,6,8.
// Input: graph census output of FourUniformGraph138.cpp.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <unordered_map>
#include <vector>
using namespace std;using G=array<int,17>;using U=uint64_t;
int pows[17][17],inv[17];int mod(int x){x%=17;return x<0?x+17:x;}
int mom(const G&g,int d,int slope){int a=0;for(int x=0;x<17;x++)a+=pows[mod(g[x]-slope*x)][d];return a%17;}
struct Shape{G g;array<vector<int>,16> m;};vector<Shape>cat;
vector<int> dirs,z,om,baseids;vector<vector<int>> orbitids;long long tries[16],passes[16],finals;int orbit,top;
U pack(const vector<int>&v,int w=1){U a=0;for(int x:v)a=17*a+mod(x*w);return a;}
vector<int> unpack(U k,int n){vector<int>a(n);for(int i=n-1;i>=0;i--){a[i]=k%17;k/=17;}return a;}
vector<int> weights(const vector<int>&ids,int i){vector<int>a;for(int j:ids){int v=1;for(int k:ids)if(j!=k)v=mod(v*(z[i]-z[k])*inv[mod(z[j]-z[k])]);a.push_back(v);}return a;}
void couple(int d,const vector<vector<int>>&ls){if(d==16){++finals;cerr<<"SURVIVOR top="<<top<<" orbit="<<orbit<<" z=";for(int x:z)cerr<<x<<",";cerr<<" lists=";for(auto&v:ls)cerr<<v.size()<<",";cerr<<'\n';return;}
 int n=d-3;assert(n<=12);vector<unordered_map<U,vector<int>>> maps(13);vector<vector<pair<U,vector<int>>>> kv(13);
 for(int i=0;i<13;i++){for(int k:ls[i])maps[i][pack(cat[k].m[d],inv[om[i]])].push_back(k);for(auto &[key,v]:maps[i])kv[i].push_back({key,unpack(key,n)});if(kv[i].empty())return;}
 vector<int>ids(13);iota(ids.begin(),ids.end(),0);sort(ids.begin(),ids.end(),[&](int a,int b){return kv[a].size()<kv[b].size();});ids.resize(n);
 vector<int>rest;for(int i=0;i<13;i++)if(find(ids.begin(),ids.end(),i)==ids.end())rest.push_back(i);sort(rest.begin(),rest.end(),[&](int a,int b){return kv[a].size()<kv[b].size();});
 vector<vector<int>>w;for(int i:rest)w.push_back(weights(ids,i));vector<int>pick(n);vector<vector<int>>next(13);
 function<void(int)>rec=[&](int j){if(j<n){for(int k=0;k<(int)kv[ids[j]].size();k++){pick[j]=k;rec(j+1);}return;}++tries[d];
  bool any=0;for(int j=0;j<n;j++)any|=kv[ids[j]][pick[j]].first!=0;if(d==top&&!any)return;
  for(int r=0;r<(int)rest.size();r++){U key=0;for(int h=0;h<n;h++){int x=0;for(int j=0;j<n;j++)x+=w[r][j]*kv[ids[j]][pick[j]].second[h];key=17*key+x%17;}auto it=maps[rest[r]].find(key);if(it==maps[rest[r]].end())return;next[rest[r]]=it->second;}
  for(int j=0;j<n;j++)next[ids[j]]=maps[ids[j]].at(kv[ids[j]][pick[j]].first);++passes[d];
  if(d==top){ // ids at this stage are canonical shape IDs; fix two active levels by a global affine shear
    vector<int>act;for(int i=0;i<13;i++)if(pack(cat[next[i][0]].m[d]))act.push_back(i);assert(act.size()>=2);
    sort(act.begin(),act.end(),[&](int a,int b){return next[a].size()<next[b].size();});int a=act[0],b=act[1];vector<vector<int>>expanded(13);
    for(int i=0;i<13;i++){if(i==a||i==b)expanded[i]=next[i];else for(int k:next[i])for(int j:orbitids[k/289])expanded[i].push_back(j);}
    couple(d+1,expanded);
  }else couple(d+1,next);
 };rec(0);
}
vector<vector<int>> zsets(){set<unsigned>seen;vector<vector<int>>out;for(int a=0;a<17;a++)for(int b=a+1;b<17;b++)for(int c=b+1;c<17;c++)for(int d=c+1;d<17;d++){
 unsigned m=(1u<<a)|(1u<<b)|(1u<<c)|(1u<<d);if(seen.count(m))continue;for(int u=1;u<17;u++)for(int v=0;v<17;v++){unsigned s=0;for(int x:{a,b,c,d})s|=1u<<mod(u*x+v);seen.insert(s);}vector<int>t;for(int x=0;x<17;x++)if(!(m>>x&1))t.push_back(x);out.push_back(t);}assert(out.size()==11);return out;}
G canonical(const G&g){G best;best.fill(17);for(int a=0;a<17;a++){G h;for(int x=0;x<17;x++)h[x]=mod(g[mod(x+a)]-g[a]);best=min(best,h);}return best;}
void run(int id,unsigned mask,const vector<G>&gs){orbit=id;dirs.clear();for(int s=0;s<17;s++)if(!(mask>>s&1))dirs.push_back(s);assert(dirs.size()==14);set<G>cent;
 for(auto&g:gs){bool ok=1;for(int d=4;d<top;d++)for(int j=0;j<d-3;j++)if(mom(g,d,dirs[j]))ok=0;if(ok)cent.insert(canonical(g));}
 const int expect[3][3]={{150,112,76},{22,48,12},{14,16,12}};assert(cent.size()==expect[top==5?0:top==6?1:2][id-1]);
 cat.clear();baseids.clear();orbitids.clear();for(auto&g:cent){baseids.push_back(cat.size());orbitids.push_back({});for(int a=0;a<17;a++)for(int b=0;b<17;b++){Shape s;for(int x=0;x<17;x++)s.g[x]=mod(g[mod(x-a)]+b);for(int d=top;d<=15;d++)for(int j=0;j<d-3;j++)s.m[d].push_back(mom(s.g,d,dirs[j]));orbitids.back().push_back(cat.size());cat.push_back(s);}}
 cerr<<"top="<<top<<" orbit="<<id<<" canonical="<<cent.size()<<" actual="<<cat.size()<<'\n';fill(tries,tries+16,0);fill(passes,passes+16,0);finals=0;
 for(auto&t:zsets()){z=t;om.clear();for(int x:z){int v=1;for(int y:z)if(x!=y)v=mod(v*(x-y));om.push_back(inv[v]);}vector<vector<int>>ls(13,baseids);couple(top,ls);}
 for(int d=top;d<=15;d++)cerr<<"d="<<d<<" tries="<<tries[d]<<" passes="<<passes[d]<<'\n';cerr<<"finals="<<finals<<'\n';assert(finals==0);}
int main(int argc,char**argv){assert(argc==3);top=atoi(argv[2]);assert(top==5||top==6||top==8);for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int i=0;i<17;i++){pows[i][0]=1;for(int k=1;k<17;k++)pows[i][k]=pows[i][k-1]*i%17;}ifstream f(argv[1]);assert(f);string ln;int id=0;unsigned m=0;vector<G>gs;
 while(getline(f,ln)){istringstream ss(ln);if(ln[0]=='#'){if(id)run(id,m,gs);gs.clear();string h,w;ss>>h>>id>>w>>m;}else{unsigned u,v;G g;ss>>u>>v;for(int&x:g)ss>>x;assert(ss);gs.push_back(g);}}if(id)run(id,m,gs);assert(id==3);}
