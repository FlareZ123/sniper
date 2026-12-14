#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
struct Cut { int red,blue; };
struct Arc { int u,v,c; };
int n,k,all; vector<Cut> cs,types;
uint64_t cases=0,feasible=0,absorbed=0,withloops=0,withcycles=0,merges[4]={};
// Independent enumeration of either side's matching.
bool inject(int j,int used,bool red,vector<int>& out){
  if(j==k)return true;
  int t=(red?cs[j].red:cs[j].blue)&~used;
  while(t){int v=__builtin_ctz((unsigned)t);t&=t-1;out[j]=v;
    if(inject(j+1,used|(1<<v),red,out))return true;}
  return false;
}
bool legal(int u,int v,int c){return (cs[c].red>>u&1)&&(cs[c].blue>>v&1);}
// Independent exact enumeration of a vertex permutation and all gap/color choices.
bool orderdfs(const vector<int>& p,int i,int used){
  if(used==(1<<k)-1)return true;
  if(i==n-1||k-__builtin_popcount((unsigned)used)>n-1-i)return false;
  if(orderdfs(p,i+1,used))return true;
  for(int j=0;j<k;j++)if(!(used>>j&1)&&legal(p[i],p[i+1],j)&&orderdfs(p,i+1,used|(1<<j)))return true;
  return false;
}
bool forest_exists(){vector<int> p(n);iota(p.begin(),p.end(),0);do {if(orderdfs(p,0,0))return true;}while(next_permutation(p.begin(),p.end()));return false;}
// Components of a directed partial bijection. The first path is marked for absorption.
struct Components{ vector<int> p,q;int s=-1,t=-1;};
Components components(const vector<Arc>& a){
  vector<int> in(n,-1),out(n,-1);vector<bool> vis(n,false);Components r;
  for(int j=0;j<k;j++){const Arc& e=a[j];assert(e.c==j&&legal(e.u,e.v,j));assert(in[e.v]<0&&out[e.u]<0);in[e.v]=j;out[e.u]=j;}
  for(int s=0;s<n;s++)if(in[s]<0){vector<int> path;int t=s;vis[t]=true;
    while(out[t]>=0){int j=out[t];path.push_back(j);t=a[j].v;assert(!vis[t]);vis[t]=true;}
    if(r.s<0){r.s=s;r.t=t;r.p=path;}}
  assert(r.s>=0);
  for(int s=0;s<n;s++)if(!vis[s]){int t=s;do{assert(out[t]>=0&&!vis[t]);vis[t]=true;r.q.push_back(out[t]);t=a[out[t]].v;}while(t!=s);break;}
  return r;
}
void check(){++cases;vector<int> u(k),v(k);bool f=inject(0,0,true,u)&&inject(0,0,false,v);assert(f==forest_exists());if(!f)return;++feasible;
  vector<Arc>a;for(int j=0;j<k;j++)a.push_back({u[j],v[j],j});
  bool loop=false;for(auto e:a)loop|=e.u==e.v;withloops+=loop;
  bool first=true;
  for(int iter=0;;iter++){
    assert(iter<=k);auto r=components(a);if(r.q.empty()){++absorbed;return;}
    if(first){++withcycles;first=false;}
    bool merged=false;
    for(int e:r.q)if(cs[e].red>>r.t&1){a[e].u=r.t;++merges[0];merged=true;break;}
    if(merged)continue;
    for(int e:r.q)if(cs[e].blue>>r.s&1){a[e].v=r.s;++merges[1];merged=true;break;}
    if(merged)continue;
    for(int d:r.p){for(int e:r.q)if((cs[e].red>>a[d].u&1)&&(cs[d].red>>a[e].u&1)){swap(a[d].u,a[e].u);++merges[2];merged=true;break;}if(merged)break;}
    if(merged)continue;
    for(int d:r.p){for(int e:r.q)if((cs[e].blue>>a[d].v&1)&&(cs[d].blue>>a[e].v&1)){swap(a[d].v,a[e].v);++merges[3];merged=true;break;}if(merged)break;}
    assert(merged);
  }
}
void rec(int p,int start){if(p==k){check();return;}for(int i=start;i<(int)types.size();i++){cs[p]=types[i];rec(p+1,i);}}
int main(){for(n=1;n<=4;n++)for(k=0;k<n;k++){all=(1<<n)-1;types.clear();cs.resize(k);for(int r=0;r<=all;r++)for(int b=0;b<=all;b++)if((r|b)==all)types.push_back({r,b});rec(0,0);}
  cout<<"cases="<<cases<<" feasible="<<feasible<<" absorbed="<<absorbed<<" initial_cycles="<<withcycles<<" initial_loops="<<withloops<<" merges=";for(auto x:merges)cout<<x<<",";cout<<"\n";
}
