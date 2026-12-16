#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
#include <unordered_map>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using B=uint64_t; using M=unsigned; using I=boost::multiprecision::cpp_int;
constexpr int D=6,K=7,MAX=64,PRIME=1000003;
int depthLimit=60; uint64_t nodeLimit=1000000,nodes=0,ranks=0,leaves=0; int maxDepth=0;
vector<M> types; int heuristic=0; array<B,D> L{}; array<bool,64> hasEdge{},hasIndPair{},allowed{},contracted{}; vector<M> masks;
int pc(B x){return __builtin_popcountll(x);} int low(B x){return __builtin_ctzll(x);} B bit(int x){return B(1)<<x;}
struct State{vector<M> m;array<B,MAX> extra{};};
struct Graph{int n=0;array<B,MAX> g{},upper{};};
bool forest(B ids,const array<B,MAX>&g){while(ids){B seen=ids&-ids,front=seen;int ec=0;while(front){int i=low(front);front&=front-1;B nn=g[i]&ids;ec+=pc(nn);B add=nn&~seen;seen|=add;front|=add;}if(ec!=2*(pc(seen)-1))return false;ids&=~seen;}return true;}
void init(int type){const vector<vector<pair<int,int>>> E={{{0,1},{0,5},{1,2},{2,3},{3,4},{4,5}},{{0,1},{0,3},{0,5},{1,2},{2,3},{3,4},{4,5}},{{0,1},{0,4},{0,5},{1,2},{2,3},{3,4},{3,5}},{{0,1},{0,5},{1,2},{1,4},{2,3},{2,5},{3,4},{4,5}}};for(auto [i,j]:E.at(type)){L[i]|=bit(j);L[j]|=bit(i);}array<B,MAX> g{};copy(L.begin(),L.end(),g.begin());for(M s=0;s<64;++s){for(int i=0;i<D;++i)if(s&bit(i))for(int j=0;j<i;++j)if(s&bit(j)){if(L[i]&bit(j))hasEdge[s]=true;else hasIndPair[s]=true;}allowed[s]=forest(s,g);for(M p:types)if(pc(s&p)==1)allowed[s]=false;if(allowed[s])masks.push_back(s);}for(M p:types){if(pc(p)<2||hasEdge[p]||!allowed[p])exit(3);contracted[p]=true;}}
void build(const State&s,Graph&t){t=Graph{};t.n=K+s.m.size();for(int i=0;i<D;++i)t.g[i]=t.upper[i]=L[i]|bit(D);t.g[D]=t.upper[D]=63;for(int u=K;u<t.n;++u){M x=s.m[u-K];t.g[u]=t.upper[u]=x;for(B w=x;w;w&=w-1){int c=low(w);t.g[c]|=bit(u);t.upper[c]|=bit(u);}for(int v=K;v<u;++v){M y=s.m[v-K],z=x&y;bool forbidden=hasEdge[z]||(x==y&&pc(x)>=2&&!hasEdge[x]);for(M p:types)if(!(x&p)&&!(y&p))forbidden=true;if(!forbidden){t.upper[u]|=bit(v);t.upper[v]|=bit(u);}if(!hasIndPair[z]||(s.extra[u-K]&bit(v-K))){t.g[u]|=bit(v);t.g[v]|=bit(u);}}}}
bool comp(int u,const State&s){return u>=K&&contracted[s.m[u-K]];}
bool universal(int u,int c,const State&s){M p=s.m[c-K];if(u<D)return p&bit(u);if(u==D)return false;return !(s.m[u-K]&p);}
bool certified(int i,int j,int k,const State&s){if(comp(i,s)&&!universal(j,i,s)&&!universal(k,i,s))return false;if(comp(j,s)&&!universal(i,j,s)&&!universal(k,j,s))return false;if(comp(k,s)&&!universal(i,k,s)&&!universal(j,k,s))return false;return true;}
bool quick(const Graph&t,const State&s){for(int i=0;i<t.n;++i){if(t.g[i]&~t.upper[i])return false;for(int j=0;j<i;++j){B z=t.g[i]&t.g[j];if(t.g[i]&bit(j)){if(comp(i,s)||comp(j,s))continue;for(B w=z;w;w&=w-1){int k=low(w);if(!comp(k,s)){B zz=z;for(B q=zz;q;q&=q-1){int l=low(q);if(!comp(l,s)&&(t.g[k]&bit(l)))return false;}}}}else if((types.empty()||(i<D&&j<D))&&pc(z)>=3&&!forest(z,t.g))return false;}}return true;}
int modpow(int a,int e){long long r=1,b=a;while(e){if(e&1)r=r*b%PRIME;b=b*b%PRIME;e>>=1;}return r;}
bool independentQ(const vector<vector<int>>&rows,int ne){vector<vector<int>> basis(ne);bool dep=false;for(auto v:rows){for(int&x:v)if(x<0)x+=PRIME;int j=0;for(;j<ne;++j)if(v[j]){if(basis[j].empty()){int inv=modpow(v[j],PRIME-2);for(int k=j;k<ne;++k)v[k]=int((long long)v[k]*inv%PRIME);basis[j]=move(v);break;}int a=v[j];for(int k=j;k<ne;++k){long long x=v[k]-(long long)a*basis[j][k]%PRIME;if(x<0)x+=PRIME;v[k]=int(x);}}if(j==ne){dep=true;break;}}if(!dep)return true;vector<vector<I>>qbase(ne);for(const auto&r:rows){vector<I>v(r.begin(),r.end());int j=0;for(;j<ne;++j)if(v[j]!=0){if(qbase[j].empty()){qbase[j]=move(v);break;}I a=v[j],b=qbase[j][j];for(int k=j;k<ne;++k)v[k]=b*v[k]-a*qbase[j][k];I gcd=0;for(int k=j+1;k<ne;++k){I x=v[k];if(x<0)x=-x;while(x!=0){I y=gcd%x;gcd=x;x=y;}if(gcd==1)break;}if(gcd>1)for(int k=j+1;k<ne;++k)v[k]/=gcd;}if(j==ne)return false;}return true;}
bool homology(const Graph&t,const State&s){int ne=0,nt=0;for(int i=0;i<t.n;++i)for(B z=t.g[i]&(bit(i)-1);z;z&=z-1){int j=low(z);++ne;for(B w=t.g[i]&t.g[j]&(bit(j)-1);w;w&=w-1)if(certified(i,j,low(w),s))++nt;}if(!nt)return true;B seen=0;array<int,MAX> par;par.fill(-1);int cc=0;for(int i=0;i<t.n;++i)if(!(seen&bit(i))){++cc;B fr=bit(i);seen|=fr;while(fr){int j=low(fr);fr&=fr-1;for(B z=t.g[j]&~seen;z;z&=z-1){int k=low(z);seen|=bit(k);fr|=bit(k);par[k]=j;}}}int dim=ne-t.n+cc;if(nt>dim)return false;++ranks;array<array<int,MAX>,MAX> ei;for(auto&a:ei)a.fill(-1);int m=0;for(int i=0;i<t.n;++i)for(B z=t.g[i]&(bit(i)-1);z;z&=z-1){int j=low(z);if(par[i]!=j&&par[j]!=i)ei[i][j]=ei[j][i]=m++;}if(m!=dim)exit(3);vector<vector<int>> rows;for(int i=0;i<t.n;++i)for(B z=t.g[i]&(bit(i)-1);z;z&=z-1){int j=low(z);for(B w=t.g[i]&t.g[j]&(bit(j)-1);w;w&=w-1){int k=low(w);if(!certified(i,j,k,s))continue;vector<int>r(m);if(ei[k][j]>=0)r[ei[k][j]]=1;if(ei[j][i]>=0)r[ei[j][i]]=1;if(ei[k][i]>=0)r[ei[k][i]]=-1;rows.push_back(move(r));}}return independentQ(rows,m);}
bool valid(const State&s,Graph*result=nullptr){if(K+s.m.size()>=MAX)return true;Graph t;build(s,t);if(!quick(t,s)||!homology(t,s))return false;if(result)*result=move(t);return true;}

