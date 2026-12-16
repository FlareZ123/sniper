#include <array>
#include <cstdint>
#include <iostream>
#include <algorithm>
using U=uint32_t;
int main(){
 constexpr int n=14; std::array<U,n>A{};
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){
  int d=std::min((i-j+n)%n,(j-i+n)%n);
  if(d==1||d==3||d==4)A[i]|=1u<<j;
 }
 std::array<unsigned long long,n+1>hist{};
 for(U S=0;S<(1u<<n);S++)for(U D=S;;D=(D-1)&S){
  std::array<U,n>basis{};int rank=0;
  for(int i=0;i<n;i++)if(S&(1u<<i)){
   U row=(A[i]&S)^(D&(1u<<i));
   while(row){int j=__builtin_ctz(row);if(basis[j])row^=basis[j];else{basis[j]=row;rank++;break;}}
  }
  hist[__builtin_popcount(S)-rank]++;
  if(!D)break;
 }
 unsigned long long total=0;
 for(int i=0;i<=n;i++){std::cout<<i<<": "<<hist[i]<<'\n';total+=hist[i];}
 std::cout<<"total "<<total<<'\n';
 const std::array<unsigned long long,n+1> expected={2132596,2000520,584627,63070,2156};
 return hist!=expected || total!=4782969;
}
