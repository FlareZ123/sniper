// Exact negative diagonal polynomial-square band. q=101/100, R in millionths.
// Rounded LDL proposes a vector; interval Bernstein directly certifies the original quadratic.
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
static void req(bool b,const char*s){if(!b)throw std::runtime_error(s);}
static double dbl(const Z&x){mpf_class a(x,128),b(S,128);a/=b;return a.get_d();}
static Z binom(int n,int k){Z t;mpz_bin_uiui(t.get_mpz_t(),n,k);return t;}
static constexpr long grid=1000000;
static std::vector<I> p,G;
static int shift;
static std::vector<Z> witness(long x,int n){
 int maxn=2*n;
 std::vector<I>L(maxn+1);L[0]=L[1]=one();
 #pragma omp parallel for schedule(dynamic,8)
 for(int k=2;k<=maxn;k++){
   I t=one();for(int j=1;j<k;j++){I b=sub(p[j],p[k]);if(b.l<0)b.l=0;t=mul(t,sub(one(),sc(b,x,grid)));}L[k]=std::move(t);
 }
 std::vector<Z> A(size_t(n)*(n+1)/2),mult(n);
 for(int i=0;i<n;i++)for(int j=0;j<=i;j++)A[ix(i,j)]=mul(G[i-j],L[shift+i+j]).l;
 for(int k=0;k<n;k++){
   const Z& d=A[ix(k,k)];
   if(d<=0){
     req(d<0,"zero pivot");std::vector<Z> v(k+1);v[k]=S;
     for(int j=k-1;j>=0;j--){Z t=0;for(int i=j+1;i<=k;i++)t+=A[ix(i,j)]*v[i];mpz_tdiv_q_2exp(v[j].get_mpz_t(),t.get_mpz_t(),P);v[j]=-v[j];}
     Z upper=0;for(int i=0;i<=k;i++)for(int j=0;j<=i;j++){
       I a=mul(G[i-j],L[shift+i+j]);Z prod=v[i]*v[j];if(i!=j)prod*=2;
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
static std::vector<I> polynomial(long x,const std::vector<Z>&v){
 const int d=v.size()-1,D=2*d+shift-1,maxn=2*d+shift;
 Z ma=0;for(const Z&x:v){Z a=abs(x);if(a>ma)ma=a;}
 unsigned bits=mpz_sizeinbase(ma.get_mpz_t(),2);Z V2=Z(1)<<(2*bits);
 std::vector<I>A(maxn+1,zero());
 for(int i=0;i<=d;i++)for(int j=0;j<=i;j++){
   Z b=v[i]*v[j];if(i!=j)b*=2;
   if(b>=0){A[shift+i+j].l+=b*G[i-j].l;A[shift+i+j].h+=b*G[i-j].h;}
   else{A[shift+i+j].l+=b*G[i-j].h;A[shift+i+j].h+=b*G[i-j].l;}
 }
 for(int n=0;n<=maxn;n++){A[n].l=fl(A[n].l,V2);A[n].h=ce(A[n].h,V2);}
 std::vector<std::vector<I>> F(maxn+1);F[0]=F[1]={one()};
 #pragma omp parallel for schedule(dynamic,4)
 for(int n=2;n<=maxn;n++){
   auto& f=F[n];f.assign(n,zero());f[0]=one();
   for(int j=1;j<n;j++){
     I b=sub(p[j],p[n]);if(b.l<0)b.l=0;I a=sub(one(),sc(b,x,grid));
     for(int k=j;k>=1;k--)f[k]=add(mul(a,f[k]),mul(b,f[k-1]));f[0]=mul(a,f[0]);
   }
   // L_n(x+t) has alternating signs, calculated as positive magnitudes.
   for(int k=1;k<n;k+=2)f[k]={-f[k].h,-f[k].l};
 }
 std::vector<I> c(D+1,zero());for(int n=0;n<=maxn;n++)for(int k=0;k<(int)F[n].size();k++)c[k]=add(c[k],smul(A[n],F[n][k]));
 req(c[0].h<0,"polynomial constant not negative");return c;
}
static bool negative(const std::vector<I>&c,long h,const std::vector<std::vector<Z>>&choose){
 int D=c.size()-1;std::vector<I>a(D+1);a[0]=c[0];I hp=one(),step{fl(S*h,Z(grid)),ce(S*h,Z(grid))};
 for(int k=1;k<=D;k++){hp=mul(hp,step);a[k]=smul(c[k],hp);}
 Z u=a[0].h;for(int k=1;k<=D;k++)if(a[k].h>0)u+=a[k].h;if(u<0)return true;
 Z end=0;for(const auto&t:a)end+=t.h;if(end>=0)return false;
 for(int j=1;j<D;j++){Z v=a[0].h;for(int k=1;k<=j;k++)v+=ce(a[k].h*choose[j][k],choose[D][k]);if(v>=0)return false;}
 return true;
}
int main(int argc,char**argv){try{
 req(argc>=6,"args: lo hi cap precision shift");long x=atol(argv[1]),stop=atol(argv[2]);int n=atoi(argv[3]);P=atoi(argv[4]);S=Z(1)<<P;shift=atoi(argv[5]);
 req(0<x&&x<=stop&&stop<grid&&n>=2&&shift>=0&&shift<=1,"args");
 p.resize(2*n+2);G.resize(n);p[0]=G[0]=one();for(int j=1;j<(int)p.size();j++)p[j]=sc(p[j-1],100,101);for(int j=1;j<n;j++)G[j]=mul(G[j-1],p[2*j-1]);
 std::vector<std::vector<Z>> choose(2*n+1);for(int j=0;j<2*n+1;j++){choose[j].resize(j+1);for(int k=0;k<=j;k++)choose[j][k]=binom(j,k);}
 int count=0,cap=n;auto begin=std::chrono::steady_clock::now();
 if(x==stop){auto v=witness(x,n);req(!v.empty(),"point not certified");std::cout<<"EXACT NEGATIVE POINT "<<x<<" shift="<<shift<<" degree="<<v.size()-1<<std::endl;return 0;}
 while(x<stop){auto v=witness(x,cap);if(v.empty()&&cap<n)v=witness(x,n);req(!v.empty(),"no finite negative witness found");cap=std::min(n,int(v.size())+12);auto c=polynomial(x,v);
   long hi=stop-x,lo=0;while(hi-lo>1){long mid=lo+(hi-lo)/2;if(negative(c,mid,choose))lo=mid;else hi=mid;}if(negative(c,hi,choose))lo=hi;
   req(lo>0,"grid step too small");if(lo<stop-x)lo=std::max(1L,lo*3/4);req(negative(c,lo,choose),"final interval check");
   std::cout<<"PASS "<<x<<" "<<x+lo<<" degree="<<v.size()-1<<" count="<<++count<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;x+=lo;
 }
 std::cout<<"EXACT NEGATIVE COVER COMPLETE grid="<<grid<<" intervals="<<count<<std::endl;return 0;
}catch(const std::exception&e){std::cerr<<"ERROR "<<e.what()<<std::endl;return 1;}}
