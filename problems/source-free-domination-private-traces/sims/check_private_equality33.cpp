#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using Mask = uint32_t;
int pc(Mask m){return popcount(m);}
// Returns exact (minimum domination cardinality, maximum # external privates).
pair<int,int> parameters(const vector<Mask>& in){
 int n=in.size(),g=n,e=0; Mask all=(1u<<n)-1;
 for(Mask s=0;s<=all;s++){
  int k=pc(s);if(k>g)continue;
  Mask privateOwners=0;bool dom=true;
  for(int v=0;v<n;v++)if(!(s>>v&1)){
   Mask t=in[v]&s;if(!t){dom=false;break;}
   if(pc(t)==1)privateOwners|=t;
  }
  if(dom){if(k<g){g=k;e=0;}e=max(e,pc(privateOwners));}
 }
 return {g,e};
}
vector<Mask> sourceTriangles(const vector<Mask>& in){
 int n=in.size();vector<Mask> ts; Mask seen=0;
 for(int v=0;v<n;v++){
  if(pc(in[v])!=1 || (seen>>v&1))continue;
  int u=countr_zero(in[v]);if(pc(in[u])!=1)continue;
  int w=countr_zero(in[u]);if(w==v || w==u || in[w]!=(1u<<v))continue;
  Mask t=(1u<<v)|(1u<<u)|(1u<<w);ts.push_back(t);seen|=t;
 }
 return ts;
}
bool classified(const vector<Mask>& in){
 auto ts=sourceTriangles(in);Mask all=0;for(auto t:ts)all|=t;
 for(int v=0;v<(int)in.size();v++)if(!(all>>v&1)){
  bool triple=false;int doubled=0;
  for(auto t:ts){int m=pc(in[v]&t);triple|=m==3;doubled+=m>=2;}
  if(!triple && doubled<2)return false;
 }
 return true;
}
uint64_t tests=0,equalities=0;
void check(const vector<Mask>& in){
 if(any_of(in.begin(),in.end(),[](Mask x){return x==0;}))return;
 auto [g,e]=parameters(in);bool eq=2*e==g;
 assert(2*e>=g);assert(eq==classified(in));++tests;equalities+=eq;
}
int main(){
 for(int n=0;n<=5;n++){
  vector<pair<int,int>> arcs;for(int u=0;u<n;u++)for(int v=0;v<n;v++)if(u!=v)arcs.push_back({u,v});
  for(Mask m=0;m<(1u<<arcs.size());m++){
   vector<Mask> in(n);for(int i=0;i<(int)arcs.size();i++)if(m>>i&1)in[arcs[i].second]|=1u<<arcs[i].first;check(in);
  }
 }
 cout<<"exhaustive "<<tests<<" equality "<<equalities<<"\n";
 mt19937 gen(33);for(int n=6;n<=12;n++)for(int i=0;i<1000;i++){
  vector<Mask> in(n);int rate=5+gen()%86;
  for(int v=0;v<n;v++){
   for(int u=0;u<n;u++)if(u!=v && gen()%100<(unsigned)rate)in[v]|=1u<<u;
   if(!in[v])in[v]=1u<<((v+1+gen()%(n-1))%n);
  }
  check(in);
 }
 for(int k=1;k<=4;k++)for(int extra=0;extra<=min(3,12-3*k);extra++){
  int n=3*k+extra;vector<Mask> in(n);for(int v=0;v<3*k;v++)in[v]=1u<<(3*(v/3)+(v+2)%3);
  for(int v=3*k;v<n;v++)in[v]=7u;check(in);
  if(extra&&k>=2){for(int v=3*k;v<n;v++)in[v]=3u|24u;check(in);}
 }
 cout<<"total "<<tests<<" equality "<<equalities<<" PASS\n";
}
