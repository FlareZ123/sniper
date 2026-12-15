#include <gmpxx.h>
#include <cassert>
#include <chrono>
#include <iostream>
#include <string>
#include <vector>
using Z=mpz_class; using V=std::vector<Z>;
struct Cert {
 int d,B,e; Z W,half; std::vector<V> bin; long long signs=0,pos=0,zero=0;
 Cert(int D,bool strict):d(D),B(20*D+32),e(strict?0:1),W(Z(1)<<B),half(W/2),bin(2*D+2) {
  for(int n=0;n<=2*d+1;++n){bin[n].resize(n+1);bin[n][0]=bin[n][n]=1;for(int k=1;k<n;++k)bin[n][k]=bin[n-1][k-1]+bin[n-1][k];}
 }
 V transform(int h,int l,int u,int M,int typ){
  V rows(d+1);Z fac=2*(1+W);
  for(int j=0;j<=h;++j){
   int c=typ==0?-j:typ==1?h-2*j:typ==2?h-2*j+1:typ==3?-h-1:-h;
   V e(d+1);e[0]=1;
   for(int k=0;k<d;++k)for(int i=k+1;i>0;--i)e[i]+=(k+c+this->e)*e[i-1];
   Z v=2*(h-j)+l+(2*(h-j)+u)*W, vp;
   assert(v>0);mpz_pow_ui(vp.get_mpz_t(),v.get_mpz_t(),d);
   Z weight=bin[d][j];if(j&1)weight=-weight;
   for(int i=0;i<=d;++i){
    Z coeff=weight*e[i];mpz_addmul(rows[i].get_mpz_t(),coeff.get_mpz_t(),vp.get_mpz_t());
    if(i<d){mpz_divexact(vp.get_mpz_t(),vp.get_mpz_t(),v.get_mpz_t());vp*=fac;}
   }
  }
  V a(d+1); Z m;mpz_ui_pow_ui(m.get_mpz_t(),M,d);
  for(int i=0;i<=d;++i){
   Z v=rows[i]*m;
   for(int k=i;k<=d;++k)mpz_addmul(a[k].get_mpz_t(),v.get_mpz_t(),bin[d-i][k-i].get_mpz_t());
   if(i<d)mpz_divexact_ui(m.get_mpz_t(),m.get_mpz_t(),M);
  }
  return a;
 }
 V prod(const V& p,int M,int k){
  V q(d+1),r(2*d+1);Z a,b=1;mpz_ui_pow_ui(a.get_mpz_t(),M,d);
  for(int i=0;i<=d;++i){q[i]=bin[d][i]*a*b;if(i<d){mpz_divexact_ui(a.get_mpz_t(),a.get_mpz_t(),M);b*=M+k;}}
  for(int i=0;i<=d;++i)for(int j=0;j<=d;++j)mpz_addmul(r[i+j].get_mpz_t(),p[i].get_mpz_t(),q[j].get_mpz_t());
  return r;
 }
 bool check(int h,int l,int u,bool fine){
  int M=fine?3:2;auto P=transform(h,l,u,M,0),Q=transform(h,l,u,M,fine?3:1),R=transform(h,l,u,M,fine?4:2);
  Z w0=(fine?l:2-l)+(fine?u:2-u)*W,w1=2*(1+W)-w0;
  for(int i=0;i<=d;++i)Q[i]=w0*Q[i]+w1*R[i];
  auto p=prod(P,M,fine?0:2),q=prod(Q,M,1);
  for(int k=0;k<=2*d;++k){
   Z row=2*(1+W)*p[k]-q[k];if(fine)row=-row;
   for(int i=0;i<=d+1;++i){
    Z a;mpz_fdiv_r_2exp(a.get_mpz_t(),row.get_mpz_t(),B);if(a>=half)a-=W;row-=a;mpz_tdiv_q_2exp(row.get_mpz_t(),row.get_mpz_t(),B);
    ++signs;if(a>0)++pos;else if(a==0)++zero;
    if(a<0 || (k<2 && a!=0) || (k>=2 && (h>0 || i==d+1 || (e==1 && k==2*d)) && a<=0)){
     std::cerr<<"FAIL d="<<d<<" h="<<h<<" q="<<l<<","<<u<<" fine="<<fine<<" z="<<k<<" w="<<i<<" sign="<<sgn(a)<<"\n";return false;
    }
   }
   assert(row==0);
  }
  return true;
 }
};
int main(int argc,char**argv){
 if(argc!=4){std::cerr<<"usage: checker strict|inclusive lo hi\n";return 2;}
 bool strict=std::string(argv[1])=="strict";
 if(!strict && std::string(argv[1])!="inclusive")return 2;
 int lo=std::stoi(argv[2]),hi=std::stoi(argv[3]);
 if(lo<(strict?6:2) || hi>(strict?79:31) || lo>hi)return 2;
 long long signs=0,pos=0,zero=0,cases=0;auto begin=std::chrono::steady_clock::now();
 for(int d=lo;d<=hi;++d){Cert c(d,strict);std::vector<std::vector<int>> bands;
  if(strict){
   if(d==6)bands={{0,0,2},{1,0,2}};
   else if(d==7)bands={{0,0,2},{1,0,2},{2,0,1}};
   else if(d%2==0)bands={{d/2-2,0,2}};
   else bands={{d/2-2,1,2},{d/2-1,0,1}};
  }else{
   if(d==2)bands={{0,0,2}};
   else if(d==3)bands={{0,0,2},{1,0,1}};
   else if(d%2==0)bands={{d/2-1,0,2}};
   else bands={{d/2-1,1,2},{d/2,0,1}};
  }
  for(auto b:bands)for(bool fine:{false,true}){if(!c.check(b[0],b[1],b[2],fine))return 1;++cases;}
  signs+=c.signs;pos+=c.pos;zero+=c.zero;
  if(d%8==0 || d==hi)std::cout<<"d="<<d<<" cases="<<cases<<" signs="<<signs<<" positive="<<pos<<" zero="<<zero<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
 }
 std::cout<<"PASS "<<argv[1]<<" "<<lo<<".."<<hi<<" cases="<<cases<<" signs="<<signs<<" positive="<<pos<<" zero="<<zero<<std::endl;
}
