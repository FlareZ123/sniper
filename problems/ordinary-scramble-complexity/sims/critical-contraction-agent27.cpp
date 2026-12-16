#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int N=14,K=5;
const vector<pair<int,int>> E={{0,3},{0,4},{0,7},{1,3},{1,9},{1,12},{2,5},{2,6},{2,9},{3,8},{4,6},{4,10},{5,7},{5,11},{6,12},{7,10},{8,11},{8,13},{9,11},{10,13},{12,13}};
int pc(unsigned x){return __builtin_popcount(x);}
using Mask=unsigned;
using Key=uint64_t;
int root(array<int,N>&p,int u){while(p[u]!=u)u=p[u];return u;}
vector<Mask> critical(vector<Mask>& cheap){
 set<Mask> z; map<int,int> hist;
 for(Mask S=1;S<(1u<<(N-1));++S){
  vector<pair<int,int>> x;Mask L=0,R=0;
  for(auto [a,b]:E){if(((S>>a)^(S>>b))&1){if(!(S>>a&1))swap(a,b);x.emplace_back(a,b);L|=1u<<a;R|=1u<<b;}}
  if(x.size()<K){cheap.push_back(S);hist[x.size()]++;}
  if(x.size()!=K-1)continue;
  // Direct definition: matching doubled edge + one endpoint per other edge;
  // otherwise all endpoints on a leaf shore plus one nontrivial center.
  if(pc(L)==K-1&&pc(R)==K-1){
   for(int i=0;i<K-1;i++)for(unsigned t=0;t<(1u<<(K-2));t++){
    Mask B=(1u<<x[i].first)|(1u<<x[i].second);int q=0;
    for(int j=0;j<K-1;j++)if(j!=i)B|=1u<<((t>>q++&1)?x[j].first:x[j].second);
    assert(pc(B)==K);z.insert(B);
   }
  }else if(pc(R)==K-1){for(int a=0;a<N;a++){int d=0;for(auto [u,v]:x)d+=u==a;if(d>=2)z.insert(R|(1u<<a));}}
  else if(pc(L)==K-1){for(int b=0;b<N;b++){int d=0;for(auto [u,v]:x)d+=v==b;if(d>=2)z.insert(L|(1u<<b));}}
 }
 for(auto [d,c]:hist)cout<<"cut capacity "<<d<<": "<<c<<"\n";
 return vector<Mask>(z.begin(),z.end());
}
// Exact treewidth via elimination subset DP. Eliminating a vertex set S yields
// adjacency among remaining vertices iff joined by an original path with
// all internal vertices in S. Therefore the fill graph is order-independent.
bool width_at_most(const vector<Mask>& a,int w){
 int m=a.size();Mask all=(1u<<m)-1;
 vector<int8_t> memo(1u<<m,-1);memo[all]=1;
 auto dfs=[&](auto&&self,Mask S)->bool{
  if(memo[S]>=0)return memo[S];
  Mask rem=all^S;
  if(pc(rem)<=w+1){memo[S]=1;return true;}
  for(Mask v=rem;v;v&=v-1){int i=__builtin_ctz(v);Mask r=a[i]&S,nb=a[i]&rem;
   Mask todo=r;
   while(todo){int j=__builtin_ctz(todo);todo&=todo-1;nb|=a[j]&rem;Mask plus=a[j]&S&~r;r|=plus;todo|=plus;}
   nb&=~(1u<<i);
   if(pc(nb)<=w&&self(self,S|(1u<<i))){memo[S]=1;return true;}
  }
  memo[S]=0;return false;
 };
 return dfs(dfs,0);
}
int main(){
 vector<Mask> cheap;auto Z=critical(cheap);cout<<"critical bags "<<Z.size()<<"\n";assert(Z.size()==90);
 // Independent exact order-five witness: all connected triples except those
 // wholly in one of the two induced four-cycles. Check all deletions and cuts.
 vector<Mask> eggs;Mask A=(1u<<0)|(1u<<4)|(1u<<7)|(1u<<10),B=(1u<<2)|(1u<<5)|(1u<<9)|(1u<<11),all=(1u<<N)-1;
 for(Mask T=1;T<=all;T++)if(pc(T)==3&&(T&A)!=T&&(T&B)!=T){int internal=0;for(auto[u,v]:E)internal+=bool(T>>u&1)&&bool(T>>v&1);if(internal>=2)eggs.push_back(T);}
 assert(eggs.size()==34);int deletions=0;
 for(Mask D=0;D<=all;D++)if(pc(D)==K-1){assert(any_of(eggs.begin(),eggs.end(),[&](Mask T){return !(T&D);}));deletions++;}
 for(Mask S:cheap){bool left=false,right=false;for(Mask T:eggs){left|=(T&S)==T;right|=(T&S)==0;}assert(!(left&&right));}
 cout<<"eggs "<<eggs.size()<<", deletions "<<deletions<<", cheap cuts "<<cheap.size()<<"\n";
 // Every connected partition is represented by contracting some subset of E
 // (choose spanning trees of its blocks), including the singleton partition.
 // Enumerate all 2^21 subsets, deduplicate canonical partitions by their
 // minimum-vertex representatives, and test EVERY collapsed partition.
 unordered_set<Key> seen;seen.reserve(1u<<21);
 array<long long,N+1> allparts{},good{},goodtw3{},goodtw2{};vector<int> ex;
 uint64_t full=1ull<<E.size();
 for(uint64_t F=0;F<full;F++){
  array<int,N> p; iota(p.begin(),p.end(),0);
  for(uint64_t x=F;x;x&=x-1){auto [u,v]=E[__builtin_ctzll(x)];u=root(p,u);v=root(p,v);p[max(u,v)]=min(u,v);}
  Key key=0;array<int,N> lab;lab.fill(-1);int m=0;
  for(int i=0;i<N;i++){int j=root(p,i);key|=Key(j)<<(4*i);if(lab[j]<0)lab[j]=m++;lab[i]=lab[j];}
  if(!seen.insert(key).second)continue;
  allparts[m]++;
  bool ok=true;
  for(Mask T:Z){Mask used=0;bool duplicate=false;for(Mask x=T;x;x&=x-1){int l=lab[__builtin_ctz(x)];if(used>>l&1){duplicate=true;break;}used|=1u<<l;}if(!duplicate){ok=false;break;}}
  if(!ok)continue;
  good[m]++;
  vector<Mask> adj(m);for(auto[u,v]:E)if(lab[u]!=lab[v]){adj[lab[u]]|=1u<<lab[v];adj[lab[v]]|=1u<<lab[u];}
  assert(width_at_most(adj,3));goodtw3[m]++;
  if(width_at_most(adj,2))goodtw2[m]++;else if(ex.empty())ex=vector<int>(lab.begin(),lab.end());
 }
 cout<<"blocks all_partitions collapsed tw<=3 tw<=2\n";long long sum=0,c=0;
 for(int m=1;m<=N;m++){cout<<m<<" "<<allparts[m]<<" "<<good[m]<<" "<<goodtw3[m]<<" "<<goodtw2[m]<<"\n";sum+=allparts[m];c+=good[m];}
 cout<<"total edge subsets "<<full<<", partitions "<<sum<<", collapsed "<<c<<"\n";
 cout<<"example treewidth exactly 3 labels:";for(int l:ex)cout<<" "<<l;cout<<"\n";
}
