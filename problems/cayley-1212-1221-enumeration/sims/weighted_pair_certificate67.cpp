#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;using W=__uint128_t;
constexpr U J=14,M=80,N=(J+1)*M,D=M*(1ULL<<J),S=1ULL<<46,LS=1ULL<<60;
constexpr U U0=19,V0=16,TN=233,TD=250,RN=128;
// u=19/16, v=16/19. Dyadic grid near both depletion endpoints.
U ceildiv(W a,W b){return (a+b-1)/b;}
std::vector<U> grid(){std::vector<U> g{0};for(U k=0;k<J;k++){U r=D>>k,step=r/(2*M);assert(step);for(U i=1;i<=M;i++)g.push_back(D-r+i*step);}for(U i=1;i<=M;i++)g.push_back(D-M+i);assert(g.size()==N+1&&g.back()==D);return g;}
const auto g=grid();
U path_upper(U A,U B){std::vector<U>row(N+1),prev(N+1);for(U i=0;i<=N;i++){for(U j=0;j<=N;j++){U z=0;if(i){U k=g[std::min(j+1,N)];W den=W(V0)*D*(W(A)*k+W(B)*(D-g[i]));z=prev[j]+ceildiv(W(S)*U0*(g[i]-g[i-1])*A*k,den);}if(j){U k=g[std::min(i+1,N)];W den=W(U0)*D*(W(B)*k+W(A)*(D-g[j]));z=std::max(z,row[j-1]+ceildiv(W(S)*V0*(g[j]-g[j-1])*A*k,den));}row[j]=z;}std::swap(row,prev);}return prev[N];}
// Directed lower logarithm of num/den >=1 in units LS^-1, by range reduction.
U unit_log(U num,U den){assert(num>=den&&num<=2*den);U y=W(LS)*(num-den)/(num+den),y2=W(y)*y/LS,p=y,sum=0;for(U k=0;k<64;k++){sum+=2*p/(2*k+1);p=W(p)*y2/LS;}return sum;}
U log_lower(U num,U den){assert(num>=den&&den);U e=0;while(num>=2*den){den*=2;++e;}return e*unit_log(2,1)+unit_log(num,den);}
U entropy_lower(U A,U B){return log_lower(A+B,B)+W(A)*log_lower(A+B,A)/B;}
int main(){
 // log(2)<173287/250000 via atanh expansion with an exact rational tail bound.
 // First eight terms: sum_{k=0}^7 2/((2k+1)*3^(2k+1)); tail <=9/(4*17*3^17).
 // Simpler conservative upper tail 9/(4*3^17) also suffices at the chosen precision.
 W lu=0,p=3;for(U k=0;k<8;k++){lu+=ceildiv(W(2)*LS,(2*k+1)*p);p*=9;}lu+=ceildiv(W(9)*LS,4*p);assert(lu*250000<W(173287)*LS);
 // Weighted path plus (u-v)*log2 <= TN/TD Phi.
 constexpr U UV=U0*V0,DEL=U0*U0-V0*V0,TAIL=TN*UV-TD*V0*V0;
 U worst=UINT64_MAX,nb=0;for(U k=0;k<10;k++)for(U i=0;i<RN;i++){U lo=(RN+i)<<k,hi=(RN+i+1)<<k,B=RN;U up=path_upper(hi,B),ent=entropy_lower(lo,B);W left=(W(up)*(LS/S)*UV*250000+W(DEL)*173287*LS)*TD;W right=W(ent)*TN*UV*250000;if(left>right){std::cerr<<"FAIL "<<lo<<"/"<<B<<" path "<<up<<" ent "<<ent<<"\n";return 1;}worst=std::min(worst,U((right-left)/(UV*250000*TD)));nb++;}
 // R>=1024: use the independent directional budgets.
 assert(W(TAIL)*entropy_lower(1024,1)*250000>W(TD)*DEL*(250000+173287)*LS);
 std::cout<<"PASS "<<nb<<" ratio bins, dyadic grid N="<<N<<"; worst margin scaled by 2^60 = "<<worst<<"\n";
}