// Path marks generalize the single common-link-neighbor marks. See companion proof.
bool pathMark(M m,int a,int b){
 B reached=bit(a),front=reached;
 while(front){int i=low(front);front&=front-1;B w=L[i]&m&~reached;reached|=w;front|=w;}
 return (reached&bit(b))!=0;
}
template<class S> int firstSet(S z){B lo=B(z);return lo?low(lo):64+low(B(z>>64));}
template<> int firstSet<B>(B z){return low(z);}
template<class S> S sb(int i){return S(1)<<i;}
template<class S> using Demands=vector<pair<S,int>>;
template<class S,size_t N>
int sumCap(S set,const array<int,N>& cap,int stop=6){
 int k=0;for(S z=set;z;z&=z-1){k+=cap[firstSet(z)];if(k>=stop)return stop;}return k;
}
uint64_t treeCalls=0,treeTypes=0,treeEdges=0;
// Demand sets contain candidate forest neighbors. Capacities outside the
// forest were already subtracted. Unlimited reusable zero-mark child types
// deliberately OVERestimate finite tree realizability.
template<class S,size_t N>
bool forestMessages(S F,S marked,array<S,N>& nb,S& alive,
                     const array<Demands<S>,N>& demands){
 ++treeCalls;if(!F)return false;
 array<S,N> zero{},one{};
 auto childsets=[&](int i){
   S zc=0,oc=0;for(S z=nb[i]&F;z;z&=z-1){int j=firstSet(z);if(zero[j]&sb<S>(i))zc|=sb<S>(j);if(one[j]&sb<S>(i))oc|=sb<S>(j);}
   return make_pair(zc,oc);
 };
 auto fits=[&](int i,S parent,bool allowMark,S zc,S oc){
   if((marked&sb<S>(i))&&!allowMark)return false;
   bool extraMark=allowMark&&!(marked&sb<S>(i));
   bool needOne=false;S shared=oc;
   for(auto [A,q]:demands[i]){
      int d=q-((A&parent)?1:0);
      if(d<=0||(A&zc))continue;
      if(d>1||!extraMark)return false;
      needOne=true;shared&=A;
   }
   return !needOne||shared!=0;
 };
 bool change=true;
 while(change){
   change=false;
   for(S z=F;z;z&=z-1){int i=firstSet(z);auto [zc,oc]=childsets(i);
      for(S p=nb[i]&F;p;p&=p-1){S par=p&-p;
         if(!(zero[i]&par)&&fits(i,par,false,zc,oc)){zero[i]|=par;change=true;}
         if(!(one[i]&par)&&fits(i,par,true,zc,oc)){one[i]|=par;change=true;}
      }
   }
 }
 S bad=0;
 for(S z=F;z;z&=z-1){int i=firstSet(z);auto [zc,oc]=childsets(i);if(!fits(i,S(0),true,zc,oc)){bad|=sb<S>(i);++treeTypes;}}
 bool out=bad!=0;
 alive&=~bad;
 // An actual edge divides its finite tree into two rooted pieces with at
 // most one mark in total. Eliminate only if neither allocation is feasible.
 for(S z=F&~bad;z;z&=z-1){int i=firstSet(z);for(S w=z&nb[i]&~bad;w;w&=w-1){
    int j=firstSet(w);S ib=sb<S>(i),jb=sb<S>(j);
    if(!(((zero[i]&jb)&&(one[j]&ib))||((one[i]&jb)&&(zero[j]&ib)))){
        nb[i]&=~jb;nb[j]&=~ib;++treeEdges;out=true;
    }
 }}
 return out;
}
struct SupportInfo{B allowed=0;array<B,64> nb{};array<int,64> cap{};bool ok=true;};
unordered_map<B,SupportInfo> coreCache;
uint64_t coreCalls=0,coreHits=0,coreClosed=0,corePruned=0;
array<B,6> containing{};B alltypes=0;
bool cheapvalid(const State&s){if(K+s.m.size()>=MAX)return true;Graph t;build(s,t);if(!quick(t,s))return false;int ne=0,nt=0;for(int i=0;i<t.n;++i)for(B z=t.g[i]&(bit(i)-1);z;z&=z-1){int j=low(z);++ne;for(B w=t.g[i]&t.g[j]&(bit(j)-1);w;w&=w-1)if(certified(i,j,low(w),s))++nt;}B seen=0;int cc=0;for(int i=0;i<t.n;++i)if(!(seen&bit(i))){++cc;B fr=bit(i);seen|=fr;while(fr){int j=low(fr);fr&=fr-1;B w=t.g[j]&~seen;seen|=w;fr|=w;}}return nt<=ne-t.n+cc;}
bool allowededge(M m,M n){if(hasEdge[m&n])return false;if(m==n&&pc(m)>=2)return false;for(M P:types)if(!(m&P)&&!(n&P))return false;return true;}
int repindex(State& s,M m){for(int i=0;i<(int)s.m.size();++i)if(s.m[i]==m)return i;int i=s.m.size();s.m.push_back(m);return i;}
bool typepair(const State&rep,M m,M n){if(!allowededge(m,n))return false;State q=rep;int i=repindex(q,m),j;if(m==n){j=q.m.size();q.m.push_back(n);}else j=repindex(q,n);q.extra[max(i,j)]|=bit(min(i,j));return cheapvalid(q);}
int countcap(B A,const SupportInfo&x,int stop=6){int k=0;for(B z=A;z;z&=z-1){k+=x.cap[low(z)];if(k>=stop)return stop;}return k;}
// Optimistic nonadjacent witness pair in the quotient. A contracted
// component is allowed even singly; this only weakens the required I3.
bool witnesspair(B C,B A,const SupportInfo&x){if(pc(C)>=2){for(B z=C;z;z&=z-1)if((z&(z-1))&~L[low(z)])return true;}
 for(B z=A;z;z&=z-1){M m=low(z);if(contracted[m])return true;if(C&~m)return true;if(pc(m)>=2&&x.cap[m]>=2)return true;for(B w=z&(z-1);w;w&=w-1){M n=low(w);if(contracted[n]||hasIndPair[m&n])return true;}}return false;}
