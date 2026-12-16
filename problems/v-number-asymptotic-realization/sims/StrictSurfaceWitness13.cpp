#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <vector>
using namespace std;
using U=uint32_t;using B=uint64_t;
int d;U full;vector<U> independentMasks,ep;
uint64_t nodes=0,leaves=0,roots=0;int maxDepth=0;
int pc(B s){return __builtin_popcountll(s);}int low(B s){return __builtin_ctzll(s);}
B bit(int i){return B(1)<<i;}
struct State{vector<U> masks;vector<pair<int,int>> extra;};
using Adj=array<B,64>;
bool check(const State& st,Adj &adj){const auto&m=st.masks;int n=m.size();if(n+d+1>=64){cerr<<"vertex word overflow\n";exit(2);}adj.fill(0);
 for(int i=0;i<n;++i)for(int j=0;j<i;++j)if(pc(m[i]&m[j])<=1){adj[i]|=bit(j);adj[j]|=bit(i);}
 for(auto [i,j]:st.extra){if(i==j||pc(m[i]&m[j])>2)return false;adj[i]|=bit(j);adj[j]|=bit(i);}
 for(int i=0;i<n;++i)for(int j=0;j<i;++j)if(adj[i]&bit(j)){
  B z=adj[i]&adj[j];if(pc(z)+pc(m[i]&m[j])>2)return false;
  while(z){int k=low(z);z&=z-1;if(adj[k]&z)return false;}
 }
 for(int i=0;i<d;++i){B ids=0,ends=0;
  for(int j=0;j<n;++j)if(m[j]>>i&1){ids|=bit(j);if(ep[m[j]]>>i&1)ends|=bit(j);}
  if(pc(ends)!=2)return false;
  for(B z=ids;z;z&=z-1){int j=low(z);if(pc(adj[j]&ids)>((ends&bit(j))?1:2))return false;}
  B todo=ids;
  while(todo){B v=todo&-todo,seen=v,front=v;int ec=0;
   while(front){int j=low(front);front&=front-1;B nei=adj[j]&ids;ec+=pc(nei);B add=nei&~seen;seen|=add;front|=add;}
   int size=pc(seen);if(ec!=2*(size-1))return false;
   if((seen&ends)==ends&&(size<d-3||seen!=ids))return false;
   todo&=~seen;
  }
 }
 return true;
}
bool valid(const State&s){Adj a;return check(s,a);}
State join(const State&s,int j,const vector<int>&links,bool add=false,U mask=0){State t=s;if(add)t.masks.push_back(mask);for(int x:links)t.extra.emplace_back(x,j);return t;}
bool prove(const State&s,int depth=0){++nodes;maxDepth=max(maxDepth,depth);if(depth>=25){cerr<<"OPEN depth\n";return false;}
 Adj a;if(!check(s,a))return true;const auto&m=s.masks;int n=m.size();vector<U>pool;for(U u:independentMasks){State t=s;t.masks.push_back(u);if(valid(t))pool.push_back(u);}
 vector<State>best;bool have=false;auto obligation=[&](const vector<int>&known,const vector<U>&fresh,const vector<int>&links){vector<State>c;
  for(int j:known){State t=join(s,j,links);if(valid(t))c.push_back(move(t));if(have&&c.size()>=best.size())return true;}
  for(U u:fresh){State t=join(s,n,links,true,u);if(valid(t))c.push_back(move(t));if(have&&c.size()>=best.size())return true;}
  if(c.empty())return false;have=true;best=move(c);return true;
 };
 // Missing common neighbor for an L-X edge.
 for(int x=0;x<n;++x)for(int i=0;i<d;++i)if(m[x]>>i&1){int need=(ep[m[x]]>>i&1)?1:2,old=0;vector<int>known;vector<U>fresh;
  for(int j=0;j<n;++j)if(j!=x&&(m[j]>>i&1)){if(a[x]&bit(j))++old;else known.push_back(j);}
  if(old==need)continue;for(U u:pool)if(u>>i&1)fresh.push_back(u);
  if(!obligation(known,fresh,{x})){++leaves;return true;}
 }
 // Missing common neighbor for an asserted X-X edge.
 for(int x=0;x<n;++x)for(int y=0;y<x;++y)if(a[x]&bit(y)){
  B common=a[x]&a[y];if(pc(common)+pc(m[x]&m[y])==2)continue;vector<int>known;
  for(int j=0;j<n;++j)if(j!=x&&j!=y&&!(common&bit(j)))known.push_back(j);
  if(!obligation(known,pool,{x,y})){++leaves;return true;}
 }
 // Full known graph plus possible-edge graph. A certified nonedge is absent in every completion.
 Adj g{},possible{};for(int i=0;i<d;++i)g[i]=bit((i+d-1)%d)|bit((i+1)%d)|bit(d);g[d]=full;
 for(int x=0;x<n;++x){int j=d+1+x;g[j]=m[x]|(a[x]<<(d+1));for(int i=0;i<d;++i)if(m[x]>>i&1)g[i]|=bit(j);}
 possible=g;for(int x=0;x<n;++x)for(int y=0;y<x;++y)if(!(a[x]&bit(y))&&pc(m[x]&m[y])<=2){State t=join(s,y,{x});if(valid(t)){possible[d+1+x]|=bit(d+1+y);possible[d+1+y]|=bit(d+1+x);}}
 int N=d+1+n;
 for(int u=0;u<N;++u)for(int v=u+1;v<N;++v)if(!(possible[u]&bit(v)))for(int w=v+1;w<N;++w)if(!(possible[u]&bit(w))&&!(possible[v]&bit(w))){
  B common=g[u]&g[v]&g[w];if(pc(common)>=2)continue;if(u==d||v==d||w==d){++leaves;return true;}
  vector<int>links,known;U lm=0;for(int i:{u,v,w}){if(i<d)lm|=U(1)<<i;else links.push_back(i-d-1);}
  for(int j=0;j<n;++j){int k=d+1+j;if(k!=u&&k!=v&&k!=w&&!(common&bit(k))&&(m[j]&lm)==lm)known.push_back(j);}
  vector<U>fresh;for(U k:pool)if((k&lm)==lm)fresh.push_back(k);
  if(!obligation(known,fresh,links)){++leaves;return true;}
 }
 if(!have){cerr<<"OPEN fully witnessed state\n";return false;}
 for(const auto&t:best)if(!prove(t,depth+1))return false;return true;
}
int main(int argc,char**argv){d=stoi(argv[1]);if(d<8||d>20)return 2;full=(U(1)<<d)-1;ep.resize(full+1);for(U s=0;s<=full;++s){U e=s&(((s<<1)&full)|(s>>(d-1)));if(!e)independentMasks.push_back(s);ep[s]=e|(e>>1)|((e&1)<<(d-1));}
 ifstream in(argv[2]);if(!in){cerr<<"cannot open covers\n";return 2;}string line;while(getline(in,line)){State s;stringstream ss(line);U v;while(ss>>v)s.masks.push_back(v);if(s.masks.empty())continue;++roots;if(!prove(s)){cerr<<"UNCLOSED ROOT";for(U u:s.masks)cerr<<' '<<u;cerr<<"\n";return 1;}if(roots%1000==0)cerr<<"roots="<<roots<<" nodes="<<nodes<<" maxdepth="<<maxDepth<<"\n";}
 cerr<<"PASS D="<<d<<" roots="<<roots<<" nodes="<<nodes<<" leaves="<<leaves<<" maxdepth="<<maxDepth<<"\n";
}
