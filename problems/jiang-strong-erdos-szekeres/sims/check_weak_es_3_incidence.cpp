#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using E=array<int,3>;
const int N=12;
vector<E> edges;
uint64_t cases=0,assignments=0;
// Every possible realization is represented by a choice of one of six local
// total orders on each edge. Feasibility is acyclicity of their union.
void audit(int n){
 bitset<81> feasible;
 for(int code=0;code<1296;code++){
  int t=code,mid=0,power=1;array<unsigned,N> adj{};
  for(const E&e:edges){int x=t%6;t/=6;int b=x/2,a=(b+1)%3,c=(b+2)%3;if(x%2)swap(a,c);
   adj[e[a]]|=1u<<e[b];adj[e[b]]|=1u<<e[c];mid+=power*b;power*=3;
  }
  unsigned alive=(1u<<n)-1;
  for(int i=0;i<n;i++){
   unsigned incoming=0;for(int u=0;u<n;u++)if(alive>>u&1)incoming|=adj[u];
   unsigned sources=alive&~incoming;if(!sources)break;
   alive &= ~(sources & -sources);
  }
  if(!alive)feasible.set(mid);
 }
 assert(feasible.any());
 for(int a=0;a<81;a++)if(feasible[a]){
  assignments++;
  bool ok=false;for(int b=0;b<81;b++)if(feasible[b]){int x=a,y=b;bool disjoint=true;for(int i=0;i<4;i++){if(x%3==y%3){disjoint=false;break;}x/=3;y/=3;}if(disjoint){ok=true;break;}}
  if(!ok){cerr<<"counterexample middle code "<<a<<" on "<<n<<" vertices\n";for(auto e:edges)cerr<<e[0]<<e[1]<<e[2]<<" ";cerr<<"\n";exit(1);}
 }
 cases++;
}
void generate(int n){
 if(edges.size()==4){audit(n);return;}
 // An edge using j old vertices and 3-j new vertices has a unique canonical
 // labeling for the new vertices, regardless of their eventual positions.
 for(unsigned m=0;m<(1u<<n);m++){
  int j=__builtin_popcount(m);if(j>3)continue;
  E e;int p=0;for(int v=0;v<n;v++)if(m>>v&1)e[p++]=v;for(int v=n;p<3;v++)e[p++]=v;
  if(find(edges.begin(),edges.end(),e)!=edges.end())continue;
  edges.push_back(e);generate(n+3-j);edges.pop_back();
 }
}
int main(){edges.push_back({0,1,2});generate(3);cout<<"canonical labeled-edge cases "<<cases<<", feasible middle assignments "<<assignments<<", every one avoidable\n";}