// Requirement for an outside vertex m to have at least q neighbors in B.
// q is 1 or 2. All potential neighbors outside B are granted their capped
// multiplicities, so the resulting lower bound is necessary.
bool needsInside(M m,B Bset,const SupportInfo&x,int q){B outside=x.nb[m]&x.allowed&~Bset,inside=x.nb[m]&Bset;int needDegree=0;if(!contracted[m]){bool lost=false;for(M P:types)if(!(m&P))lost=true;if(!lost)needDegree=max(0,6-pc(m)-countcap(outside,x));}if(needDegree>=q)return true;B req=0;for(B z=m;z;z&=z-1){int c=low(z);int r=2-pc(L[c]&m)-countcap(outside&containing[c],x,2);if(r>=q)return true;if(r>0)req|=bit(c);}if(q==2&&req){B common=inside;for(B z=req;z;z&=z-1)common&=containing[low(z)];if(!common)return true;}if(q==1&&req)return true;return false;}
bool supportTreeFilter(int a,int b,B S,SupportInfo& x){
 B F=x.allowed&containing[a]&containing[b], marked=0;
 if(!F)return false;
 array<Demands<B>,64> req;
 for(B z=F;z;z&=z-1){
   M m=low(z);if(pathMark(m,a,b))marked|=bit(m);
   B N=x.nb[m]&x.allowed;
   auto demand=[&](B A,int q){int d=q-sumCap(A&~F,x.cap);if(d>0)req[m].push_back({A&F,d});};
   bool lost=contracted[m];for(M P:types)if(!(m&P))lost=true;
   if(!lost)demand(N,6-pc(m));
   for(B w=m;w;w&=w-1){int c=low(w);demand(N&containing[c],2-pc(L[c]&m));}
   // One distinct named type is already present and forced adjacent.
   for(B w=S&~bit(m);w;w&=w-1){M n=low(w);if(!hasIndPair[m&n])demand(N&x.nb[n],2-pc(m&n));}
 }
 return forestMessages(F,marked,x.nb,x.allowed,req);
}
SupportInfo computeCore(B S){++coreCalls;SupportInfo x;State rep;for(B z=S;z;z&=z-1)rep.m.push_back(low(z));
 for(M m:masks){State q=rep;repindex(q,m);if(!cheapvalid(q))continue;x.allowed|=bit(m);q.m.push_back(m);x.cap[m]=cheapvalid(q)?6:1;if(pc(m)==0)x.cap[m]=min(x.cap[m],3);if(pc(m)==1)x.cap[m]=min(x.cap[m],2);}
 if((S&~x.allowed)!=0){x.ok=false;return x;}
 for(B z=x.allowed;z;z&=z-1){M m=low(z);for(B w=z;w;w&=w-1){M n=low(w);if(typepair(rep,m,n)){x.nb[m]|=bit(n);x.nb[n]|=bit(m);}}}
 bool change=true;while(change){change=false;B bad=0;
  // Individual edge-to-color and degree requirements.
  for(B z=x.allowed;z;z&=z-1){M m=low(z);B N=x.nb[m]&x.allowed;bool fail=false;for(B w=m;w;w&=w-1){int c=low(w);if(pc(L[c]&m)+countcap(N&containing[c],x,2)<2){fail=true;break;}}
   bool lost=contracted[m];for(M P:types)if(!(m&P))lost=true;if(!lost&&pc(m)+countcap(N,x)<6)fail=true;
   // I3 for m and two nonadjacent missed link colors.
   if(!fail)for(int a=0;a<6&&!fail;++a)if(!(m&bit(a)))for(int b=0;b<a&&!fail;++b)if(!(m&bit(b))&&!(L[a]&bit(b))){B C=m&L[a]&L[b],A=N&containing[a]&containing[b];if(!witnesspair(C,A,x))fail=true;}
   if(fail)bad|=bit(m);
  }
  // Remove possible type edges which cannot acquire two common neighbors.
  for(B z=x.allowed&~bad;z;z&=z-1){M m=low(z);for(B w=z&x.nb[m]&~bad;w;w&=w-1){M n=low(w);B C=m&n,A=x.allowed&x.nb[m]&x.nb[n]&~bad;bool ok=types.empty()?witnesspair(C,A,x):(pc(C)+countcap(A,x,2)>=2);if(!ok){x.nb[m]&=~bit(n);x.nb[n]&=~bit(m);change=true;}}}
  // Any forced edge to a present type must remain possible.
  for(B z=x.allowed&~bad;z;z&=z-1){M m=low(z);for(B w=S&~bit(m);w;w&=w-1){M n=low(w);if(!hasIndPair[m&n]&&!(x.nb[m]&bit(n))){bad|=bit(m);break;}}}
  // I3 for a candidate type, a present distinct type, and a missed color.
  for(B z=x.allowed&~bad;z;z&=z-1){M m=low(z);bool fail=false;for(B w=S&~bit(m)&~x.nb[m];w&&!fail;w&=w-1){M n=low(w);for(int a=0;a<6&&!fail;++a)if(!((m|n)&bit(a))){B C=m&n&L[a],A=x.allowed&x.nb[m]&x.nb[n]&containing[a]&~bad;if(!witnesspair(C,A,x))fail=true;}}
   if(fail)bad|=bit(m);
  }
  // Forest cores with at most one marked vertex per component.
  x.allowed&=~bad;if(bad)change=true;if(S&~x.allowed){x.ok=false;return x;}
  for(int a=0;a<6;++a)for(int b=0;b<a;++b)if(!(L[a]&bit(b))){B R=L[a]&L[b],Bset=x.allowed&containing[a]&containing[b];bool changed=true;while(changed){changed=false;B drop=0;for(B z=Bset;z;z&=z-1){M m=low(z);int q=pathMark(m,a,b)?1:2;if(!needsInside(m,Bset,x,q))drop|=bit(m);}if(drop){Bset&=~drop;changed=true;}}
   if(Bset){x.allowed&=~Bset;corePruned+=pc(Bset);change=true;if(S&~x.allowed){x.ok=false;return x;}}
   if(supportTreeFilter(a,b,S,x)){change=true;if(S&~x.allowed){x.ok=false;return x;}}
  }
  // Independent triple of link vertices. The center is a common neighbor,
  // nonadjacent to every outside witness, so one possible outside suffices.
  for(int a=0;a<6;++a)for(int b=0;b<a;++b)if(!(L[a]&bit(b)))for(int c=0;c<b;++c)if(!((L[a]|L[b])&bit(c))){B C=L[a]&L[b]&L[c],A=x.allowed&containing[a]&containing[b]&containing[c];if(!A&&pc(C)<2){x.ok=false;return x;}}
 }
 return x;}
