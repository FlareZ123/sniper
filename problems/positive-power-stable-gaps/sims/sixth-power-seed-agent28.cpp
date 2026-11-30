// Reproducible exact interval and small unstable-offset certificate.
// g++ -O3 -std=c++17 -fopenmp sixth-power-seed-agent28.cpp -o seed6
// OMP_NUM_THREADS=5 ./seed6
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using U=uint64_t;
U pow6(U x){U t=x*x*x;return t*t;}
void small(){
 constexpr int N=2000000, INF=1000000000;
 std::vector<int>d(N+1,INF);d[0]=0;
 for(int b=2;pow6(b)-1<=N;++b){int c=pow6(b)-1;for(int s=c;s<=N;++s)d[s]=std::min(d[s],d[s-c]+1);}
 int F=0,G=0,maxd=0,extra=0,tail=0;
 for(int s=0;s<=N;++s){
  int j=(7-s%7)%7,v=s-j*117648;
  int c=v>=0?2*(v/7)%9:0;
  int n=v-728*c;
  bool member=n>=0;
  assert(!member||n%63==0);
  assert(member==(d[s]<INF));
  if(!member){F=s;++G;continue;}
  int a=n/63;maxd=std::max(maxd,d[s]);
  if(a<=64)assert(d[s]==j+c+a);
  else if(d[s]>55){assert(s==730486&&d[s]==56);++extra;}
  if(s>=774712)tail=std::max(tail,d[s]);
 }
 assert(F==711649&&G==355825&&maxd==78&&extra==1&&tail==38);
 std::cout<<"PASS small: F="<<F<<" G="<<G<<" max="<<maxd<<" extra="<<extra<<" tail="<<tail<<std::endl;
}
int main(){
 small();
 constexpr U N=10000000000ULL,L=6720291839ULL;
 const size_t W=N/64+1;std::vector<U> v(W),w(W);v[0]=1;
 std::vector<U> coins;for(U b=2;pow6(b)-1<=N;++b)coins.push_back(pow6(b)-1);
 for(int j=1;j<=15;++j){
  w=v;
  for(U c:coins){const size_t q=c/64;const unsigned r=c%64;
   if(!r){
    #pragma omp parallel for schedule(static)
    for(size_t i=q;i<W;++i)w[i]|=v[i-q];
   }else{
    w[q]|=v[0]<<r;
    #pragma omp parallel for schedule(static)
    for(size_t i=q+1;i<W;++i)w[i]|=(v[i-q]<<r)|(v[i-q-1]>>(64-r));
   }
  }
  if(N%64!=63)w.back()&=((U(1)<<(N%64+1))-1);
  v.swap(w);
 }
 // Verify every bit of the claimed interval (including endpoints).
 assert((v[L/64]>>(L%64))==(~U(0)>>(L%64)));
 for(size_t i=L/64+1;i<N/64;++i)assert(v[i]==~U(0));
 assert(v[N/64]==((U(1)<<(N%64+1))-1));
 std::cout<<"PASS seed: ["<<L<<","<<N<<"] in at most 15 shifted powers; width "<<N-L+1<<std::endl;
}
