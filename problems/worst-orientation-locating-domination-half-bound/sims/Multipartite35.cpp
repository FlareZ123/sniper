#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cstdlib>
#include <utility>
#include <cassert>
using namespace std;
// Exact enumeration of orientations of the complete r-partite graph (2,...,2), r<=4.
// A set of omitted vertices U is feasible iff all masks in[v]&~U are nonzero and distinct.
int main(int argc,char**argv){
  int r=argc>1?atoi(argv[1]):4; if(r<2||r>4)return 2;
  int n=2*r; uint32_t all=(1u<<n)-1;
  vector<pair<int,int>> es;
  for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(u/2!=v/2)es.push_back({u,v});
  assert(es.size()==size_t(2*r*(r-1)));
  struct Omit{uint32_t keep; array<int,4> vs;};
  vector<Omit> om[5];
  for(uint32_t s=0;s<=all;s++){
    int k=__builtin_popcount(s); if(k<r-1||k>r)continue;
    Omit a{all^s,{}}; int j=0;
    for(int i=0;i<n;i++)if(s>>i&1)a.vs[j++]=i;
    om[k].push_back(a);
  }
  array<uint32_t,8> in{};
  for(auto [u,v]:es)in[v]|=1u<<u;
  auto feasible=[&](int k){
    for(const auto &a:om[k]){uint32_t t[4]={};bool good=true;
      for(int j=0;j<k;j++){t[j]=in[a.vs[j]]&a.keep;if(!t[j]){good=false;break;}
        for(int h=0;h<j;h++)if(t[h]==t[j]){good=false;break;}
        if(!good)break;
      }
      if(good)return true;
    }return false;
  };
  uint64_t ge_r=0,eq_r_minus_1=0;
  uint32_t total=1u<<es.size();
  for(uint32_t x=0;x<total;x++){
    if(x){int e=__builtin_ctz(x);auto [u,v]=es[e];in[v]^=1u<<u;in[u]^=1u<<v;}
    if(feasible(r))++ge_r;
    else if(feasible(r-1))++eq_r_minus_1;
    else {cerr<<"FAIL index="<<x<<" gray="<<(x^(x>>1))<<"\n";return 1;}
  }
  assert(ge_r+eq_r_minus_1==total);
  cout<<"r="<<r<<" orientations="<<total<<" omissions>=r: "<<ge_r<<" omissions=r-1: "<<eq_r_minus_1<<" failures=0\n";
  if(eq_r_minus_1==0)return 3; // known acyclic part-order lower witness must appear
}
