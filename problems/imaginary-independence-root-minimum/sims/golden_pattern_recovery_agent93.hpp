#ifndef GOLDEN_PATTERN_RECOVERY_AGENT93_HPP
#define GOLDEN_PATTERN_RECOVERY_AGENT93_HPP
#include "golden_mark_recovery_agent93.hpp"
namespace joint93 {
inline void maximal_insert(vector<B>& v,B x){
 for(B y:v)if((x&y)==x)return;
 v.erase(std::remove_if(v.begin(),v.end(),[&](B y){return (x&y)==y;}),v.end());v.push_back(x);
}
struct PatternCaps {
 vector<DemandSwitch> switches;
 vector<vector<B>> masks;
 long long coverTests=0,coverGood=0,refined=0,extraCalls=0,jointNodes=0,fallback=0;
 PatternCaps():masks(STATECOUNT){}
 void write(std::ostream& out,int code,const array<int,8>&g,int a,int b)const{
  int n=0;for(auto const&v:masks)n+=!v.empty();
  out<<"O "<<code<<' '<<a<<' '<<b;for(int x:g)out<<' '<<x;out<<' '<<switches.size()<<' '<<n<<'\n';
  out<<"D";for(auto x:switches)out<<' '<<x.S<<' '<<x.d;out<<'\n';
  for(int A=1;A<=5;A++)for(int u=0;u<=11;u++)for(int v=0;v<=7;v++)for(int p=0;p<=7;p++){
   auto z=masks[state_index(A,u,v,p)];if(z.empty())continue;std::sort(z.begin(),z.end());
   out<<"P "<<A<<' '<<u<<' '<<v<<' '<<p<<' '<<z.size();for(B x:z)out<<' '<<(uint64_t)x<<' '<<(uint64_t)(x>>64);out<<'\n';
  }
 }
};
inline PatternCaps pattern_caps(const Solver& solver,int floor,int t,const vector<DemandSwitch>& original,bool joint=false,int oracleBudget=2048,int nodeBudget=96){
 const int r=solver.r;assert(t==15-r&&t<=5);PatternCaps out;
 auto sw=original;vector<unsigned> all;for(auto x:sw){all.push_back(x.S);assert(0<=x.d&&x.d<=3);}
 // ok[switch][mark size][bad mask]: at least one size-a cover contains bad
 // and is consistent with the relaxed cross-matrix conditions.
 using OK=array<array<bool,128>,6>;vector<OK> ok(sw.size());std::map<B,bool> memo;
 using Choices=array<array<vector<B>,128>,6>;vector<Choices> choices(joint?sw.size():0);
 for(int k=0;k<(int)sw.size();k++){
  auto [S,prior]=sw[k];B cut=0;for(int i=0;i<7;i++)if(!(S>>i&1))for(int j=0;j<7;j++)if(S>>j&1)cut|=solver.bit(i,j);cut&=solver.allowed;
  int lower=-1;
  for(int a=prior;a<=t;a++){
   bool any=false;for(unsigned T=0;T<128;T++)if(pc(T)==a){B gone=0;for(int i=0;i<7;i++)if(!((S|T)>>i&1))for(int j=0;j<7;j++)if((S>>j&1)&&!(T>>j&1))gone|=solver.bit(i,j);gone&=cut;
    auto it=memo.find(gone);if(it==memo.end()){bool good=cover_possible(solver,gone,floor,all);out.coverTests++;out.coverGood+=good;it=memo.emplace(gone,good).first;}if(!it->second)continue;any=true;
    if(a>0)for(unsigned bad=T;;bad=(bad-1)&T){ok[k][a][bad]=true;if(joint)choices[k][a][bad].push_back(gone);if(!bad)break;}
   }
   if(any&&lower<0){lower=a;if(lower==0)break;}
  }
  assert(lower>=prior&&lower<=solver.w);sw[k].d=lower;out.refined+=lower>prior;
 }
 vector<int> demandIndex;for(int k=0;k<(int)sw.size();k++)if(sw[k].d){demandIndex.push_back(k);out.switches.push_back(sw[k]);}
 assert(demandIndex.size()<=127);
 if(joint)for(auto &byA:choices)for(auto &byBad:byA)for(auto &z:byBad){
  std::sort(z.begin(),z.end(),[](B x,B y){return bc(x)!=bc(y)?bc(x)<bc(y):x<y;});
  vector<B> nd;for(B x:z){bool dominated=false;for(B y:nd)if((x&y)==y){dominated=true;break;}if(!dominated)nd.push_back(x);}z.swap(nd);
 }
 auto possible=[&](B gone){
  if(bc(solver.allowed&~gone)<floor || (gone&solver.diag))return false;
  auto it=memo.find(gone);if(it!=memo.end())return it->second;
  if(oracleBudget<=0)return true; // unknown is a safe upper relaxation
  --oracleBudget;out.extraCalls++;bool good=cover_possible(solver,gone,floor,all);
  memo.emplace(gone,good);return good;
 };
 std::map<vector<unsigned>,vector<B>> cache;
 for(unsigned L=0;L<128;L++)for(unsigned R=0;R<128;R++){
  int b=pc(L),v=pc(R),p=pc(L&R),minshift=0;
  for(auto [S,d]:sw)minshift=std::min(minshift,pc(S&L)-pc(S&R));
  vector<unsigned> badMasks;badMasks.reserve(demandIndex.size());
  for(int k:demandIndex){unsigned S=sw[k].S;badMasks.push_back((S&~L)|((127^S)&~R));}
  for(int a=1;a<=t&&v<=7-a;a++){
   int hi=std::min(b+r-7,r-a+minshift);if(hi<b)continue;
   B eligible=0;vector<unsigned> key{(unsigned)a};
   for(int j=0;j<(int)demandIndex.size();j++){
    int k=demandIndex[j];bool can=a>=sw[k].d&&ok[k][a][badMasks[j]];
    if(can)eligible|=B(1)<<j;
    if(joint)key.push_back(can?badMasks[j]:128);
   }
   vector<B> local{eligible};
   if(joint&&bc(eligible)>1){
    auto it=cache.find(key);
    if(it!=cache.end())local=it->second;
    else {
     // Explore every feasible union of proposed cover deletions, or fall
     // back to the full independently eligible mask on a bounded search.
     vector<B> queue{0},front;std::unordered_set<B,Hash> seen{0};bool fallback=false;
     for(size_t at=0;at<queue.size()&&!fallback;at++){
      B gone=queue[at],served=0;out.jointNodes++;
      for(int j=0;j<(int)demandIndex.size();j++)if(eligible>>j&1){
       int k=demandIndex[j];for(B g:choices[k][a][badMasks[j]])if((g&gone)==g){served|=B(1)<<j;break;}
      }
      maximal_insert(front,served);
      if(served==eligible){front={eligible};break;}
      for(int j=0;j<(int)demandIndex.size()&&!fallback;j++)if((eligible&~served)>>j&1){
       int k=demandIndex[j];for(B g:choices[k][a][badMasks[j]]){
        B u=gone|g;if(!seen.insert(u).second)continue;
        if((int)seen.size()>nodeBudget){fallback=true;break;}
        if(possible(u))queue.push_back(u);
       }
      }
     }
     if(fallback){out.fallback++;local={eligible};}else{assert(!front.empty());local=std::move(front);}
     cache.emplace(std::move(key),local);
    }
   }
   for(int u=b;u<=hi;u++)for(B mask:local)maximal_insert(out.masks[state_index(a,u,v,p)],mask);
  }
 }
 return out;
}
} // namespace joint93
#endif
