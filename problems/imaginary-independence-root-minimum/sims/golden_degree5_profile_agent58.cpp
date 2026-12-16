// Exact directional support with fixed core degree and optional neighbor degrees.
// This is the degree-five local Venn oracle with additional sound intervals.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;using Z=__int128_t;using V=array<I,4>;
const Z INF=Z(1)<<120;
V B[7][32];Z W[7][32],mn[7][32][32];
V X(V a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
Z dot(V a,V b){Z s=0;for(int i=0;i<4;i++)s+=Z(a[i])*b[i];return s;}
V add(V a,V b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
int pc(int s){return __builtin_popcount((unsigned)s);}
struct Shape{int k;vector<int>ss;vector<vector<int>>aut;};
Shape shape(int k,int e){
 vector<pair<int,int>>es;for(int u=0;u<k;u++)for(int v=u+1;v<k;v++)es.push_back({u,v});
 vector<int>a(k);for(int i=0;i<(int)es.size();i++)if(e>>i&1){auto[u,v]=es[i];a[u]|=1<<v;a[v]|=1<<u;}
 vector<int>p(k);iota(p.begin(),p.end(),0);vector<vector<int>>aut;
 do{int ee=0;for(int i=0;i<(int)es.size();i++){auto[u,v]=es[i];if(a[p[u]]>>p[v]&1)ee|=1<<i;}if(ee==e)aut.push_back(p);}while(next_permutation(p.begin(),p.end()));
 vector<int>f{0};for(int s=1;s<(1<<k);s++){bool ok=true;for(int u=0;u<k;u++)if((s>>u&1)&&((s^(1<<u))&~a[u]))ok=false;if(ok)f.push_back(s);}
 return {k,f,aut};
}
struct Result{Z best=INF;uint64_t nodes=0;};
Result local(int r,const Shape&f,int d0,const vector<int>&nd){
 Result out;int k=f.k;bool joint=!nd.empty();
 for(int d=(d0<0?0:d0);d<(d0<0?r:d0+1);d++){
  int p[5]={},sum[32]={},hi[32]={},lo[32]={},fixedhi[32]={};
  bool feasible=true;
  for(int s:f.ss){int m=d,z=d;if(joint)for(int u=0;u<k;u++)if(s>>u&1){m=min(m,nd[u]);z+=nd[u];}
   lo[s]=joint?max(0,z-pc(s)*r):0;fixedhi[s]=hi[s]=min(m,r-1-pc(s));if(lo[s]>hi[s])feasible=false;}
  if(!feasible)continue;
  auto rec=[&](auto&&self,int t)->void{
   ++out.nodes;Z bound=W[1][d];
   for(int s:f.ss)if(s){int j=1+pc(s),ns=pc(s&((1<<t)-1));int a=max(lo[s],sum[s]-(pc(s)-1)*d),b=hi[s];if(ns==pc(s)&&pc(s)==1)a=b=sum[s];if(a>b)return;bound+=mn[j][a][b];}
   if(bound>=out.best)return;
   if(t==k){
    vector<int>at;for(int a=1;a<(1<<k);a++)if(pc(a)>=2)at.push_back(a);
    sort(at.begin(),at.end(),[](int a,int b){return pc(a)!=pc(b)?pc(a)>pc(b):a>b;});
    int last[32];fill(last,last+32,-1);for(int i=0;i<(int)at.size();i++)for(int s:f.ss)if(pc(s)>=2&&(at[i]&s)==s)last[s]=i;
    int cur[32]={},left[5];copy(p,p+k,left);
    auto atoms=[&](auto&&self,int i,int rem)->void{
     ++out.nodes;Z low=W[1][d];
     for(int s:f.ss)if(s){int j=1+pc(s),a,b;
      if(pc(s)==1)a=b=p[__builtin_ctz((unsigned)s)];else{
       int sm=0,mi=rem;for(int u=0;u<k;u++)if(s>>u&1){sm+=left[u];mi=min(mi,left[u]);}
       a=max(lo[s],cur[s]+max(0,sm-(pc(s)-1)*rem));b=min(fixedhi[s],cur[s]+(i<=last[s]?mi:0));
      }
      if(a>b)return;low+=mn[j][a][b];
     }
     if(low>=out.best)return;
     int sleft=0;for(int u=0;u<k;u++){if(left[u]>rem)return;sleft+=left[u];}
     if(i==(int)at.size()){if(sleft>rem)return;out.best=low;return;}
     if(sleft>rem*pc(at[i]))return;
     int a=at[i],mx=rem;for(int u=0;u<k;u++)if(a>>u&1)mx=min(mx,left[u]);
     for(int s:f.ss)if(pc(s)>=2&&(s&a)==s)mx=min(mx,fixedhi[s]-cur[s]);
     for(int u=0;u<k;u++)if(a>>u&1)left[u]-=mx;
     for(int s:f.ss)if(pc(s)>=2&&(s&a)==s)cur[s]+=mx;
     for(int x=mx;x>=0;x--){self(self,i+1,rem-x);for(int u=0;u<k;u++)if(a>>u&1)left[u]++;for(int s:f.ss)if(pc(s)>=2&&(s&a)==s)cur[s]--;}
     for(int u=0;u<k;u++)if(a>>u&1)left[u]--;
     for(int s:f.ss)if(pc(s)>=2&&(s&a)==s)cur[s]++;
    };
    atoms(atoms,0,d);return;
   }
   for(int v=lo[1<<t];v<=fixedhi[1<<t];v++){
    p[t]=v;bool can=true;for(auto&perm:f.aut){bool keep=true;if(joint)for(int i=0;i<k;i++)if(nd[i]!=nd[perm[i]])keep=false;if(!keep)continue;for(int i=0;i<=t;i++){if(perm[i]>t)break;if(p[i]<p[perm[i]]){can=false;break;}if(p[i]>p[perm[i]])break;}if(!can)break;}
    if(!can)continue;int old[32];for(int s:f.ss)if(s>>t&1){old[s]=hi[s];hi[s]=min(hi[s],v);sum[s]+=v;}self(self,t+1);for(int s:f.ss)if(s>>t&1){hi[s]=old[s];sum[s]-=v;}
   }
  };
  rec(rec,0);
 }
 return out;
}
void print(Z a){if(a<0){cout<<'-';a=-a;}if(a>=10)print(a/10);cout<<char('0'+a%10);}
int main(){B[0][0]={1,0,0,0};for(int d=1;d<32;d++)B[0][d]=add(B[0][d-1],X(B[0][d-1]));for(int j=1;j<7;j++)for(int d=0;d<32;d++)B[j][d]=X(B[j-1][d]);
 int r,k,e,d0,mode;V w;while(cin>>r>>k>>e>>d0>>mode>>w[0]>>w[1]>>w[2]>>w[3]){
  assert(6<=r&&r<=29&&0<=k&&k<=5&&0<=e&&e<(1<<(k*(k-1)/2))&&-1<=d0&&d0<r&&(mode==0||mode==1));for(auto v:w)assert(v>=-1000000000&&v<=1000000000);
  vector<int>nd(mode?k:0);for(int&v:nd){cin>>v;assert(0<=v&&v<r);}
  for(int j=1;j<=6;j++)for(int d=0;d<32;d++)W[j][d]=Z(60/j)*dot(w,B[j][d]);
  for(int j=1;j<=6;j++)for(int a=0;a<32;a++){Z best=INF;for(int b=a;b<32;b++){best=min(best,W[j][b]);mn[j][a][b]=best;}}
  auto z=local(r,shape(k,e),d0,nd);if(z.best==INF)cout<<"INF";else print(z.best);cout<<' '<<z.nodes<<endl;
 }
}
