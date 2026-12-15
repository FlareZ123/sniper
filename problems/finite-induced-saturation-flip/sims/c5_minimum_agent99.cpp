// Independent exact census of all labeled 4-regular graphs on nine vertices.
// A saturated order-nine host is 4-regular by the analytic lower-bound proof.
// This code does NOT use the matching-neighborhood lemma to prune the census.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr unsigned n=9, full=(1u<<n)-1;
array<unsigned,n> adj{},deg{};
array<array<unsigned,n>,n> pairIndex{};
vector<unsigned> fiveSets;
uint64_t graphs=0, saturated=0, matching=0;
uint64_t allPairs=(1ull<<36)-1;
unsigned pop(unsigned x){return __builtin_popcount(x);}
unsigned first(unsigned x){return __builtin_ctz(x);}
bool matchingNeighborhoods(){
  for(unsigned u=0;u<n;++u)
    for(unsigned b=adj[u];b;b&=b-1){
      unsigned v=first(b);
      if(pop(adj[u]&adj[v])!=1)return false;
    }
  return true;
}
// On five vertices, a simple 2-regular graph is necessarily C5.
// Exactly two equal +/-1 degree defects, with the appropriate pair status,
// are necessary and sufficient for one toggle to create such a graph.
bool literalSaturated(){
  uint64_t witnessed=0;
  for(unsigned S:fiveSets){
    unsigned low=0,high=0; bool other=false;
    for(unsigned q=S;q;q&=q-1){
      unsigned v=first(q),d=pop(adj[v]&S);
      if(d==1)low|=1u<<v;
      else if(d==3)high|=1u<<v;
      else if(d!=2){other=true;break;}
    }
    if(other)continue;
    if(!low&&!high)return false;
    unsigned defect=0;
    if(pop(low)==2&&!high)defect=low;
    if(pop(high)==2&&!low)defect=high;
    if(!defect)continue;
    unsigned u=first(defect),v=first(defect&(defect-1));
    bool edge=(adj[u]>>v)&1u;
    if((low&&!edge)||(high&&edge))witnessed|=1ull<<pairIndex[u][v];
  }
  return witnessed==allPairs;
}
// Independent recognition as K3 square K3 by the six triangle incidence graph.
bool rookIncidence(){
  vector<unsigned> tri;
  for(unsigned S=0;S<=full;++S)if(pop(S)==3){
    bool clique=true;
    for(unsigned q=S;q;q&=q-1)if(pop(adj[first(q)]&S)!=2)clique=false;
    if(clique)tri.push_back(S);
  }
  if(tri.size()!=6)return false;
  array<unsigned,6> dual{};
  for(unsigned v=0;v<n;++v){
    vector<unsigned> t;
    for(unsigned j=0;j<6;++j)if((tri[j]>>v)&1u)t.push_back(j);
    if(t.size()!=2)return false;
    unsigned a=t[0],b=t[1];
    if((dual[a]>>b)&1u)return false;
    dual[a]|=1u<<b;dual[b]|=1u<<a;
  }
  unsigned A=dual[0],B=63u^A;
  if(pop(A)!=3||pop(B)!=3)return false;
  for(unsigned i=0;i<6;++i)if(dual[i]!=(((A>>i)&1u)?B:A))return false;
  return true;
}
void inspect(){
  ++graphs;
  bool m=matchingNeighborhoods(),s=literalSaturated();
  if(m)++matching;
  if(s)++saturated;
  assert(m==s);
  if(s)assert(rookIncidence());
}
// Vertex-row enumeration: all pairs to smaller indices are already fixed.
// Select exactly the remaining degree of u among later vertices. Prune only
// if a later degree exceeds four or cannot be completed by its remaining row.
void dfs(unsigned u){
  if(u==n){inspect();return;}
  if(deg[u]>4)return;
  unsigned need=4-deg[u],available=0;
  for(unsigned v=u+1;v<n;++v)if(deg[v]<4)available|=1u<<v;
  for(unsigned S=available;;S=(S-1)&available){
    if(pop(S)==need){
      for(unsigned q=S;q;q&=q-1){unsigned v=first(q);++deg[v];adj[v]|=1u<<u;}
      adj[u]|=S;deg[u]+=need;
      bool ok=true;
      for(unsigned v=u+1;v<n;++v)
        if(deg[v]>4||deg[v]+n-u-2<4)ok=false;
      if(ok)dfs(u+1);
      adj[u]^=S;deg[u]-=need;
      for(unsigned q=S;q;q&=q-1){unsigned v=first(q);--deg[v];adj[v]^=1u<<u;}
    }
    if(S==0)break;
  }
}
int main(){
  unsigned i=0;
  for(unsigned u=0;u<n;++u)for(unsigned v=u+1;v<n;++v)pairIndex[u][v]=pairIndex[v][u]=i++;
  for(unsigned S=0;S<=full;++S)if(pop(S)==5)fiveSets.push_back(S);
  assert(fiveSets.size()==126&&i==36);
  dfs(0);
  cout<<"labeled 4-regular graphs="<<graphs<<", local matching="<<matching<<", literal C5-saturated="<<saturated<<'\n';
  assert(saturated==5040&&matching==5040);
}
