// Uniform negative-diagonal positivity. q=101/100, R in [lo,hi]/1e6.
// Exact banded dyadic LDL with Bernstein parameter enclosure and variable lambda reserve.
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
static size_t ix(size_t i,size_t j,int W){return i*size_t(W+1)+(i-j);}
static void req(bool b,const char*s){if(!b)throw std::runtime_error(s);}
static double dbl(const Z&x){mpf_class a(x,128),b(S,128);a/=b;return a.get_d();}
static Z binom(int n,int k){Z t;mpz_bin_uiui(t.get_mpz_t(),n,k);return t;}
int main(int argc,char**argv){try{
 req(argc>=8,"args");
 const int n=atoi(argv[1]), W=atoi(argv[2]), D=atoi(argv[4]);P=atoi(argv[3]);S=Z(1)<<P;
 const long lo=atol(argv[5]),hi=atol(argv[6]);const int shift=atoi(argv[7]);
 req(0<=lo&&lo<=hi&&hi<=870000&&shift>=1&&shift<=2&&0<W&&W<n&&0<=D,"args");
 const int J=1000,GJ=1000,maxn=2*n+2,maxpow=std::max({maxn+2,2*GJ+4,2*W+3});
 std::vector<I> p(maxpow+1);p[0]=one();for(int j=1;j<=maxpow;j++)p[j]=sc(p[j-1],100,101);
 I lam=one(),C=one(),T=one();for(int j=1;j<=J;j++){lam=mul(lam,sub(one(),sc(p[j],hi,1000000)));C=mul(C,sub(one(),p[2*j]));T=mul(T,sub(one(),p[2*j-1]));}
 I lt=sub(one(),sc(p[J+1],101*hi,1000000)),ct=sub(one(),sc(p[2*GJ+2],10201,201)),tt=sub(one(),sc(p[2*GJ+1],10201,201));
 req(lt.l>0&&ct.l>0&&tt.l>0,"tail lower bounds");
 Z lamlo=fls(lam.l*lt.l),clo=fls(C.l*ct.l),tlo=fls(T.l*tt.l),glo=fls(fls(clo*tlo)*tlo);
 req(lamlo>0&&glo>0,"precision");
 std::vector<I> G(W+2);G[0]=one();for(int d=1;d<=W+1;d++)G[d]=mul(G[d-1],p[2*d-1]);
 Z offband=2*G[W+1].h;
 std::vector<std::vector<I>> c(maxn+1,std::vector<I>(D+1,zero()));std::vector<Z> tail(maxn+1);
 auto make=[&](std::vector<I>&f,int k,bool lambda){f[0]=one();Z tf=0;int last=lambda?J:k-1;for(int j=1;j<=last;j++){
   I d=lambda?p[j]:sub(p[j],p[k]);if(d.l<0)d.l=0;
   I a=sub(one(),sc(d,hi,1000000)),b=sc(d,hi-lo,1000000),ab=add(a,b);if(ab.h>S)ab.h=S;
   if(j>D)tf=ces(ab.h*tf+b.h*f[D].h);
   for(int u=std::min(j,D);u>=1;u--)f[u]=add(mul(a,f[u]),mul(b,f[u-1]));f[0]=mul(a,f[0]);
 }return tf;};
 auto begin=std::chrono::steady_clock::now();c[1][0]=one();
 #pragma omp parallel for schedule(dynamic,8)
 for(int k=2;k<=maxn;k++)tail[k]=make(c[k],k,false);
 std::vector<I> lamcoef(D+1,zero());Z lam_tail=make(lamcoef,0,true);
 Z tailmax=0;for(auto&t:tail)if(t>tailmax)tailmax=t;tailmax+=ce(3*lam_tail,Z(4));
 for(int m=1;m<=maxn;m++)for(int k=0;k<=D;k++)c[m][k]=sub(c[m][k],sc(lamcoef[k],3,4));
 std::cout<<"PREP n="<<n<<" W="<<W<<" D="<<D<<" P="<<P<<" R="<<lo<<","<<hi<<" lambda="<<dbl(lamlo)<<" g="<<dbl(glo)<<" tail="<<dbl(tailmax)<<" offband="<<dbl(offband)<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
 req(4*Z(n)*(tailmax+offband)*S<lamlo*glo,"tail alone exceeds slack");
 std::vector<Z> den(D+1);for(int k=0;k<=D;k++)den[k]=binom(D,k);
 std::vector<Z> A(size_t(n)*(W+1)),mult(n);
 std::vector<int> order;for(int j:{0,D,D/2})if(std::find(order.begin(),order.end(),j)==order.end())order.push_back(j);for(int j=0;j<=D;j++)if(std::find(order.begin(),order.end(),j)==order.end())order.push_back(j);
 for(int j:order){std::vector<Z> num(j+1);for(int k=0;k<=j;k++)num[k]=binom(j,k);std::vector<I> H(maxn+1);
 #pragma omp parallel for schedule(dynamic,32)
 for(int m=1;m<=maxn;m++){I v=c[m][0];for(int k=1;k<=j;k++){v.l+=fl(c[m][k].l*num[k],den[k]);v.h+=ce(c[m][k].h*num[k],den[k]);}H[m]=v;}
 for(int m=1;m<=maxn;m++)req(H[m].l>=-2*S&&H[m].h<=2*S,"offband bound");
 Z wmax=0;for(int i=0;i<n;i++)for(int k=std::max(0,i-W);k<=i;k++){I v=smul(G[i-k],H[shift+i+k]);A[ix(i,k,W)]=v.l;Z w=v.h-v.l;if(w>wmax)wmax=w;}
 Z maxcol=0,mindiag=0;
 for(int k=0;k<n;k++){const Z& d=A[ix(k,k,W)];if(d<=0){std::cout<<"FAIL j="<<j<<" shift="<<shift<<" pivot="<<k<<" value="<<dbl(d)<<std::endl;return 2;}if(k==0||d<mindiag)mindiag=d;if(d>maxcol)maxcol=d;int last=std::min(n-1,k+W);
 for(int i=k+1;i<=last;i++){const Z&a=A[ix(i,k,W)];Z ab=abs(a);if(ab>maxcol)maxcol=ab;mpz_mul_2exp(mult[i].get_mpz_t(),a.get_mpz_t(),P);mpz_tdiv_q(mult[i].get_mpz_t(),mult[i].get_mpz_t(),d.get_mpz_t());}
 #pragma omp parallel
 {Z tmp;
 #pragma omp for schedule(dynamic,8)
 for(int i=k+1;i<=last;i++){mpz_srcptr l=mult[i].get_mpz_t();for(int h=k+1;h<=i;h++){mpz_mul(tmp.get_mpz_t(),l,A[ix(h,k,W)].get_mpz_t());mpz_tdiv_q_2exp(tmp.get_mpz_t(),tmp.get_mpz_t(),P);mpz_sub(A[ix(i,h,W)].get_mpz_t(),A[ix(i,h,W)].get_mpz_t(),tmp.get_mpz_t());}}}
 }
 Z b=ce(maxcol,S)+1,err=Z(n)*(wmax+Z(W+1)*(2*b+2)+tailmax+offband);bool ok=4*err*S<=lamlo*glo;
 std::cout<<(ok?"PASS":"FAIL")<<" j="<<j<<" shift="<<shift<<" minpivot="<<dbl(mindiag)<<" err_bits="<<mpz_sizeinbase(err.get_mpz_t(),2)<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;if(!ok)return 3;
 }
 std::cout<<"ALL REQUESTED BERNSTEIN COEFFICIENTS PASS"<<std::endl;return 0;
}catch(const std::exception&e){std::cerr<<"ERROR "<<e.what()<<std::endl;return 1;}}
