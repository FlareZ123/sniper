// Exact endpoint coefficients via word-prime CRT and GMP Kronecker substitution.
// All arithmetic and the reconstruction stopping bound are exact.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=unsigned long;
using V=std::vector<U>;
using Z=mpz_class;
U p;
int T(int j){return j*(j-1)/2;}
U add(U a,U b){return (a+b)%p;}
U sub(U a,U b){return (a+p-b)%p;}
U mulm(U a,U b){return (a*b)%p;}
U power(U a,U k){U r=1;for(;k;k>>=1,a=mulm(a,a))if(k&1)r=mulm(r,a);return r;}
U invm(U a){assert(a%p);return power(a,p-2);}
V mul(const V&aa,const V&bb,int n){
 assert(n>=1);
 size_t a=std::min(aa.size(),size_t(n)),b=std::min(bb.size(),size_t(n));
 V v(n);
 if(!a||!b)return v;
 if(std::min(a,b)<12){
  for(size_t i=0;i<a;i++)for(size_t j=0;j<b&&i+j<size_t(n);j++)v[i+j]=add(v[i+j],mulm(aa[i],bb[j]));
  return v;
 }
 static_assert(sizeof(U)==8,"64-bit limbs required");
 assert((__uint128_t)std::min(a,b)*(p-1)*(p-1)<((__uint128_t)1<<64));
 Z x,y,z;
 mpz_import(x.get_mpz_t(),a,-1,sizeof(U),0,0,aa.data());
 mpz_import(y.get_mpz_t(),b,-1,sizeof(U),0,0,bb.data());
 z=x*y;
 V limbs(a+b);size_t written=0;
 mpz_export(limbs.data(),&written,-1,sizeof(U),0,0,z.get_mpz_t());
 assert(written<a+b);
 for(size_t i=0;i<std::min(size_t(n),limbs.size());i++)v[i]=limbs[i]%p;
 return v;
}
V inverse(const V&a,int n){
 V b{invm(a[0])};
 while(b.size()<size_t(n)){
  int t=std::min(n,int(2*b.size()));
  V z=mul(a,b,t);z[0]=sub(2,z[0]);
  for(int i=1;i<t;i++)z[i]=sub(0,z[i]);
  b=mul(b,z,t);
 }
 return b;
}
struct Eval{V f,der;};
Eval eval(const V&x,int n,const V&ifac){
 V f(n),der(n);f[0]=1;der[0]=p-1;
 for(size_t i=0;i<x.size()&&i<size_t(n);i++)f[i]=sub(f[i],x[i]);
 V prev=x;
 for(int j=2;T(j)<n;j++){
  int s=T(j),len=n-s;
  U a=ifac[j],b=ifac[j-1];if(j&1){a=sub(0,a);b=sub(0,b);}
  for(int k=0;k<len&&k<int(prev.size());k++)der[s+k]=add(der[s+k],mulm(b,prev[k]));
  V now=mul(prev,x,len);
  for(int k=0;k<len;k++)f[s+k]=add(f[s+k],mulm(a,now[k]));
  prev.swap(now);
 }
 return {std::move(f),std::move(der)};
}
V coeffs(int N,int J){
 V ifac(J+1,1);
 U fac=1;for(int j=2;j<=J;j++){fac=mulm(fac,j);ifac[j]=invm(fac);}
 V x{1};
 while(x.size()<size_t(N+1)){
  int m=x.size(),n=std::min(2*m,N+1);
  Eval e=eval(x,n,ifac);
  for(int i=0;i<m;i++)assert(e.f[i]==0);
  V high(e.f.begin()+m,e.f.end());
  V correction=mul(high,inverse(e.der,n-m),n-m);
  x.resize(n);
  for(int k=0;k<n-m;k++)x[m+k]=sub(0,correction[k]);
 }
 Eval check=eval(x,N+1,ifac);
 for(U a:check.f)assert(a==0);
 V eta=inverse(x,N+1);eta[0]=sub(1,eta[0]);
 for(int n=1;n<=N;n++)eta[n]=sub(0,eta[n]);
 assert(eta[0]==0);return eta;
}
bool prime(U a){
 if(a<2)return false;
 if(a%2==0)return a==2;
 for(U d=3;d*d<=a;d+=2)if(a%d==0)return false;
 return true;
}
U modz(const Z&a,U b){return mpz_fdiv_ui(a.get_mpz_t(),b);}
U lucas(U n,U k,U r){
 U out=1;
 while(n||k){
  U a=n%r,b=k%r;
  if(b>a)return 0;
  // Compute digit binomial modulo r with a tiny Pascal row; no overflow.
  V row(b+1);row[0]=1;
  for(U i=1;i<=a;i++)for(U j=std::min(i,b);j>0;j--)row[j]=(row[j]+row[j-1])%r;
  out=out*row[b]%r;n/=r;k/=r;
 }
 return out;
}
int main(int argc,char**argv){
 int N=argc>1?std::atoi(argv[1]):4096;assert(N>=4&&N<=8192);
 int J=2;while(T(J+1)<=N)J++;
 V small;
 for(int j=2;j<=J;j++)if(prime(j))small.push_back(j);
 std::vector<Z>D(N+1,1),A(N+1);
 for(int n=1;n<=N;n++){D[n]=D[n-1];for(U r:small)if(n%T(r)==0)D[n]*=r;}
 Z bound;mpz_ui_pow_ui(bound.get_mpz_t(),3,N);bound*=D[N];
 Z P=1;int count=0;p=(1UL<<24)+1;
 while(P<=bound){
  while(!prime(p))p+=2;
  assert(p<(1UL<<25)&&p>U(J));
  V e=coeffs(N,J);
  U invP=invm(modz(P,p));
  for(int n=1;n<=N;n++){
   U r=mulm(e[n],modz(D[n],p));
   U c=mulm(sub(r,modz(A[n],p)),invP);
   A[n]+=P*c;
  }
  P*=p;++count;
  if(count%32==0)std::cout<<"CRT "<<count<<" primes, modulus bits "<<mpz_sizeinbase(P.get_mpz_t(),2)<<std::endl;
  p+=2;
 }
 int negative=0;
 for(int n=1;n<=N;n++){
  if(2*A[n]>P)A[n]-=P;
  assert(A[n]!=0);
  Z a=A[n]>=0?A[n]:-A[n];
  assert(mpz_scan1(a.get_mpz_t(),0)==U(__builtin_popcount(unsigned(n))-1));
  if(A[n]<0){negative++;std::cout<<"NEGATIVE degree "<<n<<std::endl;}
 }
 assert(2*A[1]==D[1]&&4*A[2]==D[2]&&12*A[3]==D[3]&&16*A[4]==D[4]);
 unsigned residues=0;
 for(U r:small)for(int n=T(r),k=1;n<=N;n+=T(r),k++){
  Z div;mpz_ui_pow_ui(div.get_mpz_t(),r,k);
  assert(mpz_divisible_p(D[n].get_mpz_t(),div.get_mpz_t()));
  Z other=D[n]/div;
  U actual=modz(A[n],r),target=(r-lucas(r*k-1,k,r))%r;
  assert(actual==target*modz(other,r)%r);
  residues++;
 }
 std::cout<<"EXACT CRT: n=1.."<<N<<"; "<<count<<" distinct primes; modulus bits "<<mpz_sizeinbase(P.get_mpz_t(),2)
 <<"; negative="<<negative<<"; all binary valuations and "<<residues<<" prime residues pass"<<std::endl;
 return negative?1:0;
}
