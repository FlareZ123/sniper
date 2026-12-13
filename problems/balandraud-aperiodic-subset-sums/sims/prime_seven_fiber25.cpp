// Exact clipped scalar certificates for order 7p.
#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
using namespace std;
constexpr int Q=7,INF=10000;
using Vec=array<int,5>;
using Energy=array<int,Q>;
int F(int m){return 1+(m+1)*(m+1)/4;}
Energy energy(const Vec&ns){Energy E,B;E.fill(INF);E[0]=0;
 for(int j=1;j<=5;j++){
  int n=ns[j-1];B.fill(INF);
  for(int r=0;r<Q;r++)for(int k=0;k<=n;k++){
   int u=(r+j*k)%Q;B[u]=min(B[u],E[r]+n*n/4-k*(n-k));}
  E=B;}
 return E;
}
int maxe(const Energy&E){return *max_element(E.begin(),E.end());}
int truncated_loss(const Energy&E){int mx=maxe(E),L=0;for(int e:E)L+=max(e,mx-1);return L;}
int main(){
 int dense=0,sparse=0,coarse_bad=0,min_coarse=10000,min_exact=10000;
 const int B4[]={9,8,4,2,0},B5[]={6,5,4,2,0,0};
 for(int b=0;b<=2;b++)for(int c=0;c<=2;c++)for(int d=0;d<=2;d++)for(int e=0;e<=2;e++)for(int f=0;f<=2;f++){
  Vec n={b,c,d,e,f};int s=count_if(n.begin(),n.end(),[](int x){return x>0;}),o=count(n.begin(),n.end(),1);
  if(s<4)continue;Energy E=energy(n);assert(maxe(E)<INF);assert(truncated_loss(E)<=(s==4?B4[o]:B5[o]));dense++;
 }
 for(int b=0;b<=7;b++)for(int c=0;c<=7;c++)for(int d=0;d<=7;d++)for(int e=0;e<=7;e++)for(int f=0;f<=7;f++){
  Vec n={b,c,d,e,f};int s=0,w=0,sz=0,mxn=0;for(int x:n){s+=x>0;w+=x*x/4;sz+=x;mxn=max(mxn,x);}if(s>3)continue;
  Energy E=energy(n);int mx=maxe(E);if(mx==INF)continue;int L=truncated_loss(E);
  for(int a=0;a<7;a++){
   int H=F(a)+w,p=max({3,H-mx+1,F(a)+1,mxn}),v=0;for(int z:E)v+=min(p,H-z);
   int coarse=7*H-L-F(a+sz),exact=v-F(a+sz);
   assert(coarse>=-4);assert(exact>=0);sparse++;coarse_bad+=coarse<0;min_coarse=min(min_coarse,coarse);min_exact=min(min_exact,exact);
  }
 }
 cout<<"dense="<<dense<<" sparse="<<sparse<<" coarse_bad="<<coarse_bad<<" min_coarse="<<min_coarse<<" min_exact="<<min_exact<<"\n";
}