const SupportInfo& getCore(const State&s){B S=0;for(M m:s.m)S|=bit(m);auto it=coreCache.find(S);if(it!=coreCache.end()){++coreHits;return it->second;}auto x=computeCore(S);return coreCache.emplace(S,move(x)).first->second;}
State add(const State&s,int j,const vector<int>&links,int mask=-1){State t=s;if(mask>=0)t.m.push_back(mask);for(int x:links){int u=max(j,x),v=min(j,x);if(v<0||u==v||u>=MAX)exit(3);t.extra[u]|=bit(v);}return t;}
bool canedge(const State&s,const Graph&t,int u,int v){if(t.g[u]&bit(v))return true;if(!(t.upper[u]&bit(v)))return false;return valid(add(s,u-K,{v-K}));}
bool pairKnown(B ids,const Graph&t,const State&s,const vector<int>&targets){for(B z=ids;z;z&=z-1){int i=low(z);if(comp(i,s)){bool all=true;for(int u:targets)if(!universal(u,i,s))all=false;if(all)return true;}if((z&(z-1))&~t.g[i])return true;for(B w=z&(z-1);w;w&=w-1){int j=low(w);if((comp(i,s)&&!universal(j,i,s))||(comp(j,s)&&!universal(i,j,s)))return true;}}return false;}

