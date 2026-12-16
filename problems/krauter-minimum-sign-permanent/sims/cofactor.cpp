#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <random>
#include <omp.h>
using U=__uint128_t;using V=uint64_t;
#ifndef ORDER
#define ORDER 34
#endif
constexpr int N=ORDER,M=N-2,P=N*(N-1)/2,Odd=M%2;
#ifndef PAIRS
#define PAIRS ((ORDER-2)/2)
#endif
constexpr int K=PAIRS,E=M-2*K;constexpr int ES=E>0?(1<<(E-1)):1;
constexpr V pow3(int x){V r=1;while(x--)r*=3;return r;}constexpr V S=pow3(K)*ES;
constexpr int log2floor(int x){int i=0;while(x>1){x>>=1;i++;}return i;}constexpr int shift=M-log2floor(M+1)+(Odd?M-1:(E? -1:0));constexpr int W=(128-shift<64?128-shift:64);
constexpr int id(int i,int j){return i*(2*N-i-1)/2+j-i-1;}
using Rows=std::array<std::array<int,N>,K+E>;
Rows make_rows(V seed){std::mt19937_64 rng(seed);Rows a{};for(int i=0;i<K+E;i++)for(auto&x:a[i])x=(i==K?1:((rng()&1)?1:-1));return a;}
std::array<U,2*N+1> inv{};
void init_inv(){for(int q=-N;q<=N;q++)if(q%2){U x=1,b=(U)q;for(int i=0;i<7;i++)x*=2-b*x;assert(x*b==1);inv[q+N]=x;}}
std::array<U,P> calculate(const Rows&a,V start,V end){std::array<U,P> sum{};
#pragma omp parallel
 {
 std::array<U,P> local{};
 int nt=omp_get_num_threads(),tid=omp_get_thread_num();V lo=start+(end-start)*tid/nt,hi=start+(end-start)*(tid+1)/nt,x=lo;
 std::array<int,K> t{};std::array<int,N> q{};q.fill(0);int zero=0;constexpr int F=1+Odd;
 unsigned mask=x%ES;x/=ES;
 auto offset=[&](unsigned mask,int j){int v=E?1:0;for(int i=1;i<E;i++)v+=((mask>>(i-1)&1)?-1:1)*a[K+i][j];return Odd?v:v/2;};
 for(int j=0;j<N;j++)q[j]=offset(mask,j);
 for(int k=0;k<K;k++){t[k]=x%3-1;x/=3;zero+=t[k]==0;for(int j=0;j<N;j++)q[j]+=F*t[k]*a[k][j];}
 for(V z=lo;z<hi;z++){
  if constexpr(Odd){U prod=1;std::array<U,N>w{};for(int j=0;j<N;j++){prod*=(U)q[j];w[j]=inv[q[j]+N];}prod<<=zero;if((zero+__builtin_popcount(mask))&1)prod=-prod;int idx=0;for(int i=0;i<N;i++){U h=prod*w[i];for(int j=i+1;j<N;j++)local[idx++]+=h*w[j];}}
  else {
   int zeros=0,zs[2];for(int j=0;j<N;j++)if(q[j]==0){if(zeros<2)zs[zeros]=j;zeros++;}
   if(zeros<=2){U prod=1;std::array<U,N>w{};std::array<int,N>v{};int exp=zero;
    for(int j=0;j<N;j++)if(q[j]){int b=q[j];int a=__builtin_ctz((unsigned)(b<0?-b:b));b/=1<<a;v[j]=a;exp+=a;prod*=(U)b;w[j]=inv[b+N];}if((zero+__builtin_popcount(mask))&1)prod=-prod;
    if(zeros==2){if(exp<128)local[id(zs[0],zs[1])]+=prod<<exp;}
    else if(zeros==1){int i=zs[0];for(int j=0;j<N;j++)if(j!=i&&exp-v[j]<128){local[id(std::min(i,j),std::max(i,j))]+=(prod*w[j])<<(exp-v[j]);}}
    else if(exp<128){int idx=0;for(int i=0;i<N;i++){U h=prod*w[i];for(int j=i+1;j<N;j++)local[idx++]+=(h*w[j])<<(exp-v[i]-v[j]);}}
    else {int idx=0;for(int i=0;i<N;i++){U h=prod*w[i];for(int j=i+1;j<N;j++){if(exp-v[i]-v[j]<128)local[idx]+=(h*w[j])<<(exp-v[i]-v[j]);idx++;}}}
   }
  }
  unsigned next=(mask+1)%ES;
 if constexpr(ES>1){for(int j=0;j<N;j++)q[j]+=offset(next,j)-offset(mask,j);}
 mask=next;
 if(mask==0)for(int k=0;k<K;k++){if(t[k]==1){t[k]=-1;for(int j=0;j<N;j++)q[j]-=2*F*a[k][j];}else{zero+=t[k]==-1?1:-1;t[k]++;for(int j=0;j<N;j++)q[j]+=F*a[k][j];break;}}
 }
 #pragma omp critical
 {for(int i=0;i<P;i++)sum[i]+=local[i];}
 }
 return sum;
}
int main(int argc,char**argv){assert(argc==5);V seed=std::stoull(argv[1]),lo=std::stoull(argv[2]),hi=std::stoull(argv[3]);assert(lo<hi&&hi<=S);init_inv();auto a=make_rows(seed);auto t=std::chrono::steady_clock::now();auto c=calculate(a,lo,hi);std::cerr<<"n="<<N<<" states="<<S<<" shift="<<shift<<" W="<<W<<" elapsed="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<"\n";std::ofstream f(argv[4]);for(auto x:c)f<<(V)(x>>64)<<" "<<(V)x<<"\n";if(lo==0&&hi==S){for(auto x:c)assert((x&((U(1)<<shift)-1))==0);std::ofstream m(std::string(argv[4])+".base");for(int i=0;i<K+E;i++)for(int k=0;k<(i<K?2:1);k++){for(int x:a[i])m<<(x==1?'+':'-');m<<"\n";}}}
