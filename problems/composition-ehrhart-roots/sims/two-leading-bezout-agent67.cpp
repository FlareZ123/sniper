#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cstdint>
#include <algorithm>
#include <cstdlib>
#include <chrono>
using Z=mpz_class;using V=std::vector<Z>;using VV=std::vector<V>;
Z fact(int n){Z z;mpz_fac_ui(z.get_mpz_t(),n);return z;}
Z comb(int n,int k){Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
Z fall(Z x,int k){Z z=1;for(int i=0;i<k;i++)z*=x-i;return z;}
V mul(const V& p,const V& q){V z(p.size()+q.size()-1);for(size_t i=0;i<p.size();i++)for(size_t j=0;j<q.size();j++)mpz_addmul(z[i+j].get_mpz_t(),p[i].get_mpz_t(),q[j].get_mpz_t());return z;}
void addto(V &p,const V& q,const Z& k){for(size_t i=0;i<q.size();i++)mpz_addmul(p[i].get_mpz_t(),q[i].get_mpz_t(),k.get_mpz_t());}
VV rising(const Z& a,const Z& b,int m){VV p={{Z(1)}};for(int j=1;j<=m;j++)p.push_back(mul(p.back(),V{b+j-1,a}));return p;}
std::pair<V,V> pq(const Z&a,const Z&b,const std::vector<int>&t){
 int m=0;for(int r:t)m+=r; Z N=a+b;int l=0;
 VV p=rising(N,N,m),rb=rising(b,b,m),g={{Z(0)}};Z fac=1;
 for(int j=1;j<=m;j++){
  g.push_back(mul(g.back(),V{N+j-1,N}));
  Z coeff=fac;for(int k=j+1;k<=m;k++)coeff*=b+k;
  addto(g.back(),rb[j],coeff);fac*=N+j;
 }
 for(int j=0;j<=m;j++){Z f=fact(j);for(auto& x:p[j])x*=f;for(auto& x:g[j])x*=f;}
 for(int r:t){
  VV np,ng,rr=rising(Z(r),Z(0),m-l);
  for(int j=0;j<=m-l-r;j++){
   V v(l+r+j+1),w(v.size());
   for(int k=0;k<=r+j;k++){
    Z coeff=comb(l+r+j,k)*fall(N+l+r+j,k);
    addto(v,mul(p[r+j-k],rr[k]),coeff);addto(w,mul(g[r+j-k],rr[k]),coeff);
   }
   np.push_back(std::move(v));ng.push_back(std::move(w));
  }
  p=std::move(np);g=std::move(ng);l+=r;
 }
 V P=p[0],Q=g[0];for(int i=0;i<=m;i++)if((m-i)%2){P[i]=-P[i];Q[i]=-Q[i];}
 V S(m);Z s=0;for(int i=0;i<m;i++){s+=Q[i];S[i]=-s;}if(s+Q[m]!=0)abort();
 return {P,S};
}
Z norm(const V&p){Z s=0;for(auto &x:p)s+=abs(x);return s;}
// PSD via exact congruence: eliminate any positive diagonal pivot, require
// zero rows at zero diagonals, reject any negative diagonal. Bareiss divisions
// by preceding strictly positive pivots keep Schur complements integral.
bool psd(VV M,bool strict){
 int m=M.size();Z prev=1;
 for(int k=0;k<m;k++){
  int pivot=-1;
  for(int i=k;i<m;i++){
   if(M[i][i]<0)return false;
   if(M[i][i]>0 && pivot<0)pivot=i;
   if(M[i][i]==0){for(int j=k;j<m;j++)if(M[i][j]!=0)return false;}
  }
  if(pivot<0)return !strict;
  if(pivot!=k){std::swap(M[pivot],M[k]);for(int i=0;i<m;i++)std::swap(M[i][pivot],M[i][k]);}
  Z z=M[k][k];
  for(int i=k+1;i<m;i++)for(int j=i;j<m;j++){
   Z v=z*M[i][j]-M[i][k]*M[k][j];if(!mpz_divisible_p(v.get_mpz_t(),prev.get_mpz_t()))abort();mpz_divexact(v.get_mpz_t(),v.get_mpz_t(),prev.get_mpz_t());M[i][j]=v;M[j][i]=std::move(v);
  }
  prev=std::move(z);
 }
 return true;
}
std::pair<bool,int> check(const std::vector<int>&t,int a0=1,int b0=1,bool va=true,bool vb=true){
 int m=0;for(int r:t)m+=r;
 auto [p0,s0]=pq(Z(a0+(va?1:0)),Z(b0+(vb?1:0)),t);V q0(m+1);for(int i=0;i<m;i++){q0[i]-=s0[i];q0[i+1]+=s0[i];}
 Z bd=2*norm(p0)*m*norm(q0);
 size_t L=(mpz_sizeinbase(bd.get_mpz_t(),2)+2+7)/8*8;int D=2*m;
 Z a=a0,b=b0,X=0;mpz_setbit(X.get_mpz_t(),L);if(va)a+=X;if(vb)b+=X<< (L*(D-1));
 auto [P,S]=pq(a,b,t);S.push_back(0);VV M(m,V(m));
 for(int i=0;i<=m;i++)for(int j=0;j<i;j++){
  Z z=P[i]*S[j]-P[j]*S[i];for(int k=0;k<i-j;k++)M[i-1-k][j+k]+=z;
 }
 int num=0;Z digit;
 // All entries have degree in A <=2m-1, total degree <=3m-1.
 for(int q=0;q<(vb?3*m:1);q++)for(int p=0;p<D;p++){
  VV C(m,V(m));bool nonzero=false;
  for(int i=0;i<m;i++)for(int j=i;j<m;j++){
   Z& x=M[i][j];if(x==0)continue;
   mpz_fdiv_r_2exp(digit.get_mpz_t(),x.get_mpz_t(),L);mpz_fdiv_q_2exp(x.get_mpz_t(),x.get_mpz_t(),L);
   if(mpz_tstbit(digit.get_mpz_t(),L-1)){digit-=X;x+=1;}
   if(digit!=0){if(abs(digit)>bd || p+q>3*m-1)abort();nonzero=true;C[i][j]=C[j][i]=digit;}
  }
  if(!nonzero){if(p==0&&q==0)return {false,0};continue;}
  if(!psd(std::move(C),p==0&&q==0))return {false,p+D*q};num++;
 }
 for(int i=0;i<m;i++)for(int j=i;j<m;j++)if(M[i][j]!=0)abort();
 return {true,num};
}

// Full residual, after extracting the initial simplex factor B_a.
// This is independently computed by the original factorial slack recurrence.
V full_residual(int a,const std::vector<int>&t){
 int m=0;for(int r:t)m+=r;int l=0;
 VV p=rising(Z(a),Z(a),m);
 for(int j=0;j<=m;j++){Z f=fact(j);for(auto& x:p[j])x*=f;}
 for(int r:t){
  VV np,rr=rising(Z(r),Z(0),m-l);
  for(int j=0;j<=m-l-r;j++){
   V v(l+r+j+1);
   for(int k=0;k<=r+j;k++)addto(v,mul(p[r+j-k],rr[k]),comb(l+r+j,k)*fall(Z(a+l+r+j),k));
   np.push_back(std::move(v));
  }
  p=std::move(np);l+=r;
 }
 V P=p[0];for(int i=0;i<=m;i++)if((m-i)%2)P[i]=-P[i];return P;
}
bool finite_check(int a,int b,const std::vector<int>&t){
 std::vector<int> tail={b};tail.insert(tail.end(),t.begin(),t.end());
 V P=full_residual(a,tail);int m=P.size()-1;V S(m+1);for(int i=0;i<m;i++)S[i]=(i+1)*P[i+1];
 VV M(m,V(m));for(int i=0;i<=m;i++)for(int j=0;j<i;j++){
  Z z=P[i]*S[j]-P[j]*S[i];for(int k=0;k<i-j;k++)M[i-1-k][j+k]+=z;
 }
 return psd(std::move(M),true);
}
void comps(int n,std::vector<int>& t,std::vector<std::vector<int>>& out){if(n==0){out.push_back(t);return;}for(int i=1;i<=n;i++){t.push_back(i);comps(n-i,t,out);t.pop_back();}}

int main(int argc,char**argv){
 if(argc<2)return 2;int m=std::atoi(argv[1]);std::vector<int> t;std::vector<std::vector<int>>all;comps(m,t,all);
 int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):all.size();end=std::min(end,(int)all.size());
 bool complete=argc>4 && std::string(argv[4])=="complete";
 int passes=0;for(int i=start;i<end;i++){
  auto begin=std::chrono::steady_clock::now();auto [ok,k]=check(all[i]);int h=1;
  if(!ok && complete){
   for(h=2;h<=16;h++){
    if(check(all[i],h,1).first && check(all[i],1,h).first){
     ok=true;for(int a=1;a<h;a++)for(int b=1;b<h;b++)ok &= finite_check(a,b,all[i]);
     if(ok)break;
    }
   }
  }
  std::cout<<m<<' '<<i<<' ';for(int r:all[i])std::cout<<r<<',';std::cout<<' '<<(ok?"PASS":"FAIL")<<' '<<k<<' '<<h<<' '<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;if(ok)passes++;
 }
 std::cout<<"TOTAL "<<passes<<'/'<<end-start<<std::endl;
}
