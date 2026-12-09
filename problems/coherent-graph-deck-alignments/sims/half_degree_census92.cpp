#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using u64=uint64_t;
using G=vector<int>;
struct F {u64 mask, root, canon;};
int n,d;vector<vector<int>> pA,pB;
vector<vector<int>> perms(int k){vector<vector<int>> out;vector<int> p(k);for(int i=0;i<k;i++)p[i]=i;do{out.push_back(p);}while(next_permutation(p.begin(),p.end()));return out;}
u64 rootcode(const G &g,int v){
 int A[10],B[10],a=0,b=0;for(int u=0;u<n;u++)if(u!=v){if(g[v]>>u&1)A[a++]=u;else B[b++]=u;}
 assert(a==d&&b==n-1-d);
 u64 best=UINT64_MAX;int P[10];P[n-1]=v;int total=n*(n-1)/2;
 for(auto &pa:pA){for(int i=0;i<a;i++)P[i]=A[pa[i]];u64 z=0;for(int j=1;j<a;j++)for(int i=0;i<j;i++)z=(z<<1)|(g[P[j]]>>P[i]&1);
  if(z>(best>>(total-a*(a-1)/2)))continue;
  for(auto &pb:pB){for(int i=0;i<b;i++)P[a+i]=B[pb[i]];u64 s=z;bool skip=false;for(int j=a;j<n-1;j++){for(int i=0;i<j;i++)s=(s<<1)|(g[P[j]]>>P[i]&1);if(s>(best>>(total-j*(j+1)/2))){skip=true;break;}}
   if(skip)continue;for(int i=0;i<n-1;i++)s=(s<<1)|(g[v]>>P[i]&1);best=min(best,s);
  }
 }return best;
}
vector<pair<int,int>> edges(const G&g){vector<pair<int,int>> E;for(int i=0;i<(int)g.size();i++)for(int j=i+1;j<(int)g.size();j++)if(g[i]>>j&1)E.emplace_back(i,j);return E;}
void printg(const G&g){for(auto [a,b]:edges(g))cout<<a<<b<<' ';cout<<'\n';}
struct R {u64 m;int t;};
struct Search{
 vector<R> fs;vector<vector<int>> be,bt;vector<int> qs;vector<int> sol;unordered_set<string> dead;u64 calls=0;
 bool avail(int f,u64 zero){return qs[fs[f].t]>0 && !(fs[f].m&zero);}
 bool dfs(u64 zero,u64 once,u64 all){calls++;if(zero==all){for(int q:qs)if(q)return false;return true;}
  string key;key.resize(16+qs.size());for(int i=0;i<8;i++){key[i]=char(zero>>(8*i));key[8+i]=char(once>>(8*i));}for(int i=0;i<(int)qs.size();i++)key[16+i]=char(qs[i]);if(dead.count(key))return false;
  vector<int> opts;int best=1000000;u64 active=all&~zero;
  for(u64 x=active;x;x&=x-1){int e=__builtin_ctzll(x);vector<int> s;for(int f:be[e])if(avail(f,zero))s.push_back(f);if((int)s.size()<best){best=s.size();opts=move(s);}if(!best)break;}
  if(best>0)for(int t=0;t<(int)qs.size();t++)if(qs[t]){vector<int> s;for(int f:bt[t])if(avail(f,zero))s.push_back(f);if((int)s.size()<best){best=s.size();opts=move(s);}if(!best)break;}
  for(int f:opts){auto [m,t]=fs[f];--qs[t];sol.push_back(f);if(dfs(zero|(once&m),(once^m)&~zero,all))return true;sol.pop_back();++qs[t];}
  dead.insert(move(key));return false;
 }
};
G restore(const G&H,const vector<pair<int,int>>&E,u64 mask){G g=H;g.push_back(0);for(u64 z=mask;z;z&=z-1){auto [u,v]=E[__builtin_ctzll(z)];g[u]^=1<<v;g[v]^=1<<u;}for(int v=0;v<n-1;v++){int k=__builtin_popcount((unsigned)g[v]);assert(k==d||k==d-1);if(k==d-1){g[v]|=1<<(n-1);g[n-1]|=1<<v;}}assert(__builtin_popcount((unsigned)g[n-1])==d);return g;}
void solve(const G &H,int idx){
 auto E=edges(H);int m=E.size();vector<int> lo(n-1),hi(n-1),deg(n-1);for(int i=0;i<n-1;i++){int h=__builtin_popcount((unsigned)H[i]);lo[i]=h-d;hi[i]=h-d+1;}
 vector<F> f;map<u64,u64> root_to_canon;map<u64,map<u64,int>> quota;map<u64,G> reps;map<u64,vector<int>> groups;
 auto eval=[&](u64 mask){G g=restore(H,E,mask);u64 rt=rootcode(g,n-1),cn;auto it=root_to_canon.find(rt);if(it==root_to_canon.end()){vector<u64> C;for(int v=0;v<n;v++)C.push_back(rootcode(g,v));cn=*min_element(C.begin(),C.end());assert(!quota.count(cn));for(auto r:C){root_to_canon[r]=cn;quota[cn][r]++;}reps[cn]=g;}else cn=it->second;groups[cn].push_back(f.size());f.push_back({mask,rt,cn});};
 auto rec=[&](auto&&self,int s,int k,u64 mask)->void{if(k==0){for(int i=0;i<n-1;i++)if(deg[i]<lo[i])return;eval(mask);return;}for(int j=s;j<=m-k;j++){auto[a,b]=E[j];if(deg[a]==hi[a]||deg[b]==hi[b])continue;deg[a]++;deg[b]++;self(self,j+1,k-1,mask|(u64(1)<<j));deg[a]--;deg[b]--;}};
 rec(rec,0,d,0);
 cout<<"H "<<idx<<" F "<<f.size()<<" groups "<<groups.size()<<'\n';
 for(auto &[cn,L]:groups){Search s;s.be.resize(m);map<u64,int> ti;for(auto [rt,q]:quota[cn]){ti[rt]=s.qs.size();s.qs.push_back(q);}s.bt.resize(s.qs.size());for(int fi:L){int t=ti[f[fi].root],j=s.fs.size();s.fs.push_back({f[fi].mask,t});s.bt[t].push_back(j);for(u64 z=f[fi].mask;z;z&=z-1)s.be[__builtin_ctzll(z)].push_back(j);}
  bool yes=s.dfs(0,0,(u64(1)<<m)-1);cout<<" G "<<cn<<" F "<<L.size()<<" states "<<s.calls<<" sat "<<yes<<'\n';
  if(yes){cout<<"  H ";printg(H);cout<<"  G ";printg(reps[cn]);for(int j:s.sol){cout<<"  omit ";for(u64 z=s.fs[j].m;z;z&=z-1){auto[a,b]=E[__builtin_ctzll(z)];cout<<a<<b<<' ';}cout<<'\n';}}
 }cout<<flush;
}
int main(int argc,char**argv){n=atoi(argv[1]);d=atoi(argv[2]);pA=perms(d);pB=perms(n-1-d);ifstream in(argv[3]);G g(n-1);int idx=0;while(in>>g[0]){for(int i=1;i<n-1;i++)in>>g[i];for(int i=0;i<n-1;i++)g[i]^=((1<<(n-1))-1)^(1<<i);solve(g,idx++);}}
