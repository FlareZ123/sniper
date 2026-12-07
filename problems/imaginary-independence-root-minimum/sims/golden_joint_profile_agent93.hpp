#ifndef GOLDEN_JOINT_PROFILE_AGENT93_HPP
#define GOLDEN_JOINT_PROFILE_AGENT93_HPP
#include "golden_joint_capacity_agent93.hpp"
#include <climits>
#include <map>
#include <numeric>
namespace joint93 {
struct ProfileBounds { bool feasible=false; vector<int> lo,hi; long long frontier=0,pairs=0; bool capped=false; };
inline int C(int n,int k){if(k<0||k>n||n<0)return 0;int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
inline vector<B> minimal_masks(vector<B> a){
 std::sort(a.begin(),a.end(),[](B x,B y){int i=bc(x),j=bc(y);return i!=j?i<j:x<y;});a.erase(std::unique(a.begin(),a.end()),a.end());
 vector<B> out;for(B x:a){bool good=true;for(B y:out)if((x&y)==y){good=false;break;}if(good)out.push_back(x);}return out;
}
// All valid graphs contain some mask in the returned frontier. If the frontier
// grows too large, omit the next conjunct rather than truncate the disjunction.
inline vector<B> cover_frontier(const Solver& s,int floor,bool &capped,int limit=256){
 vector<B> a{0};for(const Cut &cut:s.cuts){vector<B> b;bool cap=false;for(B x:a){for(B y:cut.del){B z=x|y;B live=s.allowed&~z;if(bc(live)>=floor&&s.structural(live))b.push_back(z);if((int)b.size()>limit*64){cap=true;break;}}if(cap)break;}
  if(cap){capped=true;continue;}b=minimal_masks(std::move(b));if((int)b.size()>limit){capped=true;continue;}a=std::move(b);if(a.empty())return a;
 }return a;
}
// Degree-conditioned exact maximal union of missing neighborhoods for a subset of rows.
// All rows outside the selected high-present-degree set are unrestricted.  The
// selected (at most two) rows have missing-degree cap d, with compulsory diagonals.
inline int lower_common(int r,unsigned S,unsigned T,const array<unsigned,7>&A,const array<unsigned,128>&unions){
 unsigned V=unions[S&~T]|(S&T);int ids[2],n=0;for(unsigned x=S&T;x;x&=x-1)ids[n++]=__builtin_ctz(x);
 int d=r-7; // residual capacity after compulsory diagonal: (r-6)-1
 int extra=0;if(n==1)extra=std::min(d,pc(A[ids[0]]&~V));else if(n==2){unsigned x=A[ids[0]]&~V,y=A[ids[1]]&~V;extra=std::min({pc(x|y),2*d,d+pc(x),d+pc(y)});}
 return r-pc(V)-extra;
}
// Upper common degree given a density floor and the same selected high Q rows.
// To complete t further columns costs at least the sum of the t cheapest
// completion costs. Selected rows outside S need all of their required deletions
// outside that rectangle; selected rows in S can save at most t of their deficit.
inline int upper_common(int r,unsigned S,unsigned T,const array<unsigned,7>&A,const array<unsigned,128>&unions,const array<int,7>&loss,int budget){
 unsigned u=unions[S],blocked=S;int d=r-pc(u),costs[8]={};for(unsigned x=u&~blocked;x;x&=x-1){int j=__builtin_ctz(x),c=0;for(unsigned z=S;z;z&=z-1)c+=A[__builtin_ctz(z)]>>j&1;assert(c>0&&c<=7);costs[c]++;}
 int used=0,t=0,best=-1;auto accept=[&](){int need=0;for(unsigned z=T;z;z&=z-1){int i=__builtin_ctz(z);need+=std::max(0,loss[i]-((S>>i&1)?t:0));}if(used+need<=budget)best=t;};accept();
 for(int c=1;c<=7;c++)for(int j=0;j<costs[c];j++){t++;used+=c;accept();}return best<0?-1:d+best;
}
// Integer interval moment relaxation. Greedy water filling simultaneously minimizes
// every binomial moment at a required first moment; threshold minima are separate.
struct DegreeBox {
 int max=0;array<array<int,12>,12> n{};
 void add(int l,int u){assert(0<=l&&l<=u&&u<=11);max=std::max(max,u);n[l][u]++;}
 bool bounds(int first,array<int,12>&F,array<int,12>&T)const{
  auto a=n;int low=0,high=0;for(int l=0;l<=max;l++)for(int u=l;u<=max;u++){low+=l*n[l][u];high+=u*n[l][u];}if(first>high)return false;
  int need=std::max(0,first-low);for(int d=0;d<max&&need;d++)for(int u=d+1;u<=max&&need;u++){int z=std::min(need,a[d][u]);a[d][u]-=z;a[d+1][u]+=z;need-=z;}assert(need==0);
  F.fill(0);T.fill(0);for(int l=0;l<=max;l++)for(int u=l;u<=max;u++)for(int k=1;k<=max;k++)F[k]+=a[l][u]*C(l,k);
  for(int k=1;k<=max;k++){
   int cap=0;array<int,12> gains{};for(int l=0;l<=max;l++)for(int u=l;u<=max;u++){int v=n[l][u];if(l>=k){T[k]+=v;cap+=u*v;}else {cap+=std::min(u,k-1)*v;if(u>=k)gains[u-k+1]+=v;}}
   int extra=std::max(0,first-cap);for(int g=max;g>=1&&extra;g--){int z=std::min(gains[g],(extra+g-1)/g);T[k]+=z;extra=std::max(0,extra-z*g);}assert(extra==0);
  }return true;
 }
};
// Produce the vector in the old lattice profile order: T(s,k),F(s,k), s=1..7,k=1..r-s.
inline ProfileBounds conditioned_profiles(const Solver& solver,int floor,int ceil){
 const int r=solver.r,h=solver.h;ProfileBounds out;int fieldCount=0;int ix[8][12];for(auto& row:ix)std::fill(std::begin(row),std::end(row),-1);for(int s=1;s<=7;s++)for(int k=1;k<=r-s;k++){ix[s][k]=fieldCount;fieldCount+=2;}
 out.lo.assign(fieldCount,INT_MAX);out.hi.assign(fieldCount,-1);if(floor>ceil)return out;
 bool capped=false;auto masks=cover_frontier(solver,floor,capped);out.capped=capped;out.frontier=masks.size();
 for(B gone:masks){B live=solver.allowed&~gone;int m=bc(live),mc=bc(live&solver.large),mo=m-mc;if(m<floor||!solver.structural(live))continue;
  array<unsigned,7>A{};array<unsigned,11>At{};array<int,7>loss{};array<int,11>lc{};
  for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(live&solver.bit(i,j)){A[i]|=1u<<j;At[j]|=1u<<i;}
  for(int i=0;i<7;i++)loss[i]=std::max(0,pc(A[i])-(r-6));for(int j=0;j<r;j++)lc[j]=std::max(0,pc(At[j])-3);
  array<unsigned,128> unions{};for(unsigned S=1;S<128;S++)unions[S]=unions[S&(S-1)]|A[__builtin_ctz(S)];
  vector<unsigned> tu(1u<<r);for(unsigned K=1;K<(1u<<r);K++)tu[K]=tu[K&(K-1)]|At[__builtin_ctz(K)];
  vector<vector<int>> kol(r);vector<array<DegreeBox,12>> kb(r); // lower F via one high K column; transpose subset union bound
  for(int j=0;j<r;j++){
   kol[j].assign(fieldCount,0);for(unsigned K=1;K<(1u<<r);K++){
    int k=pc(K);if(k>=r)continue;unsigned V=tu[K];int d=7-pc(V);
    if(K>>j&1){unsigned without=tu[K^(1u<<j)];int forced=pc(without);if(j<7&&!(without>>j&1)){without|=1u<<j;forced++;}int extra=std::min(3-(j<7),pc(At[j]&~without));d=7-forced-extra;}
    kb[j][k].add(d,7-pc(K&127));for(int s=1;s<=7&&s+k<=r;s++){int f=ix[s][k];kol[j][f+1]+=C(d,s);}
   }
  }
  for(unsigned T=1;T<128;T++)if(pc(T)==h){
   int rowC=0,rowO=0;for(unsigned z=T;z;z&=z-1){int i=__builtin_ctz(z);((solver.Cq>>i&1)?rowC:rowO)+=loss[i];}
   if(mc-rowC<solver.loC||mo-rowO<solver.loO||m-rowC-rowO<floor)continue;
   vector<int>lo(fieldCount),hi(fieldCount);array<DegreeBox,8> qb{};bool good=true;
   for(unsigned S=1;S<128;S++){
    int s=pc(S),dl=lower_common(r,S,T,A,unions),du=upper_common(r,S,T,A,unions,loss,m-floor);if(du<dl){good=false;break;}assert(dl>=0&&du<=r-s);qb[s].add(dl,du);
    for(int k=1;k<=r-s;k++){int f=ix[s][k];lo[f]+=dl>=k;lo[f+1]+=C(dl,k);hi[f]+=du>=k;hi[f+1]+=C(du,k);}
   }
   if(!good)continue;
   // At least q*r-ceil total present cross edges, in addition to the forced
   // edges and row/column-specific information. Use only a necessary bound.
   lo[ix[1][1]]=std::max(lo[ix[1][1]],h);lo[ix[1][1]+1]=std::max(lo[ix[1][1]+1],7*r-ceil);
   for(int j=0;j<r;j++){
    int overlap=0;for(unsigned z=T;z;z&=z-1){int i=__builtin_ctz(z);overlap+=(i!=j&&loss[i]>0&&(A[i]>>j&1));}int extra=lc[j]-std::min(lc[j],overlap);
    int mc2=mc-rowC-((solver.Ck>>j&1)?extra:0),mo2=mo-rowO-((solver.Ck>>j&1)?0:extra);if(mc2<solver.loC||mo2<solver.loO||mc2+mo2<floor)continue;
    vector<int>L=lo;bool ok=true;for(int s=1;s<=7;s++)for(int k=1;k<=r-s;k++){int f=ix[s][k];L[f+1]=std::max(L[f+1],kol[j][f+1]);}
    int eMin=7*r-std::min(ceil,mc2+mo2);L[ix[1][1]+1]=std::max(L[ix[1][1]+1],eMin);
    // Alternate the two orientations at their first moments. The first step
    // uses total edge density; the higher-rank steps use the improved one-side moments.
    array<int,12>F{},H{};if(!kb[j][1].bounds(L[ix[1][1]+1],F,H))continue;for(int s=1;s<=7;s++)L[ix[s][1]+1]=std::max(L[ix[s][1]+1],F[s]);
    for(int s=1;s<=7;s++){
     if(!qb[s].bounds(L[ix[s][1]+1],F,H)){ok=false;break;}for(int k=1;k<=r-s;k++){int f=ix[s][k];L[f]=std::max(L[f],H[k]);L[f+1]=std::max(L[f+1],F[k]);}
    }if(!ok)continue;
    for(int k=2;k<r;k++){
     if(!kb[j][k].bounds(L[ix[1][k]+1],F,H)){ok=false;break;}for(int s=1;s<=7&&s+k<=r;s++)L[ix[s][k]+1]=std::max(L[ix[s][k]+1],F[s]);
    }if(!ok)continue;
    for(int s=1;s<=7;s++)for(int k=1;k<=r-s;k++){int f=ix[s][k],cap=C(r-s,k);L[f]=std::max(L[f],(L[f+1]+cap-1)/cap);if(L[f]>hi[f]||L[f+1]>hi[f+1])ok=false;}

    if(!ok)continue;out.feasible=true;out.pairs++;for(int f=0;f<fieldCount;f++){out.lo[f]=std::min(out.lo[f],L[f]);out.hi[f]=std::max(out.hi[f],hi[f]);}
   }
  }
 }
 return out;
}
} // namespace joint93
#endif
