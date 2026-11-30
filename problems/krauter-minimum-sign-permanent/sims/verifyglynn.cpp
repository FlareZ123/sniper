// Direct grouped Glynn verification of a fixed sign matrix, modulo 2^256.
// For n<=45, |per(A)|*2^(n-1)<2^255, so signed residue determines exact numerator.
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <omp.h>
using V=uint64_t;using U=__uint128_t;
#ifndef ORDER
#define ORDER 38
#endif
#ifndef PAIRS
#define PAIRS 15
#endif
constexpr int N=ORDER,K=PAIRS,E=N-2*K,Odd=N%2;static_assert(N<=45&&E>=1&&K>=0&&E<16);
constexpr V pow3(int x){V r=1;while(x--)r*=3;return r;}constexpr V S=pow3(K);constexpr unsigned ES=1u<<(E-1);
constexpr int log2floor(int x){int i=0;while(x>1){x>>=1;i++;}return i;}constexpr int Exp=N-log2floor(N+1);
struct Mod256{std::array<V,4>a{};void mul(unsigned m){U t=0;for(int i=0;i<4;i++){t=(U)a[i]*m+(t>>64);a[i]=(V)t;}}void shift(int s){assert(s<64);if(s){for(int i=3;i>0;i--)a[i]=(a[i]<<s)|(a[i-1]>>(64-s));a[0]<<=s;}}void add(Mod256 x){U t=0;for(int i=0;i<4;i++){t=(U)a[i]+x.a[i]+(t>>64);a[i]=(V)t;}}void neg(){for(auto&x:a)x=~x;add({{1,0,0,0}});}bool operator==(const Mod256&x)const{return a==x.a;}};
int main(int argc,char**argv){assert(argc==2||argc==4);V start=argc==4?std::stoull(argv[2]):0,end=argc==4?std::stoull(argv[3]):S;assert(start<end&&end<=S);std::ifstream f(argv[1]);std::array<std::array<int,N>,N>A{};for(auto&r:A){std::string s;assert(bool(f>>s)&&s.size()==N);for(int j=0;j<N;j++){assert(s[j]=='+'||s[j]=='-');r[j]=s[j]=='+'?1:-1;}}std::string extra;assert(!(f>>extra));for(int i=0;i<K;i++)assert(A[2*i]==A[2*i+1]);
 std::array<std::array<int,N>,ES> extras{};for(unsigned m=0;m<ES;m++)for(int j=0;j<N;j++){int q=A[2*K][j];for(int k=1;k<E;k++)q+=((m>>(k-1)&1)?-1:1)*A[2*K+k][j];extras[m][j]=Odd?q:q/2;}
 std::array<U,N+1> lim{};for(int q=1;q<=N;q++)lim[q]=~U(0)/q;
 Mod256 total{};auto begin=std::chrono::steady_clock::now();
 #pragma omp parallel
 {Mod256 local{};int tid=omp_get_thread_num(),nt=omp_get_num_threads();V lo=start+(end-start)*tid/nt,hi=start+(end-start)*(tid+1)/nt,x=lo;
 std::array<int,K> t{};std::array<int,N>sums{};int zeros=0;constexpr int F=1+Odd;for(int k=0;k<K;k++){t[k]=x%3-1;x/=3;zeros+=t[k]==0;for(int j=0;j<N;j++)sums[j]+=F*t[k]*A[2*k][j];}
 for(V z=lo;z<hi;z++){
  for(unsigned m=0;m<ES;m++){
   U prod=1;Mod256 big{};bool large=false,neg=(zeros+__builtin_popcount(m))&1,zero=false;
   for(int j=0;j<N;j++){int q=sums[j]+extras[m][j];if(!q){zero=true;break;}if(q<0){neg=!neg;q=-q;}if(!large){if(prod<=lim[q])prod*=q;else{large=true;big={{(V)prod,(V)(prod>>64),0,0}};big.mul(q);}}else big.mul(q);}
   if(!zero){if(!large)big={{(V)prod,(V)(prod>>64),0,0}};big.shift(zeros+(!Odd));if(neg)big.neg();local.add(big);}
  }
  for(int k=0;k<K;k++){if(t[k]==1){t[k]=-1;for(int j=0;j<N;j++)sums[j]-=2*F*A[2*k][j];}else{zeros+=t[k]==-1?1:-1;t[k]++;for(int j=0;j<N;j++)sums[j]+=F*A[2*k][j];break;}}
 }
 #pragma omp critical
 {total.add(local);}
 }
 std::cerr<<"n="<<N<<" groups="<<(end-start)*ES<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";std::cout<<"residue limbs high to low:";for(int i=3;i>=0;i--)std::cout<<" "<<total.a[i];std::cout<<"\n";if(argc==4)return 0;Mod256 target{};int b=Exp+(Odd?N-1:0);target.a[b/64]=V(1)<<(b%64);if(total==target){std::cout<<"EXACT permanent +2^"<<Exp<<"\n";return 0;}target.neg();if(total==target){std::cout<<"EXACT permanent -2^"<<Exp<<"\n";return 0;}std::cout<<"NOT TARGET\n";return 1;
}
