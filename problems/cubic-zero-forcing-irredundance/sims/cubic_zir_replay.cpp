// g++ -O3 -std=c++17 cubic_zir_replay.cpp -o replay && ./replay
// Exact closure-based ZIr oracle on deterministic sampled cubic graphs.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
using Graph=vector<vector<int>>;
void edge(Graph&g,int a,int b){assert(a!=b&&find(g[a].begin(),g[a].end(),b)==g[a].end());g[a].push_back(b);g[b].push_back(a);}
bool connected(const Graph&g){vector<int>seen(g.size());vector<int>q={0};seen[0]=1;for(size_t i=0;i<q.size();i++)for(int v:g[q[i]])if(!seen[v]){seen[v]=1;q.push_back(v);}return q.size()==g.size();}
Graph sample(int n,mt19937_64&rng){vector<int>stubs;for(int u=0;u<n;u++)for(int j=0;j<3;j++)stubs.push_back(u);while(true){shuffle(stubs.begin(),stubs.end(),rng);Graph g(n);bool good=true;for(int j=0;j<3*n;j+=2){int u=stubs[j],v=stubs[j+1];if(u==v||find(g[u].begin(),g[u].end(),v)!=g[u].end()){good=false;break;}edge(g,u,v);}if(good&&connected(g))return g;}}
Mask closure(const vector<Mask>&a,Mask m){while(true){Mask old=m;for(Mask b=m;b;b&=b-1){int u=__builtin_ctz(b);Mask w=a[u]&~m;if(w&&!(w&(w-1)))m|=w;}if(old==m)return m;}}
Graph sharp(int k){int d=4*k;Graph h(d);for(int i=0;i<d;i++)edge(h,i,(i+1)%d);for(int i=0;i<d/2;i++)edge(h,i,i+d/2);Graph g(10*k);int w=d;for(int i=0;i<d;i++)for(int j:h[i])if(i<j){edge(g,i,w);edge(g,j,w);w++;}assert(w==10*k);for(int i=d;i<w;i+=2)edge(g,i,i+1);return g;}
bool fort(const Graph&g,const vector<int>&f){for(size_t v=0;v<g.size();v++)if(!f[v]){int t=0;for(int w:g[v])t+=f[w];if(t==1)return false;}return true;}
int check(const Graph&g,uint64_t &sets){int n=g.size();assert(n<=20&&connected(g));vector<Mask>a(n);for(int v=0;v<n;v++){assert(g[v].size()==3);for(int w:g[v])a[v]|=1u<<w;}vector<Mask>cl(1u<<n);for(Mask m=0;m<(1u<<n);m++)cl[m]=closure(a,m);int z=0;Mask all=(1u<<n)-1;
 bool k33=n==6; if(k33){ // 3-regular 6-vertex simple connected graph: K3,3 iff triangle-free.
  for(int v=0;v<n;v++)for(int w:g[v])if(a[v]&a[w])k33=false;
 }
 for(Mask S=0;S<=all;S++){bool good=true;for(Mask b=S;b;b&=b-1){Mask x=b&-b;if(cl[S^x]&x){good=false;break;}}if(!good)continue;sets++;int s=pc(S);z=max(z,s);if(n==4){assert(s<=3);continue;}if(k33){assert(s<=4);continue;}Mask D=all^S;int d=pc(D),s3=0;for(Mask b=S;b;b&=b-1){int v=__builtin_ctz(b);int t=pc(a[v]&D);assert(t>=1);s3+=(t==3);}assert(2*s+s3<=3*d);}
 if(n==4)assert(z==3);if(k33)assert(z==4);return z;}
int main(){mt19937_64 rng(520261202);uint64_t sets=0;int samples=0;for(int n=4;n<=18;n+=2){int reps=n<=12?250:60;for(int i=0;i<reps;i++){auto g=sample(n,rng);check(g,sets);samples++;}}for(int k=1;k<=25;k++){auto g=sharp(k);assert(connected(g));for(auto&nb:g)assert(nb.size()==3);int d=4*k;vector<int>f(g.size());fill(f.begin(),f.begin()+d,1);for(int x=d;x<(int)g.size();x++){f[x]=1;assert(fort(g,f));f[x]=0;}if(k<=2)assert(check(g,sets)==6*k);}cout<<"PASS sampled connected cubic graphs="<<samples<<", ZIr sets="<<sets<<", sharp constructions=25 (orders 10..250)\n";}
