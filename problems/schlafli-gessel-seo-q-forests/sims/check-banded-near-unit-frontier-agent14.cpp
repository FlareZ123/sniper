// Exact directed-dyadic banded LDL + Bernstein certificates for q=101/100, rho=-87/100.
// Usage: n bandwidth P D zlo zhi alpha shift0 shift1 [reserve_num reserve_den]
// zlo,zhi in millionths; alpha=0 tests B, alpha>0 tests B-B'/alpha.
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
 req(argc>=10,"args");
 const int n=atoi(argv[1]), W=atoi(argv[2]), D=atoi(argv[4]);P=atoi(argv[3]);S=Z(1)<<P;
 const long lo=atol(argv[5]),hi=atol(argv[6]),alpha=atol(argv[7]);const int shift0=atoi(argv[8]),shift1=atoi(argv[9]);
 const int resnum=argc>10?atoi(argv[10]):3,resden=argc>11?atoi(argv[11]):4;
 req(0<=lo&&lo<=hi&&hi<=878700&&alpha>=0&&0<=shift0&&shift0<=shift1&&shift1<=2&&0<W&&W<n&&0<=D&&resnum>0&&resnum<resden,"args");
 req(hi>lo||D==0,"point degree");
 const int J=1000,GJ=1000,maxn=2*n,maxpow=std::max({maxn+2,2*GJ+4,2*W+3});
 std::vector<I> p(maxpow+1);p[0]=one();for(int j=1;j<=maxpow;j++)p[j]=sc(p[j-1],100,101);
 I lam=one(),C=one(),T=one();for(int j=1;j<=J;j++){lam=mul(lam,sub(one(),sc(p[j],87,100)));C=mul(C,sub(one(),p[2*j]));T=mul(T,sub(one(),p[2*j-1]));}
 I lt=sub(one(),sc(p[J+1],8787,100)),ct=sub(one(),sc(p[2*J+2],10201,201)),tt=sub(one(),sc(p[2*J+1],10201,201));
 req(lt.l>0&&ct.l>0&&tt.l>0,"tail lower bounds");
 Z lamlo=fls(lam.l*lt.l),lamhi=lam.h,clo=fls(C.l*ct.l),tlo=fls(T.l*tt.l),glo=fls(fls(clo*tlo)*tlo);
 req(lamlo>0&&glo>0,"precision");
 I reserve{fl(resnum*lamhi,Z(resden)),ce(resnum*lamhi,Z(resden))};
 std::vector<I> G(W+2);G[0]=one();for(int d=1;d<=W+1;d++)G[d]=mul(G[d-1],p[2*d-1]);
 // For m>=1, L_m<=1 throughout z<=qR. In derivative mode, alpha>0 and
 // 0<=L'_m<= (m-1)p^m<=101 (all other product factors <=1).
 // L_0=100/13, so |L_m-L'_m/alpha-reserve|<= 110 for all m.
 // Each off-band true entry of every truncated Bernstein matrix is bounded
 // by 110*G[W+1]. We allow this in the backward error, separately from tail.
 Z offband=110*G[W+1].h;
 // Product of affine nonnegative factors. Derivative coefficients are formed
 // by carrying a second polynomial g=dL/dz directly (no division by interval width).
 // Omitted coefficient mass of f and g is bounded by exact recurrence.
 std::vector<std::vector<I>> c(maxn+1,std::vector<I>(D+1,zero()));std::vector<Z> tail(maxn+1);
 c[0][0]={fl(S*100,Z(13)),ce(S*100,Z(13))};c[1][0]=one();
 auto begin=std::chrono::steady_clock::now();
 #pragma omp parallel for schedule(dynamic,8)
 for(int k=2;k<=maxn;k++){
   auto& f=c[k];f[0]=one();std::vector<I> g(D+1,zero()); I b=sc(p[k],hi-lo,1000000);Z tf=0,tg=0;
   // Fixed truncation degree D. For point tests the omitted mass is zero.
   for(int j=1;j<k;j++){
     I a=add(sub(one(),sc(p[j],87,100)),sc(p[k],lo,1000000));I ab=add(a,b);if(ab.h>S)ab.h=S;
     if(j>D){if(alpha){tg=ces(ab.h*tg+b.h*g[D].h+p[k].h*tf);}tf=ces(ab.h*tf+b.h*f[D].h);}
     if(alpha){for(int d=std::min(j,D);d>=1;d--)g[d]=add(add(mul(a,g[d]),mul(b,g[d-1])),mul(p[k],f[d]));g[0]=add(mul(a,g[0]),mul(p[k],f[0]));}
     for(int d=std::min(j,D);d>=1;d--)f[d]=add(mul(a,f[d]),mul(b,f[d-1]));f[0]=mul(a,f[0]);
   }
   if(alpha){for(int d=0;d<=D;d++)f[d]=sub(f[d],sc(g[d],1,alpha));tail[k]=tf+ce(tg,Z(alpha));}else tail[k]=tf;
 }
 Z tailmax=0;for(auto&t:tail)if(t>tailmax)tailmax=t;
 std::cout<<"PREP n="<<n<<" W="<<W<<" D="<<D<<" P="<<P<<" z="<<lo<<","<<hi<<" alpha="<<alpha<<" lambda="<<dbl(lamlo)<<" g="<<dbl(glo)<<" tail="<<dbl(tailmax)<<" offband="<<dbl(offband)<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
 // Budget lambda_lo*g_lo/4, i.e. finite positivity >=(resnum/resden-1/4)lambda G.
 req(4*Z(n)*(tailmax+offband)*S<lamlo*glo,"tail alone exceeds slack");
 std::vector<Z> den(D+1);for(int k=0;k<=D;k++)den[k]=binom(D,k);
 std::vector<Z> A(size_t(n)*(W+1)),mult(n);
 std::vector<int> order;for(int j:{0,D,D/2})if(std::find(order.begin(),order.end(),j)==order.end())order.push_back(j);for(int j=0;j<=D;j++)if(std::find(order.begin(),order.end(),j)==order.end())order.push_back(j);
 for(int j:order){
   std::vector<Z> num(j+1);for(int k=0;k<=j;k++)num[k]=binom(j,k);
   std::vector<I> H(maxn+1);
   #pragma omp parallel for schedule(dynamic,32)
   for(int m=0;m<=maxn;m++){
     I v=c[m][0];for(int k=1;k<=j;k++){v.l+=fl(c[m][k].l*num[k],den[k]);v.h+=ce(c[m][k].h*num[k],den[k]);}H[m]=sub(v,reserve);
   }
   // Off-band entry bound checked directly from the computed Bernstein moments.
   for(int m=0;m<=maxn;m++)req(H[m].l>=-110*S&&H[m].h<=110*S,"offband bound");
   for(int s=shift0;s<=shift1;s++){
     Z wmax=0;
     for(int i=0;i<n;i++)for(int k=std::max(0,i-W);k<=i;k++){I v=smul(G[i-k],H[s+i+k]);A[ix(i,k,W)]=v.l;Z w=v.h-v.l;if(w>wmax)wmax=w;}
     Z maxcol=0,mindiag=0;
     for(int k=0;k<n;k++){
       const Z& d=A[ix(k,k,W)];if(d<=0){std::cout<<"FAIL j="<<j<<" shift="<<s<<" pivot="<<k<<" value="<<dbl(d)<<std::endl;return 2;}
       if(k==0||d<mindiag)mindiag=d;if(d>maxcol)maxcol=d;
       int last=std::min(n-1,k+W);
       for(int i=k+1;i<=last;i++){const Z&a=A[ix(i,k,W)];Z ab=abs(a);if(ab>maxcol)maxcol=ab;mpz_mul_2exp(mult[i].get_mpz_t(),a.get_mpz_t(),P);mpz_tdiv_q(mult[i].get_mpz_t(),mult[i].get_mpz_t(),d.get_mpz_t());}
       #pragma omp parallel
       {Z tmp;
        #pragma omp for schedule(dynamic,8)
        for(int i=k+1;i<=last;i++){mpz_srcptr l=mult[i].get_mpz_t();for(int h=k+1;h<=i;h++){mpz_mul(tmp.get_mpz_t(),l,A[ix(h,k,W)].get_mpz_t());mpz_tdiv_q_2exp(tmp.get_mpz_t(),tmp.get_mpz_t(),P);mpz_sub(A[ix(i,h,W)].get_mpz_t(),A[ix(i,h,W)].get_mpz_t(),tmp.get_mpz_t());}}
       }
     }
     Z b=ce(maxcol,S)+1,err=Z(n)*(wmax+Z(W+1)*(2*b+2)+tailmax+offband);
     bool ok=4*err*S<=lamlo*glo;
     std::cout<<(ok?"PASS":"FAIL")<<" j="<<j<<" shift="<<s<<" minpivot="<<dbl(mindiag)<<" err_bits="<<mpz_sizeinbase(err.get_mpz_t(),2)<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
     if(!ok)return 3;
   }
 }
 std::cout<<"ALL REQUESTED BERNSTEIN COEFFICIENTS PASS"<<std::endl;return 0;
}catch(const std::exception&e){std::cerr<<"ERROR "<<e.what()<<std::endl;return 1;}}
