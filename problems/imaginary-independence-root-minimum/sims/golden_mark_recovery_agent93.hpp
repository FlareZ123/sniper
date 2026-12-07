#ifndef GOLDEN_MARK_RECOVERY_AGENT93_HPP
#define GOLDEN_MARK_RECOVERY_AGENT93_HPP
#include "golden_joint_capacity_agent93.hpp"
#include <climits>
#include <ostream>
#include <map>
namespace joint93 {
struct DemandSwitch {unsigned S;int d;};
// State (a,u,v,p): a is clique number of a mark set for hit constraints,
// or its size when it is a clique used in recovery.
constexpr int STATECOUNT=6*12*8*8;
inline int state_index(int a,int u,int v,int p){return ((a*12+u)*8+v)*8+p;}
struct MarkCaps {
 array<int,3> demand{{INT_MAX,INT_MAX,INT_MAX}};
 vector<array<signed char,3>> caps;
 long long options=0,coverTests=0,coverGood=0,refined=0;
 MarkCaps():caps(STATECOUNT,{{-1,-1,-1}}){}
 void combine(const MarkCaps& x){for(int d=0;d<3;d++)demand[d]=std::min(demand[d],x.demand[d]);for(int i=0;i<STATECOUNT;i++)for(int d=0;d<3;d++)caps[i][d]=std::max(caps[i][d],x.caps[i][d]);options+=x.options;coverTests+=x.coverTests;coverGood+=x.coverGood;refined+=x.refined;}
 void write(std::ostream& out,int code,const array<int,8>&g,int a,int b)const{
  assert(options>0);int n=0;for(auto c:caps)n+=c[0]>=0;
  out<<"H "<<code<<' '<<a<<' '<<b;for(int x:g)out<<' '<<x;for(int d:demand)out<<' '<<d;out<<' '<<n<<'\n';
  for(int A=1;A<=5;A++)for(int u=0;u<=11;u++)for(int v=0;v<=7;v++)for(int p=0;p<=7;p++){auto c=caps[state_index(A,u,v,p)];if(c[0]<0)continue;out<<A<<' '<<u<<' '<<v<<' '<<p;for(int d:c)out<<' '<<d;out<<'\n';}
 }
};
// Feasibility of a proposed leftover vertex cover: retain the fixed structural
// requirements and all switch and degree conditions. Ignore the upper density
// cap for this existential test (a relaxation); the lower floor is exact.
inline bool cover_possible(const Solver& s,B gone,int floor,const vector<unsigned>&sw){
 B live=s.allowed&~gone;if(bc(live)<floor||!s.structural(live))return false;
 array<unsigned,7>A{};for(int i=0;i<7;i++)for(int j=0;j<s.r;j++)if(live&s.bit(i,j))A[i]|=1u<<j;
 Solver test(s.r,s.w,s.h,s.active,s.Cq,s.Ck,s.loC,s.loO,floor,floor,A,s.expected,sw,s.required);return test.solve()>=floor;
}
inline MarkCaps mark_caps(const Solver& solver,int floor,int t,const vector<DemandSwitch>& original){
 const int r=solver.r;assert(t==15-r&&t<=5);MarkCaps out;out.options=1;out.demand.fill(0);
 auto sw=original;vector<unsigned> all;for(auto x:sw){all.push_back(x.S);assert(0<=x.d&&x.d<=3);}
 // ok[switch][mark size][bad mask]: at least one size-a cover contains bad
 // and is consistent with the relaxed cross-matrix conditions.
 using OK=array<array<bool,128>,6>;vector<OK> ok(sw.size());std::map<B,bool> memo;
 for(int k=0;k<(int)sw.size();k++){
  auto [S,prior]=sw[k];B cut=0;for(int i=0;i<7;i++)if(!(S>>i&1))for(int j=0;j<7;j++)if(S>>j&1)cut|=solver.bit(i,j);cut&=solver.allowed;
  int lower=-1;
  for(int a=prior;a<=t;a++){
   bool any=false;for(unsigned T=0;T<128;T++)if(pc(T)==a){B gone=0;for(int i=0;i<7;i++)if(!((S|T)>>i&1))for(int j=0;j<7;j++)if((S>>j&1)&&!(T>>j&1))gone|=solver.bit(i,j);gone&=cut;
    auto it=memo.find(gone);if(it==memo.end()){bool good=cover_possible(solver,gone,floor,all);out.coverTests++;out.coverGood+=good;it=memo.emplace(gone,good).first;}if(!it->second)continue;any=true;
    if(a>0)for(unsigned bad=T;;bad=(bad-1)&T){ok[k][a][bad]=true;if(!bad)break;}
   }
   if(any&&lower<0){lower=a;if(lower==0)break;}
  }
  assert(lower>=prior&&lower<=solver.w);sw[k].d=lower;out.refined+=lower>prior;for(int d=1;d<=lower;d++)out.demand[d-1]++;
 }
 for(unsigned L=0;L<128;L++)for(unsigned R=0;R<128;R++){
  int b=pc(L),v=pc(R),p=pc(L&R),minshift=0;int num[6][3]={};
  for(int k=0;k<(int)sw.size();k++){auto [S,d]=sw[k];minshift=std::min(minshift,pc(S&L)-pc(S&R));if(!d)continue;
   unsigned bad=((S&~L)|((127^S)&~R));for(int a=d;a<=t;a++)if(ok[k][a][bad])for(int j=0;j<d;j++)num[a][j]++;
   // A recovery with a<d cannot serve the switch even if it is counted
   // in a weaker threshold family; hence only a>=d participates above.
  }
  for(int a=1;a<=t&&v<=7-a;a++)for(int u=b;u<=b+r-7&&u<=r-a+minshift;u++){
   auto &c=out.caps[state_index(a,u,v,p)];for(int d=0;d<3;d++)c[d]=std::max<int>(c[d],num[a][d]);
  }
 }
 return out;
}
} // namespace joint93
#endif
