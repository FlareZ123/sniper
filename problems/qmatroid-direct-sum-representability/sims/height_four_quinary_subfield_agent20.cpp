#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
constexpr int q=5,S=125;
int A[S][S],M[S][S],neg[S],inv[S],fq[S],fq2[S],norm[S];
int mod(int a){a%=q;return a<0?a+q:a;}
int enc(int a,int b,int c){return mod(a)+q*mod(b)+q*q*mod(c);}
int add(int a,int b){return enc(a%q+b%q,a/q%q+b/q%q,a/q/q+b/q/q);}
int mul(int a,int b){int x[3]={a%q,a/q%q,a/q/q},y[3]={b%q,b/q%q,b/q/q},t[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)t[i+j]+=x[i]*y[j]; // z^3+z^2+1
for(int i=4;i>=3;i--){t[i-3]-=t[i];t[i-1]-=t[i];}return enc(t[0],t[1],t[2]);}
int power(int a,int n){int z=1;while(n){if(n&1)z=M[z][a];a=M[a][a];n>>=1;}return z;}
int sub(int a,int b){return A[a][neg[b]];}
bool irreducible(int r0,int r1,int r2){for(int x=0;x<S;x++){int xx=M[x][x],xxx=M[xx][x];if(xxx==A[r0][A[M[r1][x]][M[r2][xx]]])return false;}return true;}
int main(){for(int a=0;a<S;a++)for(int b=0;b<S;b++){A[a][b]=add(a,b);M[a][b]=mul(a,b);}for(int a=0;a<S;a++){neg[a]=enc(-a%q,-(a/q%q),-(a/q/q));inv[a]=power(a,S-2);fq[a]=power(a,q);fq2[a]=power(a,q*q);norm[a]=power(a,31);assert(norm[a]<q);if(a)assert(M[a][inv[a]]==1);}
vector<pair<int,int>> graphs;for(int c=0;c<S;c++)if(norm[c]!=1)graphs.push_back({1,c});graphs.push_back({0,1});
int count=0,surv=0;long long triples=0,pass=0,irred=0;
for(auto [b,c]:graphs){array<int,S> f{};for(int x=0;x<S;x++)f[x]=A[M[b][fq[x]]][M[c][fq2[x]]];array<bool,S> ratio{},badk{};for(int y=1;y<S;y++)ratio[M[f[y]][inv[y]]]=true;int nr=0;for(bool z:ratio)nr+=z;assert(nr==31);
for(int z=0;z<S;z++)if(ratio[z])for(int x=0;x<S;x++)badk[sub(sub(M[x][z],f[x]),M[z][z])]=true;
count++;
for(int k=0;k<S;k++)if(!badk[k]){surv++;cout<<"graph b="<<b<<" c="<<c<<" k="<<k<<endl;for(int r2=0;r2<S;r2++){int X[S],Y[S];for(int x=0;x<S;x++){int a0=A[f[x]][k],xx=A[x][r2];X[x]=M[a0][xx];Y[x]=sub(M[x][xx],a0);}for(int r0=0;r0<S;r0++)for(int r1=0;r1<S;r1++){triples++;bool good=true;for(int x=0;x<S;x++){int L=sub(X[x],r0),D=sub(r1,Y[x]);if(D?ratio[M[neg[L]][inv[D]]]:L==0){good=false;break;}}if(!good)continue;pass++;bool irr=irreducible(r0,r1,r2);irred+=irr;cout<<"triple "<<r0<<" "<<r1<<" "<<r2<<" irr="<<irr<<endl;if(irr){cout<<"FOUND"<<endl;return 0;}}}}}
cout<<"graphs="<<count<<" surviving_k="<<surv<<" triples="<<triples<<" passing="<<pass<<" irreducible="<<irred<<endl;}
