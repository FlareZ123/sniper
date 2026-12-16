// Exact rational upper certificate for fixed-length beta-weighted renewals.
// g++ -O3 -std=c++17 renewal_beta_short_114.cpp -o check && ./check
#include <boost/multiprecision/cpp_int.hpp>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using boost::multiprecision::cpp_int;
using I=int64_t;
constexpr I M=128, Lmax=650, D=3*M*M, S=1000000000000LL;
I check_cell(I j){
 // A=2(M-j)/M, B=2(j+1)/M, z=(M+j+1)/(6M).
 // p/D=A*z and q/D=B*z.
 I zn=M+j+1,zd=6*M,p=(M-j)*zn,q=(j+1)*zn;
 // C_m(i)=D^m (m+1)! a_m^{A*z,B*z}(i).
 std::vector<cpp_int> a(2*Lmax+1),b;for(I i=1;i<(I)a.size();i++)a[i]=i;
 cpp_int denom=2*zd*zd;I total=0;
 for(I m=0;m<=Lmax-2;m++){
  cpp_int num=a[1]*(S*zn*zn);
  total+=((num+denom-1)/denom).convert_to<I>();
  if(m==Lmax-2)break;
  b.resize(a.size()-2);b[0]=0;cpp_int prefix=0;
  for(I i=1;i<(I)b.size();i++){
   prefix+=a[i];b[i]=a[i+2]*(p*i)+prefix*((m+2)*q);
  }
  a.swap(b);denom*=D*(m+3);
 }
 // Tail bound (proved analytically): 2e6*(80/83)^(Lmax+1)<1/10000.
 total+=S/10000;
 assert(total<S/8);
 return total;
}
int main(){
 cpp_int p=2000000*10000LL,q=1;for(I i=0;i<Lmax+1;i++){p*=80;q*=83;}assert(p<q);
 I maxsum=0,argmax=-1,maxpair=0;std::vector<I> bounds(M);
 for(I j=0;j<M;j++){I x=bounds[j]=check_cell(j);if(x>maxsum){maxsum=x;argmax=j;}}
 for(I j=0;j<M;j++){I pair=bounds[j]+bounds[M-1-j];assert(6*pair<S);maxpair=std::max(maxpair,pair);}
 std::cout<<"PASS reflected_pair_max="<<maxpair<<" scale="<<S<<'\n';
 std::cout<<"PASS cells="<<M<<" degree="<<Lmax<<" max_scaled_upper="<<maxsum<<" argmax="<<argmax<<" scale="<<S<<'\n';
}
