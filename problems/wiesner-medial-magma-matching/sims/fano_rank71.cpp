// Exact, standalone Fano E=28 histogram rank caps. C++17, no solver dependencies.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using H=array<int,7>;using U=uint64_t;using Bits=vector<U>;
const H G[7]={{8,2,2,0,0,0,0},{0,8,0,2,0,2,0},{0,0,8,2,0,0,2},{2,0,0,8,2,0,0},{0,2,0,0,8,0,2},{0,0,2,0,2,8,0},{2,0,0,0,0,2,8}};
int overlap(const H&a,const H&b){int s=0;for(int z=0;z<7;z++)s+=min(a[z],b[z]);return s;}
set<H> signatures;vector<H> dom;long long ab_count=0,support_count=0;
void sig(int b,H&v){if(b==7){signatures.insert(v);return;}for(int z=0;z<7;z++)if(G[b][z]){++v[z];sig(b+1,v);--v[z];}}
void row(int z,int left,H&h){if(z<7){for(int k=0;k<=min(15,left);k++){h[z]=k;row(z+1,left-k,h);}return;}if(left)return;
 for(int b=0;b<7;b++){H f=G[b];f[0]+=7;if(overlap(h,f)>9)return;}++ab_count;
 for(int b=0;b<7;b++){bool ok=false;for(int c=0;c<7;c++)if(h[c]&&G[b][c])ok=true;if(!ok)return;}++support_count;
 for(const H&v:signatures){bool ok=true;for(int c=0;c<7;c++)if(v[c]>h[c]){ok=false;break;}if(ok){dom.push_back(h);return;}}
}
struct Solver{
 int n,W,best=0;uint64_t nodes=0;vector<Bits>adj;vector<int>cur,bestset;
 Solver(const vector<H>&h):n(h.size()),W((n+63)/64),adj(n,Bits(W)){for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(overlap(h[i],h[j])<=9){adj[i][j/64]|=1ull<<(j%64);adj[j][i/64]|=1ull<<(i%64);}}
 int first(const Bits&x){for(int w=0;w<W;w++)if(x[w])return 64*w+__builtin_ctzll(x[w]);return -1;}
 void clear(Bits&x,int i){x[i/64]&=~(1ull<<(i%64));}
 // Greedy proper coloring. The prefix ending at ord[k] uses col[k] colors.
 void color(Bits p,vector<int>&ord,vector<int>&col){for(int c=1;first(p)>=0;c++){Bits q=p;for(int v;(v=first(q))>=0;){ord.push_back(v);col.push_back(c);clear(p,v);clear(q,v);for(int w=0;w<W;w++)q[w]&=~adj[v][w];}}}
 void dfs(Bits p){++nodes;if((int)cur.size()>best){best=cur.size();bestset=cur;}vector<int>ord,col;color(p,ord,col);for(int k=int(ord.size())-1;k>=0;k--){if((int)cur.size()+col[k]<=best)return;int v=ord[k];Bits q(W);for(int w=0;w<W;w++)q[w]=p[w]&adj[v][w];cur.push_back(v);dfs(q);cur.pop_back();clear(p,v);}}
 void run(){if(!n)return;Bits p(W,~0ull);if(n%64)p.back()=(1ull<<(n%64))-1;dfs(p);}
};
int main(){H h{};sig(0,h);row(0,19,h);int sc[16]={};for(const H&v:dom)++sc[v[0]];cout<<"signatures "<<signatures.size()<<" ab "<<ab_count<<" support "<<support_count<<" domain "<<dom.size()<<"\nstar";for(int k=0;k<16;k++)cout<<" "<<sc[k];cout<<"\n";
 const int expected[7][4]={{0,0,3,5},{1,3,5,6},{1,3,5,6},{2,3,5,6},{1,2,5,6},{1,2,5,6},{2,3,5,6}};
 if(signatures.size()!=827||dom.size()!=25951||sc[0]!=16321||sc[1]!=7842||sc[2]!=1660||sc[3]!=128)return 2;
 for(int z=0;z<7;z++)for(int k=z?0:2;k<4;k++){int t=z?9-k:5-k;vector<H>v;for(auto x:dom)if(x[z]>=t)v.push_back(x);Solver s(v);s.run();if(s.best!=expected[z][k])return 3;
  if((int)s.bestset.size()!=s.best)return 4;for(int i=0;i<s.best;i++)for(int j=0;j<i;j++)if(overlap(v[s.bestset[i]],v[s.bestset[j]])>9)return 5;
  cout<<z<<" "<<t<<" "<<v.size()<<" "<<s.best<<" "<<s.nodes<<"\n";
 }
}
