// g++ -O3 -std=c++20 check-frontier-tn6-agent17.cpp -lgmpxx -lgmp -o check6 && ./check6
#include <gmpxx.h>
#include <cassert>
#include <bit>
#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <utility>
using namespace std;
using Z=mpz_class;
constexpr unsigned QSTR=256,TSTR=32,BITS=384;
constexpr unsigned TS=QSTR,ZS=QSTR*TSTR;
Z sh(const Z&a,unsigned long b){Z r;mpz_mul_2exp(r.get_mpz_t(),a.get_mpz_t(),b);return r;}
Z qp(int n){Z r=0,c=1;for(int i=0;i<=n;++i){r+=sh(c,BITS*i);if(i<n){c*=n-i;c/=i+1;}}return r;}
Z det6(bool sub){
  Z z=sub?qp(1):sh(Z(1),(unsigned long)BITS*ZS);
  vector<Z> h(12,1),dp(64);dp[0]=1;
  for(int n=1;n<12;++n)for(int j=1;j<n;++j){Z qj=qp(j);h[n]*=z+sh(qj,BITS*TS)-qj+qp(n);}
  for(unsigned mask=0;mask<63;++mask){int i=popcount(mask);for(int j=0;j<6;++j)if(!(mask&(1u<<j))){Z term=dp[mask]*h[1+i+j];if(popcount(mask>>(j+1))%2)dp[mask|(1u<<j)]-=term;else dp[mask|(1u<<j)]+=term;}dp[mask]=0;}
  return dp.back();
}
// Signed balanced radix, including carry from a negative lower digit.
template<class F> void digits(const Z&v,unsigned bits,F f){
  Z a=abs(v);size_t n=0;unsigned words=bits/64;vector<uint64_t>w((mpz_sizeinbase(a.get_mpz_t(),2)+63)/64);mpz_export(w.data(),&n,-1,8,0,0,a.get_mpz_t());w.resize((n+words-1)/words*words);
  Z c,base=sh(Z(1),bits);unsigned carry=0;
  for(size_t i=0;i<w.size()/words;++i){mpz_import(c.get_mpz_t(),words,-1,8,0,0,w.data()+words*i);c+=carry;if(mpz_tstbit(c.get_mpz_t(),bits-1)||mpz_tstbit(c.get_mpz_t(),bits)){c-=base;carry=1;}else carry=0;if(v<0)c=-c;if(c!=0)f(i,c);}
  assert(carry==0);
}
pair<long,long> signs(const Z&a,unsigned bits){long p=0,n=0;digits(a,bits,[&](size_t,const Z&c){if(c>0)++p;else ++n;});return {p,n};}
struct Term{unsigned q,t,z;Z c;};
// Pack coefficient slices into non-overlapping digits; a third factor fits with stride 1024, 1536 bits.
Z slice(const vector<Term>&a,int j,bool positive,unsigned stride,unsigned bits){
  unsigned words=bits/64;vector<uint64_t>w((31*stride)*words);size_t used=0;
  for(const auto&v:a)if((int)v.z==j&&(v.c>0)==positive){size_t off=words*(v.q+stride*v.t),n=0;Z c=abs(v.c);assert(mpz_sizeinbase(c.get_mpz_t(),2)<bits);mpz_export(w.data()+off,&n,-1,8,0,0,c.get_mpz_t());used=max(used,off+n);}
  Z r;mpz_import(r.get_mpz_t(),used,-1,8,0,0,w.data());return r;
}
int main(){
 vector<Term>a;array<pair<long,long>,31> count{};
 digits(det6(false),BITS,[&](size_t i,const Z&c){unsigned q=i%QSTR,t=i/TS%TSTR,z=i/ZS;assert(q<=250&&t+z<=30);a.push_back({q,t,z,c});if(c>0)++count[z].first;else ++count[z].second;});
 assert(a.size()==65165);for(int j=0;j<=22;++j){cout<<j<<" "<<count[j].first<<" "<<count[j].second<<endl;if(j<=3||j>=20)assert(count[j].first>0&&count[j].second==0);else assert(count[j].first>0&&count[j].second>0);}for(int j=23;j<=30;++j)assert(count[j].first==0&&count[j].second==0);
 vector<Z>P(23),N(23);for(int j=4;j<=19;++j){P[j]=slice(a,j,true,512,768);N[j]=slice(a,j,false,512,768);}
 const long left[]={6544,6604,7486,7257,6977,6670,6715,6265,5832};
 for(int j=4;j<=12;++j){auto [p,n]=signs(P[j]*N[j+1]-N[j]*P[j+1],768);assert(p==left[j-4]&&n==0);cout<<"decrease "<<j<<" "<<p<<endl;}
 const long right[]={1889,1614,1371};
 for(int j=16;j<=18;++j){auto [p,n]=signs(P[j]*N[j+1]-N[j]*P[j+1],768);assert(p==0&&n==right[j-16]);cout<<"increase "<<j<<" "<<n<<endl;}
 P.assign(23,0);N.assign(23,0);for(int j=12;j<=17;++j){P[j]=slice(a,j,true,1024,1536);N[j]=slice(a,j,false,1024,1536);}
 const long convex[]={13226,12827,12486,11255};
 for(int j=12;j<=15;++j){auto [p,n]=signs(P[j]*N[j+1]*N[j+2]+P[j+2]*N[j]*N[j+1]-2*P[j+1]*N[j]*N[j+2],1536);assert(p==convex[j-12]&&n==0);cout<<"convex "<<j<<" "<<p<<endl;}
 auto [p,n]=signs(det6(true),BITS);assert(p==6022&&n==0);cout<<"D6(q): "<<p<<" positive\nPASS\n";
}
