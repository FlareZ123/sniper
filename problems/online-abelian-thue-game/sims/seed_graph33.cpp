// Fixed-alphabet prefix certificates with first-exit components of the
// discrepancy cube. Adaptation of Agent80 seed_generic80.cpp.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=uint64_t;using W=__uint128_t;
constexpr int N=20;
int digit(W w,int i){return (w>>(3*i))&7;}
W lowmask(int n){return (W(1)<<(3*n))-1;}
W ins(W w,int g,int x){W m=lowmask(g);return (w&m)|(W(x)<<(3*g))|((w&~m)<<3);}
W canon(W w,int n){int a[8]={},b[8]={},ka=0,kb=0;W f=0,r=0;for(int i=0;i<n;++i){int x=digit(w,i),y=digit(w,n-1-i);if(!a[x])a[x]=++ka;if(!b[y])b[y]=++kb;f|=W(a[x])<<(3*i);r|=W(b[y])<<(3*i);}return std::min(f,r);}
int used(W w,int n){int k=0;for(int i=0;i<n;++i)k=std::max(k,digit(w,i));return k;}
struct Mask {unsigned c[8]={};};
Mask blocked(W w,int n,int q){U P[N+1]={};for(int i=0;i<n;++i)P[i+1]=P[i]+(U(1)<<(6*(digit(w,i)-1)));Mask b;
 auto add=[&](U x,int a,int e){if(!x||(x&(x-1)))return;int bit=__builtin_ctzll(x);if(bit%6||bit/6>=q)return;b.c[bit/6+1]|=((1u<<(e-a+1))-1)<<a;};
 for(int k=1;2*k-1<=n;++k)for(int s=0;s+2*k-1<=n;++s){int e=s+2*k-1;add(P[e]+P[s]-2*P[s+k-1],s,s+k-1);add(2*P[s+k]-P[e]-P[s],s+k,e);}
 return b;}
// Graph vertices are 0..2^q-1. For a terminal fixed seed gap and cube
// orientation, delete all virtual predecessors INCLUDING vertex 0.
// A safe first move enters some legal neighbor u; every later safe
// discrepancy remains in its component. Maximum matching supplies a
// second bound. The path starts odd, and never returns to 0.
int match_bound(W allowed,int q,int skip=-1){
 if(skip>=0)allowed&=~(W(1)<<skip);
 int mt[128];std::fill(mt,mt+128,-1);int cnt=0;
 auto dfs=[&](auto&&self,int u,W&seen)->bool{for(int j=0;j<q;++j){int v=u^(1<<j);W b=W(1)<<v;if(!(allowed&b)||(seen&b))continue;seen|=b;if(mt[v]<0||self(self,mt[v],seen)){mt[v]=u;return true;}}return false;};
 for(int u=0;u<(1<<q);++u)if((allowed&(W(1)<<u))&&!__builtin_parity(unsigned(u))){W seen=0;if(dfs(dfs,u,seen))++cnt;}
 return cnt;
}
const std::array<W,7> lower=[](){std::array<W,7> a{};for(int j=0;j<7;++j)for(int v=0;v<128;++v)if(!(v&(1<<j)))a[j]|=W(1)<<v;return a;}();
const W oddmask=[](){W a=0;for(int v=0;v<128;++v)if(__builtin_parity(unsigned(v)))a|=W(1)<<v;return a;}();
int pop(W x){return __builtin_popcountll(U(x))+__builtin_popcountll(U(x>>64));}
W neighbors(W x,int q){W z=0;for(int j=0;j<q;++j)z|=((x&lower[j])<<(1<<j))|((x&~lower[j])>>(1<<j));return z;}
int block_component_bound(W comp,int starts,int q){
 std::vector<std::pair<int,int>> edge_stack;
 std::vector<std::vector<int>> blocks;
 int disc[128]={},low[128]={},timer=0;
 auto dfs=[&](auto&&self,int u,int parent)->void{
  disc[u]=low[u]=++timer;
  for(int k=0;k<q;++k){
   int v=u^(1<<k);if(!(comp&(W(1)<<v)))continue;
   if(!disc[v]){
    edge_stack.emplace_back(u,v);self(self,v,u);low[u]=std::min(low[u],low[v]);
    if(low[v]>=disc[u]){
     std::vector<int> block;
     while(!edge_stack.empty()){
      auto e=edge_stack.back();edge_stack.pop_back();
      block.push_back(e.first);block.push_back(e.second);
      if(e.first==u&&e.second==v)break;
     }
     std::sort(block.begin(),block.end());
     block.erase(std::unique(block.begin(),block.end()),block.end());
     blocks.push_back(block);
    }
   }else if(v!=parent&&disc[v]<disc[u]){
    edge_stack.emplace_back(u,v);low[u]=std::min(low[u],disc[v]);
   }
  }
 };
 for(int u=0;u<(1<<q);++u)if((comp&(W(1)<<u))&&!disc[u])dfs(dfs,u,-1);
 if(blocks.empty()){
  for(int u=0;u<(1<<q);++u)if(comp&(W(1)<<u)){blocks.push_back({u});break;}
 }
 std::vector<int> membership[128];
 for(int i=0;i<(int)blocks.size();++i)for(int v:blocks[i])membership[v].push_back(i);
 int art_node[128];std::fill(art_node,art_node+128,-1);
 int node_count=(int)blocks.size();
 for(int v=0;v<(1<<q);++v)if(membership[v].size()>1)art_node[v]=node_count++;
 std::vector<std::vector<int>> tree(node_count);
 std::vector<int> weight(node_count);
 for(int i=0;i<(int)blocks.size();++i){
  W block_mask=0;for(int v:blocks[i])block_mask|=W(1)<<v;
  weight[i]=std::min((int)blocks[i].size()-2,2*match_bound(block_mask,q)-1);
  for(int v:blocks[i])if(art_node[v]>=0){int a=art_node[v];tree[i].push_back(a);tree[a].push_back(i);}
 }
 for(int v=0;v<(1<<q);++v)if(art_node[v]>=0)weight[art_node[v]]=1;
 auto walk=[&](auto&&self,int x,int parent,int accumulated)->int{
  int total=accumulated+weight[x];
  int best=total+(x<(int)blocks.size()?1:0);
  for(int y:tree[x])if(y!=parent)best=std::max(best,self(self,y,x,total));
  return best;
 };
 int E=0,O=0;
 for(int v=0;v<(1<<q);++v)if(comp&(W(1)<<v)){
  if(__builtin_popcount((unsigned)v)&1)++O;else ++E;
 }
 int parity=std::min(2*E+2,2*O+1);
 int whole=match_bound(comp,q),worst=1;
 for(int c=0;c<q;++c)if(starts&(1<<c)){
  int v=1<<c;if(!(comp&(W(1)<<v)))continue;
  bool is_art=art_node[v]>=0;
  int node=is_art?art_node[v]:membership[v][0];
  int path_vertices=walk(walk,node,-1,0)+(is_art?0:1);
  int without_start=match_bound(comp&~(W(1)<<v),q);
  int b=std::min({parity,2*whole+2,2*without_start+3,path_vertices+1});
  worst=std::max(worst,b);
 }
 return worst;
}