using Q=__uint128_t;
Q qb(int i){return Q(1)<<i;}
int qlow(Q x){B lo=B(x);return lo?low(lo):64+low(B(x>>64));}
struct ActualInfo{bool ok=true;int known=0,n=0;Q alive=0;array<Q,128> nb{};array<M,128> mask{};array<int,128> cap{};array<Q,6> containing{};array<int,64> fresh{};};
uint64_t actualCalls=0,actualClosed=0,actualPruned=0;
int acap(Q A,const ActualInfo&x,int stop=6){int k=0;for(Q z=A;z;z&=z-1){k+=x.cap[qlow(z)];if(k>=stop)return stop;}return k;}
bool awitness(B C,Q A,const ActualInfo&x,const Graph&t){for(B z=C;z;z&=z-1)if((z&(z-1))&~L[low(z)])return true;for(Q z=A;z;z&=z-1){int i=qlow(z);M m=x.mask[i];if(contracted[m])return true;if(C&~m)return true;if(pc(m)>=2&&x.cap[i]>=2)return true;for(Q w=z&(z-1);w;w&=w-1){int j=qlow(w);M n=x.mask[j];if(contracted[n])return true;if(!hasIndPair[m&n])continue;if(i<x.known&&j<x.known&&(t.g[K+i]&bit(K+j)))continue;return true;}}return false;}
bool aneeds(int i,Q Bset,const ActualInfo&x,int q){M m=x.mask[i];Q outside=x.nb[i]&x.alive&~Bset,inside=x.nb[i]&Bset;bool lost=contracted[m];for(M P:types)if(!(m&P))lost=true;if(!lost&&6-pc(m)-acap(outside,x)>=q)return true;B req=0;for(B z=m;z;z&=z-1){int c=low(z);int r=2-pc(L[c]&m)-acap(outside&x.containing[c],x,2);if(r>=q)return true;if(r>0)req|=bit(c);}if(q==2&&req){Q common=inside;for(B z=req;z;z&=z-1)common&=x.containing[low(z)];if(!common)return true;}if(q==1&&req)return true;return false;}
bool actualTreeFilter(int a,int b,ActualInfo& x,const Graph&t){
 Q F=x.alive&x.containing[a]&x.containing[b],marked=0;
 if(!F)return false;
 array<Demands<Q>,128> req;
 for(Q z=F;z;z&=z-1){
   int i=qlow(z);M m=x.mask[i];if(pathMark(m,a,b))marked|=qb(i);
   Q N=x.nb[i]&x.alive;
   auto demand=[&](Q A,int q){int d=q-sumCap(A&~F,x.cap);if(d>0)req[i].push_back({A&F,d});};
   bool lost=contracted[m];for(M P:types)if(!(m&P))lost=true;
   if(!lost)demand(N,6-pc(m));
   for(B w=m;w;w&=w-1){int c=low(w);demand(N&x.containing[c],2-pc(L[c]&m));}
   for(int j=0;j<x.known;++j)if(i!=j){
      M n=x.mask[j];bool required=!hasIndPair[m&n]||(i<x.known&&(t.g[K+i]&bit(K+j)));
      if(required)demand(N&x.nb[j],2-pc(m&n));
   }
 }
 return forestMessages(F,marked,x.nb,x.alive,req);
}
ActualInfo actualCore(const State&s,const Graph&t,const SupportInfo&ci,const array<B,MAX>&possible){++actualCalls;ActualInfo x;x.known=s.m.size();x.n=x.known;x.fresh.fill(-1);for(int i=0;i<x.known;++i){x.mask[i]=s.m[i];x.cap[i]=1;x.alive|=qb(i);}
 for(B z=ci.allowed;z;z&=z-1){M m=low(z);State q=s;q.m.push_back(m);if(!cheapvalid(q))continue;int i=x.n++;x.mask[i]=m;x.fresh[m]=i;x.alive|=qb(i);q.m.push_back(m);x.cap[i]=cheapvalid(q)?6:1;if(pc(m)==0)x.cap[i]=min(x.cap[i],3);if(pc(m)==1)x.cap[i]=min(x.cap[i],2);}
 for(int i=0;i<x.n;++i){M m=x.mask[i];for(int c=0;c<6;++c)if(m&bit(c))x.containing[c]|=qb(i);for(int j=0;j<=i;++j){M n=x.mask[j];if(!(ci.nb[m]&bit(n)))continue;bool ok=false;if(i<x.known){if(i!=j)ok=possible[K+i]&bit(K+j);}else if(j<x.known){ok=cheapvalid(add(s,s.m.size(),{j},m));}else{State q=s;q.m.push_back(m);ok=cheapvalid(add(q,q.m.size(),{(int)s.m.size()},n));}if(ok){x.nb[i]|=qb(j);x.nb[j]|=qb(i);}}}
 Q Kset=qb(x.known)-1;bool change=true;while(change){change=false;Q bad=0;
  for(Q z=x.alive;z;z&=z-1){int i=qlow(z);M m=x.mask[i];Q N=x.nb[i]&x.alive;bool fail=false;for(B w=m;w;w&=w-1){int c=low(w);if(pc(L[c]&m)+acap(N&x.containing[c],x,2)<2){fail=true;break;}}
   bool lost=contracted[m];for(M P:types)if(!(m&P))lost=true;if(!lost&&pc(m)+acap(N,x)<6)fail=true;
   if(!fail)for(int a=0;a<6&&!fail;++a)if(!(m&bit(a)))for(int b=0;b<a&&!fail;++b)if(!(m&bit(b))&&!(L[a]&bit(b))){B C=m&L[a]&L[b];Q A=N&x.containing[a]&x.containing[b];if(!awitness(C,A,x,t))fail=true;}
   if(fail)bad|=qb(i);
  }
  for(Q z=x.alive&~bad;z;z&=z-1){int i=qlow(z);M m=x.mask[i];for(Q w=z&x.nb[i]&~bad;w;w&=w-1){int j=qlow(w);M n=x.mask[j];B C=m&n;Q A=x.alive&x.nb[i]&x.nb[j]&~bad;bool ok=types.empty()?awitness(C,A,x,t):(pc(C)+acap(A,x,2)>=2);if(!ok){x.nb[i]&=~qb(j);x.nb[j]&=~qb(i);change=true;}}}
  for(Q z=x.alive&~bad;z;z&=z-1){int i=qlow(z);M m=x.mask[i];bool fail=false;for(int j=0;j<x.known&&!fail;++j)if(i!=j){M n=x.mask[j];bool req=!hasIndPair[m&n]||(i<x.known&&(t.g[K+i]&bit(K+j)));if(req&&!(x.nb[i]&qb(j)))fail=true;}if(fail)bad|=qb(i);}
  // I3 for a category and a named distinct vertex and missed link color.
  for(Q z=x.alive&~bad;z;z&=z-1){int i=qlow(z);M m=x.mask[i];bool fail=false;for(Q w=Kset&~qb(i)&~x.nb[i];w&&!fail;w&=w-1){int j=qlow(w);M n=x.mask[j];for(int a=0;a<6&&!fail;++a)if(!((m|n)&bit(a))){B C=m&n&L[a];Q A=x.alive&x.nb[i]&x.nb[j]&x.containing[a]&~bad;if(!awitness(C,A,x,t))fail=true;}}if(fail)bad|=qb(i);}
  // I3 for a category and two named vertices whose pairs are impossible.
  for(Q z=x.alive&~bad;z;z&=z-1){int i=qlow(z);M m=x.mask[i];bool fail=false;for(Q w=Kset&~qb(i)&~x.nb[i];w&&!fail;w&=w-1){int j=qlow(w);for(Q q=(w&(w-1))&~x.nb[j];q&&!fail;q&=q-1){int k=qlow(q);B C=m&x.mask[j]&x.mask[k];Q A=x.alive&x.nb[i]&x.nb[j]&x.nb[k]&~bad;if(!awitness(C,A,x,t))fail=true;}}if(fail)bad|=qb(i);}
  x.alive&=~bad;if(bad)change=true;if(Kset&~x.alive){x.ok=false;return x;}
  for(int a=0;a<6;++a)for(int b=0;b<a;++b)if(!(L[a]&bit(b))){B R=L[a]&L[b];Q Bset=x.alive&x.containing[a]&x.containing[b];bool changed=true;while(changed){changed=false;Q drop=0;for(Q z=Bset;z;z&=z-1){int i=qlow(z);int q=pathMark(x.mask[i],a,b)?1:2;if(!aneeds(i,Bset,x,q))drop|=qb(i);}if(drop){Bset&=~drop;changed=true;}}
   if(Bset){x.alive&=~Bset;change=true;actualPruned++;if(Kset&~x.alive){x.ok=false;return x;}}
   if(actualTreeFilter(a,b,x,t)){change=true;if(Kset&~x.alive){x.ok=false;return x;}}
  }
  for(int a=0;a<6;++a)for(int b=0;b<a;++b)if(L[a]&bit(b)){if(!(x.alive&x.containing[a]&x.containing[b])){x.ok=false;return x;}}else for(int c=0;c<b;++c)if(!((L[a]|L[b])&bit(c))){B C=L[a]&L[b]&L[c];Q A=x.alive&x.containing[a]&x.containing[b]&x.containing[c];if(!A&&pc(C)<2){x.ok=false;return x;}}
 }
 return x;}
