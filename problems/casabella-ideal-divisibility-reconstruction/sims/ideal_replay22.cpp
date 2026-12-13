// Independent literal ideal-poset reconstruction and rigidity diagnostics.
// g++ -std=c++17 -O3 -Wall -Wextra -Werror ideal_replay22.cpp -o ideal_replay22
// ./ideal_replay22 12
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using U=uint64_t;
using Row=std::vector<U>;
using V=std::vector<int>;
static int pop(U x){return __builtin_popcountll(x);}
static int first(U x){assert(x);return __builtin_ctzll(x);}
static int last(U x){return x?63-__builtin_clzll(x):0;}
static bool has(U x,int n){return (x>>n)&1;}
static U bit(int n){assert(0<=n&&n<64);return U(1)<<n;}
static bool get(const Row&r,int n){return has(r[n/64],n%64);}
static void put(Row&r,int n){r[n/64]|=bit(n%64);}
static V entries(const Row&r){V out;for(int k=0;k<(int)r.size();++k)for(U x=r[k];x;x&=x-1)out.push_back(64*k+first(x));return out;}
static U sum(U a,U b,U universe){U out=0;for(U x=a;x;x&=x-1)out|=b<<first(x);return out&universe;}
static int mult(U gaps){int m=1;while(has(gaps,m))++m;return m;}
static std::vector<U> children(U gaps){
 int F=last(gaps),m=mult(gaps);std::vector<U> out;
 for(int x=F+1;x<=F+m;++x){bool minimal=true;for(int y=1;y<=x/2;++y)if(!has(gaps,y)&&!has(gaps,x-y)){minimal=false;break;}if(minimal)out.push_back(gaps|bit(x));}
 return out;
}
struct Poset{
 U gaps,univ,S;std::vector<U> ideals;std::unordered_map<U,int> id;std::vector<Row> up,down;V h;std::map<int,U> memo;uint64_t choices=0;
 explicit Poset(U G):gaps(G),univ(bit(last(G)+1)-1),S(univ^G){
  // Enumerate all cofinite normalized ideals via gap subsets; exact closure.
  for(U x=G;;x=(x-1)&G){U I=S|x;if(sum(I,S,univ)==I){id[I]=int(ideals.size());ideals.push_back(I);}if(!x)break;}
  int n=ideals.size(),nw=(n+63)/64;up.assign(n,Row(nw));down.assign(n,Row(nw));
  // Literal pairwise Minkowski sums; all elements above F already belong.
  for(int i=0;i<n;++i)for(int j=i;j<n;++j){int k=id.at(sum(ideals[i],ideals[j],univ));put(up[i],k);put(up[j],k);put(down[k],i);put(down[k],j);assert((ideals[i]&ideals[k])==ideals[i]&&(ideals[j]&ideals[k])==ideals[j]);}
  // Abstract coheights: any strict successor has fewer successors.
  V order(n);std::iota(order.begin(),order.end(),0);
  std::vector<int> sz(n);for(int i=0;i<n;++i)for(U x:up[i])sz[i]+=pop(x);
  std::sort(order.begin(),order.end(),[&](int a,int b){return sz[a]<sz[b];});h.assign(n,0);
  for(int i:order){assert(get(up[i],i));for(int j:entries(up[i]))if(j!=i){assert(sz[j]<sz[i]);h[i]=std::max(h[i],1+h[j]);}assert(h[i]==pop(univ^ideals[i]));}
 }
 // Uses ONLY abstract relation and coheight. No original integer labels
 // enter the reconstruction. It explores every minimizing choice.
 U reconstruct(int bot){
  if(auto it=memo.find(bot);it!=memo.end())return it->second;
  int g=h[bot];if(!g)return memo[bot]=0;V interval=entries(up[bot]);int A=g+1;V qs;
  for(int q:interval)if(h[q]==g-1){int a=-1;for(int i:interval)if(!get(up[q],i))a=std::max(a,g-h[i]);assert(a>=0);if(a<A){A=a;qs={q};}else if(a==A)qs.push_back(q);}
  assert(!qs.empty());int d=g-1-A;assert(d>=0);
  if(d==0)return memo[bot]=bit(g+1)-2;
  U ans=0;for(int q:qs){++choices;U child=reconstruct(q);int x=0,k=d+1;while(k){++x;if(!has(child,x))--k;}U candidate=child|bit(x);if(ans)assert(ans==candidate);else ans=candidate;}
  assert(pop(ans)==g);return memo[bot]=ans;
 }
 // Poset-invariant degree and neighbour-degree multiset signatures, enough
 // for the finite genus-four induction base. No graph library needed.
 V colors()const{
  int n=ideals.size();std::vector<std::pair<int,int>> d(n);for(int i=0;i<n;++i)d[i]={int(entries(down[i]).size())-1,int(entries(up[i]).size())-1};
  std::map<V,int> cl;V c(n);
  for(int i=0;i<n;++i){V p,s;for(int j:entries(down[i]))if(j!=i)p.push_back(d[j].first*(n+1)+d[j].second);for(int j:entries(up[i]))if(j!=i)s.push_back(d[j].first*(n+1)+d[j].second);std::sort(p.begin(),p.end());std::sort(s.begin(),s.end());V sig={d[i].first,d[i].second};sig.insert(sig.end(),p.begin(),p.end());sig.push_back(-1);sig.insert(sig.end(),s.begin(),s.end());auto [it,new_]=cl.emplace(sig,int(cl.size()));(void)new_;c[i]=it->second;}
  return c;
 }
 void rigidity_base()const{
  auto c=colors();std::set<int> cs(c.begin(),c.end());
  if(gaps==6||gaps==38){assert(cs.size()+1==ideals.size());int a=id.at(univ^U(2)),b=id.at(univ^U(4));assert(c[a]==c[b]);assert(up[a]!=up[b]);for(int i=0;i<(int)c.size();++i)for(int j=0;j<(int)c.size();++j){assert(get(up[i],j)==((ideals[i]&ideals[j])==ideals[i]));int pi=i==a?b:i==b?a:i,pj=j==a?b:j==b?a:j;assert(get(up[i],j)==get(up[pi],pj));}assert(sum(ideals[a],ideals[a],univ)==ideals[a]);assert(sum(ideals[b],ideals[b],univ)!=ideals[b]);}
  else assert(cs.size()==ideals.size());
 }
 void check_projection()const{
  int F=last(gaps);if(!F)return;int Q=id.at(S|bit(F));
  for(int i=0;i<(int)ideals.size();++i){int j=id.at(ideals[i]|bit(F));assert(get(up[i],j)&&get(up[Q],j));for(int k:entries(up[i]))if(get(up[Q],k))assert(get(up[j],k));}
 }
};
int main(int argc,char**argv){
 int maxg=argc>1?std::stoi(argv[1]):12;assert(0<=maxg&&maxg<=15);
 std::vector<U> S{0};uint64_t totalS=0,totalI=0,totalBranches=0;
 for(int g=0;g<=maxg;++g){uint64_t vs=0,bs=0;std::vector<U> next;for(U G:S){assert(pop(G)==g);Poset P(G);assert(P.reconstruct(P.id.at(P.S))==G);if(g<=4)P.rigidity_base();if(g<=10)P.check_projection();vs+=P.ideals.size();bs+=P.choices;if(g<maxg){auto ch=children(G);next.insert(next.end(),ch.begin(),ch.end());}}std::set<U> unique(S.begin(),S.end());assert(unique.size()==S.size());totalS+=S.size();totalI+=vs;totalBranches+=bs;std::cout<<"genus "<<g<<": semigroups="<<S.size()<<" ideals="<<vs<<" minimizing branches="<<bs<<std::endl;S.swap(next);}
 std::cout<<"PASS total semigroups="<<totalS<<" ideals="<<totalI<<" minimizing branches="<<totalBranches<<std::endl;
}
