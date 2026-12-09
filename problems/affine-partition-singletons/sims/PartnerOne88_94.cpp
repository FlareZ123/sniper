#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int p=11;int pw[p][5],a[p],b[p],inv[p],y[p],pairs[p][p][2];
long long choices=0,quadok=0,pairsok=0,momentok=0,valid=0;
int mod(int x){x%=p;return x<0?x+p:x;}
void rec(int x,int s2,int s3){
 if(x==9){++choices;
  // solve a[9]*y9+a[10]*y10=-s2, b[9]*y9+b[10]*y10=-s3.
  int den=inv[mod(a[9]*b[10]-a[10]*b[9])];
  y[9]=mod((-s2*b[10]+a[10]*s3)*den);y[10]=mod((-a[9]*s3+s2*b[9])*den);
  int ck=0;for(int u=2;u<p;++u)ck+=a[u]*pw[y[u]][2];if(ck%p)return;++quadok;
  int sums[5][2]={};for(int u=2;u<p;++u)for(int j=1;j<=4;++j){int k=pw[y[u]][j];sums[j][0]+=k;sums[j][1]+=u*k;}
  int S0=mod(sums[1][1]-sums[1][0]),S1=mod(-sums[1][1]),Q0=mod(sums[2][1]-sums[2][0]),Q1=mod(-sums[2][1]);
  int u0=pairs[S0][Q0][0],v0=pairs[S0][Q0][1],u1=pairs[S1][Q1][0],v1=pairs[S1][Q1][1];if(u0<0||u1<0)return;++pairsok;
  if(mod(sums[3][1]+pw[u1][3]+pw[v1][3])||mod(sums[3][0]+pw[u0][3]+pw[v0][3]+pw[u1][3]+pw[v1][3])||mod(sums[4][0]+pw[u0][4]+pw[v0][4]+pw[u1][4]+pw[v1][4]))return;++momentok;
  int pts[13]={u0,v0,11+u1,11+v1};for(int i=2;i<p;++i)pts[i+2]=11*i+y[i];
  for(int d=0;d<12;++d){int cnt[p]={};for(int P:pts){int u=d==11?P%11:(P/11+d*(P%11))%11;if(++cnt[u]>8)return;}}
  ++valid;for(int i=0;i<13;++i){if(i)cout<<' ';cout<<pts[i];}cout<<'\n';return;
 }
 for(int z=0;z<p;++z){y[x]=z;rec(x+1,s2+a[x]*z,s3+b[x]*z);}
}
int main(){for(int i=0;i<p;++i){pw[i][0]=1;for(int j=1;j<=4;++j)pw[i][j]=pw[i][j-1]*i%p;a[i]=mod(i*i-i);b[i]=mod(i*i*i-i);for(int j=1;j<p;++j)if(i*j%p==1)inv[i]=j;for(int j=0;j<p;++j)pairs[i][j][0]=-1;}
 for(int u=0;u<p;++u)for(int v=u+1;v<p;++v){int s=(u+v)%p,q=(pw[u][2]+pw[v][2])%p;if(pairs[s][q][0]>=0)return 2;pairs[s][q][0]=u;pairs[s][q][1]=v;}
 rec(2,0,0);cerr<<"choices="<<choices<<" quad="<<quadok<<" pairs="<<pairsok<<" moments="<<momentok<<" valid="<<valid<<'\n';}
