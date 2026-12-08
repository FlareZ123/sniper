// Exact truncated Euler-corner evaluation for all-rank Frobenius counts.
// Output the leading q-adic coefficient (formal base 2^B) or p-valuation.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cmath>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using ll=long long;
ll C2(ll n){return n*(n-1)/2;}
ll H(int r,int c,int a,int b){return ll(c)*(a+b)+C2(a)+C2(b)+ll(r+1)*a*b;}
struct Eval {
  int r,d,N,K,B,p,v; bool formal,twopow; mpz_class q,mod;
  vector<mpz_class> qp, invD,G,F;
  Eval(int rr,int NN,int KK,int pp,int vv,int BB):r(rr),d(rr+2),N(NN),K(KK),B(BB),p(pp),v(vv),formal(BB>0),twopow(BB>0||pp==2){
    if(formal){q=mpz_class(1)<<B;}else{mpz_ui_pow_ui(q.get_mpz_t(),p,v);if(twopow)B=v;}
    if(twopow){mod=mpz_class(1)<<(ll(B)*K);}else{qp.resize(K+1);qp[0]=1;for(int e=1;e<=K;e++)qp[e]=qp[e-1]*q;mod=qp[K];}
    invD.resize(N+1);G.resize(N+1);F.resize(N+1);invD[0]=1;
    mpz_class D=1;
    for(int i=1;i<=N;i++){
      if(i>=K){invD[i]=invD[i-1];continue;}
      if(twopow){D-=D<<(ll(B)*i);reduce(D,K);}else{D*=1-qp[i];reduce(D,K);}
      int ok=mpz_invert(invD[i].get_mpz_t(),D.get_mpz_t(),mod.get_mpz_t());assert(ok);
    }
  }
  void reduce(mpz_class& x,int k){assert(k>=0&&k<=K);if(twopow)mpz_fdiv_r_2exp(x.get_mpz_t(),x.get_mpz_t(),ll(B)*k);else mpz_mod(x.get_mpz_t(),x.get_mpz_t(),qp[k].get_mpz_t());}
  mpz_class shift(mpz_class x,int e){assert(e>=0);if(e>=K)return 0;if(twopow)x<<=ll(B)*e;else x*=qp[e];return x;}
  void addterm(mpz_class& acc,int e,int i,int j,int k,int sign){
    if(e>=K)return;assert(e>=0&&i>=0&&j>=0&&k>=0&&i<=N&&j<=N&&k<=N);
    mpz_class x=invD[i]*invD[j];reduce(x,K-e);x*=invD[k];reduce(x,K-e);x=shift(move(x),e);if(sign==2||sign==-2)x*=2;if(sign<0)acc-=x;else acc+=x;
  }
  void run(){
    G[0]=shift(1,d);F[0]=G[0];
    for(int n=1;n<=N;n++){
      int h=n/d,s=n%d,i0=r*h+s,delta=d+1-2*s;
      mpz_class z=0;
      // low square, high triangle; exploit symmetry in the offsets.
      for(int a=0;a<=h;a++){
        if(d+H(r,s,a,a)>=K)break;
        for(int b=a;b<=h;b++){
          ll e=d+H(r,s,a,b);if(e>=K)break;
          addterm(z,e,h-a,h-b,i0+a+b,((a+b)%2?1:-1)*(a==b?1:2));
        }
      }
      for(int a=0;2*a<=i0-2;a++){
        if(d+delta+H(r,d+1-s,a,a)>=K)break;
        for(int b=a;a+b<=i0-2;b++){
          ll e=d+delta+H(r,d+1-s,a,b);if(e>=K)break;
          addterm(z,e,h+1+a,h+1+b,i0-2-a-b,((a+b)%2?-1:1)*(a==b?1:2));
        }
      }
      reduce(z,K);G[n]=move(z);
      z=0;
      for(int f=0;f<=h;f++){
        int e=C2(f);if(e>=K)break;mpz_class x=invD[f]*G[n-d*f];reduce(x,K-e);x=shift(move(x),e);if(f%2)z-=x;else z+=x;
      }
      reduce(z,K);F[n]=move(z);
      if(n%100==0)cerr<<"computed "<<n<<" / "<<N<<"\n";
    }
  }
  void output(){
    ll L=ll(r)*d-1,den=2*d*L;
    for(int n=0;n<=N;n++){
      ll s=n%d;ll target=ll(r)*n*n+ll((2-r)*d-r)*n-2*L*s*(s-1)+2*d*d*L;
      if(F[n]==0){cout<<n<<",zero,"<<ll(K)*den*(formal?1:v)-target*(formal?1:v)<<",0\n";continue;}
      if(formal){
        auto t=mpz_scan1(F[n].get_mpz_t(),0);ll e=t/B;
        mpz_class c=F[n]>>(e*B);mpz_fdiv_r_2exp(c.get_mpz_t(),c.get_mpz_t(),B);if(c>=q/2)c-=q;assert(c!=0&&abs(c)<q/2);
        cout<<n<<","<<e<<","<<e*den-target<<","<<c<<"\n";
      }else{
        mpz_class x;mp_bitcnt_t t=mpz_remove(x.get_mpz_t(),F[n].get_mpz_t(),mpz_class(p).get_mpz_t());
        assert(t<mp_bitcnt_t(v*K));cout<<n<<","<<t<<","<<ll(t)*den-ll(v)*target<<",0\n";
      }
    }
  }
};
int main(int argc,char**argv){assert(argc==6);int r=stoi(argv[1]),N=stoi(argv[2]),K=stoi(argv[3]),p=stoi(argv[4]),v=stoi(argv[5]);int B=0;if(p==0){int h=0;while(h*h<K)h++;ll count=2LL*(N+1)*(N+1)*(N+1);int bits=0;while(count){bits++;count>>=1;}B=14*h+bits+2;cerr<<"formal base 2^"<<B<<", precision "<<K<<"\n";}Eval e(r,N,K,p,v,B);e.run();e.output();}
