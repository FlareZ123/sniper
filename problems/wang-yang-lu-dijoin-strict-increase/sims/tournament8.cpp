#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
inline int pos(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
uint32_t clique(int subset,int n){uint32_t m=0;for(int j=1;j<n;j++)if((subset>>j)&1)for(int i=0;i<j;i++)if((subset>>i)&1)m|=1u<<pos(i,j);return m;}
uint32_t src_residual(uint32_t mask,int v,int n,bool sink=false){
 int in=0;for(int i=0;i<n;i++)if(i!=v){bool bit=(mask>>pos(i,v))&1;bool inv=(i<v)?!bit:bit;if(inv^sink)in|=1<<i;}
 mask^=clique(in,n); // invert v with all in-neighbors, then remove v
 uint32_t m=0;int b=0;for(int j=1;j<n;j++)if(j!=v)for(int i=0;i<j;i++)if(i!=v){m|=((mask>>pos(i,j))&1u)<<b++;}return m;
}
int main(){const int n=7,N=1<<21;vector<uint8_t>a(N,0),b(N,0);array<int,n>p; iota(p.begin(),p.end(),0);do{uint32_t x=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(p[i]>p[j])x|=1u<<pos(i,j);a[x]=1;}while(next_permutation(p.begin(),p.end()));vector<uint32_t>cl;for(int i=0;i<(1<<n);i++)cl.push_back(clique(i,n));sort(cl.begin(),cl.end());cl.erase(unique(cl.begin(),cl.end()),cl.end());
 for(int r=0;r<2;r++){fill(b.begin(),b.end(),0);int ct=0;for(int i=0;i<N;i++)if(a[i])for(uint32_t c:cl)b[i^c]=1;swap(a,b);for(auto x:a)ct+=x;cerr<<"rank "<<r+1<<" count "<<ct<<"/"<<N<<"\n";}
 uint64_t tests=0,fails=0;for(int m=0;m<N;m++)if(!a[m]){for(int e=0;e<128;e++){
 // choose original 8-mask so eliminating vertex 7 as source gives m. In-neighbor set = complement of backward bits.
 uint32_t z=(uint32_t)m^clique(127^e,7)^((uint32_t)e<<21);++tests;
 bool good=false;for(int v=0;v<8&&!good;v++){if(a[src_residual(z,v,8)]||a[src_residual(z,v,8,true)])good=true;}
 if(!good){if(fails<10)cerr<<"bad mask "<<z<<"\n";fails++;}
 }}
 cout<<"tested "<<tests<<" failures "<<fails<<"\n";
}
