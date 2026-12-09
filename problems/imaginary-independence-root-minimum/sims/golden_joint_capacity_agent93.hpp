#ifndef GOLDEN_JOINT_CAPACITY_AGENT93_HPP
#define GOLDEN_JOINT_CAPACITY_AGENT93_HPP
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <unordered_set>
#include <utility>
#include <vector>
namespace joint93 {
using B=__uint128_t; using std::vector; using std::array;
inline int bc(B x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
inline int pc(unsigned x){return __builtin_popcount(x);}
struct Hash{size_t operator()(B a)const{return (uint64_t)a^((uint64_t)(a>>64)*0x9e3779b97f4a7c15ULL);}};
struct Cut{B mask;vector<B> del;};
// q=7, 7<=r<=11. Every bit is a missing K-Q edge. All diagonal matching edges are compulsory.
class Solver {
public:
 const int r,q=7,w,h,active,loC,loO,floor,upper; const unsigned Cq,Ck;
 B allowed=0,diag=0,large=0,witness=0; int total=0,best=0; long long nodes=0;
 array<B,7> row{};array<B,11> col{};array<unsigned,7> expected{};
 vector<B> required; vector<Cut> cuts; std::unordered_set<B,Hash> seen;
 // A is the maximal allowed graph. Expected[i] is the exact set of matched pairs reachable from active Q_i.
 // reqMasks contains at least-one-edge conditions for designated compressed arcs, which are monotone in live edges.
 Solver(int r_,int w_,int h_,int active_,unsigned Cq_,unsigned Ck_,int loC_,int loO_,int floor_,int upper_,
        const array<unsigned,7>&A,const array<unsigned,7>&expect,const vector<unsigned>&switches,const vector<B>&reqMasks)
 :r(r_),w(w_),h(h_),active(active_),loC(loC_),loO(loO_),floor(floor_),upper(upper_),Cq(Cq_),Ck(Ck_),expected(expect),required(reqMasks){
   assert(7<=r&&r<=11&&1<=w&&w<=3&&1<=h&&h<=2&&Cq);
   for(int i=0;i<q;i++)for(int j=0;j<r;j++){B z=bit(i,j);row[i]|=z;col[j]|=z;if(i==j)diag|=z;if(A[i]>>j&1){if(i<active)assert(expected[i]>>j&1);allowed|=z;assert(bool(Cq>>i&1)==bool(Ck>>j&1));if(Cq>>i&1)large|=z;}}
   assert((allowed&diag)==diag);total=bc(allowed);best=total-floor+1;
   for(unsigned S:switches){B mask=0;for(int i=0;i<q;i++)if(!(S>>i&1))for(int j=0;j<q;j++)if(S>>j&1)mask|=bit(i,j);mask&=allowed;if(!mask)continue;
     vector<B> del;for(unsigned C=0;C<(1u<<q);C++)if(pc(C)==w){B keep=0;for(int i=0;i<q;i++)if(!(S>>i&1))for(int j=0;j<q;j++)if((S>>j&1)&&((C>>i&1)||(C>>j&1)))keep|=bit(i,j);del.push_back(mask&~keep);}
     std::sort(del.begin(),del.end());del.erase(std::unique(del.begin(),del.end()),del.end());if(del.front()!=0)cuts.push_back({mask,std::move(del)});
   }
 }
 B bit(int i,int j)const{return B(1)<<(i*r+j);}
 bool structural(B live)const{
   if((live&diag)!=diag||bc(live&large)<loC||bc(live&~large)<loO)return false;
   for(B z:required)if(!(z&live))return false;
   unsigned reach[11]={},und[11]={};for(int i=0;i<r;i++)reach[i]=und[i]=1u<<i;
   for(int i=0;i<q;i++)for(int j=0;j<r;j++)if(live&bit(i,j)){reach[i]|=1u<<j;und[i]|=1u<<j;und[j]|=1u<<i;}
   for(int k=0;k<r;k++)for(int i=0;i<r;i++)if(reach[i]>>k&1)reach[i]|=reach[k];
   for(int i=0;i<active;i++)if(reach[i]!=expected[i])return false;
   unsigned unmatched=((1u<<r)-1)^((1u<<q)-1);for(int i=active;i<q;i++)if(!(reach[i]&unmatched))return false;
   for(int k=0;k<r;k++)for(int i=0;i<r;i++)if(und[i]>>k&1)und[i]|=und[k];
   return und[__builtin_ctz(Cq)]==Ck;
 }
 static void choose(B x,int n,B acc,vector<B>&out){if(n==0){out.push_back(acc);return;}if(bc(x)<n)return;while(x){B a=x&(-x);x^=a;choose(x,n-1,acc|a,out);}}
 bool impossible(int g,int extra)const{return g+extra>=best||total-g-extra<floor;}
 void dfs(B gone){
   int g=bc(gone);if(impossible(g,0)||total-best>=upper||!seen.insert(gone).second)return;nodes++;B live=allowed&~gone;if(!structural(live))return;
   int lb=0,ix=-1;for(int i=0;i<(int)cuts.size();i++){int mn=100;for(B d:cuts[i].del)mn=std::min(mn,bc(d&~gone));if(impossible(g,mn))return;if(mn>lb){lb=mn;ix=i;}}
   vector<B> opts;
   if(ix>=0){for(B d:cuts[ix].del)opts.push_back(d&~gone);}
   else {
     int good=0;vector<std::pair<int,int>> bad;for(int i=0;i<q;i++){int d=bc(live&row[i])-(r-6);if(d<=0)good++;else bad.push_back({d,i});}
     if(good<h){std::sort(bad.begin(),bad.end());int sum=0;for(int k=0;k<h-good;k++)sum+=bad[k].first;if(impossible(g,sum))return;for(auto [d,i]:bad)if(!impossible(g,d))choose(live&row[i]&~diag,d,0,opts);}
     else {int mn=100;for(int j=0;j<r;j++)mn=std::min(mn,bc(live&col[j])-3);if(mn<=0){best=g;witness=live;return;}if(impossible(g,mn))return;for(int j=0;j<r;j++){int d=bc(live&col[j])-3;if(!impossible(g,d))choose(live&col[j]&~diag,d,0,opts);}}
   }
   std::sort(opts.begin(),opts.end(),[](B a,B b){int x=bc(a),y=bc(b);return x!=y?x<y:a<b;});opts.erase(std::unique(opts.begin(),opts.end()),opts.end());
   vector<B> nd;for(B x:opts){if(x&diag)continue;bool ok=true;for(B y:nd)if((x&y)==y){ok=false;break;}if(ok)nd.push_back(x);}for(B d:nd)dfs(gone|d);
 }
 // Returns min(upper, maximum feasible edge count), or floor-1 if no feasible graph has >=floor edges.
 // Upper must be a proved external cap. Early stopping at a witness with >=upper is sound even if it exceeds that cap.
 int solve(){if(upper<floor||total<floor||!structural(allowed))return floor-1;dfs(0);if(best>total-floor)return floor-1;assert(valid(witness));return std::min(upper,total-best);}
 bool valid(B live)const{
   if(!structural(live))return false;int nr=0,nc=0;for(int i=0;i<q;i++)nr+=bc(live&row[i])<=r-6;for(int j=0;j<r;j++)nc+=bc(live&col[j])<=3;if(nr<h||nc<1)return false;
   // Independent direct switch enumeration and augmenting paths, rather than covers.
   for(unsigned S=0;S<(1u<<q);S++){bool closed=true;for(int i=0;i<q;i++)if(S>>i&1)for(int j=0;j<r;j++)if((live&bit(i,j))&&(j>=q||!(S>>j&1)))closed=false;if(!closed)continue;
     array<int,7> mate;mate.fill(-1);int nu=0;for(int i=0;i<q;i++)if(!(S>>i&1)){unsigned vis=0;auto aug=[&](auto&&self,int x)->bool{for(int j=0;j<q;j++)if((S>>j&1)&&!(vis>>j&1)&&(live&bit(x,j))){vis|=1u<<j;if(mate[j]<0||self(self,mate[j])){mate[j]=x;return true;}}return false;};nu+=aug(aug,i);}if(nu>w)return false;
   }return true;
 }
};
} // namespace joint93
#endif
