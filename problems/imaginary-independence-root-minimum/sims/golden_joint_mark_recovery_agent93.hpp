#ifndef GOLDEN_JOINT_MARK_RECOVERY_AGENT93_HPP
#define GOLDEN_JOINT_MARK_RECOVERY_AGENT93_HPP
#include "golden_mark_recovery_agent93.hpp"
namespace joint93 {
// Same demand/shape format, stricter common-matrix recovery capacities.
inline MarkCaps joint_mark_caps(const Solver& solver,int floor,int t,const vector<DemandSwitch>& original,int pairBudget=1024){
 const int r=solver.r;assert(t==15-r&&t<=5);MarkCaps out;out.options=1;out.demand.fill(0);
 auto sw=original;vector<unsigned> all;for(auto x:sw){all.push_back(x.S);assert(0<=x.d&&x.d<=3);}
 // ok[switch][mark size][bad mask]: at least one size-a cover contains bad
 // and is consistent with the relaxed cross-matrix conditions.
 using OK=array<array<bool,128>,6>;vector<OK> ok(sw.size());std::map<B,bool> memo;
 using Choices=array<array<vector<B>,128>,6>;vector<Choices> choices(sw.size());
 for(int k=0;k<(int)sw.size();k++){
  auto [S,prior]=sw[k];B cut=0;for(int i=0;i<7;i++)if(!(S>>i&1))for(int j=0;j<7;j++)if(S>>j&1)cut|=solver.bit(i,j);cut&=solver.allowed;
  int lower=-1;
  for(int a=prior;a<=t;a++){
   bool any=false;for(unsigned T=0;T<128;T++)if(pc(T)==a){B gone=0;for(int i=0;i<7;i++)if(!((S|T)>>i&1))for(int j=0;j<7;j++)if((S>>j&1)&&!(T>>j&1))gone|=solver.bit(i,j);gone&=cut;
    auto it=memo.find(gone);if(it==memo.end()){bool good=cover_possible(solver,gone,floor,all);out.coverTests++;out.coverGood+=good;it=memo.emplace(gone,good).first;}if(!it->second)continue;any=true;
    if(a>0)for(unsigned bad=T;;bad=(bad-1)&T){ok[k][a][bad]=true;choices[k][a][bad].push_back(gone);if(!bad)break;}
   }
   if(any&&lower<0){lower=a;if(lower==0)break;}
  }
  assert(lower>=prior&&lower<=solver.w);sw[k].d=lower;out.refined+=lower>prior;for(int d=1;d<=lower;d++)out.demand[d-1]++;
 }
 // For each eligible pattern, keep only inclusion-minimal feasible deletion masks.
 for(auto &byA:choices)for(auto &byBad:byA)for(auto &z:byBad){
  std::sort(z.begin(),z.end(),[](B x,B y){return bc(x)!=bc(y)?bc(x)<bc(y):x<y;});
  vector<B> nd;for(B x:z){bool dominated=false;for(B y:nd)if((x&y)==y){dominated=true;break;}if(!dominated)nd.push_back(x);}z.swap(nd);
 }
 // Unknown after the optional oracle budget is exhausted is treated as possible.
 // Only a proved infeasible union can produce an incompatibility.
 auto possible=[&](B gone){
  if(bc(solver.allowed&~gone)<floor || (gone&solver.diag))return false;
  auto it=memo.find(gone);if(it!=memo.end())return it->second;
  if(pairBudget<=0)return true;
  --pairBudget;bool good=cover_possible(solver,gone,floor,all);out.coverTests++;out.coverGood+=good;
  memo.emplace(gone,good);return good;
 };
 for(unsigned L=0;L<128;L++)for(unsigned R=0;R<128;R++){
  int b=pc(L),v=pc(R),p=pc(L&R),minshift=0;int num[6][3]={};
  vector<unsigned> badMasks(sw.size());
  for(int k=0;k<(int)sw.size();k++){auto [S,d]=sw[k];minshift=std::min(minshift,pc(S&L)-pc(S&R));if(!d)continue;
   unsigned bad=((S&~L)|((127^S)&~R));badMasks[k]=bad;for(int a=d;a<=t;a++)if(ok[k][a][bad])for(int j=0;j<d;j++)num[a][j]++;
   // A recovery with a<d cannot serve the switch even if it is counted
   // in a weaker threshold family; hence only a>=d participates above.
  }
  for(int a=1;a<=t&&v<=7-a;a++){
   int hi=std::min(b+r-7,r-a+minshift);if(hi<b)continue;
   bool need=false;for(int u=b;u<=hi;u++)for(int d=0;d<3;d++)need|=num[a][d]>out.caps[state_index(a,u,v,p)][d];
   if(!need)continue;
   // Pair conflicts are shared by all three nested thresholds.
   int n=sw.size();vector<signed char> conflict(n*n,-1);
   auto incompatible=[&](int i,int j){
    auto &z=conflict[i*n+j];if(z>=0)return z!=0;
    auto const &X=choices[i][a][badMasks[i]],&Y=choices[j][a][badMasks[j]];
    assert(!X.empty()&&!Y.empty());
    bool fail=true;
    for(B x:X){for(B y:Y)if(possible(x|y)){fail=false;break;}if(!fail)break;}
    z=conflict[j*n+i]=fail;return fail;
   };
   int upper[3]={num[a][0],num[a][1],num[a][2]};
   for(int d=0;d<3;d++){
    if(upper[d]<2)continue;
    vector<int> cand;for(int k=0;k<n;k++)if(sw[k].d>d&&sw[k].d<=a&&ok[k][a][badMasks[k]])cand.push_back(k);
    assert((int)cand.size()==upper[d]);
    // Partition into mutually incompatible groups. Any one actual matrix
    // recovers at most one switch per group. Both orderings are valid.
    for(int pass=0;pass<2;pass++){
     vector<vector<int>> groups;
     for(int k:cand){bool put=false;for(auto &g:groups){bool bad=true;for(int j:g)if(!incompatible(k,j)){bad=false;break;}if(bad){g.push_back(k);put=true;break;}}if(!put)groups.push_back({k});}
     upper[d]=std::min(upper[d],(int)groups.size());std::reverse(cand.begin(),cand.end());
    }
   }
   // The threshold families are nested even if greedy partitions differ.
   for(int d=1;d<3;d++)upper[d]=std::min(upper[d],upper[d-1]);
   for(int u=b;u<=hi;u++){auto &c=out.caps[state_index(a,u,v,p)];for(int d=0;d<3;d++)c[d]=std::max<int>(c[d],upper[d]);}
  }
 }
 return out;
}
} // namespace joint93
#endif
