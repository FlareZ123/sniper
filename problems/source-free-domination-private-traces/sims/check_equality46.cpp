#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using Mask=uint32_t;
long long tested=0, equalities=0, minsets=0;
void check(const vector<Mask>& in) {
 const int n=in.size(); const Mask universe=(Mask(1)<<n)-1;
 for(auto x:in) if(!x) return;
 int g=n, q=0;
 vector<Mask> mins;
 for(Mask s=0; s<=universe; ++s) {
  int k=__builtin_popcount(s); if(k>g) continue;
  Mask private_mask=0; bool dom=true;
  for(int v=0;v<n;++v) if(!(s>>v&1)) {
   Mask tr=in[v]&s; if(!tr) {dom=false;break;}
   if(!(tr&(tr-1))) private_mask|=tr;
  }
  if(!dom) continue;
  if(k<g) {g=k;q=0;mins.clear();}
  q=max(q,__builtin_popcount(private_mask)); mins.push_back(s);
 }
 assert(2*q>=g); ++tested;
 vector<Mask> triangles; Mask core=0;
 for(int x=0;x<n;++x) if(__builtin_popcount(in[x])==1) {
  int y=__builtin_ctz(in[x]); if(__builtin_popcount(in[y])!=1) continue;
  int z=__builtin_ctz(in[y]); if(x==y||y==z||x==z||in[z]!=(Mask(1)<<x)) continue;
  Mask tri=(Mask(1)<<x)|(Mask(1)<<y)|(Mask(1)<<z);
  if(!(tri&core)){triangles.push_back(tri);core|=tri;}
 }
 bool eq=true;
 for(int v=0;v<n;++v) if(!(core>>v&1)) {
  int score=0; for(auto t:triangles)score+=max(0,__builtin_popcount(t&in[v])-1);
  if(score<2)eq=false;
 }
 assert(eq==(2*q==g));
 if(eq){++equalities;int k=triangles.size();assert(g==2*k&&q==k);uint64_t count=1;for(int i=0;i<k;++i)count*=3;
  assert(mins.size()==count);minsets+=count;
  for(auto s:mins){assert(!(s&~core));for(auto t:triangles)assert(__builtin_popcount(s&t)==2);}
 }
}
int main(){check({}); for(int n=1;n<=5;++n){long long a=tested,b=equalities,c=minsets;for(Mask m=0;m<(Mask(1)<<(n*(n-1)));++m){vector<Mask>in(n);int k=0;for(int v=0;v<n;++v)for(int u=0;u<n;++u)if(u!=v){if(m>>k&1)in[v]|=Mask(1)<<u;++k;}check(in);}cout<<"n="<<n<<" source-free="<<tested-a<<" equality="<<equalities-b<<" minsets="<<minsets-c<<'\n';}
 mt19937 rng(461207);long long a=tested,b=equalities,c=minsets;
 for(int t=0;t<12000;++t){int n=6+rng()%8;vector<Mask>in(n);unsigned threshold=1+rng()%100;for(int v=0;v<n;++v){for(int u=0;u<n;++u)if(u!=v&&rng()%100<threshold)in[v]|=Mask(1)<<u;if(!in[v])in[v]=Mask(1)<<((v+1)%n);}check(in);}
 cout<<"random="<<tested-a<<" equality="<<equalities-b<<" minsets="<<minsets-c<<'\n';
 a=tested;b=equalities;c=minsets;
 for(int t=0;t<5000;++t){int k=1+rng()%3,n=3*k+rng()%5;vector<Mask>in(n);for(int i=0;i<k;++i){int u=3*i;in[u]=Mask(1)<<(u+2);in[u+1]=Mask(1)<<u;in[u+2]=Mask(1)<<(u+1);}for(int v=3*k;v<n;++v){for(int u=0;u<n;++u)if(u!=v&&rng()%2)in[v]|=Mask(1)<<u;if(!in[v])in[v]=1;}check(in);}
 cout<<"planted="<<tested-a<<" equality="<<equalities-b<<" minsets="<<minsets-c<<'\n';
 cout<<"TOTAL "<<tested<<" equality="<<equalities<<" minimum sets in equality instances="<<minsets<<" PASS\n";
}
