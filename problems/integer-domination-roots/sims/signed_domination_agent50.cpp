#include <array>
#include <iostream>
#include <map>
using namespace std;
int main(int argc,char**argv){const int n=argc==2?stoi(argv[1]):7,F=(1<<n)-1,E=n*(n-1)/2; if(n<1||n>7)return 1;array<int,7> nb{};array<int,128> u{};array<int,21> x{},y{};int k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){x[k]=i;y[k++]=j;}map<int,long long> out;
// Direct binary edge enumeration, not the author's Gray code.
for(int M=0;M<(1<<E);M++){for(int i=0;i<n;i++)nb[i]=1<<i;for(int h=0;h<E;h++)if(M>>h&1){nb[x[h]]|=1<<y[h];nb[y[h]]|=1<<x[h];}int d=0;for(int S=1;S<=F;S++){u[S]=u[S&(S-1)]|nb[__builtin_ctz((unsigned)S)];if(u[S]==F)d+=(__builtin_popcount((unsigned)S)&1)?-1:1;}out[d]++;}
for(auto [d,c]:out)cout<<d<<' '<<c<<'\n';}
