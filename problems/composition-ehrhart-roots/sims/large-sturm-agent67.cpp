#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include <numeric>
#include <random>
#include <chrono>
#include <cstdlib>
using Z=mpz_class;using V=std::vector<Z>;
Z fact(int n){Z z;mpz_fac_ui(z.get_mpz_t(),n);return z;}
void trim(V&p){while(!p.empty()&&p.back()==0)p.pop_back();}
void primitive(V&p){Z g=0;for(auto &z:p){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),z.get_mpz_t());if(g==1)return;}if(g>1)for(auto&z:p)mpz_divexact(z.get_mpz_t(),z.get_mpz_t(),g.get_mpz_t());}
Z eval_scalar(int a,const std::vector<int>&t,const Z&x){
 int m=std::accumulate(t.begin(),t.end(),0),l=0;V p(m+1);p[0]=1;
 Z A=a*(1+x);for(int j=1;j<=m;j++)p[j]=p[j-1]*j*(A+j-1);
 for(int r:t){
  V rr(m-l+1),np(m-l-r+1);rr[0]=1;Z rx=r*x;
  for(int j=1;j<=m-l;j++)rr[j]=rr[j-1]*(rx+j-1);
  for(int j=0;j<=m-l-r;j++){
   Z coef=1;int h=l+r+j,N=a+h;for(int k=0;k<=r+j;k++){
    Z w=coef*rr[k];mpz_addmul(np[j].get_mpz_t(),w.get_mpz_t(),p[r+j-k].get_mpz_t());
    if(k<r+j){coef*=h-k;coef*=N-k;mpz_divexact_ui(coef.get_mpz_t(),coef.get_mpz_t(),k+1);}
   }
  }
  p=std::move(np);l+=r;
 }
 return p[0];
}
// Nonnegative coefficient polynomial at x=-u. Its value at x=1 bounds
// every coefficient; evaluating at a larger power of two packs all of them.
V polynomial_pack(int a,const std::vector<int>&t){
 int m=std::accumulate(t.begin(),t.end(),0);Z bd=eval_scalar(a,t,Z(1));size_t L=mpz_sizeinbase(bd.get_mpz_t(),2)+1;Z X=0;mpz_setbit(X.get_mpz_t(),L);Z v=eval_scalar(a,t,X);V p(m+1);
 for(int i=0;i<=m;i++){mpz_fdiv_r_2exp(p[i].get_mpz_t(),v.get_mpz_t(),L);mpz_fdiv_q_2exp(v.get_mpz_t(),v.get_mpz_t(),L);if((m-i)%2)p[i]=-p[i];}if(v!=0)abort();primitive(p);return p;
}
// Signed primitive pseudo-remainder: each step scales by abs(lc divisor)>0.
// Thus each returned polynomial has the signs of the ordinary negative remainder.
V neg_rem(V p,const V&q){
 Z lead=q.back(),L=abs(lead);while(p.size()>=q.size()&&!p.empty()){
  Z c=p.back();if(lead<0)c=-c;int k=p.size()-q.size();for(auto&v:p)v*=L;
  for(size_t i=0;i<q.size();i++)mpz_submul(p[i+k].get_mpz_t(),c.get_mpz_t(),q[i].get_mpz_t());trim(p);primitive(p);
 }
 for(auto&v:p)v=-v;return p;
}
int sg0(const V&p){return mpz_sgn(p[0].get_mpz_t());}int sg1(const V&p){Z z=0;for(auto&v:p)z+=v;return mpz_sgn(z.get_mpz_t());}
std::pair<int,int> sturm(V p){
 V q(p.size()-1);for(size_t i=1;i<p.size();i++)q[i-1]=i*p[i];primitive(q);
 int s0=sg0(p),s1=sg1(p),v0=0,v1=0;
 while(!q.empty()){
  int t0=sg0(q),t1=sg1(q);if(t0){if(s0*t0<0)v0++;s0=t0;}if(t1){if(s1*t1<0)v1++;s1=t1;}
  V r=neg_rem(std::move(p),q);p=std::move(q);q=std::move(r);
 }
 return {v0-v1,p.size()-1};
}
int main(int argc,char**argv){
 if(argc<3)return 2;int a=atoi(argv[1]);std::vector<int>t;for(int i=2;i<argc;i++)t.push_back(atoi(argv[i]));
 if(a<1||std::any_of(t.begin(),t.end(),[](int r){return r<1;}))return 2;
 auto start=std::chrono::steady_clock::now();V p=polynomial_pack(a,t);auto mid=std::chrono::steady_clock::now();auto [roots,gcd]=sturm(p);auto end=std::chrono::steady_clock::now();
 std::cout<<"degree "<<p.size()-1<<" roots "<<roots<<" gcd "<<gcd<<" poly "<<std::chrono::duration<double>(mid-start).count()<<" sturm "<<std::chrono::duration<double>(end-mid).count()<<std::endl;
 return roots==(int)p.size()-1?0:1;
}
