// Exact rational-function recurrences for Sokal RR powers on q in [0,.3].
// Build: g++ -O3 -std=c++17 rr_pos_recurrence.cpp -lgmpxx -lgmp -o rr_pos_recurrence
#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
#include <array>
#include <map>
#include <string>
#include <algorithm>
using namespace std;using Z=mpz_class;
int tri(int j){return j*(j-1)/2;}
Z powz(Z a,unsigned n){Z r;mpz_pow_ui(r.get_mpz_t(),a.get_mpz_t(),n);return r;}
Z fac(int n){Z r;mpz_fac_ui(r.get_mpz_t(),n);return r;}
Z divexact(const Z&a,const Z&b){Z r;mpz_divexact(r.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return r;}
// Sign check for polynomial (after substituting q=(l+u*x)/(d*(1+x))).
// All coefficients must be <=0. Horner with precomputed D^k (1+x)^k.
struct Slab {int l,u,d,bl,bh,bd;};
vector<Slab> slabs={{0,5,100,0,57,1000},{5,10,100,56,106,1000},{10,15,100,105,150,1000},{15,20,100,149,187,1000},{20,25,100,186,219,1000},{250,275,1000,218,234,1000},{275,290,1000,233,242,1000},{290,300,1000,241,247,1000}};
void checkslab(Slab s){
 // b*=2-p* is increasing: b^2+5b=6q/(1+q+q^2).
 assert(s.l>=0&&s.u>=s.l&&s.u<=s.d&&s.bl>=0&&s.bh>=s.bl);
 Z l=s.l,u=s.u,d=s.d,bl=s.bl,bh=s.bh,bd=s.bd;
 assert((bl*bl+5*bl*bd)*(d*d+d*l+l*l)<=6*l*d*bd*bd);
 assert((bh*bh+5*bh*bd)*(d*d+d*u+u*u)>=6*u*d*bd*bd);
}
bool transform_nonpositive(const vector<Z>&p,const Slab&s){
 int deg=(int)p.size()-1;while(deg>0&&p[deg]==0)deg--;
 vector<Z> R(1,p[deg]),W(1,1);
 for(int k=deg-1;k>=0;k--){
  int t=deg-k;R.resize(t+1);W.resize(t+1);
  for(int j=t;j>=1;j--){R[j]=s.l*R[j]+s.u*R[j-1];W[j]=s.d*(W[j]+W[j-1]);}
  R[0]*=s.l;W[0]*=s.d;
  if(p[k]!=0)for(int j=0;j<=t;j++)R[j]+=p[k]*W[j];
 }
 return all_of(R.begin(),R.end(),[](const Z&x){return x<=0;})&&R[0]<0&&R.back()<0;
}
int main(int argc,char**argv){
 int N=argc>1?stoi(argv[1]):100;assert(N>=4);int J=2;while(tri(J+1)<=N)J++;
 // Common denominator D(n)=prod_{j>=2} [j]_q^floor(n/T_j).
 // Base B has a provable signed coefficient bound for all final polynomials.
 // See proof: ||P_{j,n}|| <=D(n)(1)*2^j*16^n;
 // ||Q_n|| <= n!*D(n)(1)*3^n*512^n. Extra factors for endpoint weights.
 Z bound=fac(N)*powz(Z(1536),N);for(int j=2;j<=J;j++)bound*=powz(Z(j),N/tri(j));
 bound*=Z(10000);bound<<=(J+10);
 mp_bitcnt_t bits=mpz_sizeinbase(bound.get_mpz_t(),2)+2;
 Z base=1;base<<=bits;Z half=base/2;
 vector<Z> dj(J+1);for(int j=2;j<=J;j++){Z x=0;for(int k=0;k<j;k++){x<<=bits;x+=1;}dj[j]=x;}
 Z D3=dj[3],C=6*base;
 // A ratio of D polynomials is always a subset product in the convolutions.
 map<unsigned,Z> maskcache;maskcache[0]=1;
 auto productmask=[&](unsigned mask)->const Z&{auto it=maskcache.find(mask);if(it!=maskcache.end())return it->second;Z r=1;for(int j=2;j<=J;j++)if(mask&(1u<<j))r*=dj[j];return maskcache.emplace(mask,move(r)).first->second;};
 vector<vector<unsigned>> ratio(N+1);for(int n=0;n<=N;n++){ratio[n].resize(n+1);for(int k=0;k<=n;k++){unsigned m=0;for(int j=2;j<=J;j++){int e=n/tri(j)-k/tri(j)-(n-k)/tri(j);assert(e==0||e==1);if(e)m|=1u<<j;}ratio[n][k]=m;}}
 vector<Z> D3pow(N+1,1),fact(N+1,1);for(int n=1;n<=N;n++){D3pow[n]=D3pow[n-1]*D3;fact[n]=fact[n-1]*n;}
 vector<vector<Z>> P(J+1,vector<Z>(N+1));for(int j=1;j<=J;j++)P[j][0]=1;
 vector<Z> U(N+1),V(N+1);U[0]=1;
 auto unpack=[&](Z x,int deg){vector<Z> v(deg+1);for(int k=0;k<=deg;k++){mpz_fdiv_r_2exp(v[k].get_mpz_t(),x.get_mpz_t(),bits);if(v[k]>=half)v[k]-=base;x-=v[k];mpz_divexact_ui(x.get_mpz_t(),x.get_mpz_t(),1);mpz_fdiv_q_2exp(x.get_mpz_t(),x.get_mpz_t(),bits);}assert(x==0);return v;};
 for(auto s:slabs)checkslab(s);
 for(int n=1;n<=N;n++){
  // Literal implicit root X=1+sum_j(-1)^j y^T_j X^j/prod_{i=2}^j D_i.
  for(int j=2;j<=J&&tri(j)<=n;j++){
   unsigned mask=0;int t=tri(j);for(int i=2;i<=J;i++){int e=n/tri(i)-(n-t)/tri(i)-(i<=j);assert(e>=0);if(e){assert(e<=t/tri(i)+1);}}
   // Differences can exceed one here; construct the exact quotient explicitly.
   Z r=1;for(int i=2;i<=J;i++){int e=n/tri(i)-(n-t)/tri(i)-(i<=j);if(e)r*=powz(dj[i],e);}
   Z term=P[j][n-t]*r;if(j%2)P[1][n]-=term;else P[1][n]+=term;
  }
  // Only powers used by a future coefficient need computation.
  for(int j=2;j<=J&&n+tri(j)<=N;j++){
   Z v=P[j-1][n]+P[1][n];
   for(int k=1;k<n;k++){Z term=P[1][k]*P[j-1][n-k];if(ratio[n][k])term*=productmask(ratio[n][k]);v+=term;}
   P[j][n]=move(v);
  }
  // Y=X^{-p}=X^{b-2}, nY_n=sum_k (bk-(n+k)) X_k Y_(n-k).
  // Q_n=n! D(n) D3^n Y_n=U_n+V_n*b reduced via b^2+5b=6q/D3.
  for(int k=1;k<=n;k++){
   int m=n-k;Z r=P[1][k]*divexact(fact[n-1],fact[m]);if(ratio[n][k])r*=productmask(ratio[n][k]);
   if(k>1)r*=D3pow[k-1];
   Z u=-(n+k)*D3*U[m]+k*C*V[m];Z v=D3*(k*U[m]-(n+6*k)*V[m]);
   U[n]+=r*u;V[n]+=r*v;
  }
  if(n<4)continue;
  int deg=2*n;for(int j=2;j<=J;j++)deg+=(j-1)*(n/tri(j));
  vector<Z> u=unpack(U[n],deg),v=unpack(V[n],deg);
  for(auto s:slabs){for(int b:{s.bl,s.bh}){vector<Z> w(deg+1);for(int i=0;i<=deg;i++)w[i]=s.bd*u[i]+b*v[i];if(!transform_nonpositive(w,s)){cerr<<"NEG n="<<n<<" slab="<<s.l<<","<<s.u<<"/"<<s.d<<" b="<<b<<endl;return 1;}}}
  cout<<"PASS n="<<n<<" degree="<<deg<<" basebits="<<bits<<" slabs="<<slabs.size()<<endl;
 }
}
