// Exact negative polynomial-square witnesses covering a rational z interval.
// Fixed q=101/100, rho=-87/100, shift=1. All comparisons use GMP integers.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include <chrono>
#include <stdexcept>
#include <omp.h>
using Z=mpz_class;
struct I{Z l,h;};
static unsigned P;static Z S;
static Z fl(const Z&x,const Z&d){Z t;mpz_fdiv_q(t.get_mpz_t(),x.get_mpz_t(),d.get_mpz_t());return t;}
static Z ce(const Z&x,const Z&d){Z t;mpz_cdiv_q(t.get_mpz_t(),x.get_mpz_t(),d.get_mpz_t());return t;}
static Z fls(const Z&x){Z t;mpz_fdiv_q_2exp(t.get_mpz_t(),x.get_mpz_t(),P);return t;}
static Z ces(const Z&x){Z t;mpz_cdiv_q_2exp(t.get_mpz_t(),x.get_mpz_t(),P);return t;}
static I mul(const I&a,const I&b){if(a.l<0||b.l<0)throw std::runtime_error("negative factor");return {fls(a.l*b.l),ces(a.h*b.h)};}
static I smul(const I&a,const I&b){Z w=a.l*b.l,x=a.l*b.h,y=a.h*b.l,z=a.h*b.h;return {fls(std::min(std::min(w,x),std::min(y,z))),ces(std::max(std::max(w,x),std::max(y,z)))};}
static I sc(const I&a,long num,long den){if(num<0||den<=0)throw std::runtime_error("scale");return {fl(a.l*num,Z(den)),ce(a.h*num,Z(den))};}
static I one(){return{S,S};}static I zero(){return{0,0};}
static I sub(const I&a,const I&b){return{a.l-b.h,a.h-b.l};}
static I add(const I&a,const I&b){return{a.l+b.l,a.h+b.h};}
static size_t ix(size_t i,size_t j){return i*(i+1)/2+j;}
static Z binom(int n,int k){Z t;mpz_bin_uiui(t.get_mpz_t(),n,k);return t;}
static void req(bool b,const char*s){if(!b)throw std::runtime_error(s);}
static double dbl(const Z&x){mpf_class a(x,128),b(S,128);a/=b;return a.get_d();}
static constexpr long grid=1000000;
static std::vector<I> p,G;
// Find candidate integer vector by rounded LDL, then verify quadratic polynomial itself.
static std::vector<Z> witness(long x,int n){
 int maxn=2*n-1;
 std::vector<I>L(maxn+1);L[0]=L[1]=one();
 #pragma omp parallel for schedule(dynamic,8)
 for(int k=2;k<=maxn;k++){
   I t=one(),b=sc(p[k],x,grid);
   for(int j=1;j<k;j++)t=mul(t,add(sub(one(),sc(p[j],87,100)),b));
   L[k]=std::move(t);
 }
 std::vector<Z> A(size_t(n)*(n+1)/2),mult(n);
 for(int i=0;i<n;i++)for(int j=0;j<=i;j++)A[ix(i,j)]=mul(G[i-j],L[1+i+j]).l;
 for(int k=0;k<n;k++){
   const Z& d=A[ix(k,k)];
   if(d<=0){
     if(d==0)throw std::runtime_error("zero pivot");
     std::vector<Z> v(k+1);v[k]=S;
     for(int j=k-1;j>=0;j--){Z t=0;for(int i=j+1;i<=k;i++)t+=A[ix(i,j)]*v[i];mpz_tdiv_q_2exp(v[j].get_mpz_t(),t.get_mpz_t(),P);v[j]=-v[j];}
     Z upper=0;for(int i=0;i<=k;i++)for(int j=0;j<=i;j++){
       I a=mul(G[i-j],L[1+i+j]);Z prod=v[i]*v[j];if(i!=j)prod*=2;
       upper+=prod*(prod>=0?a.h:a.l);
     }
     req(upper<0,"candidate not certified");return v;
   }
   for(int i=k+1;i<n;i++){const Z&a=A[ix(i,k)];mpz_mul_2exp(mult[i].get_mpz_t(),a.get_mpz_t(),P);mpz_tdiv_q(mult[i].get_mpz_t(),mult[i].get_mpz_t(),d.get_mpz_t());}
   #pragma omp parallel
   {Z tmp;
    #pragma omp for schedule(dynamic,8)
    for(int i=k+1;i<n;i++){mpz_srcptr l=mult[i].get_mpz_t();size_t row=ix(i,0);for(int j=k+1;j<=i;j++){mpz_mul(tmp.get_mpz_t(),l,A[ix(j,k)].get_mpz_t());mpz_tdiv_q_2exp(tmp.get_mpz_t(),tmp.get_mpz_t(),P);mpz_sub(A[row+j].get_mpz_t(),A[row+j].get_mpz_t(),tmp.get_mpz_t());}}
   }
   for(int i=k+1;i<n;i++)A[ix(i,k)]=mult[i];
 }
 return {};
}
// Coefficients of Q(x+t) in t, scaled by S, after rescaling vector by 2^bits.
// Scaling is exact if v itself kept as integer and coefficient sums use v_i v_j.
static std::vector<I> polynomial(long x,const std::vector<Z>&v){
 const int d=v.size()-1, D=2*d, maxn=D+1;
 // A[n] is enclosed scaled by S * V^2, V=2^bits, where |v_i|<=V.
 Z ma=0;for(const Z&x:v){Z a=abs(x);if(a>ma)ma=a;}
 unsigned bits=mpz_sizeinbase(ma.get_mpz_t(),2);Z V2=Z(1)<<(2*bits);
 std::vector<I>A(maxn+1,zero());
 for(int i=0;i<=d;i++)for(int j=0;j<=i;j++){
   Z b=v[i]*v[j];if(i!=j)b*=2;
   if(b>=0){A[1+i+j].l+=b*G[i-j].l;A[1+i+j].h+=b*G[i-j].h;}
   else{A[1+i+j].l+=b*G[i-j].h;A[1+i+j].h+=b*G[i-j].l;}
 }
 for(int n=1;n<=maxn;n++){A[n].l=fl(A[n].l,V2);A[n].h=ce(A[n].h,V2);}
 std::vector<std::vector<I>> F(maxn+1);F[1]={one()};
 #pragma omp parallel for schedule(dynamic,4)
 for(int n=2;n<=maxn;n++){
   auto& f=F[n];f.assign(n,zero());f[0]=one();I b=p[n],b0=sc(b,x,grid);
   for(int j=1;j<n;j++){
     I a=add(sub(one(),sc(p[j],87,100)),b0);
     for(int k=j;k>=1;k--)f[k]=add(mul(a,f[k]),mul(b,f[k-1]));
     f[0]=mul(a,f[0]);
   }
 }
 std::vector<I> c(D+1,zero());for(int n=1;n<=maxn;n++)for(int k=0;k<n;k++)c[k]=add(c[k],smul(A[n],F[n][k]));
 req(c[0].h<0,"polynomial constant not negative");return c;
}
// Bernstein coefficients on t in [0,h/grid]. Exact upper bounds.
static bool negative(const std::vector<I>&c,long h,const std::vector<std::vector<Z>>&choose){
 int D=c.size()-1;
 std::vector<I>a(D+1);a[0]=c[0];I hp=one(),step{fl(S*h,Z(grid)),ce(S*h,Z(grid))};
 for(int k=1;k<=D;k++){hp=mul(hp,step);a[k]=smul(c[k],hp);}
 // First try all upper terms sum (monomial positivity bound); then Bernstein.
 Z u=a[0].h;for(int k=1;k<=D;k++)if(a[k].h>0)u+=a[k].h;if(u<0)return true;
 // Test endpoint first, then all coefficients. Use one rational common denominator per summand, directed ceil.
 Z end=0;for(const auto&t:a)end+=t.h;if(end>=0)return false;
 for(int j=1;j<D;j++){
   Z v=a[0].h;
   for(int k=1;k<=j;k++)v+=ce(a[k].h*choose[j][k],choose[D][k]);
   if(v>=0)return false;
 }
 return true;
}
int main(int argc,char**argv){try{
 long x=argc>1?atol(argv[1]):878700,stop=argc>2?atol(argv[2]):8000000;
 int n=argc>3?atoi(argv[3]):450;P=argc>4?atoi(argv[4]):1024;S=Z(1)<<P;
 req(0<x&&x<stop&&n>=2,"args");
 p.resize(2*n+2);G.resize(n);p[0]=G[0]=one();for(int j=1;j<(int)p.size();j++)p[j]=sc(p[j-1],100,101);for(int j=1;j<n;j++)G[j]=mul(G[j-1],p[2*j-1]);
 std::vector<std::vector<Z>> choose(2*n-1);for(int j=0;j<2*n-1;j++){choose[j].resize(j+1);for(int k=0;k<=j;k++)choose[j][k]=binom(j,k);}
 int count=0, cap=n;auto begin=std::chrono::steady_clock::now();
 while(x<stop){
   auto v=witness(x,cap);if(v.empty()&&cap<n)v=witness(x,n);req(!v.empty(),"no finite negative witness found");cap=std::min(n,int(v.size())+12);
   auto c=polynomial(x,v);
   long hi=std::min(stop-x,std::max(1000L,x/20)),lo=0;
   if(negative(c,hi,choose)){lo=hi;while(lo<stop-x){hi=std::min(stop-x,2*lo);if(negative(c,hi,choose)){lo=hi;}else break;}}
   while(hi-lo>1){long mid=lo+(hi-lo)/2;if(negative(c,mid,choose))lo=mid;else hi=mid;}
   req(lo>0,"grid step too small");
   // Use slightly shorter interval to preserve a comfortable margin at next endpoint.
   if(lo<stop-x)lo=std::max(1L,lo*3/4);
   req(negative(c,lo,choose),"final interval check");
   std::cout<<"PASS "<<x<<" "<<x+lo<<" degree="<<v.size()-1<<" count="<<++count<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
   x+=lo;
 }
 std::cout<<"EXACT NEGATIVE COVER COMPLETE grid="<<grid<<" intervals="<<count<<std::endl;return 0;
}catch(const std::exception&e){std::cerr<<"ERROR "<<e.what()<<std::endl;return 1;}}
