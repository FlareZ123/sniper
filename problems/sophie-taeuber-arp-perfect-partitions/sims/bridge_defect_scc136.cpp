// Exact SCC + modular + additive-cube sieve for bounded-defect square gaps.
// Reproduce D<=10: ./bridge_defect_scc136 10 64 150 10000000 21
// D<=9 (smaller modulus): ./bridge_defect_scc136 9 32 100 2000000 12
// For the second command use the full 21-modulus version for D9 if comparing counts.
// Any limit hit reports INCOMPLETE and exits nonzero; no numerical approximations.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
const vector<int> mods={3,5,7,9,11,13,17,19,23,25,27,29,31,37,41,43,47,49,53,59,61};
struct M {int p; U sq,mask;};
vector<M> ms;
int D,B,limit,largest,A; U nodes,cap; vector<int> sums,witness;
vector<vector<int>> edges;
struct State {array<array<U,64>,21> a;};
U rot(U x,int k,M m) {if(!k)return x;return ((x>>k)|(x<<(m.p-k)))&m.mask;}
bool step(const State &s,State &out,int d){
  for(size_t j=0;j<ms.size();j++){
    auto m=ms[j]; U any=0; int k=d%m.p;
    for(int a=0;a<m.p;a++) {out.a[j][a]=rot(s.a[j][a],k,m)&m.sq;any|=out.a[j][a];if(++k==m.p)k=0;}
    if(!any)return false;
  }
  return true;
}
int target(int r,int d) {return (r-A-d%B+B*2)%B;}
bool dfs(int r,const State &s){
  ++nodes;int n=int(sums.size())-1;
  if(n>largest){largest=n;witness=sums;}
  if(n>=limit||nodes>=cap)return true;
  for(int d:edges[r]){
    int v=sums.back()+d; bool bad=false;
    for(int k=1;3*k<=n+1;k++)if(v-sums[n+1-k]==sums[n+1-k]-sums[n+1-2*k]&&sums[n+1-k]-sums[n+1-2*k]==sums[n+1-2*k]-sums[n+1-3*k]){bad=true;break;}
    if(bad)continue;
    State out;if(!step(s,out,d))continue;
    sums.push_back(v);
    if(dfs(target(r,d),out))return true;
    sums.pop_back();
  }
  return false;
}
// Potentials phi(v) = constant[v] - depth[v] * lambda. Every edge must satisfy d=lambda+phi(t)-phi(s).
bool affine_component(const vector<int> &C){
  vector<int> c(B),depth(B,-1),todo{C[0]};depth[C[0]]=0;
  for(size_t i=0;i<todo.size();i++)for(int d:edges[todo[i]]){int t=target(todo[i],d);if(depth[t]<0){depth[t]=depth[todo[i]]+1;c[t]=c[todo[i]]+d;todo.push_back(t);}}
  if(todo.size()!=C.size()){cerr<<"not SCC\n";exit(2);}int num=0,den=0;
  for(int s:C)for(int d:edges[s]){int t=target(s,d),n=d+c[s]-c[t],e=1+depth[s]-depth[t];if(!e){if(n)return false;}else if(!den){num=n;den=e;}else if(num*e!=den*n)return false;}
  return true;
}
int main(int argc,char **argv){
  if(argc<2)return 2;
  D=atoi(argv[1]);B=argc>2?atoi(argv[2]):64;limit=argc>3?atoi(argv[3]):100;cap=argc>4?strtoull(argv[4],0,10):10000000;
  if(D<0||D>128||B<2||B>256||limit<1)return 2;
  int np=argc>5?atoi(argv[5]):int(mods.size());if(np<0||np>int(mods.size()))return 2;
  int one=argc>6?atoi(argv[6]):-1;
  State init{};for(int j=0;j<np;j++){int p=mods[j];U S=0;for(int x=0;x<p;x++)S|=U(1)<<(x*x%p);ms.push_back({p,S,(U(1)<<p)-1});for(int a=0;a<p;a++)init.a[j][a]=S;}
  vector<int> S,square(B);for(int x=0;x<B;x++)square[x*x%B]=1;for(int s=0;s<B;s++)if(square[s])S.push_back(s);
  int glob=0,globaff=0;U total=0;bool any=false;
  for(A=0;A<B;A++){
    if(one>=0&&A!=one)continue;
    vector<vector<int>> all(B);vector<vector<bool>> reach(B,vector<bool>(B));for(int s:S){reach[s][s]=true;for(int d=0;d<=D;d++)if(square[target(s,d)]){all[s].push_back(d);reach[s][target(s,d)]=true;}}
    for(int k:S)for(int s:S)if(reach[s][k])for(int t:S)if(reach[k][t])reach[s][t]=true;
    vector<bool> seen(B);largest=0;nodes=0;bool stop=false;int maxaff=0,ct=0;
    for(int s:S)if(!seen[s]){
      vector<int> C;for(int t:S)if(reach[s][t]&&reach[t][s]){C.push_back(t);seen[t]=true;}
      edges.assign(B,{});for(int v:C)for(int d:all[v])if(reach[target(v,d)][s])edges[v].push_back(d);
      if(affine_component(C)){maxaff=max(maxaff,int(C.size()));continue;}
      ct++;for(int v:C){sums={0};if(dfs(v,init)){stop=true;break;}}
      if(stop)break;
    }
    glob=max(glob,largest);globaff=max(globaff,maxaff);total+=nodes;any|=stop;
    cout<<"D "<<D<<" base "<<B<<" A "<<A<<" nonaff "<<ct<<" max "<<largest<<" aff "<<maxaff<<" nodes "<<nodes<<(stop?" INCOMPLETE":" EXHAUSTED")<<endl;
  }
  cout<<"RESULT D "<<D<<" B "<<B<<" primes "<<np<<" max "<<glob<<" aff "<<globaff<<" nodes "<<total<<(any?" INCOMPLETE":" EXHAUSTED")<<endl;
  return any?1:0;
}
