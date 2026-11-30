#pragma once
#include "profile11.hpp"
#include <bitset>
#include <set>
constexpr int FULL=(1<<D)-1; constexpr int64_t TARGET=25937424601LL;
struct Profile {Rows a;array<int,Q> c{};array<int,D> s{};int q=0,P=0;bool common=false;Profile(Key k):Profile(unpack(k)){} Profile(const Rows&rows):a(rows){for(int i=0;i<D;i++){s[i]=__builtin_popcount(a[i]);for(unsigned x=a[i];x;x&=x-1){int j=__builtin_ctz(x);c[j]|=1<<i;q=max(q,j+1);}}for(int j=0;j<q;j++){int r=__builtin_popcount(c[j]);assert(r>=2);P+=r/2;common|=(c[j]==FULL);}assert(P<D);}};
array<bitset<1<<D>,D> absent;
void init_absent(){for(int i=0;i<D;i++)for(int m=0;m<=FULL;m++)if(!(m>>i&1))absent[i].set(m);}
// Exact distinct-leaf counting (private colours or odd shared colours).
bool onefull(const Profile&p){if(p.P!=D-1)return false;array<int,D>priv{};int64_t prod=1;for(int i=0;i<D;i++){priv[i]=D-p.s[i];assert(priv[i]>0);prod*=priv[i];}if(prod>=TARGET)return true;
 array<int,Q>odd{};int q=0;for(int j=0;j<p.q;j++)if(__builtin_popcount(p.c[j])&1)odd[q++]=p.c[j];int64_t total=prod;
 for(int j=0;j<q;j++){for(int z=odd[j];z;z&=z-1)total+=prod/priv[__builtin_ctz(z)];if(total>=TARGET)return true;}
 if(q<=1)return false;
 for(int j=0;j<q;j++)for(int k=0;k<j;k++){bitset<1<<D>b;for(int z=odd[j];z;z&=z-1)for(int w=odd[k]&~(z&-z);w;w&=w-1)b.set((z&-z)|(w&-w));for(int m=b._Find_first();m<=FULL;m=b._Find_next(m)){int i=__builtin_ctz(m),l=__builtin_ctz(m&(m-1));total+=prod/(priv[i]*priv[l]);}if(total>=TARGET)return true;}
 if(q<=2)return false;
 // All size <=2 subsets were counted above; now compute reachable masks
 // for every actual subset of odd colours, adding the larger ones once.
 array<int64_t,1<<D> products{};products[0]=prod;for(int m=1;m<=FULL;m++)products[m]=products[m&(m-1)]/priv[__builtin_ctz(m)];
 array<bitset<1<<D>,1<<Q>reach{};reach[0].set(0);
 for(int S=1;S<(1<<q);S++){int j=__builtin_ctz(S);const auto&prev=reach[S&(S-1)];for(int z=odd[j];z;z&=z-1){int i=__builtin_ctz(z);reach[S]|=(prev&absent[i])<<(1<<i);}if(__builtin_popcount(S)>=3){for(int m=reach[S]._Find_first();m<=FULL;m=reach[S]._Find_next(m))total+=products[m];if(total>=TARGET)return true;}}
 return false;
}
// Exact parity-defect occupancy test on a padded block. Rows outside the
// block may simply be included with s_i=0. Denominator d^(D-1).
bool occupancy(const array<int,Q>&c,int q){array<int,D>s{};int U=0;for(int j=0;j<q;j++){int r=__builtin_popcount(c[j]);assert(r>=2);U+=r;for(int z=c[j];z;z&=z-1)s[__builtin_ctz(z)]++;}int64_t A=1;for(int i=0;i<D;i++){assert(s[i]<D);A*=D-s[i];}array<int64_t,D>x{};int64_t rhs=U*int64_t(TARGET)-2*(D*int64_t(TARGET)-A);for(int i=0;i<D;i++){x[i]=A/(D-s[i]);rhs+=s[i]*x[i];}assert(rhs>=0);int64_t defects=0;for(int j=0;j<q;j++){int64_t sum=0,mx=0;for(int z=c[j];z;z&=z-1){int i=__builtin_ctz(z);sum+=x[i];mx=max(mx,x[i]);}defects+=max(int64_t(0),(__builtin_popcount(c[j])&1)?int64_t(TARGET)-sum:2*mx-sum);}return defects<=rhs;}
// Block decomposition. Only shared-colour edges are needed; omitted
// private leaves are trivial blocks. For no-common profiles, independently
// accepted padded blocks glue via the whole-row theorem.
struct BlockResult{bool cactus=true,all=true;vector<Key>bad;};
BlockResult blocks(const Profile&p,bool collect=false){BlockResult out;array<array<int,30>,D+Q> adj{};array<int,D+Q>degree{};array<int,30>eu{},ev{};int ne=0;for(int j=0;j<p.q;j++)for(int z=p.c[j];z;z&=z-1){int i=__builtin_ctz(z);eu[ne]=i;ev[ne]=D+j;adj[i][degree[i]++]=ne;adj[D+j][degree[D+j]++]=ne;ne++;}assert(ne<=30);array<int,D+Q>disc{},low{};array<int,30>stack{};int sp=0,tick=0;
 auto block=[&](int stop){array<int,Q>cols{};int er=0,rc=0,cc=0;for(;;){assert(sp);int e=stack[--sp];int u=eu[e],v=ev[e]-D;cols[v]|=1<<u;rc|=1<<u;cc|=1<<v;er++;if(e==stop)break;}if(er==1)return;int n=__builtin_popcount(rc),q=__builtin_popcount(cc);if(er==n+q)return;out.cactus=false;
  if(er==n*q)return;array<int,Q>local{};int j=0;for(int z=cc;z;z&=z-1){local[j++]=cols[__builtin_ctz(z)];}assert(j==q);if(occupancy(local,q))return;
  out.all=false;if(collect){Rows a{};for(int j=0;j<q;j++)for(int z=local[j];z;z&=z-1)a[__builtin_ctz(z)]|=1<<j;out.bad.push_back(canon(a,q));}
 };
 auto dfs=[&](auto&&self,int u,int pe)->void{disc[u]=low[u]=++tick;for(int k=0;k<degree[u];k++){int e=adj[u][k];if(e==pe)continue;int v=eu[e]^ev[e]^u;if(!disc[v]){stack[sp++]=e;self(self,v,e);low[u]=min(low[u],low[v]);if(low[v]>=disc[u])block(e);}else if(disc[v]<disc[u]){stack[sp++]=e;low[u]=min(low[u],disc[v]);}}};for(int u=0;u<D+p.q;u++)if(!disc[u])dfs(dfs,u,-1);assert(!sp);return out;
}
int classify(const Profile&p){if(onefull(p))return 1;if(occupancy(p.c,p.q))return 2;auto b=blocks(p);if(b.cactus)return 3;if(!p.common&&b.all)return 4;return 0;}