int pair_component_bound(W comp,int starts,int q,int cap){
 std::vector<std::pair<int,int>> edge_stack;
 std::vector<std::vector<int>> blocks;
 int disc[128]={},low[128]={},timer=0;
 auto dfs=[&](auto&&self,int u,int parent)->void{
  disc[u]=low[u]=++timer;
  for(int k=0;k<q;++k){
   int v=u^(1<<k);if(!(comp&(W(1)<<v)))continue;
   if(!disc[v]){
    edge_stack.emplace_back(u,v);self(self,v,u);low[u]=std::min(low[u],low[v]);
    if(low[v]>=disc[u]){
     std::vector<int> block;
     while(!edge_stack.empty()){
      auto e=edge_stack.back();edge_stack.pop_back();
      block.push_back(e.first);block.push_back(e.second);
      if(e.first==u&&e.second==v)break;
     }
     std::sort(block.begin(),block.end());
     block.erase(std::unique(block.begin(),block.end()),block.end());
     blocks.push_back(block);
    }
   }else if(v!=parent&&disc[v]<disc[u]){
    edge_stack.emplace_back(u,v);low[u]=std::min(low[u],disc[v]);
   }
  }
 };
 for(int u=0;u<(1<<q);++u)if((comp&(W(1)<<u))&&!disc[u])dfs(dfs,u,-1);
 if(blocks.empty()){
  for(int u=0;u<(1<<q);++u)if(comp&(W(1)<<u)){blocks.push_back({u});break;}
 }
 std::vector<int> membership[128];
 std::vector<W> block_masks(blocks.size());
 for(int i=0;i<(int)blocks.size();++i)
  for(int v:blocks[i]){membership[v].push_back(i);block_masks[i]|=W(1)<<v;}
 int art_node[128];std::fill(art_node,art_node+128,-1);
 std::vector<int> art_vertices;
 for(int v=0;v<(1<<q);++v)if(membership[v].size()>1){
  art_node[v]=(int)blocks.size()+(int)art_vertices.size();
  art_vertices.push_back(v);
 }
 std::vector<int> full_matching(blocks.size());
 std::vector<std::vector<int>> single_matching(blocks.size(),std::vector<int>(1<<q,-1));
 for(int i=0;i<(int)blocks.size();++i)full_matching[i]=match_bound(block_masks[i],q);
 auto one_match=[&](int bi,int v)->int{
  int &value=single_matching[bi][v];
  if(value<0)value=match_bound(block_masks[bi]&~(W(1)<<v),q);
  return value;
 };
 std::unordered_map<uint32_t,int> cache;
 auto pair_weight=[&](int bi,int a,int b)->int{
  if(a>b)std::swap(a,b);
  uint32_t key=(uint32_t(bi)<<14)|(uint32_t(a)<<7)|uint32_t(b);
  auto it=cache.find(key);if(it!=cache.end())return it->second;
  W both=block_masks[bi]&~(W(1)<<a)&~(W(1)<<b);
  int value=std::min({(int)blocks[bi].size()-2,
    2*full_matching[bi]-1,
    2*one_match(bi,a),
    2*one_match(bi,b),
    2*match_bound(both,q)+1});
  cache.emplace(key,value);return value;
 };
 auto walk=[&](auto&&self,int node,int parent,int entry)->int{
  if(node<(int)blocks.size()){
   int best=0;
   for(int x:blocks[node])if(x!=entry)
    best=std::max(best,pair_weight(node,entry,x)+1);
   for(int a:blocks[node])if(a!=entry&&art_node[a]>=0&&art_node[a]!=parent)
    best=std::max(best,pair_weight(node,entry,a)+1+
      self(self,art_node[a],node,a));
   return best;
  }
  int a=art_vertices[node-(int)blocks.size()],best=0;
  for(int bi:membership[a])if(bi!=parent)
   best=std::max(best,self(self,bi,node,a));
  return best;
 };
 int E=pop(comp&~oddmask),O=pop(comp&oddmask);
 int parity=std::min(2*E+2,2*O+1),whole=match_bound(comp,q),worst=1;
 while(starts){
  int j=__builtin_ctz(unsigned(starts));starts&=starts-1;
  int u=1<<j;if(!(comp&(W(1)<<u)))continue;
  int without=match_bound(comp&~(W(1)<<u),q);
  int root=art_node[u]>=0?art_node[u]:membership[u][0];
  int moves=walk(walk,root,-1,u)+2;
  int b=std::min({parity,2*whole+2,2*without+3,moves});
  worst=std::max(worst,b);
  if(worst>cap)return cap+1;
 }
 return worst;
}

