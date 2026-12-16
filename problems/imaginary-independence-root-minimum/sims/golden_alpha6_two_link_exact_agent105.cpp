#include<bits/stdc++.h>
using namespace std;const int INF=100000000;
struct AB{int sz,e,w;int deg[6];};
struct Part{int x,y,z;};
struct CP{int e[5],w;int omit[4][4];};
CP poly(array<int,4>a){CP t{};t.e[0]=1;for(int x:a){t.w+=x>0;for(int j=4;j>0;j--)t.e[j]+=x*t.e[j-1];}for(int i=0;i<4;i++){t.omit[i][0]=1;for(int j=0;j<4;j++)if(j!=i)for(int r=3;r>0;r--)t.omit[i][r]+=a[j]*t.omit[i][r-1];}return t;}
int coeff(const AB&a,const CP&p,int r){return (r<=4?p.e[r]:0)+(r>=1&&r-1<=4?a.sz*p.e[r-1]:0)+(r>=2&&r-2<=4?a.e*p.e[r-2]:0);}
int main(){vector<Part>ps;for(int x=0;x<=3;x++)for(int y=0;y<=3;y++)for(int z=max(0,x+y-3);z<=min(x,y);z++)ps.push_back({x,y,z});assert(ps.size()==20);static int best[970][292];for(auto&v:best)fill(v,v+292,INF);long long accepted=0;for(int mask:{0,1,3,6,7,15}){bool adj[6][6]={};int h=__builtin_popcount(mask),b0=(9-h)*81,q0=1458-108*h,baseD[6]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i==0||j==0||!(mask>>(2*(i-1)+j-1)&1)){adj[i][j+3]=adj[j+3][i]=1;baseD[i]+=81;baseD[j+3]+=81;}
 AB ab[64]={};for(int a=0;a<64;a++){ab[a].sz=__builtin_popcount(a);for(int i=0;i<6;i++)if(a>>i&1)for(int j=0;j<6;j++)if((a>>j&1)&&adj[i][j])ab[a].deg[i]++;ab[a].e=accumulate(ab[a].deg,ab[a].deg+6,0)/2;ab[a].w=ab[a].e?2:(a?1:0);}
 for(int i=0;i<20;i++)for(int j=i;j<20;j++)for(int k=j;k<20;k++)for(int l=k;l<20;l++){
  Part p[4]={ps[i],ps[j],ps[k],ps[l]};array<int,4>x,y,z;for(int u=0;u<4;u++){x[u]=p[u].x;y[u]=p[u].y;z[u]=p[u].z;}CP X=poly(x),Y=poly(y),Z=poly(z);
  int dx[64],dy[64],qx[64],qy[64],dz[64],qz[64];for(int a=0;a<64;a++){dx[a]=(ab[a].w+X.w<=5)?coeff(ab[a],X,5):-1;dy[a]=(ab[a].w+Y.w<=5)?coeff(ab[a],Y,5):-1;qx[a]=coeff(ab[a],X,4);qy[a]=coeff(ab[a],Y,4);dz[a]=(ab[a].w+Z.w<=4)?coeff(ab[a],Z,4):-1;qz[a]=coeff(ab[a],Z,3);}
  for(int a=0;a<64;a++)if(dx[a]>=0)for(int b=0;b<64;b++)if(dy[b]>=0){int c=a&b;for(int edge=0;edge<=1;edge++){
   if(edge&&dz[c]<0)continue;int dd=edge?dz[c]:0,bb=b0+dx[a]+dy[b]+dd;if(bb<730||bb>969)continue;int qq=q0+qx[a]+qy[b]+(edge?qz[c]:0);if(qq>1862)continue;int md=min(dx[a]+dd,dy[b]+dd);if(md<=0)continue;
   for(int v=0;v<6;v++){int d=baseD[v];if(a>>v&1)d+=X.e[4]+ab[a].deg[v]*X.e[3];if(b>>v&1)d+=Y.e[4]+ab[b].deg[v]*Y.e[3];if(edge&&(c>>v&1))d+=Z.e[3]+ab[c].deg[v]*Z.e[2];md=min(md,d);}
   for(int u=0;u<4;u++){int bx=ab[a].sz*X.omit[u][3]+ab[a].e*X.omit[u][2],by=ab[b].sz*Y.omit[u][3]+ab[b].e*Y.omit[u][2],bz=edge?(Z.omit[u][3]+ab[c].sz*Z.omit[u][2]+ab[c].e*Z.omit[u][1]):0;int d=27*(9-h);if(3-x[u]-y[u]+z[u])md=min(md,d);if(x[u]>z[u])md=min(md,d+bx);if(y[u]>z[u])md=min(md,d+by);if(z[u])md=min(md,d+bx+by+bz);}
   if(md>0){assert(md<=6*bb/20&&md<292);best[bb][md]=min(best[bb][md],qq);accepted++;}
  }}
 }
 cerr<<"mask "<<mask<<" cumulative "<<accepted<<"\n";
 }
 for(int b=730;b<=969;b++){for(int d=290;d>=0;d--)best[b][d]=min(best[b][d],best[b][d+1]);cout<<b;for(int d=0;d<=291;d++)cout<<" "<<best[b][d];cout<<"\n";}
}
