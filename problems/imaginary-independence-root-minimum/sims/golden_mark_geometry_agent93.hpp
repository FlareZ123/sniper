#ifndef GOLDEN_MARK_GEOMETRY_AGENT93_HPP
#define GOLDEN_MARK_GEOMETRY_AGENT93_HPP
#include "golden_mark_recovery_agent93.hpp"
namespace joint93 {
// Six rectangle moments (Q rank,K rank): (1,1),(1,2),(2,1),(1,3),(3,1),(2,2).
constexpr int GM=6;
inline int gcom(int n,int k){if(n<k||k<0)return 0;int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
using GV=array<int,GM>;
struct GBounds {
 GV lo{},hi{};bool ok=false;
 void add(const GV&l,const GV&h){if(!ok){lo=l;hi=h;ok=true;}else for(int i=0;i<GM;i++){lo[i]=std::min(lo[i],l[i]);hi[i]=std::max(hi[i],h[i]);}}
};
struct GeoCaps {
 vector<GBounds> z;long long options=0,labels=0;
 GeoCaps():z(STATECOUNT){}
 void combine(const GeoCaps&other){options+=other.options;labels+=other.labels;for(int i=0;i<STATECOUNT;i++)if(other.z[i].ok)z[i].add(other.z[i].lo,other.z[i].hi);}
 void write(std::ostream& f,int code,const array<int,8>&g,int a,int b)const{
  int n=0;for(auto const&v:z)n+=v.ok;
  f<<"G "<<code<<' '<<a<<' '<<b;for(int x:g)f<<' '<<x;f<<' '<<n<<'\n';
  for(int A=1;A<=5;A++)for(int u=0;u<=11;u++)for(int v=0;v<=7;v++)for(int p=0;p<=7;p++){
   auto const&b=z[state_index(A,u,v,p)];if(!b.ok)continue;
   f<<A<<' '<<u<<' '<<v<<' '<<p;for(int j=0;j<GM;j++)f<<' '<<b.lo[j]<<' '<<b.hi[j];f<<'\n';
  }
 }
};
// Convex binomial moments: sorted upper caps filled greedily majorize
// every admissible degree vector with sum <= e.
inline int gupper(vector<int> cap,int e,int k){
 std::sort(cap.rbegin(),cap.rend());int z=0;for(int d:cap){int x=std::min(d,e);e-=x;z+=gcom(x,k);}return z;
}
inline int glower(const vector<int>& forced,int e,int k){
 int z=0;for(int d:forced)z+=gcom(d,k);
 // Convexity at the total edge lower bound (possibly weaker than forced).
 int n=forced.size();if(!n)return z;int t=e/n,m=e%n;
 return std::max(z,(n-m)*gcom(t,k)+m*gcom(t+1,k));
}
inline GeoCaps geometry_caps(const Solver& s,int floor,int t,const vector<DemandSwitch>& sw){
 const int r=s.r,N=1<<r,full=N-1,budget=bc(s.allowed)-floor;
 const int bcC=bc(s.allowed&s.large),bcO=bc(s.allowed&~s.large);
 const int budC=bcC-s.loC,budO=bcO-s.loO;
 assert(budget>=0&&budC>=0&&budO>=0);
 array<unsigned,7>A{};array<unsigned,11>At{};
 for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(s.allowed&s.bit(i,j)){A[i]|=1u<<j;At[j]|=1u<<i;}
 vector<unsigned char> mu(128*N);
 for(unsigned R=1;R<128;R++){int i=__builtin_ctz(R);unsigned R0=R&(R-1);
  for(unsigned K=0;K<(unsigned)N;K++){int n=mu[R0*N+K];unsigned bits=A[i]&K;
   while(bits){unsigned b=bits&-bits;bits^=b;n=std::max(n,1+mu[R0*N+(K^b)]);}mu[R*N+K]=n;
  }
 }
 GeoCaps out;out.options=1;
 for(unsigned K=0;K<(unsigned)N;K++)for(unsigned Q=0;Q<128;Q++){
  int u=pc(K),v=pc(Q),p=pc(K&Q);
  int maxa=std::min({t,7-v,r-u-v+(int)mu[Q*N+K]});
  for(auto [S,d]:sw){
   maxa=std::min(maxa,r-pc(K&~S)-pc(Q&S));
   unsigned X=Q&~S,Y=K&S;
   maxa=std::min(maxa,7-pc(X)-pc(Y)+(int)mu[X*N+Y]);
  }
  if(maxa<1)continue;
  int mC=0,mO=0;vector<int> rf,ru,cf,cu;
  for(int i=0;i<7;i++)if(Q>>i&1){
   int m=pc(A[i]&K);bool large=s.Cq>>i&1;
   (large?mC:mO)+=m;int f=u-m;
   rf.push_back(f);ru.push_back(f+std::min({m-int(K>>i&1),budget,large?budC:budO}));
  }
  for(int j=0;j<r;j++)if(K>>j&1){
   int m=pc(At[j]&Q);bool large=s.Ck>>j&1;int f=v-m;
   cf.push_back(f);cu.push_back(f+std::min({m-int(j<7&&(Q>>j&1)),budget,large?budC:budO}));
  }
  int m=mC+mO;
  int required=std::max({p,m-budget,std::max(0,mC-budC)+std::max(0,mO-budO)});
  // Upper total missing edge bound leaves all diagonals outside U.
  int possible=std::min(m,s.upper-(7-p));
  if(possible<required)continue;
  int el=u*v-possible;
  // Independent per-pair forced and possible common K degrees. Optional
  // columns cost one or two removed allowed missing edges; diagonal
  // columns cannot be common at all. Cheapest-first is exact for this
  // single pair's relaxed budget.
  vector<int> pf,pu;
  for(int i=0;i<7;i++)if(Q>>i&1)for(int j=i+1;j<7;j++)if(Q>>j&1){
   unsigned J=K&~((1u<<i)|(1u<<j));
   int f=pc(J&~(A[i]|A[j])),n1=pc(J&(A[i]^A[j])),n2=pc(J&A[i]&A[j]);
   int b=budget;if(bool(s.Cq>>i&1)==bool(s.Cq>>j&1))b=std::min(b,(s.Cq>>i&1)?budC:budO);
   int x=std::min(n1,b),y=std::min(n2,(b-x)/2);
   pf.push_back(f);pu.push_back(f+x+y);
  }
  for(int a=1;a<=maxa;a++){
   int c=r-a,eh=u*v-std::max(required,u+v-c);
   vector<int> R=ru,C=cu,P=pu;
   bool good=el<=eh;
   int rr=0,cc=0;for(size_t i=0;i<R.size();i++){R[i]=std::min(R[i],c-1);good&=R[i]>=rf[i];rr+=R[i];}
   for(size_t i=0;i<C.size();i++){C[i]=std::min(C[i],c-1);good&=C[i]>=cf[i];cc+=C[i];}
   for(size_t i=0;i<P.size();i++){P[i]=std::min(P[i],c-2);good&=P[i]>=pf[i];}
   eh=std::min({eh,rr,cc});if(!good||el>eh)continue;
   GV lo{el,glower(rf,el,2),glower(cf,el,2),glower(rf,el,3),glower(cf,el,3),0};
   GV hi{eh,gupper(R,eh,2),gupper(C,eh,2),gupper(R,eh,3),gupper(C,eh,3),0};
   // Sum of common degrees of Q-pairs is the column 2-star count.
   lo[5]=glower(pf,lo[2],2);
   hi[5]=std::min({gupper(P,hi[2],2),hi[1]*std::max(0,v-1)/2,hi[2]*std::max(0,u-1)/2});
   bool consistent=true;for(int k=0;k<GM;k++)consistent&=lo[k]<=hi[k];if(!consistent)continue;
   out.z[state_index(a,u,v,p)].add(lo,hi);out.labels++;
  }
 }
 return out;
}
} // namespace joint93
#endif
