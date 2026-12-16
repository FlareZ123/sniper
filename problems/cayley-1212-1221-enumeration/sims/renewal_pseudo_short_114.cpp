// Exact Bernstein upper bounds for the k=3 pseudo-beta fixed-length kernel.
// g++ -O3 -std=c++17 renewal_pseudo_short_114.cpp -o check && ./check
#include <boost/multiprecision/cpp_int.hpp>
#include <cassert>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdint>
using boost::multiprecision::cpp_int;
using I=int64_t; using V=std::vector<cpp_int>;
constexpr int N=350;
constexpr I S=1000000000000000LL;
V linmul(const V& a,int sign){V b(a.size()+1);for(size_t i=0;i<a.size();i++){b[i]+=a[i];if(sign==1)b[i+1]+=a[i];else b[i+1]-=a[i];}return b;}
cpp_int ceildiv(const cpp_int& a,const cpp_int& b){assert(b>0);if(a>=0)return (a+b-1)/b;return a/b;}
int main(){
 V fact(2*N+1),p9(2*N+1),p40(N+1);fact[0]=p9[0]=p40[0]=1;
 for(int j=1;j<=2*N;j++){fact[j]=fact[j-1]*j;p9[j]=p9[j-1]*9;if(j<=N)p40[j]=p40[j-1]*40;}
 std::vector<V> a(2*N+1,V(1));for(int i=1;i<(int)a.size();i++)a[i][0]=i;
 I neg=0,pos=0;std::vector<I> bounds;
 for(int L=2;L<=N;L++){
  // C_j=(L-1)! times the leading coefficient a_(L-2)(1) with
  // j-1 right extensions; b_(L,j)=C_j/L!. j=1,...,L-1.
  V C(L+1);for(int j=1;j<L;j++)C[j]=a[1][j-1];
  // T=sum_j C_j(1-x)^(L-j)(1+x)^j by homogeneous Horner.
  V T(1,C[L]),p(1,1);
  for(int j=L-1;j>=0;j--){T=linmul(T,1);p=linmul(p,-1);assert(T.size()==p.size());for(size_t i=0;i<T.size();i++)T[i]+=C[j]*p[i];}
  // Multiply by (1-x)^L(1+x)^(2L); take the even part for reflection.
  for(int j=0;j<L;j++)T=linmul(T,-1);
  for(int j=0;j<2*L;j++)T=linmul(T,1);
  assert(T.size()==size_t(4*L+1));
  // (k_L(x)-k_L(0))/x^2, y=x^2 in [0,1/9].
  // After extracting 2(3/2)^L/L!, power coefficients are T[2(j+1)].
  // Degree D=2L-1. Bernstein coefficients are computed by positive
  // binomial transform of signed c_j = T[2(j+1)] 9^(D-j) j! (D-j)!.
  int D=2*L-1;V c(D+1);
  for(int j=0;j<=D;j++)c[j]=T[2*(j+1)]*p9[D-j]*fact[j]*fact[D-j];
  cpp_int best=c[0];
  for(int i=1;i<=D;i++){for(int j=0;j<=D-i;j++)c[j]+=c[j+1];best=std::max(best,c[0]);}
  // z0=3/20, (3/2*z0)^L=(9/40)^L. Round UP to 1/S.
  cpp_int num=best*2*S*p9[L];cpp_int den=p40[L]*fact[L]*p9[D]*fact[D];
  cpp_int scaled=ceildiv(num,den);assert(scaled>=-S&&scaled<=S);I val=scaled.convert_to<I>();bounds.push_back(val);
  if(L<=4){assert(val<0);neg+=val;std::cout<<"L="<<L<<" upper="<<val<<'\n';}
  else pos+=std::max<I>(0,val);
  if(L==N)break;
  int m=L-2;std::vector<V> b(a.size()-2,V(m+2));V pref(m+1);
  for(size_t i=1;i<b.size();i++){
   for(int j=0;j<=m;j++){pref[j]+=a[i][j];b[i][j]+=a[i+2][j]*i;b[i][j+1]+=pref[j]*(m+2);}
  }
  a.swap(b);
 }
 std::cout<<"negative="<<neg<<" positive_upper="<<pos<<" sum="<<neg+pos<<" scale="<<S<<'\n';
 // Allow a tail bound of 0.01, and preserve strict negativity.
 assert(neg+pos+S/100<0);
 std::cout<<"PASS Bernstein degree="<<N<<" with reserve 1/100 for tail\n";
}
