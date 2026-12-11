// Exact polynomial and Bernstein certificate for the quartic-prior kernel.
// g++ -O3 -std=c++17 renewal_phi_short_114.cpp -lgmpxx -lgmp -o check && ./check
#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
#include <cstdint>
#include <algorithm>
using Z=mpz_class; using V=std::vector<Z>;
constexpr int N=640; const Z scale("100000000000000000000");
Z ceildiv(const Z& a,const Z& b){assert(b>0);Z z;mpz_cdiv_q(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return z;}
V linmul(const V& a,int sign){V b(a.size()+1);for(size_t i=0;i<a.size();i++){b[i]+=a[i];if(sign==1)b[i+1]+=a[i];else b[i+1]-=a[i];}return b;}
// multiply by 3P+N = 30+16x-9x^2-17x^3+6x^4+10x^5.
V quintmul(const V& a){V b(a.size()+5);const long c[6]={30,16,-9,-17,6,10};for(size_t i=0;i<a.size();i++)for(int j=0;j<6;j++){
 if(c[j]>0)mpz_addmul_ui(b[i+j].get_mpz_t(),a[i].get_mpz_t(),c[j]);else mpz_submul_ui(b[i+j].get_mpz_t(),a[i].get_mpz_t(),-c[j]);}return b;}
int main(){
 std::vector<V> a(2*N+1,V(1));for(int i=1;i<(int)a.size();i++)a[i][0]=i;
 // h_L(x) = k_L(x)/6^L, in y=x^2. Common denominator 120^L L!.
 V sum{60,14,-22,20}; Z den=120;
 for(int L=2;L<=N;L++){
  // C_j=(L-1)! times a_(L-2)(1) with j-1 right extensions.
  V C(L+1);for(int j=1;j<L;j++)C[j]=a[1][j-1];
  V T(1,C[L]),p(1,1);
  for(int j=L-1;j>=0;j--){T=linmul(T,1);p=linmul(p,-1);assert(T.size()==p.size());for(size_t i=0;i<T.size();i++)mpz_addmul(T[i].get_mpz_t(),C[j].get_mpz_t(),p[i].get_mpz_t());}
  for(int j=0;j<L;j++)T=quintmul(T);
  assert(T.size()==size_t(6*L+1));
  sum.resize(3*L+1);den*=120*L;
  for(int j=0;j<=3*L;j++){sum[j]*=120*L;sum[j]+=2*T[2*j];}
  if(L%50==0)std::cerr<<"degree "<<L<<"\n";
  if(L==N)break;
  int m=L-2;std::vector<V> b(a.size()-2,V(m+2));V pref(m+1);
  for(size_t i=1;i<b.size();i++)for(int j=0;j<=m;j++){
   pref[j]+=a[i][j];mpz_addmul_ui(b[i][j].get_mpz_t(),a[i+2][j].get_mpz_t(),i);mpz_addmul_ui(b[i][j+1].get_mpz_t(),pref[j].get_mpz_t(),m+2);}
  a.swap(b);
 }
 // Bernstein coefficients of exact polynomial on y in [0,1].
 // B_i = sum_{j<=i} c_j binom(i,j)/binom(D,j).
 const int D=3*N;V fact(D+1);fact[0]=1;for(int j=1;j<=D;j++)fact[j]=fact[j-1]*j;
 V c(D+1),B(D+1);Z denom=den*fact[D];
 for(int j=0;j<=D;j++)c[j]=sum[j]*fact[j]*fact[D-j];
 for(int i=0;i<=D;i++){
  B[i]=ceildiv(c[0]*scale,denom);
  for(int j=0;j<D-i;j++)c[j]+=c[j+1];
 }
 // Repeated de Casteljau subdivision with outward (upward) rounding.
 // Certify prefix <= 630170015/1000000000, leaving 5e-9 for tail.
 Z target=scale*630170015/1000000000,maxaccepted=0;uint64_t leaves=0;int maxdepth=0;
 struct Cell{V b;int d;};std::vector<Cell> todo;todo.push_back({std::move(B),0});
 while(!todo.empty()){
  Cell cell=std::move(todo.back());todo.pop_back();Z v=*std::max_element(cell.b.begin(),cell.b.end());
  if(v<=target){leaves++;maxaccepted=std::max(maxaccepted,v);maxdepth=std::max(maxdepth,cell.d);continue;}
  if(cell.d>=24){std::cerr<<"FAILED subdivision max "<<v<<"\n";return 1;}
  V left(D+1),right(D+1);left[0]=cell.b[0];right[D]=cell.b[D];
  for(int j=1;j<=D;j++){
   for(int i=0;i<=D-j;i++){cell.b[i]+=cell.b[i+1];mpz_cdiv_q_2exp(cell.b[i].get_mpz_t(),cell.b[i].get_mpz_t(),1);}
   left[j]=cell.b[0];right[D-j]=cell.b[D-j];
  }
  todo.push_back({std::move(left),cell.d+1});todo.push_back({std::move(right),cell.d+1});
 }
 std::cout<<"PASS quartic prefix degree="<<N<<" leaves="<<leaves<<" maxdepth="<<maxdepth<<" maxupper="<<maxaccepted<<" scale="<<scale<<"\n";
}
