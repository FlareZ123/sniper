#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
struct Edge{int u,v,t;};
struct Eval{ll N;vector<ll> delta,second;};
// Compute N and all first/second forward differences at once by multilinear
// factors in b_e=t_e(t_e+1)/2 and l_e=t_e+1. At most one zero direct-edge
// factor can be omitted from the full-edge set for a first/second difference.
Eval evaluate(int k,const vector<Edge>& E){
 int m=E.size();Eval R{0,vector<ll>(m),vector<ll>(m)};
 for(int i=0;i<m;i++){int t=E[i].t;R.N+=(ll)t*(t+1)/2;R.delta[i]+=t+1;R.second[i]++;}
 vector<int> fac,vals,ds,dds,forced,optional,chosen;
 vector<unsigned> adj(k);
 auto connected=[&](unsigned W,int skip){
   fill(adj.begin(),adj.end(),0);
   for(int i:chosen){if(i==skip)continue;auto e=E[i];adj[e.u]|=1u<<e.v;adj[e.v]|=1u<<e.u;}
   unsigned reach=W&(-W);
   while(true){unsigned nr=reach,x=reach;while(x){int v=__builtin_ctz(x);x&=x-1;nr|=adj[v];}if(nr==reach)break;reach=nr;}
   return reach==W;
 };
 for(unsigned W=1;W<(1u<<k);W++){
   fac.clear();vals.clear();ds.clear();dds.clear();forced.clear();optional.clear();
   ll product=1;
   auto push=[&](int i,int val,int d,int dd){fac.push_back(i);vals.push_back(val);ds.push_back(d);dds.push_back(dd);product*=val;};
   for(int i=0;i<m;i++){
     auto [u,v,t]=E[i];bool a=(W>>u)&1,b=(W>>v)&1;int bin=t*(t+1)/2;
     if(u==v){if(a)push(i,1+bin,t+1,1);}
     else if(a&&b){if(t)optional.push_back(i);else forced.push_back(i);}
     else if(a||b)push(i,t+1,1,0);
   }
   int f0=fac.size();ll p0=product;
   for(unsigned mask=0;mask<(1u<<optional.size());mask++){
     chosen=forced;fac.resize(f0);vals.resize(f0);ds.resize(f0);dds.resize(f0);product=p0;
     for(int j=0;j<(int)optional.size();j++){
       int i=optional[j],t=E[i].t;
       if(mask>>j&1)chosen.push_back(i);else push(i,t*(t+1)/2,t+1,1);
     }
     if(!connected(W,-1))continue;
     R.N+=product;
     for(int j=0;j<(int)fac.size();j++){
       ll p=product/vals[j];assert(p*vals[j]==product);
       R.delta[fac[j]]+=p*ds[j];R.second[fac[j]]+=p*dds[j];
     }
     // A direct edge's absent-full term has zero base value, but if the rest
     // connects W, b_e contributes delta=1 and second difference=1.
     for(int i:forced)if(connected(W,i)){R.delta[i]+=product;R.second[i]+=product;}
   }
 }
 return R;
}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int d,id,k,m;while(cin>>d>>id>>k>>m){vector<Edge>E(m);int n=k;for(auto& e:E){cin>>e.u>>e.v>>e.t;n+=e.t;}auto R=evaluate(k,E);ll p=R.N-(ll)n*(n+1)/2,s=1LL<<60;for(auto v:R.delta)s=min(s,v-(n+1));cout<<d<<' '<<id<<' '<<n<<' '<<p<<' '<<s;for(int i=0;i<m;i++)if(R.delta[i]-(n+1)==s)cout<<' '<<i<<':'<<R.second[i];cout<<'\n';}}
