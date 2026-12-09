// g++ -O3 -std=c++20 check-frontier-tn6-unshifted.cpp -lgmpxx -lgmp -o check6u && ./check6u
#include <gmpxx.h>
#include <cassert>
#include <bit>
#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
using namespace std;
using Z=mpz_class;
constexpr unsigned QSTR=256,TSTR=32,BITS=384,TS=QSTR,ZS=QSTR*TSTR;
Z sh(const Z&a,unsigned long b){Z r;mpz_mul_2exp(r.get_mpz_t(),a.get_mpz_t(),b);return r;}
Z qp(int n){Z r=0,c=1;for(int i=0;i<=n;++i){r+=sh(c,BITS*i);if(i<n){c*=n-i;c/=i+1;}}return r;}
Z det(){
 Z z=sh(Z(1),(unsigned long)BITS*ZS),T=sh(Z(1),BITS*TS);
 vector<Z> h(11,1),dp(64);dp[0]=1;
 for(int n=1;n<11;++n)for(int j=1;j<n;++j){Z qj=qp(j);h[n]*=z+sh(qj,BITS*TS)-qj+qp(n);}
 for(unsigned mask=0;mask<63;++mask){
   int i=popcount(mask);
   for(int j=0;j<6;++j)if(!(mask&(1u<<j))){
     Z term=dp[mask]*h[i+j];
     if(i==0&&j!=0)term*=T;
     if(popcount(mask>>(j+1))%2)dp[mask|(1u<<j)]-=term;
     else dp[mask|(1u<<j)]+=term;
   }
   dp[mask]=0;
 }
 return dp.back();
}
// Signed balanced radix, including carry from a negative lower digit.
template<class F> void digits(const Z&v,unsigned bits,F f){
 Z a=abs(v);size_t n=0;unsigned words=bits/64;
 vector<uint64_t>w((mpz_sizeinbase(a.get_mpz_t(),2)+63)/64);
 mpz_export(w.data(),&n,-1,8,0,0,a.get_mpz_t());w.resize((n+words-1)/words*words);
 Z c,base=sh(Z(1),bits);unsigned carry=0;
 for(size_t i=0;i<w.size()/words;++i){
   mpz_import(c.get_mpz_t(),words,-1,8,0,0,w.data()+words*i);c+=carry;
   if(mpz_tstbit(c.get_mpz_t(),bits-1)||mpz_tstbit(c.get_mpz_t(),bits)){c-=base;carry=1;}else carry=0;
   if(v<0)c=-c;
   if(c!=0)f(i,c);
 }
 assert(carry==0);
}
struct Term{unsigned q,t,z;Z c;};
Z slice(const vector<Term>&a,int j,bool positive){
 constexpr unsigned stride=512,bits=768,words=bits/64;
 vector<uint64_t>w((32*stride)*words);size_t used=0;
 for(const auto&v:a)if((int)v.z==j&&(v.c>0)==positive){
   size_t off=words*(v.q+stride*v.t),n=0;
   Z c=abs(v.c);assert(mpz_sizeinbase(c.get_mpz_t(),2)<bits);
   mpz_export(w.data()+off,&n,-1,8,0,0,c.get_mpz_t());used=max(used,off+n);
 }
 Z r;mpz_import(r.get_mpz_t(),used,-1,8,0,0,w.data());return r;
}
int main(){
 vector<Term>a;array<pair<long,long>,32> count{};
 digits(det(),BITS,[&](size_t i,const Z&c){
   unsigned q=i%QSTR,t=i/TS%TSTR,z=i/ZS;
   assert(q<=190&&t+z<=25);
   a.push_back({q,t,z,c});if(c>0)++count[z].first;else ++count[z].second;
 });
 assert(a.size()==36425);
 const long pos[]={3692,3566,3365,3162,2942,2726,2512,2261,2028,1806,1584,1315,1085,877,671,423,0,0,0,96};
 const long neg[]={0,0,0,0,0,0,0,31,44,55,73,140,178,195,223,306,477,350,242,0};
 for(int j=0;j<32;++j){
   assert(count[j].first==(j<20?pos[j]:0)&&count[j].second==(j<20?neg[j]:0));
   if(j<20)cout<<j<<" "<<count[j].first<<" "<<count[j].second<<endl;
 }
 const long expected[]={2920,2732,2602,2826,2593,2343,2176,2081};
 for(int j=7;j<15;++j){
   Z cross=slice(a,j,true)*slice(a,j+1,false)-slice(a,j,false)*slice(a,j+1,true);
   long p=0,n=0;
   digits(cross,768,[&](size_t i,const Z&c){
     assert(i%512<=380&&i/512<=50);
     if(c>0)++p;else ++n;
   });
   assert(p==expected[j-7]&&n==0);
   cout<<"ratio "<<j<<": "<<p<<" positive"<<endl;
 }
 cout<<"PASS: U6 has exactly two coefficient-sign changes for Q,T>0"<<endl;
}
