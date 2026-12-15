// Exact separable-polynomial implementation of rowshort77.py's symbolic lemma.
// g++ -O3 -std=c++17 rowshortfast77.cpp -lgmpxx -lgmp -o rowshortfast77
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using Z=mpz_class;using P=std::vector<Z>;using M=std::vector<P>;
Z binom(unsigned n,unsigned k){Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
Z fac(unsigned n){Z z;mpz_fac_ui(z.get_mpz_t(),n);return z;}
void trim(P& a){while(!a.empty()&&a.back()==0)a.pop_back();}
P plus(P a,const P& b,int sign=1){a.resize(std::max(a.size(),b.size()));for(size_t i=0;i<b.size();++i)a[i]+=sign*b[i];trim(a);return a;}
P scale(P a,const Z& z){for(auto& x:a)x*=z;trim(a);return a;}
P mul(const P&a,const P&b){if(a.empty()||b.empty())return {};P c(a.size()+b.size()-1);for(size_t i=0;i<a.size();++i)if(a[i]!=0)for(size_t j=0;j<b.size();++j)if(b[j]!=0)mpz_addmul(c[i+j].get_mpz_t(),a[i].get_mpz_t(),b[j].get_mpz_t());trim(c);return c;}
P linear(int a){return {Z(a),Z(1)};}
P product(int start,int stop){P a{Z(1)};for(int j=start;j<=stop;++j)a=mul(a,linear(j));return a;}
const P& get(const M&a,int i){static const P empty;return i>=0&&i<(int)a.size()?a[i]:empty;}
P diff(const M&a,int j){return plus(get(a,j),get(a,j-1),-1);}
P diff2(const M&a,int j){return plus(plus(get(a,j),scale(get(a,j-1),Z(-2))),get(a,j-2));}
void outer(M& a,const P& u,const P& x,int sign=1){a.resize(std::max(a.size(),u.size()));for(size_t i=0;i<u.size();++i){if(u[i]==0)continue;a[i].resize(std::max(a[i].size(),x.size()));for(size_t j=0;j<x.size();++j)if(x[j]!=0){if(sign==1)mpz_addmul(a[i][j].get_mpz_t(),u[i].get_mpz_t(),x[j].get_mpz_t());else mpz_submul(a[i][j].get_mpz_t(),u[i].get_mpz_t(),x[j].get_mpz_t());}}}
long long check(int s,bool boundary){
 // u and x are independent during construction; at the end x=u+v (or x=u).
 int base=std::max(s,4),r0=base+(boundary?0:1);P b=linear(base),r=linear(r0),K=linear(base),n=linear(r0+s+1);
 P Rs=product(r0+1,r0+s),Rpre=product(r0+2,r0+s),Rlast=product(r0+1,r0+s-1);
 P Bs=product(base+1,base+s),Bpre=product(base+1,base+s-1),Btail=product(base+1,base+s-2);
 P WU=mul(b,Bs),alphaU=Bpre,alphaUneg=mul(Bpre,mul(b,linear(base+s)));
 P alphaX=scale(mul(Rpre,mul(K,K)),Z(s)),alphaXpos=mul(alphaX,mul(linear(r0+1),n));
 P gammaX=scale(plus(Rpre,mul(r,Rlast),-1),Z(s));gammaX=mul(K,gammaX);
 P gammaU2=scale(mul(mul(b,b),Btail),Z(s)),common=mul(K,mul(n,Rs));
 P w0X=scale(r,Z(s)*fac(s)),marginX=scale(mul(K,Rs),fac(s-1));
 // PE(z,x)=product_(i=1)^(s-1) [i+(K-i)z].
 M PE(1,P{Z(1)});for(int i=1;i<s;++i){M next(PE.size()+1);P e=linear(base-i);for(size_t j=0;j<PE.size();++j){next[j]=plus(next[j],scale(PE[j],Z(i)));next[j+1]=plus(next[j+1],mul(PE[j],e));}PE=next;}
 std::vector<M> PD(s);std::vector<P> wX(s),cU(s);
 for(int k=1;k<s;++k){
  // Exact synthetic division in z by k+(K-k)z, quotient coefficients in Z[x].
  M q(s-1);P e=linear(base-k);for(int j=0;j<s-1;++j){q[j]=plus(get(PE,j),mul(e,get(q,j-1)),-1);for(auto& z:q[j]){assert(mpz_divisible_ui_p(z.get_mpz_t(),k));mpz_divexact_ui(z.get_mpz_t(),z.get_mpz_t(),k);}}
  assert(plus(get(PE,s-1),mul(e,get(q,s-2)),-1).empty());
  PD[k].resize(s+1);for(int j=0;j<=s;++j)PD[k][j]=diff2(q,j);
  Z f=fac(s)/fac(k+1);f*=Z((k+1)*(k+1))*binom(s,k+1);wX[k]=scale(mul(K,product(r0-k,r0)),f);
  Z g=fac(s-1)/fac(k);g*=Z(k*(k+1))*binom(s,k+1);cU[k]=scale(mul(b,product(base-k,base-1)),g);
 }
 std::vector<std::vector<Z>> C(4*s+10);for(int i=0;i<(int)C.size();++i){C[i].resize(i+1);for(int j=0;j<=i;++j)C[i][j]=binom(i,j);}
 long long count=0;
 for(int j=0;j<=s;++j){
  // All w_k, w0 and the first gamma term have the same b-polynomial WU.
  P X=plus(mul(gammaX,diff(PE,j)),mul(w0X,diff2(PE,j+1)));
  M correction;for(int k=1;k<s;++k){X=plus(X,mul(wX[k],PD[k][j]));outer(correction,cU[k],PD[k][j]);}
  M A;outer(A,WU,X);outer(A,alphaU,mul(alphaXpos,get(PE,j-1)));outer(A,alphaUneg,mul(alphaX,get(PE,j-1)),-1);
  outer(A,gammaU2,mul(common,diff(PE,j)));
  A.resize(std::max(A.size(),correction.size()));for(size_t i=0;i<correction.size();++i)A[i]=plus(A[i],mul(common,correction[i]),-1);
  if(!(boundary&&j==s))outer(A,WU,marginX,-1);
  if(boundary){P z;for(size_t i=0;i<A.size();++i){z.resize(std::max(z.size(),i+A[i].size()));for(size_t l=0;l<A[i].size();++l)z[i+l]+=A[i][l];}for(const Z& v:z){if(j==s)assert(v==0);else{assert(v>=0);count+=v!=0;}}}
  else{M z;for(size_t i=0;i<A.size();++i)for(size_t l=0;l<A[i].size();++l)if(A[i][l]!=0){assert(l<C.size());z.resize(std::max(z.size(),i+l+1));for(size_t h=0;h<=l;++h){auto& row=z[i+l-h];row.resize(std::max(row.size(),h+1));mpz_addmul(row[h].get_mpz_t(),A[i][l].get_mpz_t(),C[l][h].get_mpz_t());}}for(const P& row:z)for(const Z& v:row){assert(v>=0);count+=v!=0;}}
 }
 return count;
}
int main(int argc,char**argv){assert(argc>=2);int s=std::stoi(argv[1]);assert(s>=2);long long a=check(s,false),b=check(s,true);std::cout<<"PASS "<<s<<" "<<a<<" "<<b<<" "<<a+b<<"\n";}
