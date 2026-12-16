// Exhaustive diagnostics for capped cyclic-kernel transversal inequality.
// q=h=4; cyclic and split presentations. g%q is the quotient label.
// Compile: g++ -O3 -std=c++17 -Wall -Wextra CyclicTransversal25.cpp -o check
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
int main(){
 constexpr int q=4,h=4,n=q*h; constexpr U N=1u<<n;
 for(int split=0;split<2;++split){
  vector<vector<U>> tr(n,vector<U>(N));
  for(int g=0;g<n;++g)for(U s=1;s<N;++s){
   int a=__builtin_ctz(s);
   int b=split?((a%q+g%q)%q+q*((a/q+g/q)%h)):(a+g)%n;
   tr[g][s]=tr[g][s&(s-1)]|(1u<<b);
  }
  vector<U> fib(q);
  for(int g=0;g<n;++g)fib[g%q]|=1u<<g;
  vector<U> Bs{0};
  for(int x=0;x<q;++x){int z=Bs.size();for(int i=0;i<h;++i)for(int j=0;j<z;++j)Bs.push_back(Bs[j]|(1u<<(x+i*q)));}
  Bs.erase(Bs.begin());
  long long tests=0,fails=0;
  for(U A=1;A<N;++A){
   bool full=true;for(U f:fib)if(!(A&f)){full=false;break;}if(!full)continue;
   for(U B:Bs){
    U D=0;for(U b=B;b&&D!=N-1;b&=b-1)D|=tr[__builtin_ctz(b)][A];
    if(D==N-1)continue;
    bool ap=true;for(int g=1;g<n;++g)if(tr[g][D]==D){ap=false;break;}
    if(!ap)continue;
    ++tests;int c=h;for(U f:fib)c=min(c,__builtin_popcount(f&D));
    int lhs=0,rhs=__builtin_popcount(B)-1;
    for(U f:fib){lhs+=min(c+1,__builtin_popcount(f&D));rhs+=min(c,__builtin_popcount(f&A));}
    if(lhs<rhs)++fails;
   }
  }
  cout<<"split="<<split<<" aperiodic="<<tests<<" failures="<<fails<<endl;
  assert(tests==(split?18041088:20563712));assert(fails==0);
 }
}
