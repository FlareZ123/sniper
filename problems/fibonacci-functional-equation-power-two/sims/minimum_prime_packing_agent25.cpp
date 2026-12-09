#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using W=uint64_t; using Bits=vector<W>;
bool disjoint(const Bits&a,const Bits&b){for(size_t i=0;i<a.size();++i) if(a[i]&b[i])return false; return true;}
bool empty(const Bits&a){for(W w:a)if(w)return false;return true;}
int first(const Bits&a){for(size_t i=0;i<a.size();++i)if(a[i])return i*64+__builtin_ctzll(a[i]);return -1;}
void clearbit(Bits&a,int i){a[i/64]&=~(W(1)<<(i%64));}
void setbit(Bits&a,int i){a[i/64]|=W(1)<<(i%64);}
int pop(const Bits&a){int n=0;for(W w:a)n+=__builtin_popcountll(w);return n;}
Bits intersection(const Bits&a,const Bits&b){Bits c=a;for(size_t i=0;i<a.size();++i)c[i]&=b[i];return c;}
struct Search{
 vector<Bits> adj; int n,target,best=0; uint64_t nodes=0; vector<int> path,witness; bool found=false;
 void dfs(Bits P,int depth){
  ++nodes;
  if(depth>best){best=depth;witness=path;}
  if(depth>=target){found=true;return;}
  if(pop(P)+depth<target)return;
  vector<int> order,colors; int color=0; Bits rem=P;
  while(!empty(rem)){
   ++color;Bits Q=rem;
   int v;while((v=first(Q))!=-1){
    order.push_back(v);colors.push_back(color);clearbit(rem,v);clearbit(Q,v);
    for(size_t i=0;i<Q.size();++i)Q[i]&=~adj[v][i];
   }
  }
  for(int j=(int)order.size()-1;j>=0;--j){
   if(depth+colors[j]<target)return;
   int v=order[j];path.push_back(v);
   dfs(intersection(P,adj[v]),depth+1);
   if(found)return;
   path.pop_back();clearbit(P,v);
  }
 }
 bool run(){Bits P((n+63)/64);for(int i=0;i<n;++i)setbit(P,i);dfs(P,0);return found;}
};
int main(int argc,char**argv){
 if(argc<3){cerr<<"usage: clique_bound masks target_total [anchor_index]\n";return 2;}
 ifstream in(argv[1]);int m,N,A;in>>m>>N>>A; int w=(m+63)/64,target=atoi(argv[2]);
 vector<Bits> masks(N,Bits(w)),anchors(A,Bits(w));for(auto&b:masks)for(W&x:b)in>>x;for(auto&b:anchors)for(W&x:b)in>>x;assert(in);W x;assert(!(in>>x));
 int found=0;
 for(int a=0;a<A;++a){if(argc>3&&atoi(argv[3])!=a)continue;
  vector<int> idx;for(int i=0;i<N;++i)if(disjoint(anchors[a],masks[i]))idx.push_back(i);
  int n=idx.size();vector<vector<int>> edges(n);for(int i=0;i<n;++i)for(int j=0;j<i;++j)if(disjoint(masks[idx[i]],masks[idx[j]])){edges[i].push_back(j);edges[j].push_back(i);}
  vector<int> perm(n),inv(n);iota(perm.begin(),perm.end(),0);sort(perm.begin(),perm.end(),[&](int i,int j){return edges[i].size()>edges[j].size();});for(int i=0;i<n;++i)inv[perm[i]]=i;
  Search s;s.n=n;s.target=target-1;s.adj.assign(n,Bits((n+63)/64));for(int i=0;i<n;++i)for(int j:edges[perm[i]])setbit(s.adj[i],inv[j]);
  auto t=chrono::steady_clock::now();bool ok=s.run();
  cout<<"anchor "<<a<<" candidates "<<n<<" nodes "<<s.nodes<<" reached "<<s.best+1<<" target "<<target<<" "<<(ok?"FOUND":"EXCLUDED")<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;
  if(ok){++found;cout<<"witness anchor "<<a;for(int j:s.witness)cout<<" "<<idx[perm[j]];cout<<endl;}
 }
 cout<<"total anchors finding target "<<found<<endl;
}