struct Obl{vector<int> tar;B known=0;vector<M>fresh;vector<pair<int,int>>edges;int score=0;};
void print(const State&s){cerr<<"OPEN masks=";for(M x:s.m)cerr<<x<<',';cerr<<" edges=";for(int i=0;i<(int)s.m.size();++i)for(B z=s.extra[i];z;z&=z-1)cerr<<i<<'-'<<low(z)<<',';cerr<<'\n';}
bool prove(const State&s,int depth=0){++nodes;maxDepth=max(maxDepth,depth);if(nodes%10000==0)cerr<<"nodes="<<nodes<<" ranks="<<ranks<<" depth="<<maxDepth<<'\n';if(depth>=depthLimit||nodes>=nodeLimit||K+s.m.size()>=MAX){print(s);return false;}Graph t;if(!valid(s,&t)){++leaves;return true;}const auto&ci=getCore(s);if(!ci.ok){++leaves;++coreClosed;return true;}for(int u=K;u<t.n;++u)for(B z=t.g[u]&~(bit(K)-1)&(bit(u)-1);z;z&=z-1)if(!(ci.nb[s.m[u-K]]&bit(s.m[low(z)-K]))){++leaves;++coreClosed;return true;}vector<State>best;bool have=false;array<B,MAX> possible=t.upper;for(int u=K;u<t.n;++u)for(B w=t.upper[u]&~t.g[u]&~(bit(u+1)-1);w;w&=w-1){int v=low(w);if(!(ci.nb[s.m[u-K]]&bit(s.m[v-K]))||!canedge(s,t,u,v)){possible[u]&=~bit(v);possible[v]&=~bit(u);}}
 ActualInfo ai;bool useActual=false;array<int,64> freq{};for(M m:s.m)if(++freq[m]>=3)useActual=true;if(getenv("ACTUAL_ALL"))useActual=true;if(useActual){ai=actualCore(s,t,ci,possible);if(!ai.ok){++leaves;++actualClosed;return true;}for(int i=0;i<ai.known;++i)for(int j=0;j<i;++j)if(!(ai.nb[i]&qb(j))){possible[K+i]&=~bit(K+j);possible[K+j]&=~bit(K+i);}}
 vector<Obl>obs;auto makeOb=[&](const vector<int>&targets,B known,const vector<pair<int,int>>&edges={}){Obl o;o.known=known;o.edges=edges;M need=0;bool central=false;for(int x:targets){if(x<D)need|=bit(x);else if(x==D)central=true;else o.tar.push_back(x-K);}if(!central)for(M m:masks){if(!(ci.allowed&bit(m)))continue;if(useActual&&(ai.fresh[m]<0||!(ai.alive&qb(ai.fresh[m]))))continue;if((m&need)!=need)continue;bool ok=true;for(int u:o.tar){if((useActual&&!(ai.nb[ai.fresh[m]]&qb(u)))||!(ci.nb[m]&bit(s.m[u]))||hasEdge[m&s.m[u]]||(m==s.m[u]&&pc(m)>=2&&!hasEdge[m])){ok=false;break;}for(M p:types)if(!(m&p)&&!(s.m[u]&p)){ok=false;break;}if(!ok)break;}if(ok)o.fresh.push_back(m);}o.score=pc(known)+o.fresh.size()+edges.size();obs.push_back(move(o));};
 for(int u=0;u<t.n;++u)for(B z=t.g[u]&(bit(u)-1);z;z&=z-1){int v=low(z);B g=t.g[u]&t.g[v];if(pc(g)<2)makeOb({u,v},possible[u]&possible[v]&~g&~(bit(K)-1));}
 for(int u=0;u<t.n;++u)for(B z=(bit(u)-1)&~t.g[u];z;z&=z-1){int v=low(z);for(B w=(bit(v)-1)&~t.g[u]&~t.g[v];w;w&=w-1){int x=low(w);if(u==D||v==D||x==D)continue;B g=t.g[u]&t.g[v]&t.g[x];if(pairKnown(g,t,s,{u,v,x}))continue;vector<pair<int,int>>edges;if(possible[u]&bit(v))edges.push_back({u-K,v-K});if(possible[u]&bit(x))edges.push_back({u-K,x-K});if(possible[v]&bit(x))edges.push_back({v-K,x-K});makeOb({u,v,x},possible[u]&possible[v]&possible[x]&~g&~(bit(K)-1),edges);}}
 for(int u=K;u<t.n;++u){if(comp(u,s))continue;bool maybeLost=false;for(M p:types)if(!(s.m[u-K]&p))maybeLost=true;if(!maybeLost&&pc(t.g[u])<6)makeOb({u},possible[u]&~t.g[u]&~(bit(K)-1));}
 sort(obs.begin(),obs.end(),[](const Obl&a,const Obl&b){return a.score<b.score;});
 for(const Obl&o:obs){if(o.score==0){++leaves;return true;}vector<State>ch;for(auto [u,v]:o.edges){State q=add(s,u,{v});if(valid(q))ch.push_back(move(q));}if(have&&ch.size()>=best.size())continue;for(B z=o.known;z;z&=z-1){int j=low(z)-K;State q=add(s,j,o.tar);if(valid(q))ch.push_back(move(q));if(have&&ch.size()>=best.size())break;}if(have&&ch.size()>=best.size())continue;for(M m:o.fresh){State q=add(s,s.m.size(),o.tar,m);if(valid(q))ch.push_back(move(q));if(have&&ch.size()>=best.size())break;}if(have&&ch.size()>=best.size())continue;if(ch.empty()){++leaves;return true;}best=move(ch);have=true;if(best.size()==1)break;}
 if(!have){print(s);return false;}for(const auto&q:best)if(!prove(q,depth+1))return false;return true;}
