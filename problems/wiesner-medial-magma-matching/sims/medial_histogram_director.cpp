#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <unordered_set>
using namespace std;
using Hist=array<int,8>;
using Bits=vector<uint64_t>;
int n,m,R,a,t,N,W;
vector<Hist> V;
vector<Bits> adj,positive;
vector<vector<pair<Hist,int>>> options;
vector<Hist> B;
vector<uint64_t> nodes,prunes;
uint64_t cnodes=0;
vector<int> selected;
unordered_set<uint64_t> seen;
uint64_t canonical(){array<int,8> p{};iota(p.begin(),p.end(),0);uint64_t low=~0ULL;do{uint64_t code=0;for(int i=0;i<m;++i)for(int z=0;z<m;++z)if(B[i][z]>0)code|=1ULL<<(m*p[i]+p[z]);low=min(low,code);}while(next_permutation(p.begin()+1,p.begin()+m));return low;}
int overlap(const Hist &x,const Hist &y){int s=0;for(int z=0;z<m;++z)s+=min(x[z],y[z]);return s;}
void comps(int left,int z,Hist &h){if(z==m-1){h[z]=left;V.push_back(h);return;}for(int k=0;k<=left;++k){h[z]=k;comps(left-k,z+1,h);}}
int first(const Bits &P){for(int w=0;w<W;++w)if(P[w])return w*64+countr_zero(P[w]);return -1;}
int pop(Bits const&P){int k=0;for(auto u:P)k+=popcount(u);return k;}
void del(Bits &P,int v){P[v/64]&=~(1ULL<<(v%64));}
void setbit(Bits &P,int v){P[v/64]|=1ULL<<(v%64);}
Bits intersect(Bits const&P,Bits const&Q){Bits Z(W);for(int i=0;i<W;++i)Z[i]=P[i]&Q[i];return Z;}
void restrict_to(Bits&P,Bits const&Q){for(int i=0;i<W;++i)P[i]&=Q[i];}
// Greedy partition into independent classes. If fewer than cap, no cap-clique.
bool colorPrune(Bits P,int cap){int c=0;while(first(P)>=0){if(++c>=cap)return false;Bits Q=P;for(int v;(v=first(Q))>=0;){del(P,v);del(Q,v);for(int w=0;w<W;++w)Q[w]&=~adj[v][w];}}return true;}
// Complete ordered clique recursion. The coloring supplies a bound for every prefix.
bool clique(Bits P,int k,Hist budget){++cnodes;if(k==0)return true;if(pop(P)<k)return false;for(int z=0;z<m;++z)if(budget[z]==0)restrict_to(P,positive[z]);if(pop(P)<k)return false;
 vector<int> verts,colors;int c=0;Bits PP=P;
 while(first(PP)>=0){++c;Bits Q=PP;for(int v;(v=first(Q))>=0;){verts.push_back(v);colors.push_back(c);del(PP,v);del(Q,v);for(int w=0;w<W;++w)Q[w]&=~adj[v][w];}}
 for(int i=(int)verts.size()-1;i>=0;--i){if(colors[i]<k)return false;int v=verts[i];Hist next=budget;bool ok=true;for(int z=0;z<m;++z)if(V[v][z]==0){if(next[z]==0)ok=false;else --next[z];}if(ok){selected.push_back(v);if(clique(intersect(P,adj[v]),k-1,next))return true;selected.pop_back();}del(P,v);}return false;
}
void show(Hist const&h){for(int z=0;z<m;++z)cout<<h[z]<<' ';cout<<'\n';}
bool dfs(int j,Bits P){++nodes[j];if(pop(P)<n-j){++prunes[j];return false;}
 // At a full B configuration, apply the missing-color capacities to A only.
 if(j==m){Hist budget{};int loss=0;for(int z=0;z<m;++z){budget[z]=a-B[z][z];if(!budget[z])restrict_to(P,positive[z]);loss+=(a-1)*budget[z]-budget[z]*(budget[z]-1)/2;}
  auto w=[](int T){int v=0,s=0;while(T>s){v+=s*(s+1);T-=s+1;++s;}return v+s*T;};
  int q=a*a/m,r=a*a%m,L=((m-r)*w(q)+r*w(q+1)+1)/2;
  if(L>t*a*(a-1)/2+loss){++prunes[j];return false;}
  if(t==1&&m<=8){if(!seen.insert(canonical()).second){++prunes[j];return false;}if(seen.size()%10==0)cout<<"profiles "<<seen.size()<<" clique nodes "<<cnodes<<endl;}if(pop(P)<a||colorPrune(P,a)){++prunes[j];return false;}
  if(clique(P,a,budget)){cout<<"RELAXATION FEASIBLE\nB mixed histograms:\n";for(auto h:B)show(h);cout<<"A full histograms:\n";for(int v:selected)show(V[v]);return true;}return false;
 }
 
 if(t>=2&&j>=1&&colorPrune(P,n-j)){++prunes[j];return false;}
 for(auto const&[h,v]:options[j]){bool ok=true;if(j==0)for(int z=2;z<m;++z)if(h[z-1]<h[z])ok=false;if(!ok)continue;for(auto const&g:B)if(overlap(h,g)>t){ok=false;break;}if(!ok)continue;B.push_back(h);if(dfs(j+1,intersect(P,adj[v])))return true;B.pop_back();}return false;
}
int main(int argc,char**argv){if(argc!=3)return 2;n=atoi(argv[1]);m=atoi(argv[2]);if(!((n==15&&(m==5||m==6))||(n==16&&m==5)))return 2;R=(n-1)/2;a=n-m;t=R-m;if(t<0||a<t*m){cerr<<"heavy rows not automatic\n";return 2;}Hist h{};comps(n,0,h);N=V.size();W=(N+63)/64;cout<<"vertices "<<N<<endl;
 // Deterministic initial degree ordering. Degree is computed exactly, not estimated.
 vector<int> degree(N);for(int i=0;i<N;++i)for(int j=0;j<i;++j){int k=overlap(V[i],V[j]);if(1<=k&&k<=R){++degree[i];++degree[j];}}
 vector<int> ord(N);iota(ord.begin(),ord.end(),0);stable_sort(ord.begin(),ord.end(),[&](int i,int j){return degree[i]>degree[j];});auto old=V;for(int i=0;i<N;++i)V[i]=old[ord[i]];
 adj.assign(N,Bits(W));positive.assign(m,Bits(W));for(int i=0;i<N;++i){for(int z=0;z<m;++z)if(V[i][z])setbit(positive[z],i);for(int j=0;j<i;++j){int k=overlap(V[i],V[j]);if(1<=k&&k<=R){setbit(adj[i],j);setbit(adj[j],i);}}}
 options.resize(m);for(int i=0;i<N;++i){Hist g=V[i];if(g[0]<m)continue;g[0]-=m;int heavy=-1;bool ok=true;for(int z=0;z<m;++z)if(g[z]>t){if(heavy!=-1)ok=false;heavy=z;}if(ok&&heavy>=0)options[heavy].push_back({g,i});}
 // Preserve deterministic option order by histogram lexicographic order (pure heavy first for z=0 is not required).
 for(int z=0;z<m;++z)sort(options[z].begin(),options[z].end(),[z](auto const&x,auto const&y){if(x.first[z]!=y.first[z])return x.first[z]>y.first[z];return x.first<y.first;});
 cout<<"graph built; options";for(auto const&x:options)cout<<' '<<x.size();cout<<endl;
 nodes.resize(m+1);prunes.resize(m+1);Bits all(W,~0ULL);if(N%64)all.back()=(1ULL<<(N%64))-1;
 bool feasible=dfs(0,all);cout<<(feasible?"FEASIBLE":"EXCLUDED")<<" n="<<n<<" m="<<m<<" t="<<t<<"\nnodes";for(auto v:nodes)cout<<' '<<v;cout<<"\nprunes";for(auto v:prunes)cout<<' '<<v;cout<<"\nclique nodes "<<cnodes<<endl;
}
