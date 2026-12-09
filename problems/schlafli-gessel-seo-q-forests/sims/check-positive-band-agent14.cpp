// Exact Bernstein matrix positivity on [p R,R], p=100/101, R=87/100.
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
static I sc(const I&a,long num,long den){return {fl(a.l*num,Z(den)),ce(a.h*num,Z(den))};}
static I one(){return{S,S};}static I zero(){return{0,0};}
static I sub(const I&a,const I&b){return{a.l-b.h,a.h-b.l};}
static I add(const I&a,const I&b){return{a.l+b.l,a.h+b.h};}
static size_t ix(size_t i,size_t j){return i*(i+1)/2+j;}
static void req(bool b,const char*s){if(!b)throw std::runtime_error(s);}
static double dbl(const Z&x){mpf_class a(x,128),b(S,128);a/=b;return a.get_d();}
static Z binom(int n,int k){Z t;mpz_bin_uiui(t.get_mpz_t(),n,k);return t;}
int main(int argc,char**argv){try{
 const int n=argc>1?atoi(argv[1]):1800,D=argc>2?atoi(argv[2]):84;
 P=argc>3?atoi(argv[3]):768;S=Z(1)<<P;
 int start=argc>4?atoi(argv[4]):0, end=argc>5?atoi(argv[5]):D;
 int shift0=argc>6?atoi(argv[6]):0,shift1=argc>7?atoi(argv[7]):1;
 req(0<=start&&start<=end&&end<=D&&0<=shift0&&shift0<=shift1&&shift1<=1,"args");
 const int J=1000,GJ=1000,maxn=2*n-1,maxpow=std::max(maxn+2,2*GJ+4);
 std::vector<I> p(maxpow+1);p[0]=one();for(int j=1;j<=maxpow;j++)p[j]=sc(p[j-1],100,101);
 I lam=one(),C=one(),T=one();for(int j=1;j<=J;j++){lam=mul(lam,sub(one(),sc(p[j],87,100)));C=mul(C,sub(one(),p[2*j]));T=mul(T,sub(one(),p[2*j-1]));}
 I lt=sub(one(),sc(p[J+1],8787,100)),ct=sub(one(),sc(p[2*J+2],10201,201)),tt=sub(one(),sc(p[2*J+1],10201,201));
 req(lt.l>0&&ct.l>0&&tt.l>0,"tail lower bounds");
 Z lamlo=fls(lam.l*lt.l),lamhi=lam.h,clo=fls(C.l*ct.l),tlo=fls(T.l*tt.l),glo=fls(fls(clo*tlo)*tlo);
 req(lamlo>0&&glo>0,"precision");
 I reserve{fl(3*lamhi,Z(4)),ce(3*lamhi,Z(4))};
 std::vector<I> G(n);G[0]=one();for(int d=1;d<n;d++)G[d]=mul(G[d-1],p[2*d-1]);
 // t in [0,1], z=pR+(R-pR)t. Each factor a+b t has a,b>=0, a+b<=1.
 // Exact directed dyadic coefficient enclosures; tail stores upper sum of omitted coefficients.
 std::vector<std::vector<I>> c(maxn+1,std::vector<I>(D+1,zero()));std::vector<Z> tail(maxn+1);
 c[0][0]={fl(S*100,Z(13)),ce(S*100,Z(13))};c[1][0]=one();
 auto begin=std::chrono::steady_clock::now();
 #pragma omp parallel for schedule(dynamic,8)
 for(int k=2;k<=maxn;k++){
   auto& f=c[k];f[0]=one(); I b=sc(p[k],87,10100); Z t=0;
   for(int j=1;j<k;j++){
     I a=add(sub(one(),sc(p[j],87,100)),sc(p[k+1],87,100));
     I ab=add(a,b);if(ab.h>S)ab.h=S;
     // t_new <= (a+b)*t_old + b*f_D, using scaled upper bounds.
     if(j>D)t=ces(ab.h*t+b.h*f[D].h);
     for(int d=std::min(j,D);d>=1;d--)f[d]=add(mul(a,f[d]),mul(b,f[d-1]));
     f[0]=mul(a,f[0]);
   }
   tail[k]=t;
 }
 Z tailmax=0;for(auto&t:tail)if(t>tailmax)tailmax=t;
 std::cout<<"PREP n="<<n<<" D="<<D<<" P="<<P<<" lambda="<<dbl(lamlo)<<" g="<<dbl(glo)<<" max_tail="<<dbl(tailmax)<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
 req(4*Z(n)*tailmax*S<lamlo*glo,"tail alone exceeds slack");
 std::vector<Z> den(D+1);for(int k=0;k<=D;k++)den[k]=binom(D,k);
 std::vector<Z> A(size_t(n)*(n+1)/2),mult(n);
 // Order endpoints first to catch failure early, then interior.
 std::vector<int> order;for(int j:{start,end,(start+end)/2})if(std::find(order.begin(),order.end(),j)==order.end())order.push_back(j);for(int j=start;j<=end;j++)if(std::find(order.begin(),order.end(),j)==order.end())order.push_back(j);
 for(int j:order){
   std::vector<Z> num(j+1);for(int k=0;k<=j;k++)num[k]=binom(j,k);
   std::vector<I> H(maxn+1);
   #pragma omp parallel for schedule(dynamic,32)
   for(int m=0;m<=maxn;m++){
     I v=c[m][0];for(int k=1;k<=j;k++){v.l+=fl(c[m][k].l*num[k],den[k]);v.h+=ce(c[m][k].h*num[k],den[k]);}
     H[m]=sub(v,reserve);
   }
   for(int m=0;m<=maxn;m++)req(H[m].l>=0,"matrix factor");
   for(int s=shift0;s<=shift1;s++){
     Z wmax=0;
     for(int i=0;i<n;i++)for(int k=0;k<=i;k++){I v=mul(G[i-k],H[s+i+k]);A[ix(i,k)]=v.l;Z w=v.h-v.l;if(w>wmax)wmax=w;}
     Z maxcol=0,mindiag=0;
     for(int k=0;k<n;k++){
       const Z& d=A[ix(k,k)];if(d<=0){std::cout<<"FAIL j="<<j<<" shift="<<s<<" pivot="<<k<<" value="<<dbl(d)<<std::endl;return 2;}
       if(k==0||d<mindiag)mindiag=d;if(d>maxcol)maxcol=d;
       for(int i=k+1;i<n;i++){const Z&a=A[ix(i,k)];Z ab=abs(a);if(ab>maxcol)maxcol=ab;mpz_mul_2exp(mult[i].get_mpz_t(),a.get_mpz_t(),P);mpz_tdiv_q(mult[i].get_mpz_t(),mult[i].get_mpz_t(),d.get_mpz_t());}
       #pragma omp parallel
       {Z tmp;
        #pragma omp for schedule(dynamic,8)
        for(int i=k+1;i<n;i++){mpz_srcptr l=mult[i].get_mpz_t();size_t row=ix(i,0);for(int h=k+1;h<=i;h++){mpz_mul(tmp.get_mpz_t(),l,A[ix(h,k)].get_mpz_t());mpz_tdiv_q_2exp(tmp.get_mpz_t(),tmp.get_mpz_t(),P);mpz_sub(A[row+h].get_mpz_t(),A[row+h].get_mpz_t(),tmp.get_mpz_t());}}
       }
     }
     Z b=ce(maxcol,S)+1,err=Z(n)*(wmax+Z(n)*(2*b+2)+tailmax);
     bool ok=4*err*S<=lamlo*glo;
     std::cout<<(ok?"PASS":"FAIL")<<" j="<<j<<" shift="<<s<<" minpivot="<<dbl(mindiag)<<" err_bits="<<mpz_sizeinbase(err.get_mpz_t(),2)<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
     if(!ok)return 3;
   }
 }
 std::cout<<"ALL REQUESTED BERNSTEIN COEFFICIENTS PASS"<<std::endl;return 0;
}catch(const std::exception&e){std::cerr<<"ERROR "<<e.what()<<std::endl;return 1;}}
