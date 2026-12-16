// Literal residual-bridge shelling replay. C++20, no external dependencies.
// This is supplementary finite evidence; the all-order proof is analytic.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using U=uint64_t;
using Col=std::array<int,2>;
using Vec=std::vector<U>;
static U bit(int x){return U(1)<<x;}
static int pop(U x){return __builtin_popcountll(x);}
static int first(U x){return __builtin_ctzll(x);}
static U low(U x){return x&-x;}
static long long choose(int n,int k){if(k<0||k>n)return 0;long long z=1;for(int j=1;j<=k;++j)z=z*(n-j+1)/j;return z;}
struct Stats {long long cases=0,facets=0,splits=0,swaps=0,leaves=0,edgeLeaves=0,edgeMasks=0,pairs=0;} stats;
struct Solver {
 int L,R,jA,jB,marker,maskA,maskB;bool rootMate;
 std::vector<Col> a,b;
 std::vector<U> adj;
 U initialW,T0;
 std::vector<U> order;
 Solver(int l,int r,int ma,int mb,bool rm):L(l),R(r),jA((l+1)/2-1),jB((r+1)/2-1),marker(2+2*(l+r)),maskA(ma),maskB(mb),rootMate(rm),adj(marker+1,0) {
  for(int i=0;i<L;++i)a.push_back({2+2*i,3+2*i});
  for(int i=0;i<R;++i)b.push_back({2+2*(L+i),3+2*(L+i)});
  add(0,1);for(auto *p:{&a,&b}){int m=p==&a?ma:mb;for(int i=0;i<(int)p->size();++i){auto c=(*p)[i];add(c[0],c[1]);for(int s=0;s<2;++s){if(i==0)add(s,c[s]);else add((*p)[i-1][s],c[s]);if(i+1==(int)p->size()&&(m>>s&1))add(c[s],marker);}}}
  T0=bit(0)|bit(marker);initialW=(bit(marker)-1)&~bit(0);if(!rm)initialW&=~bit(1);
 }
 void add(int x,int y){adj[x]|=bit(y);adj[y]|=bit(x);}
 bool conn(U S)const{if(!S)return true;U reached=low(S), todo=reached;while(todo){int x=first(todo);todo&=todo-1;U n=adj[x]&S&~reached;reached|=n;todo|=n;}return reached==S;}
 bool allowed(U B)const{return !conn(B|T0);}
 void combinations(U W,int r,U x,const std::function<void(U)> &fn){if(r==0){fn(x);return;}while(pop(W)>=r){U z=low(W);W^=z;combinations(W,r-1,x|z,fn);}}
 bool uniform(const Vec&F,U ,U W)const{if(F.empty())return true;return (long long)F.size()==choose(pop(W),pop(F[0]&W));}
 bool trivial(const Vec&F,U T,U W){if(F.size()<=1||(!F.empty()&&pop(F[0]&W)<=1)||uniform(F,T,W)){++stats.leaves;order.insert(order.end(),F.begin(),F.end());return true;}return false;}
 // Every B in F stores its complete selected variable subset, even
 // after processing some coordinates. The fixed marker/root are T0.
 template<class Fn> void split(const Vec&F,U T,U W,int x,bool inFirst,Fn next){
  assert(W&bit(x));Vec in,out;in.reserve(F.size()/2);out.reserve(F.size());for(U B:F)((B&bit(x))?in:out).push_back(B);++stats.splits;
  if(!in.empty()&&!out.empty()){
   if(inFirst){for(U B:out){bool ok=false;for(U Y=B&W;Y;Y&=Y-1){++stats.swaps;U C=(B^low(Y))|bit(x);if(allowed(C)){ok=true;break;}}if(!ok){std::cerr<<"inFirst failure "<<L<<","<<R<<" x="<<x<<" T="<<T<<" W="<<W<<" B="<<B<<"\n";std::abort();}}}
   else { // Every omission swap is valid for this proof's omitting-first pivots.
    for(U B:in)for(U Y=W&~B;Y;Y&=Y-1){++stats.swaps;U C=(B^bit(x))|low(Y);if(!allowed(C)){std::cerr<<"outFirst failure x="<<x<<" B="<<B<<" C="<<C<<"\n";std::abort();}}
   }
  }
  U rest=W^bit(x);if(inFirst){next(in,T|bit(x),rest);next(out,T,rest);}else{next(out,T,rest);next(in,T|bit(x),rest);}
 }
 void centers(const Vec&F,U T,U W,int stage){if(trivial(F,T,W))return;
  if(stage<2){split(F,T,W,a[jA][stage],true,[&](auto &f,U t,U w){centers(f,t,w,stage+1);});return;}
  bool hasA=T&(bit(a[jA][0])|bit(a[jA][1]));
  if(!hasA){path(F,T,W,false);return;}
  if(stage<4){split(F,T,W,b[jB][stage-2],true,[&](auto &f,U t,U w){centers(f,t,w,stage+1);});return;}
  bool hasB=T&(bit(b[jB][0])|bit(b[jB][1]));
  if(hasB){assert(uniform(F,T,W));order.insert(order.end(),F.begin(),F.end());return;}
  path(F,T,W,true);
 }
 void path(const Vec&F,U T,U W,bool throughA){
  const auto &cut=throughA?b:a;const auto &through=throughA?a:b;int jc=throughA?jB:jA;
  std::vector<std::vector<Col>> tails(2);for(int i=0;i<jc;++i)tails[0].push_back(cut[i]);for(int i=(int)cut.size()-1;i>jc;--i)tails[1].push_back(cut[i]);
  std::vector<Col> gap;for(int i=0;i<(int)through.size();++i)if(!throughA||i!=jA)gap.push_back(through[i]);
  U gapMask=0;for(auto c:gap)gapMask|=bit(c[0])|bit(c[1]);
  // Tail pivots, outermost to inner, preserving a free first column.
  std::vector<std::tuple<int,int,int>> pivots;
  for(auto &tail:tails)for(int j=(int)tail.size()-1;j>=1;--j)for(int s=0;s<2;++s){int x=tail[j][s],q=(j+1<(int)tail.size()?tail[j+1][s]:-1),qp=(j+1<(int)tail.size()?tail[j+1][1-s]:-1);pivots.push_back({x,q,qp});}
  std::function<void(const Vec&,U,U,int)> peel=[&](const Vec&f,U t,U w,int i){if(trivial(f,t,w))return;
   if(i==(int)pivots.size()){locals(f,t,w,gapMask,throughA);return;}
   auto [x,q,qp]=pivots[i];int mate=x^1;bool outFirst=q>=0&&(t&bit(q))&&(!(t&bit(qp))||!((t|w)&bit(mate)));
   split(f,t,w,x,!outFirst,[&](auto &ff,U tt,U ww){peel(ff,tt,ww,i+1);});
  };peel(F,T,W,0);
 }
 void locals(const Vec&F,U T,U W,U gap,bool throughA){if(trivial(F,T,W))return;U loc=W&~gap;if(loc){int x=first(loc);split(F,T,W,x,true,[&](auto &f,U t,U w){locals(f,t,w,gap,throughA);});return;}
  // All tail/root-mate choices fixed. If the full spanning arm still
  // disconnects, a detached tail forces a uniform family.
  if(!conn(T0|T|W)){assert(uniform(F,T,W));order.insert(order.end(),F.begin(),F.end());return;}
  std::vector<std::pair<int,int>> edges;const auto &p=throughA?a:b;
  for(int i=0;i<(int)p.size();++i){auto c=p[i];if((W&bit(c[0]))&&(W&bit(c[1])))edges.push_back({c[0],c[1]});if(i+1<(int)p.size()){auto d=p[i+1];for(int s=0;s<2;++s)if((W&bit(c[s]))&&(W&bit(d[1-s])))edges.push_back({c[s],d[1-s]});}}
  U singles=0;for(U X=W;X;X&=X-1)if(!conn(T0|T|(W^low(X))))singles|=low(X);
  // Check literal equivalence on every rank slice of the terminal gap.
  int sr=pop(F[0]&W);long long count=0;
  combinations(W,sr,0,[&](U s){U d=W^s;bool pred=d&singles;for(auto [x,y]:edges)if((d&bit(x))&&(d&bit(y)))pred=true;assert(pred==!conn(T0|T|s));count+=pred;++stats.edgeMasks;});assert(count==(long long)F.size());
  auto shellEdges=[&](const Vec&f,U t,U w){edgeBase(f,t,w,edges);};
  std::function<void(const Vec&,U,U)> scan;
  scan=[&](const Vec&f,U t,U w){if(trivial(f,t,w))return;if(!throughA){shellEdges(f,t,w);return;}
   // Smaller left segment is scanned in deletion-omitting-first order.
   U small=0;for(int i=0;i<jA;++i)small|=bit(a[i][0])|bit(a[i][1]);U todo=w&small;
   if(!todo){shellEdges(f,t,w);return;}
   split(f,t,w,first(todo),true,[&](auto &ff,U tt,U ww){scan(ff,tt,ww);});
  };
  std::function<void(const Vec&,U,U)> singletonPeel;
  singletonPeel=[&](const Vec&f,U t,U w){if(trivial(f,t,w))return;U todo=w&singles;if(!todo){scan(f,t,w);return;}split(f,t,w,first(todo),false,[&](auto &ff,U tt,U ww){singletonPeel(ff,tt,ww);});};
  singletonPeel(F,T,W);
 }
 void edgeBase(const Vec&F,U T,U W,const std::vector<std::pair<int,int>>&allEdges){if(trivial(F,T,W))return;
  // Fixed deletion vertices in the already-scanned component must not
  // contain an edge, unless uniform (handled above). No edges cross to W.
  std::vector<std::pair<int,int>> es;for(auto [x,y]:allEdges)if((W&bit(x))&&(W&bit(y)))es.push_back({x,y});assert(!es.empty());
  std::vector<U> e;U reached=bit(es[0].first)|bit(es[0].second);e.push_back(reached);es.erase(es.begin());
  while(!es.empty()){auto it=std::find_if(es.begin(),es.end(),[&](auto p){return reached&(bit(p.first)|bit(p.second));});assert(it!=es.end());U z=bit(it->first)|bit(it->second);e.push_back(z);reached|=z;es.erase(it);}
  Vec sorted=F;auto key=[&](U B){U d=W&~B;for(int i=0;i<(int)e.size();++i)if((d&e[i])==e[i])return std::pair<int,U>{i,d};std::cerr<<"edgeBase no edge\n";std::abort();};
  std::sort(sorted.begin(),sorted.end(),[&](U x,U y){return key(x)<key(y);});
  // Direct pair check for these small terminal leaves.
  for(int j=0;j<(int)sorted.size();++j){U B=sorted[j],D=W&~B;U witness=0;for(int i=0;i<j;++i){U A=sorted[i],loss=D&(A&W);if(pop(loss)==1&&pop((W&~A)&B)==1)witness|=loss;}
   for(int i=0;i<j;++i){U loss=D&(sorted[i]&W);++stats.pairs;assert(loss&witness);}}
  order.insert(order.end(),sorted.begin(),sorted.end());++stats.edgeLeaves;
 }
 void run(int r){Vec F;combinations(initialW,r,0,[&](U B){if(allowed(B))F.push_back(B);});stats.facets+=F.size();++stats.cases;
  centers(F,0,initialW,0);assert(order.size()==F.size());auto check=order;std::sort(check.begin(),check.end());assert(check==F||([&](){std::sort(F.begin(),F.end());return check==F;})());
  // Verify global shelling directly for small instances (independent of splits).
  if(order.size()<=5000){for(int j=0;j<(int)order.size();++j){U B=order[j],witness=0;for(int i=0;i<j;++i)if(pop(order[i]&~B)==1)witness|=order[i]&~B;for(int i=0;i<j;++i){++stats.pairs;assert((order[i]&~B)&witness);}}}
 }
};
int main(){
 // Actual new-threshold pairs n,k with small residual width; all boundary
 // masks, both root-mate states, every feasible residual selected rank.
 std::set<std::tuple<int,int,int>> profiles;
 for(int k=16;k<=28;++k)for(int n=k+3;n<=2*k;++n)if(5*n>=6*k+10&&3*n<4*k+4){int a=n/2,b=n-a,L=k+1-a,R=k+1-b,rmax=3*k-2*n+2;for(int r=0;r<=rmax;++r)if(2*(L+R)+1<=29&&choose(2*(L+R)+1,r)<=350000)profiles.insert({L,R,r});}
 for(auto [L,R,r]:profiles)for(int ma=1;ma<=3;++ma)for(int mb=1;mb<=3;++mb)for(bool rm:{false,true}){Solver s(L,R,ma,mb,rm);s.run(r);}
 std::cout<<"profiles="<<profiles.size()<<" cases="<<stats.cases<<" facets="<<stats.facets<<" splits="<<stats.splits<<" swaps="<<stats.swaps<<" leaves="<<stats.leaves<<" edgeLeaves="<<stats.edgeLeaves<<" edgeMasks="<<stats.edgeMasks<<" directPairs="<<stats.pairs<<" PASS\n";
}
