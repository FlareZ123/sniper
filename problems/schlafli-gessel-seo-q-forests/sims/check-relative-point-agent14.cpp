// Exact fixed-point interval inputs and integer LDL backward certificate.
// g++ -O3 -std=c++17 -fopenmp check_relative_diagonal.cpp -lgmpxx -lgmp -o check
// ./check 1 87 1800 768 ; ./check 2 87 1800 768
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include <chrono>
#include <stdexcept>
#include <omp.h>
using Z=mpz_class;
struct I {Z l,h;};
static unsigned P;
static Z S;
static Z fl(const Z& x,const Z& d){Z t;mpz_fdiv_q(t.get_mpz_t(),x.get_mpz_t(),d.get_mpz_t());return t;}
static Z ce(const Z& x,const Z& d){Z t;mpz_cdiv_q(t.get_mpz_t(),x.get_mpz_t(),d.get_mpz_t());return t;}
static Z fls(const Z& x){Z t;mpz_fdiv_q_2exp(t.get_mpz_t(),x.get_mpz_t(),P);return t;}
static Z ces(const Z& x){Z t;mpz_cdiv_q_2exp(t.get_mpz_t(),x.get_mpz_t(),P);return t;}
static I mul(const I&a,const I&b){if(a.l<0||b.l<0)throw std::runtime_error("nonpositive interval factor");return {fls(a.l*b.l),ces(a.h*b.h)};}
static I scale(const I&a,long num,long den){if(num<0||den<=0)throw std::runtime_error("scale");return {fl(a.l*num,Z(den)),ce(a.h*num,Z(den))};}
static I one(){return{S,S};}
static I minus(const I&a,const I&b){return{a.l-b.h,a.h-b.l};}
static size_t ix(size_t i,size_t j){return i*(i+1)/2+j;}
static double to_double(const Z&x){mpf_class a(x,128),b(S,128);a/=b;return a.get_d();}
static void req(bool b,const char*s){if(!b)throw std::runtime_error(s);}
int main(int argc,char**argv){
 try{
  const int shift=argc>1?atoi(argv[1]):1;
  const int Rnum=argc>2?atoi(argv[2]):87, Rden=100;
  const int n=argc>3?atoi(argv[3]):1800;
  const bool physical=argc>5?atoi(argv[5]):false;
  const int worknum=argc>6?atoi(argv[6]):3;
  const long znum=argc>7?atol(argv[7]):Rnum*100, zden=10000;
  req(znum>=0 && znum*100L<=101L*Rnum*100L,"z<=qR");
  P=argc>4?atoi(argv[4]):768;S=Z(1)<<P;
  req(shift>=0&&shift<=3&&Rnum>0&&Rnum<100&&n>0,"parameters");
  const int J=1000, GJ=1000;
  const int maxpow=std::max(2*n+shift+4,2*GJ+4);
  std::vector<I> p(maxpow+1);p[0]=one();for(int j=1;j<=maxpow;j++)p[j]=scale(p[j-1],100,101);
  I lambda=one();for(int j=1;j<=J;j++)lambda=mul(lambda,minus(one(),scale(p[j],Rnum,Rden)));
  // Tail product >= 1 - R p^(J+1)/(1-p) = 1 - 101 R p^(J+1).
  I lambda_tail=minus(one(),scale(p[J+1],101*Rnum,Rden));req(lambda_tail.l>0,"lambda tail");
  Z lam_lo=fls(lambda.l*lambda_tail.l),lam_hi=lambda.h;
  I C=one(),D=one();for(int j=1;j<=GJ;j++){C=mul(C,minus(one(),p[2*j]));D=mul(D,minus(one(),p[2*j-1]));}
  // 1/(1-p^2)=10201/201.
  I Ct=minus(one(),scale(p[2*GJ+2],10201,201));I Dt=minus(one(),scale(p[2*GJ+1],10201,201));
  req(Ct.l>0&&Dt.l>0,"Gaussian tail");
  Z clo=fls(C.l*Ct.l),dlo=fls(D.l*Dt.l),glo=fls(fls(clo*dlo)*dlo);
  req(lam_lo>0&&glo>0,"lower bound precision");
  std::cout<<"shift="<<shift<<" R="<<Rnum<<"/100 n="<<n<<" P="<<P<<" lambda_lo="<<to_double(lam_lo)<<" lambda_hi="<<to_double(lam_hi)<<" g_lo="<<to_double(glo)<<std::endl;
  const int maxn=shift+2*n-2;
  std::vector<I>L(maxn+1),G(n);L[0]=physical?I{fl(S*Rden,Z(Rden-Rnum)),ce(S*Rden,Z(Rden-Rnum))}:one();if(maxn>=1)L[1]=one();G[0]=one();for(int d=1;d<n;d++)G[d]=mul(G[d-1],p[2*d-1]);
  // All factors 1-R p^j+R p^k are in (0,1] at the diagonal.
  #pragma omp parallel for schedule(dynamic,16)
  for(int k=2;k<=maxn;k++){
   I t=one();
   for(int j=1;j<k;j++){
    I f{S+fl(p[k].l*znum,Z(zden))-ce(p[j].h*Rnum,Z(Rden)),S+ce(p[k].h*znum,Z(zden))-fl(p[j].l*Rnum,Z(Rden))};
    if(f.h>S)f.h=S;
    t=mul(t,f);
   }
   L[k]=std::move(t);
  }
  // Certify B_s - (3/4) lambda_upper G, then spend the 1/4 lambda G slack.
  const I sub{fl(lam_hi*worknum,Z(4)),ce(lam_hi*worknum,Z(4))};
  std::vector<I> H(maxn+1);for(int k=0;k<=maxn;k++){H[k]=minus(L[k],sub);req(H[k].l>=0,"matrix entry factor");}
  std::vector<Z> A(size_t(n)*(n+1)/2),mult(n);
  Z wmax=0;
  for(int i=0;i<n;i++)for(int j=0;j<=i;j++){
   I a=mul(G[i-j],H[shift+i+j]);A[ix(i,j)]=a.l;Z w=a.h-a.l;if(w>wmax)wmax=w;
  }
  std::cout<<"input_width_units="<<wmax<<" start LDL"<<std::endl;
  Z maxcol=0,mindiag=0;
  auto start=std::chrono::steady_clock::now();
  for(int k=0;k<n;k++){
   const Z& d=A[ix(k,k)];
   if(d<=0){
    std::cout<<"FAIL nonpositive pivot "<<k<<" value "<<to_double(d)<<std::endl;
    if(worknum==0&&d<0){
      std::vector<Z> v(k+1);v[k]=S;
      for(int j=k-1;j>=0;j--){Z t=0;for(int i=j+1;i<=k;i++)t+=A[ix(i,j)]*v[i];mpz_tdiv_q_2exp(v[j].get_mpz_t(),t.get_mpz_t(),P);v[j]=-v[j];}
      Z upper=0,lower=0,ma=0;
      for(int i=0;i<=k;i++){Z av=abs(v[i]);if(av>ma)ma=av;for(int j=0;j<=i;j++){
        I a=mul(G[i-j],L[shift+i+j]);Z prod=v[i]*v[j];if(i!=j)prod*=2;
        if(prod>=0){upper+=prod*a.h;lower+=prod*a.l;}else{upper+=prod*a.l;lower+=prod*a.h;}
      }}
      std::cout<<"exact_negative_witness="<<(upper<0?"PASS":"FAIL")<<" degree="<<k<<std::endl;
      if(upper<0){std::cout<<"vector_bits="<<mpz_sizeinbase(ma.get_mpz_t(),2)<<" upper_bits="<<mpz_sizeinbase(upper.get_mpz_t(),2)<<std::endl;return 4;}
    }return 2;
   }
   if(k==0||d<mindiag)mindiag=d;
   if(d>maxcol)maxcol=d;
   for(int i=k+1;i<n;i++){
    const Z& a=A[ix(i,k)];Z ab=abs(a);if(ab>maxcol)maxcol=ab;
    mpz_mul_2exp(mult[i].get_mpz_t(),a.get_mpz_t(),P);
    mpz_tdiv_q(mult[i].get_mpz_t(),mult[i].get_mpz_t(),d.get_mpz_t());
   }
   #pragma omp parallel
   {
    Z tmp;
    #pragma omp for schedule(dynamic,8)
    for(int i=k+1;i<n;i++){
     mpz_srcptr l=mult[i].get_mpz_t();size_t row=ix(i,0);
     for(int j=k+1;j<=i;j++){
      mpz_mul(tmp.get_mpz_t(),l,A[ix(j,k)].get_mpz_t());
      mpz_tdiv_q_2exp(tmp.get_mpz_t(),tmp.get_mpz_t(),P);
      mpz_sub(A[row+j].get_mpz_t(),A[row+j].get_mpz_t(),tmp.get_mpz_t());
     }
    }
   }
   if(worknum==0)for(int i=k+1;i<n;i++)A[ix(i,k)]=mult[i];
   if(k%100==0||k==n-1)std::cout<<"pivot "<<k<<"/"<<n<<" d="<<to_double(d)<<" min="<<to_double(mindiag)<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;
  }
  // Each multiplier truncates by <1/S in real units. Each update truncates
  // by <1/S; |l_i|d <= |a_ik|+d/S. Thus per update error in scaled
  // entry units <= 2*ceil(maxcol/S)+1, final column error <= ceil(maxcol/S).
  req(worknum==3,"positive certification uses worknum=3");
  const Z b=ce(maxcol,S)+1;
  const Z errunits=Z(n)*(wmax+Z(n)*(2*b+2));
  // error <= (lambda_lo*g_lo)/4, exact comparison in scaled units.
  bool ok=(4*errunits*S<=lam_lo*glo);
  std::cout<<"max_column_units_ceiling="<<b<<" residual_norm_units="<<errunits<<" min_pivot="<<to_double(mindiag)<<"\n";
  std::cout<<"exact_slack_test="<<(ok?"PASS":"FAIL")<<" (4*errunits*S <= lambda_lo_int*g_lo_int)"<<std::endl;
  if(!ok)return 3;
  std::cout<<"CERTIFIED finite B_"<<shift<<" >= (lambda/2) G for n="<<n<<std::endl;
  return 0;
 }catch(const std::exception&e){std::cerr<<"ERROR "<<e.what()<<std::endl;return 1;}
}
