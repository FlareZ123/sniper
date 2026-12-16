// Exact grouped Ryser evaluation mod 2^192; for n<=45, n!<2^191.
// g++ -O3 -fopenmp -std=c++17 -DORDER=35 -DPAIRS=15 verify.cpp -o verify
// OMP_NUM_THREADS=4 ./verify ../resources/order35.txt
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
#include <omp.h>
using V=uint64_t;using U=__uint128_t;
#ifndef ORDER
#define ORDER 34
#endif
#ifndef PAIRS
#define PAIRS 15
#endif
constexpr int N=ORDER,K=PAIRS,E=N-2*K;static_assert(N<=45&&E>=0&&K>=0&&E<16);
constexpr V pow3(int x){V r=1;while(x--)r*=3;return r;}constexpr V S=pow3(K);constexpr unsigned ES=1u<<E;
constexpr int log2floor(int x){int i=0;while(x>1){x>>=1;i++;}return i;}constexpr int Exp=N-log2floor(N+1);
struct Mod192{
 V a=0,b=0,c=0;
 void mul(unsigned m){U t=(U)a*m;a=(V)t;t=(U)b*m+(t>>64);b=(V)t;c=c*m+(V)(t>>64);}
 void shift(int s){if(s){c=(c<<s)|(b>>(64-s));b=(b<<s)|(a>>(64-s));a<<=s;}}
 void add(Mod192 x){U t=(U)a+x.a;a=(V)t;t=(U)b+x.b+(t>>64);b=(V)t;c+=x.c+(V)(t>>64);}
 void neg(){a=~a;b=~b;c=~c;add({1,0,0});}
 bool operator==(const Mod192&x)const{return a==x.a&&b==x.b&&c==x.c;}
};
int main(int argc,char**argv){
 assert(argc==2||argc==4); V start=argc==4?std::stoull(argv[2]):0,end=argc==4?std::stoull(argv[3]):S;assert(start<end&&end<=S);std::ifstream f(argv[1]);std::array<std::array<int,N>,N>A{};
 for(auto&r:A){std::string s;assert(bool(f>>s)&&s.size()==N);for(int j=0;j<N;j++){assert(s[j]=='+'||s[j]=='-');r[j]=s[j]=='+'?1:-1;}}
 std::string extra;assert(!(f>>extra));for(int i=0;i<K;i++)assert(A[2*i]==A[2*i+1]);
 std::array<std::array<int,N>,ES> extras{};for(unsigned m=0;m<ES;m++)for(int j=0;j<N;j++)for(int k=0;k<E;k++)if(m>>k&1)extras[m][j]+=A[2*K+k][j];
 Mod192 total{};auto begin=std::chrono::steady_clock::now();
 #pragma omp parallel
 {Mod192 local{};int tid=omp_get_thread_num(),nt=omp_get_num_threads();V lo=start+(end-start)*tid/nt,hi=start+(end-start)*(tid+1)/nt,x=lo;
 std::array<int,K> t{};std::array<int,N>sums{};int ones=0;for(int k=0;k<K;k++){t[k]=x%3;x/=3;ones+=t[k]==1;for(int j=0;j<N;j++)sums[j]+=t[k]*A[2*k][j];}
 for(V z=lo;z<hi;z++){
  for(unsigned m=0;m<ES;m++){
   Mod192 prod{1,0,0};bool neg=(N+ones+__builtin_popcount(m))&1,zero=false;
   for(int j=0;j<N;j++){int q=sums[j]+extras[m][j];if(!q){zero=true;break;}if(q<0){neg=!neg;q=-q;}prod.mul(q);}
   if(!zero){prod.shift(ones);if(neg)prod.neg();local.add(prod);}
  }
  for(int k=0;k<K;k++){if(t[k]==2){t[k]=0;for(int j=0;j<N;j++)sums[j]-=2*A[2*k][j];}else{ones+=t[k]==0?1:-1;t[k]++;for(int j=0;j<N;j++)sums[j]+=A[2*k][j];break;}}
 }
 #pragma omp critical
 {total.add(local);}
 }
 std::cerr<<"n="<<N<<" groups="<<(end-start)*ES<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
 std::cout<<"residue limbs high to low: "<<total.c<<" "<<total.b<<" "<<total.a<<"\n";
 if(argc==4)return 0;Mod192 target{V(1)<<Exp,0,0};if(total==target){std::cout<<"EXACT permanent +2^"<<Exp<<"\n";return 0;}
 target.neg();if(total==target){std::cout<<"EXACT permanent -2^"<<Exp<<"\n";return 0;}std::cout<<"NOT TARGET\n";return 1;
}
