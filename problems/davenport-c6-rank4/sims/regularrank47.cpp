// Exact reduced G3 check for odd primes 5..41, conditional on regular-centres and column-rank lemmas.
// Build: g++ -O3 -std=c++17 regularrank47.cpp -o regularrank47
// Run: ./regularrank47 41
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <map>
#include <cstdlib>
using namespace std;
using V=array<int,3>; using L=array<int,11>; using M=array<L,16>;
int p,inv[500]; int id[3][3][3];
int mod(int x){x%=p;return x<0?x+p:x;}
int mul(int a,int b){return a*b%p;}
int powm(int a,int e){int r=1;for(;e;e>>=1,a=mul(a,a))if(e&1)r=mul(r,a);return r;}
V scale(V a,int x){for(int&b:a)b=mod(b*x);return a;}
V add(V a,V b){for(int i=0;i<3;i++)a[i]=mod(a[i]+b[i]);return a;}
L tri(V a,V b,V c){L z{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++)z[id[i][j][k]]=mod(z[id[i][j][k]]+a[i]*b[j]*c[k]);return z;}
int solve(M& a){int r=0;for(int j=0;j<10;j++){int t=r;while(t<16&&!a[t][j])t++;if(t==16)continue;swap(a[r],a[t]);int iv=inv[a[r][j]];for(int k=j;k<=10;k++)a[r][k]=mul(a[r][k],iv);for(int t=r+1;t<16;t++)if(a[t][j]){int z=a[t][j];for(int k=j;k<=10;k++)a[t][k]=mod(a[t][k]-z*a[r][k]);}r++;}for(int t=r;t<16;t++)if(a[t][10])return -1;return r;}
int main(int argc,char**argv){
 if(argc<2){cerr<<"Supply a prime in 5..41\n";return 1;}p=atoi(argv[1]);if(p<5||p>41){cerr<<"Out of tested range\n";return 1;}for(int i=2;i*i<=p;i++)if(p%i==0){cerr<<"Not prime\n";return 1;}
 for(int i=1;i<p;i++)inv[i]=powm(i,p-2);int r=0;for(int i=0;i<3;i++)for(int j=i;j<3;j++)for(int k=j;k<3;k++){array<int,3>a={i,j,k};do{id[a[0]][a[1]][a[2]]=r;}while(next_permutation(a.begin(),a.end()));r++;}
long long geom=0,cases=0,surv=0;map<int,long long> hist;int verbose=argc>2?atoi(argv[2]):0;
for(int x=1;x<p-1;x++)for(int y=x+1;y<p-1;y++)for(int z=y+1;z<p-1;z++){
 if((x+y)%p==0||(x+z)%p==0||(y+z)%p==0)continue;V X={x,y,z};V h={mod(1+y+z),mod(1+z+x),mod(1+x+y)};int H=mod(1+x+y+z);if(!H||!h[0]||!h[1]||!h[2])continue;geom++;
 V E[3]={{1,0,0},{0,1,0},{0,0,1}};V C[3][2],D[3][2];int U[3],W[3];
 for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;U[i]=mod(2*h[i]*X[j]*X[k]*inv[mod((1+X[j])*(1+X[k])*(X[j]+X[k]))]);W[i]=mod(2*X[j]*X[k]*h[j]*h[k]%p*inv[mod((X[k]-X[j])*(1+X[i])*H)]);C[i][0]=scale(add(add(X,E[j]),E[k]),U[i]);C[i][1]=scale(add(E[j],scale(E[k],p-1)),W[i]);D[i][0]=E[i];D[i][1]=add(E[i],X);}
 M base{}; for(int b=0;b<4;b++){int m=b<<1;L t=tri(C[0][m&1],C[1][m>>1&1],C[2][m>>2&1]);L s=tri(C[0][1-(m&1)],C[1][1-(m>>1&1)],C[2][1-(m>>2&1)]);for(int k=0;k<10;k++)base[b][k]=mod(t[k]+s[k]);base[b][10]=2;}
 L blocks[3][4][2];for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;for(int b=0;b<4;b++){blocks[i][b][0]=tri(C[i][0],D[j][b&1],D[k][b>>1]);blocks[i][b][1]=tri(C[i][1],D[j][1-(b&1)],D[k][1-(b>>1)]);}}
 for(int a=1;a<=(p-1)/2;a++)for(int b=1;b<p;b++)for(int c=1;c<p;c++){V rho={a,b,c};if(mod(1+h[0]*b*c+h[1]*a*c+h[2]*a*b)!=0 || mod((1+x)*a+(1+y)*b+(1+z)*c+H*a*b*c)!=0)continue; M mat=base;int row=4;for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;for(int t=0;t<4;t++){int m=mul((t&1)?rho[j]:1,(t&2)?rho[k]:1),n=mul((t&1)?1:rho[j],(t&2)?1:rho[k]);for(int l=0;l<10;l++)mat[row][l]=mod(m*blocks[i][t][0][l]+n*blocks[i][t][1][l]);row++;}}
 cases++;int rr=solve(mat);if(rr<0)continue;surv++;hist[rr]++;if(verbose&&surv<=verbose)cout<<"x="<<x<<","<<y<<","<<z<<" rho="<<a<<","<<b<<","<<c<<" rank="<<rr<<"\n";
 }
}
cout<<"p="<<p<<" geom="<<geom<<" cases="<<cases<<" G3 survivors="<<surv<<" hist=";for(auto [k,v]:hist)cout<<k<<":"<<v<<",";cout<<"\n";
}
