#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t; using W=__uint128_t;
constexpr U N=2048, S=1ULL<<36, LS=1ULL<<60;
U ceildiv(W a,W b){return (a+b-1)/b;}
// All path contributions in units S^-1, rounded upward.
U path_upper(U A,U B){
  std::vector<U> row(N+1),prev(N+1);
  for(U i=0;i<=N;i++){
    for(U j=0;j<=N;j++){
      U z=0;
      if(i){U k=std::min(j+1,N); U den=A*k+B*(N-i);assert(den);z=prev[j]+ceildiv(W(S)*A*k,W(N)*den);}
      if(j){U k=std::min(i+1,N); U den=B*k+A*(N-j);assert(den);z=std::max(z,row[j-1]+ceildiv(W(S)*A*k,W(N)*den));}
      row[j]=z;
    }
    std::swap(row,prev);
  }
  return prev[N];
}
// Lower log of num/den >= 1 in units LS^-1, via reduction and atanh.
// Products of scaled values fit 128 bits; truncation always downward.
U unit_log(U num,U den){
  assert(num>=den&&num<=2*den);
  U y=W(LS)*(num-den)/(num+den);
  U y2=W(y)*y/LS,p=y,sum=0;
  for(U k=0;k<64;k++){sum+=2*p/(2*k+1);p=W(p)*y2/LS;}
  return sum;
}
U log_lower(U num,U den){
  assert(num>=den&&den);
  U e=0;while(num>=2*den){den*=2;++e;}
  return e*unit_log(2,1)+unit_log(num,den);
}
// Phi(1,A/B)=log(1+A/B)+(A/B)log(1+B/A).
U entropy_lower(U A,U B){
  return log_lower(A+B,B)+W(A)*log_lower(A+B,A)/B;
}
int main(){
  // Ratio bins [2^k*(64+i)/64, 2^k*(65+i)/64], k=0..7.
  // Prove Psi(1,R) <= 43/40*Phi(1,R)-9/20.
  U worst=UINT64_MAX, count=0;
  for(U k=0;k<8;k++)for(U i=0;i<64;i++){
    U alo=(64+i)<<k,ahi=(65+i)<<k,b=64;
    U up=path_upper(ahi,b),lo=entropy_lower(alo,b);
    // up/S + 9/20 <= (43/40)*lo/LS; LS/S integral.
    W left=W(40)*up*(LS/S)+W(18)*LS,right=W(43)*lo;
    if(left>right){std::cerr<<"FAIL ratio bin "<<alo<<"/"<<b<<" to "<<ahi<<"/"<<b<<"\n";return 1;}
    U margin=(right-left)/40;worst=std::min(worst,margin);++count;
  }
  // For R>=256 use full entropy at 256, not just log R.
  assert(entropy_lower(256,1)>=6*LS);
  std::cout<<"PASS "<<count<<" ratio bins, N="<<N<<"; worst margin scaled by 2^60 = "<<worst<<"\n";
}
