// Exhaustive C_13 x C_4 lifts of the exact C_13 x C_2 marginal patterns for m=18,r=9.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
const int P=13,R=9,M=18,QMOD=65521; // QMOD-1 divisible by 52.
using Poly=array<int,R+1>; using Counts=array<int,P>;
int C[M+1][R+1],D[P][P]; int root,ip,iq;
Counts ns,bs,es,os;int64_t n_patterns=0,n_parity=0,n_candidates=0,n_modpass=0,n_exactpass=0;
int powmod(int x,int a){int r=1;for(;a;a>>=1,x=(int64_t)x*x%QMOD)if(a&1)r=(int64_t)r*x%QMOD;return r;}
Poly mul(const Poly&a,const Poly&b){Poly c{};for(int k=0;k<=R;k++){int64_t x=0;for(int j=0;j<=k;j++)x+=(int64_t)a[j]*b[k-j];c[k]=x%QMOD;}return c;}
Poly ff[P][4][M+1];
vector<int> counts(const Counts& n,int r){
 int dp[R+1][P]={};dp[0][0]=1;
 for(int x=0;x<P;x++)for(int k=r;k>=1;k--)for(int j=1;j<=min(n[x],k);j++)for(int y=0;y<P;y++)dp[k][(y+j*x)%P]+=C[n[x]][j]*dp[k-j][y];
 return vector<int>(dp[r],dp[r]+P);
}
bool exact(){int dp[R+1][P][4]={};dp[0][0][0]=1;for(int x=0;x<P;x++){
 int n[4]={ns[x]-bs[x]-es[x],bs[x]-os[x],es[x],os[x]};
 for(int a=0;a<4;a++)for(int k=R;k>=1;k--)for(int j=1;j<=min(n[a],k);j++)for(int y=0;y<P;y++)for(int t=0;t<4;t++)dp[k][(y+j*x)%P][(t+j*a)%4]+=C[n[a]][j]*dp[k-j][y][t];
 }for(int y=0;y<P;y++)for(int t=0;t<4;t++)if(dp[R][y][t]!=C[M][R]/(4*P))return false;return true;
}
struct Option{int e,o;Poly f;};
vector<Option> options[P][2];int suffix_e[P+1],suffix_o[P+1];
void rec(int x,int mask,int e,int o,const Poly& f){
 if(e<0||o<0||e>suffix_e[x]||o>suffix_o[x])return;
 if(x==P){assert(!e&&!o);n_candidates++;if(f[R])return;n_modpass++;if(!exact())return;n_exactpass++;
   cout<<"EXACT PASS:"; for(int a:ns)cout<<" "<<a; cout<<" ;"; for(int a:bs)cout<<" "<<a; cout<<" ;"; for(int a:es)cout<<" "<<a; cout<<" ;"; for(int a:os)cout<<" "<<a; cout<<endl;return;}
 for(const auto&a:options[x][(mask>>x)&1])if(a.e<=e&&a.o<=o){es[x]=a.e;os[x]=a.o;rec(x+1,mask,e-a.e,o-a.o,mul(f,a.f));}
}
void run(){n_patterns++;int b=0;for(int x:bs)b+=x;assert(b==3||b==7);
 for(int x=0;x<P;x++){for(int y=0;y<P;y++)D[y][x]=0;if(!ns[x])continue;auto n=ns;n[x]--;auto v=counts(n,R-1);for(int y=0;y<P;y++)D[y][x]=v[(y-x+P)%P];}
 // For every y, sum of all C4 coordinates of the r-sets of p-sum y equals
 // (binom(18,9)/(4P))*(0+1+2+3) = 2 (mod 4).
 vector<int> mat;for(int y=0;y<P;y++){int z=0,a=0;for(int x=0;x<P;x++){z+=D[y][x]*bs[x];a|=(D[y][x]&1)<<x;}assert(z%2==0);int rhs=((2-z)/2%2+2)%2;mat.push_back(a|(rhs<<P));}
 // RREF on GF2 augmented system.
 vector<int> piv;int k=0;for(int x=0;x<P;x++){int y=k;while(y<P&&!(mat[y]&(1<<x)))y++;if(y==P)continue;swap(mat[k],mat[y]);for(y=0;y<P;y++)if(y!=k&&(mat[y]&(1<<x)))mat[y]^=mat[k];piv.push_back(x);k++;}
 for(int y=k;y<P;y++)if(mat[y]&(1<<P))return;
 vector<int> free;for(int x=0;x<P;x++)if(find(piv.begin(),piv.end(),x)==piv.end())free.push_back(x);
 suffix_e[P]=suffix_o[P]=0;for(int x=P-1;x>=0;x--){suffix_e[x]=suffix_e[x+1]+ns[x]-bs[x];suffix_o[x]=suffix_o[x+1]+bs[x];for(int parity=0;parity<2;parity++)options[x][parity].clear();
  for(int e=0;e<=ns[x]-bs[x];e++)for(int o=0;o<=bs[x];o++){
   Poly f=mul(mul(ff[x][0][ns[x]-bs[x]-e],ff[x][1][bs[x]-o]),mul(ff[x][2][e],ff[x][3][o]));options[x][(e+o)&1].push_back({e,o,f});}}
 Poly one{};one[0]=1;int e0=(M-b)/2,o0=b/2;
 for(int u=0;u<(1<<free.size());u++){int mask=0;for(unsigned i=0;i<free.size();i++)mask|=((u>>i)&1)<<free[i];for(int i=0;i<k;i++){int rhs=(mat[i]>>P)&1;int v=rhs^(__builtin_popcount((mat[i]&((1<<P)-1))&mask)&1);mask|=v<<piv[i];}
  bool ok=true;for(int x=0;x<P;x++)if(options[x][(mask>>x)&1].empty()){ok=false;break;}if(!ok)continue;n_parity++;
  for(int e=e0;e<=e0+1;e++)for(int o=o0;o<=o0+1;o++)rec(0,mask,e,o,one);
 }
}
int main(){C[0][0]=1;for(int n=1;n<=M;n++){C[n][0]=1;for(int k=1;k<=R;k++)C[n][k]=C[n-1][k-1]+C[n-1][k];}
 for(int g=2;g<QMOD;g++){root=powmod(g,(QMOD-1)/(4*P));if(powmod(root,2*P)!=1&&powmod(root,4)!=1)break;}
 assert(powmod(root,4*P)==1);ip=powmod(root,4);iq=powmod(root,P);assert(powmod(ip,P)==1&&ip!=1&&powmod(iq,2)==QMOD-1);
 for(int x=0;x<P;x++)for(int a=0;a<4;a++)for(int n=0;n<=M;n++)for(int k=0;k<=R;k++)ff[x][a][n][k]=(int64_t)C[n][k]*powmod(ip,x*k)%QMOD*powmod(iq,a*k)%QMOD;
 while(cin>>ns[0]){for(int i=1;i<P;i++)cin>>ns[i];for(int i=0;i<P;i++)cin>>bs[i];run();}
 cout<<"patterns "<<n_patterns<<" parity_masks "<<n_parity<<" candidates "<<n_candidates<<" modpass "<<n_modpass<<" exactpass "<<n_exactpass<<endl;
}
