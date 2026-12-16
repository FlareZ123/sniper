// Exhaustive mod-2 disjoint-support kernel census for the prime extension.
// Compile: g++ -O3 -std=c++17 equal_arm_prime_supports_agent18.cpp -o /tmp/equal-arm-prime
// Run: /tmp/equal-arm-prime 28 30 (checks k=28,30; M=29,31).
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
using U=std::uint64_t;
int main(int argc,char **argv){
  int lo=argc>1?std::atoi(argv[1]):28, hi=argc>2?std::atoi(argv[2]):30;
  for(int k=lo;k<=hi;++k){
    if(k!=28 && k!=30)continue;
    assert(2*k+1<64);
    U C[32][32]{};
    for(int i=1;i<=k;++i)for(int j=i+1;j<=k;++j){
      U w=0;
      for(int a=0;a<i;++a)for(int b=0;b<=k-j;++b){
        w^=U(1)<<(j-i+1+a+b);
        w^=U(1)<<(j+1+a+b);
        w^=U(1)<<(j+2+a+b);
      }
      C[i-1][j-1]=C[j-1][i-1]=w;
    }
    U cols[32]{},old=0,all=(U(1)<<k)-1,numbad=0,numpartial=0,numsol=0,maxnull=0;
    for(U m=1;m<=all;++m){
      U u=m^(m>>1); int bit=__builtin_ctzll(u^old);old=u;
      for(int j=0;j<k;++j)cols[j]^=C[bit][j];
      if(u==all)continue;
      U piv[64]{},vec[64]{},basis[32]{};int d=0;
      for(U vv=all^u;vv;vv&=vv-1){
        int j=__builtin_ctzll(vv);U x=cols[j],v=U(1)<<j;
        while(x){int h=63-__builtin_clzll(x);if(!piv[h]){piv[h]=x;vec[h]=v;break;}x^=piv[h];v^=vec[h];}
        if(!x)basis[d++]=v;
      }
      if(d){
        ++numbad;if(U(d)>maxnull)maxnull=d;numsol+=(U(1)<<d)-1;
        U v=0;
        for(U a=1;a<(U(1)<<d);++a){
          v^=basis[__builtin_ctzll(a)];
          if((u|v)!=all)++numpartial;
          if(u<v)std::cout<<"C "<<k<<" "<<u<<" "<<v<<" "<<((u|v)==all)<<"\n";
        }
      }
    }
    std::cout<<"S "<<k<<" "<<numbad<<" "<<numsol<<" "<<numpartial<<" "<<maxnull<<"\n"<<std::flush;
  }
}
