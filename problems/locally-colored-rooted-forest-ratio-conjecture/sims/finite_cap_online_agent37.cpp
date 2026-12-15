// Exact online convolution engine for capped locally coloured rooted forests.
// Each product is assigned once by the first binary split separating the
// larger input index from its output index. All divisions are exact.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <chrono>
#include <string>
using Z=mpz_class;
using V=std::vector<Z>;
using W=uint64_t;
struct Counts {V t,f;};
static unsigned bits(const Z &x){return x==0?0:mpz_sizeinbase(x.get_mpz_t(),2);}
static Z exact_div(const Z &x,unsigned d){assert(mpz_divisible_ui_p(x.get_mpz_t(),d));Z z;mpz_divexact_ui(z.get_mpz_t(),x.get_mpz_t(),d);return z;}
static void addprod(Z &out,const Z&a,const Z&b){if(a!=0&&b!=0)mpz_addmul(out.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());}
// Add [x^n] A[a:b]B[c:d] for lo<=n<hi; all coefficients nonnegative.
static void product(const V&A,int a,int b,const V&B,int c,int d,V&O,int lo,int hi){
 if(a>=b||c>=d||a+c>=hi||b+d-2<lo)return;
 b=std::min(b,hi-c); d=std::min(d,hi-a);
 while(a<b&&A[a]==0)++a;while(a<b&&A[b-1]==0)--b;
 while(c<d&&B[c]==0)++c;while(c<d&&B[d-1]==0)--d;
 if(a>=b||c>=d||a+c>=hi||b+d-2<lo)return;
 int p=b-a,q=d-c;
 if((long long)p*q<=5000||std::min(p,q)<=8){
   for(int i=a;i<b;++i)if(A[i]!=0)
    for(int j=std::max(c,lo-i);j<std::min(d,hi-i);++j)
     addprod(O[i+j],A[i],B[j]);
   return;
 }
 unsigned ba=0,bb=0;
 for(int i=a;i<b;++i)ba=std::max(ba,bits(A[i]));
 for(int j=c;j<d;++j)bb=std::max(bb,bits(B[j]));
 if(!ba||!bb)return;
 unsigned extra=0;for(int z=std::min(p,q);z>0;z>>=1)++extra;
 size_t w=(ba+bb+extra+63)/64;assert(w>0);
 std::vector<W> pa((size_t)p*w),pb((size_t)q*w),pc((size_t)(p+q)*w);
 for(int i=a;i<b;++i){size_t count=0;mpz_export(pa.data()+(size_t)(i-a)*w,&count,-1,8,0,0,A[i].get_mpz_t());assert(count<=w);}
 for(int j=c;j<d;++j){size_t count=0;mpz_export(pb.data()+(size_t)(j-c)*w,&count,-1,8,0,0,B[j].get_mpz_t());assert(count<=w);}
 Z za,zb,zc,z;
 mpz_import(za.get_mpz_t(),pa.size(),-1,8,0,0,pa.data());
 mpz_import(zb.get_mpz_t(),pb.size(),-1,8,0,0,pb.data());
 mpz_mul(zc.get_mpz_t(),za.get_mpz_t(),zb.get_mpz_t());
 size_t nc=0;mpz_export(pc.data(),&nc,-1,8,0,0,zc.get_mpz_t());assert(nc<=pc.size());
 for(int n=std::max(lo,a+c);n<std::min(hi,b+d-1);++n){
   mpz_import(z.get_mpz_t(),w,-1,8,0,0,pc.data()+(size_t)(n-a-c)*w);O[n]+=z;
 }
}
struct Engine{
 int N,m; V t,f,B,af;std::vector<V> A,S,acc;
 Engine(int N,int m):N(N),m(m),t(N+1),f(N+1),B(N+1),af(N+1),
 A(m+1,V(N+1)),S(m+1,V(N+1)),acc(m+1,V(N+1)){assert(m>=1&&N>=1);f[0]=1;A[0][0]=1;t[1]=1;}
 void leaf(int n){
   for(int k=n;k<=N;k+=n)B[k]+=t[n]*n;
   f[n]=exact_div(af[n]+B[n],n);
   for(int j=1;j<=m&&j<=n;++j)if(n%j==0)S[j][n]=f[n/j];
   for(int k=1;k<=std::min(m,n);++k){
     Z z=acc[k][n];if(n%k==0)z+=f[n/k];A[k][n]=exact_div(z,k);
   }
   if(n<N)for(int k=1;k<=std::min(m,n);++k)t[n+1]+=A[k][n];
 }
 void pair(const V&a,const V&b,V&out,int l,int mid,int r){
   int p=std::min(mid,r-l);
   product(a,l,mid,b,1,p,out,mid,r);
   product(a,1,std::min(l,r-l),b,l,mid,out,mid,r);
 }
 void solve(int l,int r){
   if(r-l==1){leaf(l);return;}
   int mid=l+(r-l)/2;solve(l,mid);
   pair(B,f,af,l,mid,r);
   for(int k=2;k<=m;++k)for(int j=1;j<k;++j)pair(S[j],A[k-j],acc[k],l,mid,r);
   solve(mid,r);
 }
 Counts run(){solve(1,N+1);return {std::move(t),std::move(f)};}
};
static Counts slow(int N,int m){
 V t(N+1),f(N+1),B(N+1);std::vector<V>A(m+1,V(N+1));
 t[1]=1;f[0]=1;A[0][0]=1;
 for(int n=1;n<=N;++n){
   for(int k=n;k<=N;k+=n)B[k]+=t[n]*n;
   Z z;for(int j=1;j<=n;++j)addprod(z,B[j],f[n-j]);f[n]=exact_div(z,n);
   for(int k=1;k<=std::min(m,n);++k){
     Z u;for(int j=1;j<=k;++j)for(int d=1;j*d<=n;++d)addprod(u,f[d],A[k-j][n-j*d]);
     A[k][n]=exact_div(u,k);
   }
   if(n<N)for(int k=1;k<=std::min(m,n);++k)t[n+1]+=A[k][n];
 }return {t,f};
}
int main(int argc,char**argv){
 if(argc==1){
   for(int m=1;m<=9;++m){auto a=Engine(301,m).run(),b=slow(301,m);assert(a.t==b.t&&a.f==b.f);}
   for(int m:{2,4,7}){auto a=Engine(413,m).run(),b=slow(413,m);assert(a.t==b.t&&a.f==b.f);}
   std::cout<<"CONVOLUTION_EXACT_REFERENCE_PASS\n";return 0;
 }
 int s=std::stoi(argv[1]),N=std::stoi(argv[2]);
 auto a=Engine(N,s-1).run(),b=Engine(N,s).run();
 for(int n=1;n<=N;++n){
  Z cross=b.t[n]*a.f[n-1]-a.t[n]*b.f[n-1];
  assert(n<=s?cross==0:cross>0);
 }
 std::cout<<"FINITE_CROSS_PASS "<<s<<" "<<N<<"\n";
 if(argc>=5){
  long num=std::stol(argv[3]),den=std::stol(argv[4]);
  assert(b.t[N]*den>b.f[N-1]*num);
  std::cout<<"ORDER_CROSSOVER_PASS "<<s<<" "<<N<<" "<<num<<"/"<<den<<"\n";
 }
}
