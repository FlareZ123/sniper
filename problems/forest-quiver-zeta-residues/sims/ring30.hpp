// Exact common-attachment two-arm residue sums, all prefix subsets.
// Include the exact primitive-lift scalar data from progression30.cpp.
#define main progression30_main
#include "progression30.cpp"
#undef main
#include <functional>
#include <memory>
using V=std::vector<Z>;
struct Ring {
 R r;int D;V pol,one;std::vector<V> X;std::map<int,V> inverses;
 Ring(int A):r(A),D(r.hs*r.ph),pol(D+1),one(D),X(r.K,V(D)){
  P cp=cyclopoly(r.hc);for(int i=0;i<=r.ph;i++)pol[i*r.hs]=normmod(cp[i]*r.powers[mod(r.ph-i,r.t)],r.N);
  assert(pol[D]==1);one[0]=1;X[0]=one;
  for(int e=1;e<r.K;e++){
   V p(D);Z top=X[e-1][D-1];for(int j=1;j<D;j++)p[j]=X[e-1][j-1];
   for(int j=0;j<D;j++)p[j]=normmod(p[j]-top*pol[j],r.N);X[e]=std::move(p);
  }
  assert(X[M]==scalar(2));assert(product(X.back(),X[1])==one);
 }
 V scalar(int z){V a(D);a[0]=normmod(Z(z),r.N);return a;}
 V product(const V&a,const V&b){
  if(D==1)return V{mul(a[0],b[0],r.N)};
  V v(2*D-1);
  if(D>=5){
   unsigned bits=2*mpz_sizeinbase(r.N.get_mpz_t(),2)+16;
   Z A=0,B=0;
   for(int i=D-1;i>=0;i--){A<<=bits;A+=a[i];B<<=bits;B+=b[i];}
   Z C=A*B;for(int i=0;i<2*D-1;i++){mpz_fdiv_r_2exp(v[i].get_mpz_t(),C.get_mpz_t(),bits);C>>=bits;}assert(C==0);
  }else for(int i=0;i<D;i++)if(a[i]!=0)for(int j=0;j<D;j++)if(b[j]!=0)v[i+j]+=a[i]*b[j];
  for(int k=2*D-2;k>=D;k--){Z c=normmod(v[k],r.N);if(c!=0)for(int j=0;j<D;j++)if(pol[j]!=0)v[k-D+j]-=c*pol[j];}
  v.resize(D);for(Z&c:v)c=normmod(c,r.N);return v;
 }
 V subtract(const V&a,const V&b){V c(D);for(int j=0;j<D;j++)c[j]=normmod(a[j]-b[j],r.N);return c;}
 V binom(int e){return subtract(one,X[mod(e,r.K)]);}
 V inverse(int e){
  e=mod(e,r.K);assert(e);if(inverses.count(e))return inverses[e];
  if(D==1){V v{inv(binom(e)[0],r.N)};assert(product(v,binom(e))==one);return inverses[e]=v;}
  int g=std::gcd(r.hs,e),d=r.hc/std::gcd(r.hc,e),p=phi(d),step=r.hs/g;
  P cp=cyclopoly(d);Z eval=0;V out(D),sum(D);
  // P_e(Y)=c_e^phi(d)*Phi_d(Y^step/c_e), with P_e(X^e)=0.
  for(int j=0;j<=p;j++){
   Z coef=normmod(cp[j]*r.powers[mod((long)(e/g)*(p-j),r.t)],r.N);
   eval+=coef;for(int k=0;k<D;k++)out[k]+=coef*sum[k];
   for(int m=0;m<step;m++)for(int k=0;k<D;k++)sum[k]=normmod(sum[k]+X[mod((long)e*(j*step+m),r.K)][k],r.N);
  }
  Z ie=inv(normmod(eval,r.N),r.N);for(Z&z:out)z=normmod(z*ie,r.N);
  assert(product(out,binom(e))==one);return inverses[e]=out;
 }
};
