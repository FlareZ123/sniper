// g++ -O3 -std=c++20 check-frontier-tn7.cpp -lgmpxx -lgmp -o check7 && ./check7
// The full replay needs several minutes and a few GiB peak RAM.
#include <gmpxx.h>
#include <cassert>
#include <bit>
#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <map>
#include <utility>
using namespace std;
using Z=mpz_class;
constexpr unsigned QSTR=512,TSTR=64,BITS=512,TS=QSTR,ZS=QSTR*TSTR;
Z sh(const Z&a,unsigned long b){Z r;mpz_mul_2exp(r.get_mpz_t(),a.get_mpz_t(),b);return r;}
Z qp(int n){Z r=0,c=1;for(int i=0;i<=n;++i){r+=sh(c,BITS*i);if(i<n){c*=n-i;c/=i+1;}}return r;}
Z det7(int shift,bool unshift){
 Z z=sh(Z(1),(unsigned long)BITS*ZS),T=sh(Z(1),BITS*TS);
 vector<Z> h(13+shift,1),dp(128);dp[0]=1;
 for(int n=1;n<(int)h.size();++n)for(int j=1;j<n;++j){Z qj=qp(j);h[n]*=z+sh(qj,BITS*TS)-qj+qp(n);}
 for(unsigned mask=0;mask<127;++mask){
   int i=popcount(mask);
   for(int j=0;j<7;++j)if(!(mask&(1u<<j))){
     Z term=dp[mask]*h[shift+i+j];
     if(unshift&&i==0&&j!=0)term*=T;
     if(popcount(mask>>(j+1))%2)dp[mask|(1u<<j)]-=term;
     else dp[mask|(1u<<j)]+=term;
   }
   Z empty;dp[mask].swap(empty);
 }
 return dp.back();
}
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
vector<Term> decode(const Z&x,unsigned qmax,unsigned tzm){
 vector<Term>a;
 digits(x,BITS,[&](size_t i,const Z&c){
   unsigned q=i%QSTR,t=i/TS%TSTR,z=i/ZS;assert(q<=qmax&&t+z<=tzm);
   a.push_back({q,t,z,c});
 });
 return a;
}
void counts(const vector<Term>&a,const vector<long>&pos,const vector<long>&neg){
 array<pair<long,long>,64> n{};
 for(const auto&v:a){assert(v.z<n.size());if(v.c>0)++n[v.z].first;else ++n[v.z].second;}
 for(int j=0;j<64;++j){
   assert(n[j].first==(j<(int)pos.size()?pos[j]:0)&&n[j].second==(j<(int)neg.size()?neg[j]:0));
 }
}
Z slice(const vector<Term>&a,int j,bool positive,unsigned stride,unsigned bits){
 unsigned words=bits/64;vector<uint64_t>w((64*stride)*words);size_t used=0;
 for(const auto&v:a)if((int)v.z==j&&(v.c>0)==positive){
   size_t off=words*(v.q+stride*v.t),n=0;
   Z c=abs(v.c);assert(mpz_sizeinbase(c.get_mpz_t(),2)<bits);
   mpz_export(w.data()+off,&n,-1,8,0,0,c.get_mpz_t());used=max(used,off+n);
 }
 Z r;mpz_import(r.get_mpz_t(),used,-1,8,0,0,w.data());return r;
}
void signcert(const Z&x,unsigned bits,unsigned stride,int sign,long expected){
 long p=0,n=0;
 digits(x,bits,[&](size_t i,const Z&c){assert(i%stride<stride&&i/stride<=129);if(c>0)++p;else ++n;});
 assert((sign>0?p:n)==expected&&(sign>0?n:p)==0);
}
void monotone(const vector<Term>&a,int start,const vector<long>&expected,int sign){
 constexpr unsigned stride=1024,bits=1024;
 for(int i=0;i<(int)expected.size();++i){
   int j=start+i;
   Z x=slice(a,j,true,stride,bits)*slice(a,j+1,false,stride,bits)
      -slice(a,j,false,stride,bits)*slice(a,j+1,true,stride,bits);
   signcert(x,bits,stride,sign,expected[i]);
   cout<<"ratio "<<j<<": "<<expected[i]<<" sign "<<sign<<endl;
 }
}
void convex(const vector<Term>&a,int start,const vector<long>&expected,int weighted=-1){
 constexpr unsigned stride=2048,bits=1536;
 vector<Z>P(34),N(34);
 for(int j=start;j<=start+(int)expected.size()+1;++j){
   P[j]=slice(a,j,true,stride,bits);N[j]=slice(a,j,false,stride,bits);
 }
 for(int i=0;i<(int)expected.size();++i){
   int j=start+i,c=j==weighted?2:1;
   Z x=P[j]*N[j+1]*N[j+2]+c*P[j+2]*N[j]*N[j+1]-(1+c)*P[j+1]*N[j]*N[j+2];
   signcert(x,bits,stride,1,expected[i]);
   cout<<"convex "<<j<<": "<<expected[i]<<" weight "<<c<<endl;
 }
}
void checkD(const Z&raw){
 auto d=decode(raw,406,42);assert(d.size()==207627);
 map<pair<unsigned,unsigned>,Z> dq;
 array<vector<Z>,43> choose;
 for(unsigned j=0;j<choose.size();++j){choose[j].resize(j+1);for(unsigned i=0;i<=j;++i)mpz_bin_uiui(choose[j][i].get_mpz_t(),j,i);}
 for(const auto&v:d)for(unsigned i=0;i<=v.z;++i)dq[{v.q+i,v.t}]+=v.c*choose[v.z][i];
 long n=0;for(auto&[ij,c]:dq){assert(c>=0);if(c>0)++n;}assert(n==13735);
 cout<<"D7(q): "<<n<<" positive"<<endl;
 Z b=raw*(1+2*sh(Z(1),(unsigned long)BITS*(1+ZS)));
 auto a=decode(b,407,43);assert(a.size()==222034);
 counts(a,
 {13504,13567,13152,12713,12271,11621,11049,10426,9511,8734,8029,7339,6578,5874,5224,4691,4121,3530,2962,2434,1952,1634,1229,475,496,510,535,632,1388,1136,908,37,274},
 {0,0,0,0,0,184,282,430,859,1156,1370,1573,1844,2069,2253,2318,2416,2540,2655,2748,2807,2709,2692,2787,2385,2012,1649,1235,0,0,0,525,0});
 monotone(a,5,{15899,16746,18833,19033,18807,18488,18836,18186,17733},1);
 monotone(a,23,{6011,5485,5031,4874},-1);
 convex(a,13,{36646,36149,35911,35675,34950,34145,33013,31475,29972,26013},16);
 // G is the positive polynomial defined by [Z^6]U4(T)=Q^3 q^6 G
 // in the earlier TN4 certificate. It supplies z3<G/Q.
 constexpr unsigned stride=1024,bits=1024;
 const int gt[25][3]={
 {0,0,2},{0,1,6},{0,2,6},{0,3,2},{1,0,29},{1,1,57},{1,2,41},{1,3,5},
 {2,0,147},{2,1,224},{2,2,85},{2,3,4},{3,0,403},{3,1,397},{3,2,75},{3,3,1},
 {4,0,598},{4,1,341},{4,2,29},{5,0,475},{5,1,140},{5,2,4},{6,0,190},{6,1,22},{7,0,30}};
 Z G=0;for(auto&v:gt)G+=sh(Z(v[2]),(unsigned long)bits*(v[0]+stride*v[1]));
 Z tail=sh(slice(a,30,true,stride,bits),bits)-2*G*slice(a,31,false,stride,bits);
 signcert(tail,bits,stride,1,908);
 cout<<"Q b30 - 2 G N31: 908 positive"<<endl;
}
void checkU(const Z&raw){
 auto a=decode(raw,322,36);assert(a.size()==126038);
 counts(a,
 {9094,8882,8546,8206,7842,7480,7116,6669,6254,5852,5432,4870,4384,3943,3521,3106,2658,2240,1837,1459,1067,720,48,49,52,57,495,353,49},
 {0,0,0,0,0,0,0,71,106,137,189,379,503,576,642,711,817,906,995,1064,1152,1211,1427,1179,951,741,0,0,0});
 monotone(a,7,{8530,8315,8253,9302,9049,8678,8329,7964,8055,7583,7171},1);
 monotone(a,22,{2138,1835,1563},-1);
 convex(a,17,{15408,15185,14650,14278,12885});
}
int main(){
 checkD(det7(1,false));
 checkU(det7(0,true));
 cout<<"PASS: full order-seven frontier certificate"<<endl;
}
