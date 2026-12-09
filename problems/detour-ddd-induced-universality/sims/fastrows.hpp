// Exact all-row degree-two contraction, Agent17, 2026-12-05.
// The longest simple path from an inactive start exits its cycle interval
// on one side, then may not reuse that interval. First-neighbor top-two
// dynamic programming on the core recovers this restricted maximum.
#pragma once
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <vector>
#include <utility>
#include <numeric>
namespace a17 {
struct Top {
  int8_t a=-1,b=-1;
  uint8_t x=255,y=255;
  inline void add(int v,unsigned f) {
    if(v<0)return;
    if(x==f) {if(v>a)a=v;return;}
    if(y==f) {if(v>b)b=v;if(b>a){std::swap(a,b);std::swap(x,y);}return;}
    if(v>a){b=a;y=x;a=v;x=f;}
    else if(v>b){b=v;y=f;}
  }
  inline void extend(const Top& q,int w){if(q.a>=0)add(q.a+w,q.x);if(q.b>=0)add(q.b+w,q.y);}
  inline int omit_first(unsigned f,int correction,bool direct)const {
    if(x!=f)return a;
    return std::max(int(b),direct&&a>=0?int(a)-correction:-1);
  }
};
// Return false only on a genuine monotone row impossibility; the supplied
// upper rows, if any, must come from paths already present in the graph.
// Rows are indexed by original vertex; selected rows are left unused.
template<size_t M> bool rows(int n,const std::vector<int>& selected,
 const std::vector<std::pair<int,int>>& E,std::vector<std::array<int,M>>& rs,
 const std::vector<std::array<int,M>>* upper=nullptr,uint64_t* states=nullptr,
 bool check=true){
  using Row=std::array<int,M>;
  assert(selected.size()==M && n<=120);
  std::vector<int> core=selected;
  for(auto [u,v]:E){core.push_back(u);core.push_back(v);}
  std::sort(core.begin(),core.end());core.erase(std::unique(core.begin(),core.end()),core.end());
  int k=core.size();assert(k>=3&&k<=20);
  std::vector<int> ix(n,-1),sel(k,-1),gap(k);for(int i=0;i<k;i++)ix[core[i]]=i;
  std::vector<std::vector<int>> weight(k,std::vector<int>(k));
  std::vector<std::vector<bool>> direct(k,std::vector<bool>(k));
  auto add=[&](int a,int b,int w){weight[a][b]=weight[b][a]=std::max(weight[a][b],w);};
  for(int i=0;i<k;i++){int j=(i+1)%k;gap[i]=(core[j]-core[i]+n)%n;add(i,j,gap[i]);}
  auto chord=[&](int a,int b){direct[a][b]=direct[b][a]=true;add(a,b,1);};
  for(int t=0;t<(int)M;t++){sel[ix[selected[t]]]=t;for(int u=0;u<t;u++)chord(ix[selected[t]],ix[selected[u]]);}
  for(auto [u,v]:E)chord(ix[u],ix[v]);
  std::vector<unsigned> adj(k);for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(weight[i][j])adj[i]|=1u<<j;
  rs.resize(n);for(int w=0;w<n;w++)if(ix[w]<0||sel[ix[w]]<0){if(upper)rs[w]=(*upper)[w];else rs[w].fill(n);}
  auto valid=[&](int w){if(!check)return true;Row q=rs[w];std::sort(q.begin(),q.end());for(int j=0;j<(int)M;j++)if(q[j]<j)return false;return true;};
  auto fillrow=[&](int w,const std::array<Top,M>& best,int forbid,int dist,int corr,bool di){
    for(int t=0;t<(int)M;t++){int val=forbid<0?int(best[t].a):best[t].omit_first(forbid,corr,di);if(val>=0)rs[w][t]=std::min(rs[w][t],n-1-dist-val);}
    return valid(w);
  };
  unsigned N=1u<<k;
  std::vector<Top> dp(size_t(N)*k);
  for(int a=0;a<k;a++){
    std::fill(dp.begin(),dp.end(),Top{});
    std::array<Top,M> best{};
    if(sel[a]>=0)best[sel[a]].add(0,255);
    for(unsigned nb=adj[a];nb;nb&=nb-1){int u=__builtin_ctz(nb);dp[size_t((1u<<a)|(1u<<u))*k+u].add(weight[a][u],u);}
    for(unsigned mask=(1u<<a);mask<N;mask++)if(mask&(1u<<a)){
      for(unsigned ends=mask&~(1u<<a);ends;ends&=ends-1){int u=__builtin_ctz(ends);const Top& q=dp[size_t(mask)*k+u];if(q.a<0)continue;if(states)++*states;if(sel[u]>=0)best[sel[u]].extend(q,0);
        for(unsigned nb=adj[u]&~mask;nb;nb&=nb-1){int v=__builtin_ctz(nb);dp[size_t(mask|(1u<<v))*k+v].extend(q,weight[u][v]);}
      }
    }
    if(sel[a]<0&&!fillrow(core[a],best,-1,0,0,false))return false;
    int b=(a+1)%k,c=(a+k-1)%k;
    for(int d=1;d<gap[a];d++)if(!fillrow((core[a]+d)%n,best,b,d,gap[a]-1,direct[a][b]))return false;
    for(int d=1;d<gap[c];d++)if(!fillrow((core[a]-d+n)%n,best,c,d,gap[c]-1,direct[a][c]))return false;
  }
  return true;
}
}
