// Diagnostic only: particle approximation of conditional hazard. Not a proof.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
struct Q{uint32_t occ=0;std::array<unsigned char,12> q{};int R=0;};
int main(){
 constexpr int n=22,N=300000,H=90;std::mt19937 rng(832026);uint32_t full=(1u<<n)-1;
 for(int t:{10,11}){
   std::vector<Q> q(N),r(N);std::vector<int> cum(N);
   for(int m=0;m<H;m++){
     int total=0;long long hazard=0;
     for(int i=0;i<N;i++){q[i].R=__builtin_ctz(full^q[i].occ);hazard+=q[i].R;total+=n-q[i].R;cum[i]=total;}
     if(m>=20&&m%5==0)std::cout<<"t="<<t<<" m="<<m<<" hazard_estimate="<<double(hazard)/N<<std::endl;
     std::uniform_int_distribution<int> u(0,total-1);
     for(int i=0;i<N;i++){
       int j=std::upper_bound(cum.begin(),cum.end(),u(rng))-cum.begin();r[i]=q[j];
       std::uniform_int_distribution<int> a(q[j].R,n-1);int x=a(rng);
       uint32_t holes=(full^r[i].occ)&((1u<<(x+1))-1);int y=31-__builtin_clz(holes);
       r[i].occ|=1u<<y;
       if(m>=t){r[i].occ^=1u<<r[i].q[0];for(int z=0;z<t-1;z++)r[i].q[z]=r[i].q[z+1];r[i].q[t-1]=y;}
       else r[i].q[m]=y;
     }
     q.swap(r);
   }
 }
}
