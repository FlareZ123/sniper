// Exact fractional clique-charge lower bound. Input n r D mode w0 w1 w2 w3.
// mode 0 = exact Venn local support (D <= 4); mode 1 = independent intersection relaxation.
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
V B[7][32]; Z W[7][32];
V X(V a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
Z dot(V a,V b){Z s=0;for(int i=0;i<4;i++)s+=Z(a[i])*b[i];return s;}
int pc(int s){return __builtin_popcount((unsigned)s);}
int choose(int n,int k){int a=1;for(int i=1;i<=k;i++)a=a*(n+1-i)/i;return a;}
void print(Z a){if(a<0){cout<<'-';a=-a;}if(a>=10)print(a/10);cout<<char('0'+a%10);}
// All unlabeled shapes, each represented by its nonempty clique masks.
vector<vector<int>> shapes(int k){
 vector<pair<int,int>>es;for(int u=0;u<k;u++)for(int v=u+1;v<k;v++)es.push_back({u,v});
 vector<vector<int>>fs;
 for(int e=0;e<(1<<(int)es.size());e++){
  vector<int>a(k);for(int i=0;i<(int)es.size();i++)if(e>>i&1){auto[u,v]=es[i];a[u]|=1<<v;a[v]|=1<<u;}
  vector<int>p(k);iota(p.begin(),p.end(),0);bool can=true;
  do{int ee=0;for(int i=0;i<(int)es.size();i++){auto[u,v]=es[i];if(a[p[u]]>>p[v]&1)ee|=1<<i;}if(ee<e){can=false;break;}}while(next_permutation(p.begin(),p.end()));
  if(!can)continue;
  vector<int>f;for(int s=1;s<(1<<k);s++){bool ok=true;for(int u=0;u<k;u++)if((s>>u&1)&&((s^(1<<u))&~a[u]))ok=false;if(ok)f.push_back(s);}fs.push_back(f);
 }
 return fs;
}
Z local_exact(int r,int D){
 Z best=INF;
 for(int k=0;k<=D;k++)for(auto ss:shapes(k)){
  ss.insert(ss.begin(),0); // root singleton, p[0] = d
  bool feasible=true;for(int s:ss)if(pc(s)+1>r)feasible=false;if(!feasible)continue;
  int p[16]={};vector<int>at(1<<k);iota(at.begin(),at.end(),0);
  sort(at.begin(),at.end(),[](int a,int b){return pc(a)!=pc(b)?pc(a)>pc(b):a>b;});
  int last[16]={};for(int i=0;i<(int)at.size();i++)for(int s:ss)if((at[i]&s)==s)last[s]=i;
  Z mn[16][32][32];int lim[16];
  for(int s:ss){int j=1+pc(s);lim[s]=r-j;for(int lo=0;lo<=lim[s];lo++){Z v=INF;for(int hi=lo;hi<=lim[s];hi++){v=min(v,W[j][hi]);mn[s][lo][hi]=v;}}}
  auto rec=[&](auto&&self,int i,int d)->void{
   int rem=r-1-d;Z low=0;
   for(int s:ss){int lo=p[s],hi=min(lim[s],lo+(i<=last[s]?rem:0));if(lo>hi)return;low+=mn[s][lo][hi];}
   if(low>=best)return;
   if(i==(int)at.size()){best=low;return;}
   int a=at[i],mx=rem;for(int s:ss)if((a&s)==s)mx=min(mx,lim[s]-p[s]);
   for(int x=0;x<=mx;x++){self(self,i+1,d+x);for(int s:ss)if((a&s)==s)p[s]++;}
   for(int s:ss)if((a&s)==s)p[s]-=mx+1;
  };
  rec(rec,0,0);
 }
 assert(best<INF);return best;
}
Z local_relax(int r,int D){
 Z best=INF;
 for(int k=0;k<=D;k++)for(int d=0;d<r;d++){
  if(k&&r<2)continue;
  Z v=W[1][d];
  for(int s=1;s<=k;s++){
   if(r-1-s<0)continue;Z a=INF;for(int p=0;p<=min(d,r-1-s);p++)a=min(a,W[s+1][p]);
   // Every singleton neighbor occurs; higher cliques are optional.
   if(s==1||a<0)v+=choose(k,s)*a;
  }
  best=min(best,v);
 }
 return best;
}
int main(){
 B[0][0]={1,0,0,0};for(int d=1;d<32;d++){B[0][d]=X(B[0][d-1]);for(int i=0;i<4;i++)B[0][d][i]+=B[0][d-1][i];}
 for(int j=1;j<7;j++)for(int d=0;d<32;d++)B[j][d]=X(B[j-1][d]);
 int n,r,D,mode;V w;
 while(cin>>n>>r>>D>>mode>>w[0]>>w[1]>>w[2]>>w[3]){
  assert(4<=r&&r<n&&n<=31&&0<=D&&D<=5&&(mode==0||mode==1));D=min(D,n-r-1);assert(mode||D<=4);
  int L=1;for(int j=1;j<=D+1;j++)L=lcm(L,j);
  for(int j=1;j<=D+1;j++)for(int d=0;d<32;d++)W[j][d]=dot(w,B[j][d])*(L/j);
  Z v=Z(L)*dot(w,B[0][r])+Z(n-r)*(mode?local_relax(r,D):local_exact(r,D));
  cout<<n<<' '<<r<<' ';print(v);cout<<'\n'<<flush;assert(v>0);
 }
}