int graph_bound(W forbid,int legal,int q,int cap,int matching_mode){
 W allowed=~forbid;if(q<7)allowed&=(W(1)<<(1<<q))-1;
 int best=0;
 while(legal){int j=__builtin_ctz(unsigned(legal));int u=1<<j;legal&=legal-1;if(!(allowed&(W(1)<<u)))continue;
  W comp=W(1)<<u,old=0;while(comp!=old){old=comp;comp|=neighbors(comp,q)&allowed;}
  int even=pop(comp&~oddmask),odd=pop(comp&oddmask);
  int B=std::min(2*even+2,2*odd+1);
  if(B>cap&&matching_mode>=2){int M=match_bound(comp,q);B=std::min(B,2*M+2);if(B>cap){int worst=2*match_bound(comp,q,u)+3;for(int c=0;c<q;++c)if((legal&(1<<c))&&(comp&(W(1)<<(1<<c))))worst=std::max(worst,2*match_bound(comp,q,1<<c)+3);B=std::min(B,worst);}}
  // Mode 3 conditions the matching bound on the first two path vertices.
  // After u->v, the remaining simple path lies in C\\{u,v}; its alternating
  // edges form a matching there, giving total moves <= 2 nu(C\\{u,v}) + 4.
  if(B>cap&&matching_mode==3){
   auto prefixBound=[&](int start){
    W next=neighbors(W(1)<<start,q)&comp;int value=0;
    if(!next)return 2;
    while(next){int v=U(next)?__builtin_ctzll(U(next)):64+__builtin_ctzll(U(next>>64));next&=~(W(1)<<v);
     W rest=comp&~(W(1)<<start)&~(W(1)<<v);
     value=std::max(value,2*match_bound(rest,q)+4);
    }
    return value;
   };
   int worst2=prefixBound(u);
   for(int c=0;c<q;++c)if((legal&(1<<c))&&(comp&(W(1)<<(1<<c))))worst2=std::max(worst2,prefixBound(1<<c));
   B=std::min(B,worst2);
  }
  if(B>cap&&matching_mode>=4)B=std::min(B,block_component_bound(comp,legal|(1<<j),q));
  if(B>cap&&matching_mode>=5)B=std::min(B,pair_component_bound(comp,legal|(1<<j),q,cap));
  best=std::max(best,B);if(best>cap)return best;
  for(int c=0;c<q;++c)if(comp&(W(1)<<(1<<c)))legal&=~(1<<c);
 }
 return std::max(1,best);
}
struct Score {int g=-1,o=0;};
// Compute every orientation's forbidden bitset by submask enumeration of
// its virtual predecessor compatibility constraints. Unused dimensions
// are symmetric: orient all unused colors negative.
Score score(W w,int n,int q,int target,const Mask& b,int graph_mode){
 int k=used(w,n),Q=1<<k;
 for(int g=0;g<=n;++g){int legal=(1<<q)-1;for(int c=1;c<=q;++c)if(b.c[c]&(1u<<g))legal&=~(1<<(c-1));if(!legal)return {g,0};
  std::array<W,128> F{};int lc[8]={};
  for(int l=0;l<=g;++l){if(l)++lc[digit(w,g-l)];int d[8]={};for(int c=1;c<=k;++c)d[c]=-lc[c];for(int r=0;r<=n-g;++r){if(r)++d[digit(w,g+r-1)];int p=0,m=0;bool ok=true;for(int c=1;c<=k;++c){if(d[c]==1)p|=1<<(c-1);else if(d[c]==-1)m|=1<<(c-1);else if(d[c]){ok=false;break;}}if(!ok)continue;int free=(Q-1)^(p|m);W bit=W(1)<<(p|m);for(int x=free;;x=(x-1)&free){F[p|x]|=bit;if(!x)break;}}}
  for(int o=0;o<Q;++o){W z=F[o];assert(z&1);int v0=pop(z&~oddmask),v1=pop(z&oddmask);
   int B=std::min((1<<q)-2*v0+2,(1<<q)-2*v1+1);if(n+B<=target)return {g,o};
   if(graph_mode&&v0+v1>=q&&n+graph_bound(F[o],legal,q,target-n,graph_mode)<=target)return {g,o};
  }
 }
 return {};
}
struct Game {int q,H,target,graph_mode;U calls=0,hits=0;std::unordered_map<U,int> memo;Game(int q_,int H_,int t_,int m_):q(q_),H(H_),target(t_),graph_mode(m_){}
 // -1 losing for Bob; 0..N chosen gap; >=65536 terminal gap/orientation.
 bool win(W w,int n){++calls;w=canon(w,n);U k=U(w);auto it=memo.find(k);if(it!=memo.end()){++hits;return it->second>=0;}int ku=used(w,n);auto b=blocked(w,n,q);auto a=score(w,n,q,target,b,graph_mode);if(a.g>=0){memo[k]=65536+(a.g<<7)+a.o;return true;}if(n==H){memo[k]=-1;return false;}auto masks=b;int ord[N+1],sc[N+1];unsigned z[N+1];for(int g=0;g<=n;++g){ord[g]=g;unsigned m=(1u<<std::min(q,ku+1))-1;for(int x=1;x<=q;++x)if(masks.c[x]&(1u<<g))m&=~(1u<<(x-1));z[g]=m;sc[g]=__builtin_popcount(m);}std::sort(ord,ord+n+1,[&](int a,int b){if(sc[a]!=sc[b])return sc[a]<sc[b];return abs(2*a-n)<abs(2*b-n);});for(int i=0;i<=n;++i){int g=ord[i];bool ok=true;for(unsigned x=z[g];x&&ok;x&=x-1)ok=win(ins(w,g,__builtin_ctz(x)+1),n+1);if(ok){memo[k]=g;return true;}}memo[k]=-1;return false;}
 void emit(W w,int n,std::unordered_set<U>& seen){w=canon(w,n);U k=U(w);if(!seen.insert(k).second)return;int a=memo.at(k);assert(a>=0);std::cout<<(n?"":"-");for(int i=0;i<n;++i)std::cout<<char('0'+digit(w,i));if(a>=65536){std::cout<<" seed "<<(a-65536)/128<<" "<<(a-65536)%128<<"\n";return;}std::cout<<" move "<<a<<"\n";auto b=blocked(w,n,q);for(int x=1;x<=std::min(q,used(w,n)+1);++x)if(!(b.c[x]&(1u<<a)))emit(ins(w,a,x),n+1,seen);}
};
int main(int argc,char**argv){if(argc<4)return 2;int q=atoi(argv[1]),H=atoi(argv[2]),target=atoi(argv[3]),mode=argc>=5?atoi(argv[4]):0;if(q<1||q>7||H<0||H>N||H>=target||mode<0||mode>5)return 2;Game G(q,H,target,mode);bool b=G.win(0,0);std::cerr<<"q="<<q<<" prefix="<<H<<" target="<<target<<" graph="<<mode<<" forced="<<b<<" states="<<G.memo.size()<<" calls="<<G.calls<<" hits="<<G.hits<<std::endl;if(b){std::unordered_set<U> seen;G.emit(0,0,seen);std::cerr<<"certificate nodes="<<seen.size()<<std::endl;}return b?0:1;}
