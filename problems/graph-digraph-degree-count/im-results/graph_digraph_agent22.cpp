// Independent row-by-row enumeration for Mehrdad's graph/digraph inequality.
// g++ -O3 -std=c++17 graph_digraph_agent22.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
struct Counts { U g=0,d=0,good=0; };
int n; vector<int> deg, in; vector<unsigned> rows;
map<U,Counts> ct; unordered_map<U,unsigned> fiber;
U key(const vector<int>& a) { U x=0; for(int z:a)x=x*n+z; return x; }
int pop(unsigned x){return __builtin_popcount(x);}
bool arc(const vector<unsigned>& a,int i,int j){return a[i]>>j&1;}
bool single(const vector<unsigned>& a,int i,int j){return arc(a,i,j)&&!arc(a,j,i);}
U code(const vector<unsigned>& a){U z=0; for(unsigned x:a)z=(z<<n)|x; return z;}
struct Comp {vector<int> v; vector<pair<int,int>> e;};
vector<Comp> comps(const vector<unsigned>& a){
  vector<int> vis(n); vector<Comp> ans;
  for(int s=0;s<n;s++)if(!vis[s]){
    Comp c; c.v={s};vis[s]=1;
    for(size_t t=0;t<c.v.size();t++){
      int i=c.v[t];
      for(int j=0;j<n;j++)if(single(a,i,j)||single(a,j,i)){
        if(!vis[j]){vis[j]=1;c.v.push_back(j);}
      }
    }
    sort(c.v.begin(),c.v.end());
    for(int i:c.v)for(int j:c.v)if(single(a,i,j))c.e.push_back({i,j});
    ans.push_back(c);
  }
  return ans;
}
void del(vector<unsigned>& a,int i,int j){assert(arc(a,i,j));a[i]^=1u<<j;}
void add(vector<unsigned>& a,int i,int j){assert(i!=j&&!arc(a,i,j));a[i]|=1u<<j;}
void leaf(int sum){
  assert(in==deg); if(sum%2)return;
  auto& C=ct[key(deg)]; C.d++;
  auto cs=comps(rows); vector<Comp> odd;
  for(auto& c:cs)if(c.e.size()%2)odd.push_back(c);
  if(odd.empty())C.good++;
  assert(odd.size()%2==0);
  auto a=rows;
  for(size_t k=0;k<odd.size();k+=2){
    bool ok=false;
    for(auto [i,j]:odd[k].e){
      for(auto [u,v]:odd[k+1].e){
        if(arc(a,i,v)!=arc(a,j,u))continue;
        assert(arc(a,i,v)==arc(a,v,i)&&arc(a,j,u)==arc(a,u,j));
        if(!arc(a,i,v)){del(a,i,j);del(a,u,v);add(a,i,v);add(a,u,j);}
        else{del(a,v,i);del(a,j,u);add(a,j,i);add(a,v,u);}
        ok=true;break;
      }
      if(ok)break;
    }
    assert(ok);
  }
  for(int i=0;i<n;i++){
    int d0=pop(a[i]),d1=0;assert(!arc(a,i,i));
    for(int j=0;j<n;j++)d1+=arc(a,j,i);
    assert(d0==deg[i]&&d1==deg[i]);
  }
  auto good=comps(a); U bound=1;
  for(auto& c:good){
    assert(c.e.size()%2==0);
    int v=c.v.size(); if(v>=6)bound*=1+v*(v-1)/2;
  }
  auto& f=fiber[code(a)]; f++; assert(f<=bound);
}
void dfs(int i,int sum){
  if(i==n){leaf(sum);return;}
  for(unsigned mask=0;mask<(1u<<n);mask++)if(!(mask>>i&1)){
    int d=pop(mask); if(d<in[i]||d>in[i]+n-i-1)continue;
    deg[i]=d;rows[i]=mask;
    for(int j=0;j<n;j++)in[j]+=mask>>j&1;
    bool ok=true;
    for(int j=0;j<=i;j++)if(in[j]>deg[j]||in[j]+n-i-1<deg[j]){ok=false;break;}
    if(ok)dfs(i+1,sum+d);
    for(int j=0;j<n;j++)in[j]-=mask>>j&1;
  }
}
U power(U a,int k){U b=1;while(k--)b*=a;return b;}
void run(int N){
  n=N;deg.assign(n,0);in.assign(n,0);rows.assign(n,0);ct.clear();fiber.clear();
  vector<pair<int,int>> e;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)e.push_back({i,j});
  for(U mask=0;mask<(1ULL<<e.size());mask++){
    fill(deg.begin(),deg.end(),0);
    for(size_t i=0;i<e.size();i++)if(mask>>i&1){deg[e[i].first]++;deg[e[i].second]++;}
    ct[key(deg)].g++;
  }
  dfs(0,0);
  U D=0,Gd=0,nonzero=0,maxf=0;long double maxratio=0;
  for(auto [k,c]:ct){
    if(c.d){nonzero++;assert(c.g>0);}
    U kd=k,prod=1;for(int i=0;i<n;i++){prod*=max(U(1),kd%n);kd/=n;}
    assert(c.good<=prod*c.g*c.g);
    assert(c.d*power(3,n)<=c.good*power(4,n));
    D+=c.d;Gd+=c.good;
    if(c.g)maxratio=max(maxratio,(long double)c.d/(c.g*c.g));
  }
  for(auto [k,f]:fiber)maxf=max(maxf,U(f));
  cout<<"n="<<n<<" degree vectors="<<nonzero<<" D="<<D<<" odd="<<D-Gd<<" max repair fiber="<<maxf<<" max D/G^2="<<(double)maxratio<<"\n";
}
int main(){for(int n=1;n<=6;n++)run(n);}
