#ifndef GOLDEN_EXTERIOR_PATTERN_AGENT93_HPP
#define GOLDEN_EXTERIOR_PATTERN_AGENT93_HPP
#include "golden_pattern_recovery_agent93.hpp"
namespace joint93 {
inline PatternCaps exterior_pattern_caps(const Solver& solver,int floor,int t,const vector<DemandSwitch>& original,bool joint=false,int oracleBudget=2048,int nodeBudget=96){
 const int r=solver.r;assert(t==15-r&&t<=5);PatternCaps out;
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
  assert(lower>=prior&&lower<=solver.w);sw[k].d=lower;out.refined+=lower>prior;
 }
 vector<int> demandIndex;for(int k=0;k<(int)sw.size();k++)if(sw[k].d){demandIndex.push_back(k);out.switches.push_back(sw[k]);}
 assert(demandIndex.size()<=127);
 for(auto &byA:choices)for(auto &byBad:byA)for(auto &z:byBad){
  std::sort(z.begin(),z.end(),[](B x,B y){return bc(x)!=bc(y)?bc(x)<bc(y):x<y;});
  vector<B> nd;for(B x:z){bool dominated=false;for(B y:nd)if((x&y)==y){dominated=true;break;}if(!dominated)nd.push_back(x);}z.swap(nd);
 }
 // Compute the exact matching rank of every allowed induced bipartite graph.
 const int cols=1<<r;const unsigned W=(cols-1)^127u;array<unsigned,7> adj{};
 for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(solver.allowed&solver.bit(i,j))adj[i]|=1u<<j;
 vector<unsigned char> mu(128*cols);
 for(unsigned R=1;R<128;R++){int i=__builtin_ctz(R);unsigned R0=R&(R-1);
  for(unsigned L=0;L<(unsigned)cols;L++){int n=mu[R0*cols+L];unsigned bits=adj[i]&L;
   while(bits){unsigned b=bits&-bits;bits^=b;n=std::max(n,1+mu[R0*cols+(L^b)]);}mu[R*cols+L]=n;
  }
 }
 std::map<vector<B>,bool> extMemo;
 auto possible=[&](B gone,const vector<B>& req){
  B live=solver.allowed&~gone;if(bc(live)<floor || (gone&solver.diag))return false;
  for(B z:req)if(!(z&live))return false;
  auto it=memo.find(gone);if(it!=memo.end()&&!it->second)return false;
  if(req.empty()&&it!=memo.end())return it->second;
  vector<B> key{gone};key.insert(key.end(),req.begin(),req.end());
  auto jt=extMemo.find(key);if(jt!=extMemo.end())return jt->second;
  if(oracleBudget<=0)return true; // unknown is a safe upper relaxation
  --oracleBudget;out.extraCalls++;
  if(!solver.structural(live)){extMemo.emplace(std::move(key),false);return false;}
  array<unsigned,7> A{};for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(live&solver.bit(i,j))A[i]|=1u<<j;
  vector<B> required=solver.required;required.insert(required.end(),req.begin(),req.end());
  Solver sub(r,solver.w,solver.h,solver.active,solver.Cq,solver.Ck,solver.loC,solver.loO,floor,floor,A,solver.expected,all,required);
  bool good=sub.solve()>=floor;extMemo.emplace(std::move(key),good);return good;
 };
 std::map<vector<B>,vector<B>> cache;
 for(unsigned L=0;L<128;L++)for(unsigned R=0;R<128;R++){
  int b=pc(L),v=pc(R),p=pc(L&R),minshift=0;
  for(auto [S,d]:sw)minshift=std::min(minshift,pc(S&L)-pc(S&R));
  vector<unsigned> badMasks;badMasks.reserve(demandIndex.size());
  for(int k:demandIndex){unsigned S=sw[k].S;badMasks.push_back((S&~L)|((127^S)&~R));}
  for(int a=1;a<=t&&v<=7-a;a++){
   int hi=std::min({b+r-7,r-a+minshift,r-a-v+(int)mu[R*cols+(L|W)]});
   if(hi<b||mu[R*cols+L]<b+v-r+a)continue;
   // For each full switch the common-neighbor leftover graph must have
   // independence number <=7-a. By Konig, no (ell-1)-set covers its edges.
   vector<B> req;bool feasible=true;
   for(auto [S,d]:sw){unsigned X=R&~S,Y=L&S;int ell=pc(X)+pc(Y)-(7-a);
    if(ell<=0)continue;
    if(mu[X*cols+Y]<ell){feasible=false;break;}
    unsigned U=X|Y;for(unsigned C=U;;C=(C-1)&U){
     if(pc(C)==ell-1){B z=0;for(int i=0;i<7;i++)if((X&~C)>>i&1)for(int j=0;j<7;j++)if((Y&~C)>>j&1)z|=solver.bit(i,j);
      z&=solver.allowed;assert(z);bool dominated=false;for(B h:req)if((h&z)==h){dominated=true;break;}
      if(!dominated){req.erase(std::remove_if(req.begin(),req.end(),[&](B h){return(h&z)==z;}),req.end());req.push_back(z);}
     }
     if(!C)break;
    }
   }
   if(!feasible)continue;std::sort(req.begin(),req.end());if(!possible(0,req))continue;
   B eligible=0;vector<B> key{(unsigned)a};
   for(int j=0;j<(int)demandIndex.size();j++){
    int k=demandIndex[j];bool can=false;if(a>=sw[k].d&&ok[k][a][badMasks[j]])for(B g:choices[k][a][badMasks[j]])if(possible(g,req)){can=true;break;}
    if(can)eligible|=B(1)<<j;
    if(joint)key.push_back(can?badMasks[j]:128);
   }
   if(joint)key.insert(key.end(),req.begin(),req.end());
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
        if(possible(u,req))queue.push_back(u);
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
