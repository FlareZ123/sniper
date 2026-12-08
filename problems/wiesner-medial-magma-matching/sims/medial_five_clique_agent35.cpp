#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <cstdlib>
using namespace std;
using Hist=array<uint8_t,10>; using Bits=vector<uint64_t>;
int n,m,R,N,W; vector<Hist> V; vector<Bits> adj; vector<int> sol; uint64_t nodes=0;
int overlap(const Hist &x,const Hist &y){int s=0;for(int z=0;z<m;++z)s+=min(x[z],y[z]);return s;}
void comps(int left,int z,Hist &h){if(z==m-1){h[z]=left;V.push_back(h);return;}for(int k=0;k<=left;++k){h[z]=k;comps(left-k,z+1,h);}}
int first(const Bits &P){for(int w=0;w<W;++w)if(P[w])return w*64+countr_zero(P[w]);return -1;}
int pop(Bits const&P){int k=0;for(auto u:P)k+=popcount(u);return k;}
void del(Bits &P,int v){P[v/64]&=~(1ULL<<(v%64));}
void setbit(Bits &P,int v){P[v/64]|=1ULL<<(v%64);}
Bits intersect(Bits const&P,Bits const&Q){Bits Z(W);for(int i=0;i<W;++i)Z[i]=P[i]&Q[i];return Z;}
void show(int v){for(int z=0;z<m;++z)cerr<<int(V[v][z])<<' ';cerr<<'\n';}
bool clique(Bits P,int k){++nodes;if(k==0)return true;if(pop(P)<k)return false;
 vector<int> verts,colors;int c=0;Bits PP=P;
 while(first(PP)>=0){++c;Bits Q=PP;for(int v;(v=first(Q))>=0;){verts.push_back(v);colors.push_back(c);del(PP,v);del(Q,v);for(int w=0;w<W;++w)Q[w]&=~adj[v][w];}}
 for(int i=(int)verts.size()-1;i>=0;--i){if(colors[i]<k)return false;int v=verts[i];sol.push_back(v);if(clique(intersect(P,adj[v]),k-1))return true;sol.pop_back();del(P,v);}return false;
}
int main(int argc,char**argv){if(argc!=4)return 2;n=atoi(argv[1]);m=atoi(argv[2]);R=(n-1)/2;int target=atoi(argv[3]);if(n<1||n>50||m<1||m>10||target<1)return 2;Hist h{};comps(n,0,h);N=V.size();W=(N+63)/64;cerr<<"N="<<N<<" W="<<W<<'\n';
 vector<int> degree(N);for(int i=0;i<N;++i)for(int j=0;j<i;++j){int k=overlap(V[i],V[j]);if(1<=k&&k<=R){++degree[i];++degree[j];}}
 vector<int> ord(N);iota(ord.begin(),ord.end(),0);stable_sort(ord.begin(),ord.end(),[&](int i,int j){return degree[i]>degree[j];});auto old=V;for(int i=0;i<N;++i)V[i]=old[ord[i]];
 adj.assign(N,Bits(W));for(int i=0;i<N;++i){for(int j=0;j<i;++j){int k=overlap(V[i],V[j]);if(1<=k&&k<=R){setbit(adj[i],j);setbit(adj[j],i);}}}
 cerr<<"built graph\n";
 int count=0;
 for(int v=0;v<N;++v){bool sorted=true;for(int z=1;z<m;++z)if(V[v][z]>V[v][z-1])sorted=false;if(!sorted)continue;
  ++count;sol={v};bool yes=clique(adj[v],target-1);if(yes){cerr<<"YES nodes="<<nodes<<" anchor="<<count<<'\n';for(auto x:sol)show(x);return 1;}
  if(count%10==0)cerr<<"anchor "<<count<<" nodes "<<nodes<<'\n';
 }
 cerr<<"NO anchors="<<count<<" nodes="<<nodes<<'\n';return 0;
}
