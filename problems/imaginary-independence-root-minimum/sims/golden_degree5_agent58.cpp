#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t; using Z=__int128_t; using V=array<I,4>;
const Z INF=Z(1)<<120;
V B[7][32],Bscaled[7][32]; Z W[7][32],mn[7][32][32];int argmn[7][32][32];
V X(V a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
Z dot(V a,V b){Z s=0;for(int i=0;i<4;i++)s+=Z(a[i])*b[i];return s;}
V add(V a,V b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
int pc(int s){return __builtin_popcount((unsigned)s);}
struct Shape{int k; vector<int> ss; vector<vector<int>> aut; int cap,edges;};
vector<Shape> all[6];
void shapes(int k){
 vector<pair<int,int>>es;for(int u=0;u<k;u++)for(int v=u+1;v<k;v++)es.push_back({u,v});
 for(int e=0;e<(1<<(int)es.size());e++){
  vector<int>a(k);for(int i=0;i<(int)es.size();i++)if(e>>i&1){auto[u,v]=es[i];a[u]|=1<<v;a[v]|=1<<u;}
  vector<int>p(k);iota(p.begin(),p.end(),0);bool can=true;vector<vector<int>> aut;
  do{int ee=0;for(int i=0;i<(int)es.size();i++){auto[u,v]=es[i];if(a[p[u]]>>p[v]&1)ee|=1<<i;}if(ee<e){can=false;break;}if(ee==e)aut.push_back(p);}while(next_permutation(p.begin(),p.end()));
  if(!can)continue;
  vector<int>f{0};int cap=1;for(int s=1;s<(1<<k);s++){bool ok=true;for(int u=0;u<k;u++)if((s>>u&1)&&((s^(1<<u))&~a[u]))ok=false;if(ok){f.push_back(s);cap=max(cap,pc(s)+1);}}
  all[k].push_back({k,f,aut,cap,pc(e)});
 }
}
struct Result{Z best=INF;V res{};int k=0,cap=0,edges=0;uint64_t nodes=0;};
// Relax each nonsingleton clique intersection using its exact singleton sizes.
Result local(int r,int D,int cap,int mink=0,bool exact=false,int mincap=1,int minedge=0,int maxedge=10){
 Result out;
 for(int k=mink;k<=D;k++)for(auto&f:all[k])if(f.cap>=mincap&&f.cap<=min(cap,r)&&f.edges>=minedge&&f.edges<=maxedge){
  for(int d=0;d<r;d++){
   int p[5]={},sum[32]={},lo[32]={},hi[32]={};
   int maxp=min(d,r-2);
   for(int s:f.ss){sum[s]=0;hi[s]=min(d,r-1-pc(s));}
   auto rec=[&](auto&&self,int t)->void{
    ++out.nodes;
    Z bound=W[1][d];V res=Bscaled[1][d];
    for(int s:f.ss)if(s){int j=1+pc(s),ns=pc(s&((1<<t)-1));int a=max(0,sum[s]-(pc(s)-1)*d),b=hi[s];if(ns==pc(s)&&pc(s)==1)a=b=sum[s];if(a>b)return;bound+=mn[j][a][b];if(bound>=INF)return; if(t==k)res=add(res,Bscaled[j][argmn[j][a][b]]);}
    if(bound>=out.best)return;
    if(t==k){
      if(!exact){out.best=bound;out.res=res;out.k=k;out.cap=f.cap;out.edges=f.edges;return;}
      // Fixed marginals p: high-cardinality membership atoms followed by forced singletons.
      vector<int> at; for(int a=1;a<(1<<k);a++)if(pc(a)>=2)at.push_back(a);
      sort(at.begin(),at.end(),[](int a,int b){return pc(a)!=pc(b)?pc(a)>pc(b):a>b;});
      int last[32];fill(last,last+32,-1); for(int i=0;i<(int)at.size();i++)for(int s:f.ss)if(pc(s)>=2&&(at[i]&s)==s)last[s]=i;
      int cur[32]={},left[5];copy(p,p+k,left);
      auto atoms=[&](auto&&self,int i,int rem)->void{
       ++out.nodes; Z low=W[1][d];V vv=Bscaled[1][d];
       for(int s:f.ss)if(s){int j=1+pc(s),a,b;
        if(pc(s)==1)a=b=p[__builtin_ctz((unsigned)s)];else{
         int sm=0,mi=rem;for(int u=0;u<k;u++)if(s>>u&1){sm+=left[u];mi=min(mi,left[u]);}
         a=cur[s]+max(0,sm-(pc(s)-1)*rem);b=min(r-j,cur[s]+(i<=last[s]?mi:0));
        }
        if(a>b)return;low+=mn[j][a][b];if(i==(int)at.size())vv=add(vv,Bscaled[j][a]);
       }
       if(low>=out.best)return;
       int sleft=0;for(int u=0;u<k;u++){if(left[u]>rem)return;sleft+=left[u];}
       if(i==(int)at.size()){
        if(sleft>rem)return;
        out.best=low;out.res=vv;out.k=k;out.cap=f.cap;out.edges=f.edges;return;
       }
       if(sleft>rem*pc(at[i]))return;
       int a=at[i],mx=rem;for(int u=0;u<k;u++)if(a>>u&1)mx=min(mx,left[u]);
       for(int s:f.ss)if(pc(s)>=2&&(s&a)==s)mx=min(mx,r-1-pc(s)-cur[s]);
       // Reverse counts: dense membership tends to give useful incumbents.
       for(int u=0;u<k;u++)if(a>>u&1)left[u]-=mx;
       for(int s:f.ss)if(pc(s)>=2&&(s&a)==s)cur[s]+=mx;
       for(int x=mx;x>=0;x--){self(self,i+1,rem-x);for(int u=0;u<k;u++)if(a>>u&1)left[u]++;for(int s:f.ss)if(pc(s)>=2&&(s&a)==s)cur[s]--;}
       for(int u=0;u<k;u++)if(a>>u&1)left[u]--;
       for(int s:f.ss)if(pc(s)>=2&&(s&a)==s)cur[s]++;
      };
      atoms(atoms,0,d);return;
    }
    for(int v=0;v<=maxp;v++){
     p[t]=v;bool can=true;
     // Exact canonical prefix restriction: compare only known assigned positions.
     for(auto&perm:f.aut){for(int i=0;i<=t;i++){if(perm[i]>t)break;if(p[i]<p[perm[i]]){can=false;break;}if(p[i]>p[perm[i]])break;}if(!can)break;}
     if(!can)continue;
     int old[32];for(int s:f.ss)if(s>>t&1){old[s]=hi[s];hi[s]=min(hi[s],v);sum[s]+=v;}
     self(self,t+1);
     for(int s:f.ss)if(s>>t&1){hi[s]=old[s];sum[s]-=v;}
    }
   };
   rec(rec,0);
  }
 }
 return out;
}
void print(Z a){if(a<0){cout<<'-';a=-a;}if(a>=10)print(a/10);cout<<char('0'+a%10);}
int main(){B[0][0]={1,0,0,0};for(int d=1;d<32;d++)B[0][d]=add(B[0][d-1],X(B[0][d-1]));for(int j=1;j<7;j++)for(int d=0;d<32;d++)B[j][d]=X(B[j-1][d]);for(int k=0;k<=5;k++)shapes(k);
 int r,D,cap,mink,exact,mincap,minedge,maxedge;V w;while(cin>>r>>D>>cap>>mink>>exact>>mincap>>minedge>>maxedge>>w[0]>>w[1]>>w[2]>>w[3]){
  assert(4<=r&&r<=29&&0<=mink&&mink<=D&&D<=5&&1<=cap&&cap<=6&&(exact==0||exact==1)); for(auto v:w)assert(v>=-1000000000&&v<=1000000000);
  int L=60;for(int j=1;j<=6;j++)for(int d=0;d<32;d++){Bscaled[j][d]=B[j][d];for(int i=0;i<4;i++)Bscaled[j][d][i]*=L/j;W[j][d]=dot(w,Bscaled[j][d]);}
  for(int j=1;j<=6;j++)for(int a=0;a<32;a++){Z best=INF;int arg=-1;for(int b=a;b<32;b++){if(W[j][b]<best){best=W[j][b];arg=b;}mn[j][a][b]=best;argmn[j][a][b]=arg;}}
  auto res=local(r,D,cap,mink,exact,mincap,minedge,maxedge);assert(res.best<INF);assert(dot(res.res,w)==res.best);
  print(res.best);for(auto v:res.res)cout<<' '<<v;cout<<' '<<res.k<<' '<<res.cap<<' '<<res.edges<<' '<<res.nodes<<endl;
 }
}
