#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=__int128_t;
const int R=9,MAXM=280,MAXP=300;
using Poly=array<int,R+1>;
int p,m,Q,root; I C[MAXM+1][R+1]; Poly F[MAXP][MAXM+1];
vector<int> ns;int64_t tested,modpass,passed;
int powmod(int x,int a){int r=1;for(;a;a>>=1,x=(int64_t)x*x%Q)if(a&1)r=(int64_t)r*x%Q;return r;}
bool prime(int x){for(int i=2;i*i<=x;i++)if(x%i==0)return false;return x>1;}
Poly mul(const Poly&a,const Poly&b){Poly c{};for(int k=0;k<=R;k++){int64_t x=0;for(int j=0;j<=k;j++)x+=(int64_t)a[j]*b[k-j];c[k]=x%Q;}return c;}
bool exact(const vector<int>& n){
 vector<vector<I>>dp(R+1,vector<I>(p));dp[0][0]=1;
 for(int l=0;l<p;l++) {vector<vector<I>>nd(R+1,vector<I>(p));for(int j=0;j<=R;j++)for(int k=0;k<=min(j,n[l]);k++)for(int x=0;x<p;x++)nd[j][(x+l*k)%p]+=dp[j-k][x]*C[n[l]][k];dp.swap(nd);}
 for(int x=1;x<p;x++)if(dp[R][0]!=dp[R][x])return false;
 return true;
}
void rec(int i,int rem,int a,int c,const Poly &f){
 if(i==p-1){if(rem>a)return;ns[i]=c+rem;tested++;
   // Common c copies contribute (1+z^p)^c, p odd.
   const Poly &g=F[i][rem];int64_t v=0;
   for(int k=0;k<=R/p;k++){int r=R-k*p;int64_t t=0;for(int j=0;j<=r;j++)t+=(int64_t)f[j]*g[r-j];v+=(int64_t)(t%Q)*(int64_t)(C[c][k]%Q);}
   if(v%Q)return;modpass++;
   if(!exact(ns))return;passed++;cout<<"sol "<<m<<" "<<p<<":";for(int n:ns)cout<<" "<<n;cout<<"\n";return;
 }
 for(int b=max(0,rem-(p-i-1)*a);b<=min(a,rem);b++) {ns[i]=c+b;rec(i+1,rem-b,a,c,mul(f,F[i][b]));}
}
int main(int argc,char**argv){
 if(argc!=3){cerr<<"m p\n";return 1;}m=stoi(argv[1]);p=stoi(argv[2]);assert(m<=MAXM&&p<=MAXP&&prime(p)&&p%2);
 C[0][0]=1;for(int n=1;n<=MAXM;n++){C[n][0]=1;for(int k=1;k<=R;k++)C[n][k]=C[n-1][k-1]+C[n-1][k];}
 Q=65520/p*p+1;while(!prime(Q))Q-=p;for(int g=2;g<Q;g++){root=powmod(g,(Q-1)/p);if(root!=1)break;}
 assert(root!=1&&powmod(root,p)==1);
 for(int l=0;l<p;l++)for(int n=0;n<=m;n++)for(int k=0;k<=R;k++)F[l][n][k]=(int64_t)(C[n][k]%Q)*powmod(root,l*k)%Q;
 ns.resize(p);tested=modpass=passed=0;
 for(int c=0;c<=m/p;c++){int M=m-p*c;ns[0]=c;for(int a=(M+p-2)/(p-1);a<=M;a++){ns[1]=c+a;rec(2,M-a,a,c,F[1][a]);}}
 cout<<"m "<<m<<" p "<<p<<" Q "<<Q<<" tested "<<tested<<" modpass "<<modpass<<" passed "<<passed<<endl;
}
