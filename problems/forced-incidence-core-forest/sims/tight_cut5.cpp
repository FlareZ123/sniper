// Independent exact regression of the cut classification and stronger core.
// g++ -O3 -std=c++17 tight_cut5.cpp -o check && ./check
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
int n=5,k=4; vector<Mask> a;
uint64_t systems=0,hered=0,rootSystems=0,nonempty=0,tightSets=0,forcedEdges=0,nontrivialChain=0,deg2right=0;
// Independent feasible-selection oracle. Forbid one incidence (or none).
bool solve(int row,vector<int>& cap,int forbidRow=-1,int forbidCol=-1){
  if(row==k)return true;
  Mask b=a[row];if(row==forbidRow)b&=~(1u<<forbidCol);
  for(int x=0;x<n;x++) if((b>>x&1)&&cap[x]){
    --cap[x];
    for(int y=x+1;y<n;y++) if((b>>y&1)&&cap[y]){
      --cap[y]; bool ok=solve(row+1,cap,forbidRow,forbidCol);++cap[y];
      if(ok){++cap[x];return true;}
    }
    ++cap[x];
  }
  return false;
}
void check(){
  ++systems;
  Mask all=(1u<<n)-1;
  for(Mask u=0;u<=all;u++){
    int lo=0;for(auto b:a)lo+=pc(b&~u)<=1;
    if(lo>pc(u))return;
  }
  ++hered;
  for(int root=-1;root<n;root++){
    ++rootSystems; vector<int> cap(n,2);if(root>=0)cap[root]=1;
    assert(solve(0,cap));
    vector<Mask> ts,formula(k),oracle(k),candidate;
    // Compute minimum cut over X directly by choosing each left row
    // separately (equivalent to exhaustive cuts, independently of theorem).
    for(Mask u=0;u<=all;u++){
      int cost=2*pc(u)-(root>=0&&(u>>root&1));
      for(auto b:a)cost+=min(0,pc(b&~u)-2);
      assert(cost>=0);
      if(cost!=0)continue;
      ts.push_back(u);++tightSets;if(u)++nonempty;
      int lo=0,one=0,boundary=-1;
      for(int p=0;p<k;p++){
        int d=pc(a[p]&~u);lo+=d<=1;one+=d==1;if(d==1)boundary=p;
        if(d<=2)formula[p]|=a[p]&~u;
      }
      assert(lo==pc(u));assert(one==(root>=0&&(u>>root&1)));
      if(u)assert(boundary>=0 && (a[boundary]&u)==u);
    }
    if(ts.size()>2)++nontrivialChain;
    for(auto u:ts)for(auto v:ts)assert((u&v)==u||(u&v)==v);
    // Candidate-set generation using a row with one outside neighbour.
    candidate={0};
    if(root>=0)for(auto b:a)for(int q=0;q<n;q++)if(b>>q&1){
      Mask u=b&~(1u<<q);if(!u||!(u>>root&1))continue;
      int lo=0,one=0;for(auto c:a){int d=pc(c&~u);lo+=d<=1;one+=d==1;}
      if(lo==pc(u)&&one==1)candidate.push_back(u);
    }
    sort(candidate.begin(),candidate.end());candidate.erase(unique(candidate.begin(),candidate.end()),candidate.end());
    assert(candidate==ts);
    for(int p=0;p<k;p++)for(int q=0;q<n;q++)if(a[p]>>q&1){
      if(!solve(0,cap,p,q))oracle[p]|=1u<<q;
    }
    assert(oracle==formula);for(auto b:oracle)forcedEdges+=pc(b);
    for(int q=0;q<n;q++){int d=0;for(auto b:oracle)d+=b>>q&1;assert(d<=cap[q]);if(d==2)++deg2right;}
    // The stronger no-core condition: repeatedly remove a right vertex
    // with fewer than two forced row-neighbours that also touch another
    // remaining right vertex (by any original edge).
    Mask u=all;
    while(u){
      Mask rem=0;for(int q=0;q<n;q++)if(u>>q&1){
        int d=0;for(int p=0;p<k;p++)d+=((oracle[p]>>q&1)&&pc(a[p]&u)>=2);
        if(d<2)rem|=1u<<q;
      }
      assert(rem);u&=~rem;
    }
  }
}
void gen(int i,Mask minMask){
  if(i==k){check();return;}
  for(Mask b=minMask;b<(1u<<n);b++)if(pc(b)>=2){a.push_back(b);gen(i+1,b);a.pop_back();}
}
int main(int argc,char**argv){if(argc>1)n=stoi(argv[1]);if(argc>2)k=stoi(argv[2]);assert(n<=12&&k<=8);gen(0,0);
  cout<<"PASS n="<<n<<" k="<<k<<" row_multisets="<<systems<<" D1="<<hered<<" cap_cases="<<rootSystems
      <<" tight_right_sets="<<tightSets<<" nonempty="<<nonempty<<" chains_ge_3="<<nontrivialChain
      <<" forced_incidences="<<forcedEdges<<" degree2_right="<<deg2right<<"\n";
}
