#include <iostream>
#include <vector>
#include <array>
#include <cstdlib>
using namespace std;using ll=long long;using Poly=array<ll,5>;using V=array<int,4>;
Poly coefficients(ll k,ll r,int kind){
 if(kind==2){ll d=r;return {2*(d+3),2*(d*d+d*k+3*d+6*k),(d+k)*(d*d+d*k+4*d+9*k+3),2*k*(d+k+1)*(2*d+2*k+1),k*(d+k)*(d+k+1)*(d+k+2)};}
 if(kind==0)return {(r+1)*(r+2),2*(r+1)*(4*k+r+2),4*k*k*r+12*k*k+4*k*r*r+8*k*r+12*k+r*r+3*r+2,4*k*(k+1)*(2*k+2*r+1),2*k*(k+1)*(k+r)*(k+r+1)};
 return {2*(r+1)*(r+2),2*(r+1)*(6*k+r+2),2*k*(2*k*r+7*k+2*r*r+2*r+5),2*k*(k+1)*(4*k+4*r+1),2*k*(k+1)*(k+r)*(k+r+1)};
}
int mod(int x,int p){x%=p;return x<0?x+p:x;}
V mul(const V&a,const V&b,const V&f,int p){int c[7]={};for(int i=0;i<4;i++)for(int j=0;j<4;j++)c[i+j]+=a[i]*b[j];for(int i=6;i>=4;i--){int v=mod(c[i],p);for(int j=0;j<4;j++)c[i-4+j]-=v*f[j];}V o;for(int i=0;i<4;i++)o[i]=mod(c[i],p);return o;}
bool reducible(const V&f,int p,const vector<int>&inv){V x={0,1,0,0},a={1,0,0,0};int n=p*p;while(n){if(n&1)a=mul(a,x,f,p);x=mul(x,x,f,p);n>>=1;}a[1]=mod(a[1]-1,p);array<int,5> A={f[0],f[1],f[2],f[3],1},B={a[0],a[1],a[2],a[3],0};int da=4,db=3;while(db>=0&&B[db]==0)db--;while(db>=0){for(int i=da;i>=db;i--){int q=A[i]*inv[B[db]]%p;for(int j=0;j<=db;j++)A[i-db+j]=mod(A[i-db+j]-q*B[j],p);}da=db-1;while(da>=0&&A[da]==0)da--;swap(A,B);swap(da,db);}return da>=1;}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):1000,P=argc>2?atoi(argv[2]):251;if(N>10000||P>251||N<2||P<2)return 2;vector<int> ps;for(int p=2;p<=P;p++){bool prime=1;for(int d=2;d*d<=p;d++)if(p%d==0)prime=0;if(prime)ps.push_back(p);}vector<vector<unsigned char>> allow[3];
 for(int p:ps){vector<int> inv(p);for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;
 for(int kind=0;kind<3;kind++){vector<unsigned char> m(p*p);for(int k=0;k<p;k++)for(int r=0;r<p;r++){Poly c=coefficients(k,r,kind);int l=c[0]%p;if(!l)m[k*p+r]=1;else{V f;for(int j=0;j<4;j++)f[j]=c[4-j]%p*inv[l]%p;m[k*p+r]=reducible(f,p,inv);}}allow[kind].push_back(move(m));}}
 for(int kind=0;kind<3;kind++){ll count=0;for(int k=1;k<=N;k++){for(int r=(kind==2?1:2);r<=N;r++){bool good=1;for(int i=0;i<(int)ps.size();i++){int p=ps[i];if(!allow[kind][i][(k%p)*p+r%p]){good=0;break;}}if(good){cout<<kind<<' '<<k<<' '<<r<<'\n';count++;}}}cerr<<"kind "<<kind<<" survivors "<<count<<'\n';}
}