int main(int argc,char**argv){if(argc<3)return 3;int type=atoi(argv[1]);string list=argv[2];if(list!="0"){size_t pos=0;while(pos<list.size()){size_t end=list.find(',',pos);types.push_back(stoul(list.substr(pos,end-pos)));if(end==string::npos)break;pos=end+1;}}if(argc>3)depthLimit=atoi(argv[3]);if(argc>4)nodeLimit=strtoull(argv[4],nullptr,10);init(type);for(M m:masks){alltypes|=bit(m);for(int i=0;i<6;++i)if(m&bit(i))containing[i]|=bit(m);}State s;for(M p:types)s.m.push_back(p);for(int i=5;i<argc;++i){M x=atoi(argv[i]);if(x>=64||!allowed[x])return 3;s.m.push_back(x);}bool ok=prove(s);cerr<<(ok?"CLOSED":"OPEN")<<" type="<<type<<" types="<<list<<" nodes="<<nodes<<" ranks="<<ranks<<" leaves="<<leaves<<" maxDepth="<<maxDepth<<" coreCalls="<<coreCalls<<" coreHits="<<coreHits<<" coreClosed="<<coreClosed<<" corePruned="<<corePruned<<" actualCalls="<<actualCalls<<" actualClosed="<<actualClosed<<" actualPruned="<<actualPruned<<" treeCalls="<<treeCalls<<" treeTypes="<<treeTypes<<" treeEdges="<<treeEdges<<'\n';return ok?0:1;}
