// Exact directed coefficient certificate for the C7 omitted-pair ratio gate.
// g++ -O3 -std=c++17 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all C7Ratio114.cpp -o c7ratio
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
using U=__uint128_t;
constexpr int MAX=26,L=MAX+3;
using Poly=std::array<U,L>;
using A=std::array<Poly,7>;
struct Case{int n,d0,d1,p0,p1;};
Case cfg{};
uint64_t nodes=0,leaves=0,cols=0;
U choose(int n,int k){ U a=1;for(int j=1;j<=k;j++)a=a*(n-j+1)/j;return a; }
U powi(U x,int n){U r=1;for(int k=0;k<n;k++){assert(!x||r<=~U(0)/x);r*=x;}return r;}
void rec(const A&f,int k,int lo){
 ++nodes;
 int n=cfg.n;
 U d0=cfg.d0,d1=cfg.d1,p0=cfg.p0,p1=cfg.p1;
 if(k==n){
  ++leaves;
  for(int j=0;j<=n;j++){
   U s=0;for(int z=0;z<7;z++)s+=f[z][j];
   assert(s==choose(n,j)*powi(d0+p0,n-j)*powi(d1+p1,j));
  }
  for(int j=0;j<=n+2;j++){
   U mn=~U(0),mx=0;
   for(int z=0;z<7;z++){
    U a=d0*d0*f[z][j]+(j>=1?2*d0*d1*f[z][j-1]:0)+(j>=2?d1*d1*f[z][j-2]:0);
    U b=2*(p0*p0*f[z][j]+(j>=1?2*p0*p1*f[z][j-1]:0)+(j>=2?p1*p1*f[z][j-2]:0));
    mn=std::min(mn,a);mx=std::max(mx,b);
   }
   ++cols;
   assert(mn>=mx);
  }
  return;
 }
 for(int a=lo;a<=6;a++){
  A g{};
  for(int z=0;z<7;z++)for(int j=0;j<=k+1;j++){
   int w=(z+7-a)%7;
   g[z][j]=d0*f[z][j]+p0*f[w][j]+(j?d1*f[z][j-1]+p1*f[w][j-1]:0);
  }
  rec(g,k+1,a);
 }
}
void run(Case c){
 cfg=c;nodes=leaves=cols=0;
 // Every nonnegative coefficient and intermediate partial sum is bounded by
 // 2*(d0+d1+p0+p1)^(n+2). Check this fits uint128 before traversal.
 U bound=powi(U(c.d0+c.d1+c.p0+c.p1),c.n+2);assert(bound<=~U(0)/2);
 assert(c.n<=MAX&&c.p1*c.d0>c.p0*c.d1);
 A f{};f[0][0]=1;rec(f,0,1);
 assert(leaves==choose(c.n+5,5)&&nodes==choose(c.n+6,6)&&cols==leaves*(c.n+3));
 std::cout<<"PASS n="<<c.n<<" odds="<<c.p0<<'/'<<c.d0<<".."<<c.p1<<'/'<<c.d1<<" nodes="<<nodes<<" profiles="<<leaves<<" coefficient-columns="<<cols<<std::endl;
}
int main(){run({22,11,2,1,1});run({23,12,2,1,1});run({26,12,5,1,3});}
