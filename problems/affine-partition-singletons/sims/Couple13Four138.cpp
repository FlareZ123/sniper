// Run after FourUniformGraph138.cpp: ./first4 graphs.txt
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
struct Shape{G g;array<vector<int>,16> m;};
vector<int> dirs;vector<Shape> cat;vector<int> z,om;long long tries[16],passes[16],finals;int orbit;
U pack(const vector<int>&v,int w=1){U a=0;for(int x:v)a=17*a+mod(x*w);return a;}
vector<int> unpack(U k,int n){vector<int>a(n);for(int i=n-1;i>=0;i--){a[i]=k%17;k/=17;}return a;}
vector<int> weights(const vector<int>&ids,int i){vector<int>a;for(int j:ids){int v=1;for(int k:ids)if(j!=k)v=mod(v*(z[i]-z[k])*inv[mod(z[j]-z[k])]);a.push_back(v);}return a;}
void couple(int d,const vector<vector<int>>&ls){if(d==16){++finals;cerr<<"SURVIVOR orbit="<<orbit<<" z=";for(int x:z)cerr<<x<<",";cerr<<" lists=";for(auto&v:ls)cerr<<v.size()<<",";cerr<<'\n';return;}
 int n=d-3;assert(n<=12);vector<unordered_map<U,vector<int>>> maps(13);vector<vector<pair<U,vector<int>>>> kv(13);
 for(int i=0;i<13;i++){for(int k:ls[i])maps[i][pack(cat[k].m[d],inv[om[i]])].push_back(k);for(auto &[key,v]:maps[i])kv[i].push_back({key,unpack(key,n)});if(kv[i].empty())return;}
 vector<int>ids(13);iota(ids.begin(),ids.end(),0);sort(ids.begin(),ids.end(),[&](int a,int b){return kv[a].size()<kv[b].size();});ids.resize(n);
 vector<int>rest;for(int i=0;i<13;i++)if(find(ids.begin(),ids.end(),i)==ids.end())rest.push_back(i);sort(rest.begin(),rest.end(),[&](int a,int b){return kv[a].size()<kv[b].size();});
 vector<vector<int>> w;for(int i:rest)w.push_back(weights(ids,i));vector<int> pick(n);vector<vector<int>> next(13);
 function<void(int)>rec=[&](int j){if(j<n){for(int k=0;k<(int)kv[ids[j]].size();k++){pick[j]=k;rec(j+1);}return;}++tries[d];
  for(int r=0;r<(int)rest.size();r++){U key=0;for(int h=0;h<n;h++){int x=0;for(int j=0;j<n;j++)x+=w[r][j]*kv[ids[j]][pick[j]].second[h];key=17*key+x%17;}auto it=maps[rest[r]].find(key);if(it==maps[rest[r]].end())return;next[rest[r]]=it->second;}
  for(int j=0;j<n;j++)next[ids[j]]=maps[ids[j]].at(kv[ids[j]][pick[j]].first);++passes[d];couple(d+1,next);
 };rec(0);
}
vector<vector<int>> zsets(){set<unsigned>seen;vector<vector<int>>out;for(int a=0;a<17;a++)for(int b=a+1;b<17;b++)for(int c=b+1;c<17;c++)for(int d=c+1;d<17;d++){
 unsigned m=(1u<<a)|(1u<<b)|(1u<<c)|(1u<<d);if(seen.count(m))continue;for(int u=1;u<17;u++)for(int v=0;v<17;v++){unsigned s=0;for(int x:{a,b,c,d})s|=1u<<mod(u*x+v);seen.insert(s);}vector<int>t;for(int x=0;x<17;x++)if(!(m>>x&1))t.push_back(x);out.push_back(t);}assert(out.size()==11);return out;}
void run(int id,unsigned mask,const vector<G>&gs){orbit=id;dirs.clear();for(int s=0;s<17;s++)if(!(mask>>s&1))dirs.push_back(s);assert(dirs.size()==14);set<G>cent;
 for(auto&g:gs){int c4=mom(g,4,dirs[0]);if(!c4)continue;int a=dirs[0],b=dirs[1];int m1=mod(mom(g,5,a)*inv[mod(5*c4)]),m2=mod(mom(g,5,b)*inv[mod(5*mom(g,4,b))]);int x=mod((m1-m2)*inv[mod(b-a)]),y=mod(m1+a*x);G h;for(int k=0;k<17;k++)h[k]=mod(g[mod(k+x)]-y);for(int s:dirs)assert(mom(h,5,s)==0);cent.insert(h);}
 cat.clear();for(auto&g:cent){Shape s;s.g=g;for(int d=4;d<=15;d++)for(int j=0;j<d-3;j++)s.m[d].push_back(mom(g,d,dirs[j]));cat.push_back(s);}cerr<<"orbit "<<id<<" centered="<<cat.size()<<'\n';assert(cat.size()==(id==1?336:id==2?1144:432));
 map<int,vector<int>> by;for(int i=0;i<(int)cat.size();i++)by[cat[i].m[4][0]].push_back(i);fill(tries,tries+16,0);fill(passes,passes+16,0);finals=0;
 for(auto&t:zsets()){z=t;om.clear();for(int x:z){int v=1;for(int y:z)if(x!=y)v=mod(v*(x-y));om.push_back(inv[v]);}for(int a=1;a<17;a++){vector<vector<int>>ls;bool ok=1;for(int i=0;i<13;i++){ls.push_back(by[mod(om[i]*a)]);if(ls.back().empty())ok=0;}if(ok)couple(6,ls);}}
 for(int d=6;d<=15;d++)cerr<<"d="<<d<<" tries="<<tries[d]<<" passes="<<passes[d]<<'\n';cerr<<"finals="<<finals<<'\n';assert(finals==0);}
int main(int argc,char**argv){assert(argc==2);for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int i=0;i<17;i++){pows[i][0]=1;for(int k=1;k<17;k++)pows[i][k]=pows[i][k-1]*i%17;}ifstream f(argv[1]);assert(f);string ln;int id=0;unsigned m=0;vector<G>gs;
 while(getline(f,ln)){istringstream ss(ln);if(ln[0]=='#'){if(id)run(id,m,gs);gs.clear();string h,w;ss>>h>>id>>w>>m;}else{unsigned u,v;G g;ss>>u>>v;for(int&x:g)ss>>x;assert(ss);gs.push_back(g);}}if(id)run(id,m,gs);assert(id==3);}
