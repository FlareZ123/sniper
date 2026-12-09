// Exact N=5 ordinary sphere balancing-exchange coefficients.
// g++ -std=c++17 -O3 odd_local_sphere_recurrence_agent23.cpp -lgmpxx -lgmp
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <iostream>
#include <vector>
using namespace std;
using P=vector<long>;
using Z=mpz_class;
P add(P a,const P&b,long mul=1){a.resize(max(a.size(),b.size()));for(unsigned i=0;i<b.size();i++)a[i]+=mul*b[i];while(a.size()>1&&a.back()==0)a.pop_back();return a;}
P prod(const P&a,const P&b){P c(a.size()+b.size()-1);for(unsigned i=0;i<a.size();i++)for(unsigned j=0;j<b.size();j++)c[i+j]+=a[i]*b[j];return c;}
P deriv(const P&a){P b(max(1ul,a.size()-1));for(unsigned i=1;i<a.size();i++)b[i-1]=i*a[i];return b;}
P power(P a,unsigned n){P b{1};while(n--)b=prod(b,a);return b;}
P divided_t(P a){for(unsigned i=1;i<a.size();i++)a[i]+=a[i-1];assert(a.back()==0);a.pop_back();return a;}
void addmul(Z& a,const Z&b,long c){if(c>0)mpz_addmul_ui(a.get_mpz_t(),b.get_mpz_t(),c);else if(c<0)mpz_submul_ui(a.get_mpz_t(),b.get_mpz_t(),-c);}
Z coefficient(const array<P,3>&Q,const array<unsigned,3>&p,const P&D,const P&numer,unsigned long R){
 // F=product(Q_j^p_j)/D; B F'=C F, B(0)=1.
 vector<P> bases;vector<long> exps;
 for(int j=0;j<3;j++)if(p[j]){bases.push_back(Q[j]);exps.push_back(p[j]);}
 bases.push_back(D);exps.push_back(-1);
 P B{1},C{0};for(auto&a:bases)B=prod(B,a);
 for(unsigned i=0;i<bases.size();i++){
  P tmp=deriv(bases[i]);for(unsigned j=0;j<bases.size();j++)if(i!=j)tmp=prod(tmp,bases[j]);C=add(C,tmp,exps[i]);
 }
 assert(B[0]==1);unsigned L=max({B.size(),C.size()+1,numer.size()})+1;
 vector<Z> f(L);f[0]=1;Z acc;
 for(unsigned long n=1;n<=R;n++){
  acc=0;
  for(unsigned d=1;d<L&&d<=n;d++){
   long x=(d-1<C.size()?C[d-1]:0)-(d<B.size()?B[d]*(long)(n-d):0);
   addmul(acc,f[(n-d)%L],x);
  }
  assert(mpz_divisible_ui_p(acc.get_mpz_t(),n));mpz_divexact_ui(f[n%L].get_mpz_t(),acc.get_mpz_t(),n);
 }
 Z result=0;for(unsigned i=0;i<numer.size()&&i<=R;i++)addmul(result,f[(R-i)%L],numer[i]);return result;
}
Z delta(unsigned m,unsigned ell,unsigned long R){
 array<P,3> Q{{{1,2,2},{1,2,1,1},{1,1,1,1,1}}};
 P d{1,1,1},r2{0,2,2};array<P,3>A{{prod(Q[0],d),add(P{0,0,0,2},prod(r2,d),-1),{0,0,0,-2}}};
 P D=prod(power(d,3),P{1,-1}),other{1,3,3,1};Z v=0;
 for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){
  P diff=divided_t(add(Q[i],Q[j],-1));P pair=prod(prod(A[i],A[j]),prod(diff,diff));
  for(int l=0;l<3;l++){
   array<unsigned,3>p{};p[i]+=m;p[j]+=m;p[l]+=ell;
   P numer=prod(prod(pair,A[l]),other);
   v-=coefficient(Q,p,D,numer,R);
  }
 }
 return v;
}
int main(int argc,char**argv){
 unsigned m=argc>1?stoul(argv[1]):6400,ell=argc>3?stoul(argv[3]):m/4;unsigned long R=argc>2?stoul(argv[2]):149ul*m/40;
 if(m>200000||ell>200000||R>2000000){cerr<<"Input exceeds checked scalar bounds\n";return 2;}
 auto start=chrono::steady_clock::now();Z v=delta(m,ell,R),den;mpz_ui_pow_ui(den.get_mpz_t(),5,2*m+ell);
 Z lower;mpz_fdiv_q(lower.get_mpz_t(),v.get_mpz_t(),den.get_mpz_t());
 cout<<"m="<<m<<" ell="<<ell<<" R="<<R<<" sign="<<mpz_sgn(v.get_mpz_t())<<" abs_bits="<<mpz_sizeinbase(v.get_mpz_t(),2)<<" normalized_floor="<<lower<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 if(argc==1)assert(lower==-19);
}
