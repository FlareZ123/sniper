// Independent grouped Ryser formula, mod 2^128; |per(A)| <= 33! < 2^127.
// g++ -O3 -fopenmp -std=c++17 verify33.cpp -o verify33
// OMP_NUM_THREADS=4 ./verify33 ../resources/order33.txt
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <chrono>
#include <omp.h>
using U=__uint128_t;
constexpr int N=33,K=15,S=14348907;
int main(int argc,char**argv){
 assert(argc==2);std::ifstream f(argv[1]);std::array<std::array<int,N>,N> A{};
 for(auto&r:A){std::string s;assert(bool(f>>s)&&s.size()==N);for(int j=0;j<N;j++){assert(s[j]=='+'||s[j]=='-');r[j]=s[j]=='+'?1:-1;}}
 std::string extra;assert(!(f>>extra));for(int i=0;i<K;i++)assert(A[2*i]==A[2*i+1]);
 std::array<std::array<int,N>,8> extras{};
 for(int m=0;m<8;m++)for(int j=0;j<N;j++)for(int k=0;k<3;k++)if(m>>k&1)extras[m][j]+=A[30+k][j];
 U total=0;auto begin=std::chrono::steady_clock::now();
 #pragma omp parallel
 {
 U local=0;int id=omp_get_thread_num(),nt=omp_get_num_threads(),lo=(long long)S*id/nt,hi=(long long)S*(id+1)/nt;
 std::array<int,K> t{};std::array<int,N> sums{};int ones=0,x=lo;
 for(int k=0;k<K;k++){t[k]=x%3;x/=3;ones+=t[k]==1;for(int j=0;j<N;j++)sums[j]+=t[k]*A[2*k][j];}
 for(int z=lo;z<hi;z++){
  for(int m=0;m<8;m++){
   U prod=1;for(int j=0;j<N;j++){int q=sums[j]+extras[m][j];if(q==0){prod=0;break;}prod*=static_cast<U>(q);}
   prod<<=ones;
   // (-1)^(N-|S|), and |S| has parity ones+popcount(m)
   if((N+ones+__builtin_popcount((unsigned)m))&1)local-=prod;else local+=prod;
  }
  for(int k=0;k<K;k++){
   if(t[k]==2){t[k]=0;for(int j=0;j<N;j++)sums[j]-=2*A[2*k][j];}
   else{ones+=t[k]==0?1:-1;t[k]++;for(int j=0;j<N;j++)sums[j]+=A[2*k][j];break;}
  }
 }
 #pragma omp critical
 {total+=local;}
 }
 std::cerr<<"seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
 std::cout<<"residue high="<<(uint64_t)(total>>64)<<" low="<<(uint64_t)total<<"\n";
 if(total==(U(1)<<28))std::cout<<"EXACT permanent +268435456\n";
 else if(total==-(U(1)<<28))std::cout<<"EXACT permanent -268435456\n";
 else{std::cout<<"NOT TARGET\n";return 1;}
}
