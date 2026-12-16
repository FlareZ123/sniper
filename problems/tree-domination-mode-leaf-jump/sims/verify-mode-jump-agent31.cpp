// Exact Kronecker-substitution certificate, no floating point.
// g++ -std=c++17 -O3 verify-mode-jump-agent31.cpp -lgmpxx -lgmp -o verify && ./verify
#include <gmpxx.h>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using u64=uint64_t;
void require(bool b,const char* s){if(!b)throw runtime_error(s);}
mpz_class shift(const mpz_class& v,unsigned long k){mpz_class out;mpz_mul_2exp(out.get_mpz_t(),v.get_mpz_t(),k);return out;}
mpz_class powi(const mpz_class& a,unsigned long e){mpz_class b;mpz_pow_ui(b.get_mpz_t(),a.get_mpz_t(),e);return b;}
mpz_class binom(unsigned long n,unsigned long k){mpz_class b;mpz_bin_uiui(b.get_mpz_t(),n,k);return b;}
mpz_class pack_binom(unsigned long d,unsigned long width){mpz_class out=0;for(unsigned long k=0;k<=d;k++)out+=shift(binom(d,k),width*k);return out;}
vector<unsigned long> unimodal_modes(const mpz_class& value,unsigned long degree,unsigned long words,unsigned long offset){
 require(value>=0,"negative packed polynomial");
 require(mpz_sizeinbase(value.get_mpz_t(),2)<=(degree+1)*words*64,"degree bound");
 vector<u64> digits((degree+1)*words,0);size_t written=0;
 mpz_export(digits.data(),&written,-1,sizeof(u64),0,0,value.get_mpz_t());
 require(written<=digits.size(),"export bound");
 auto cmp=[&](unsigned long i,unsigned long j){for(unsigned long k=words;k>0;k--){u64 a=digits[i*words+k-1],b=digits[j*words+k-1];if(a!=b)return a>b?1:-1;}return 0;};
 unsigned long best=0;bool decreasing=false;
 for(unsigned long k=1;k<=degree;k++){int c=cmp(k,k-1);if(c<0)decreasing=true;if(c>0){require(!decreasing,"not unimodal");best=k;}}
 vector<unsigned long> modes;
 for(unsigned long k=0;k<=degree;k++)if(cmp(k,best)==0)modes.push_back(k+offset);
 return modes;
}
int main(){
 const unsigned long t=9,m=662,N=(t+1)*m,n=2+(t+2)*m;
 const unsigned long words=(n+64)/64,width=64*words;
 require(width>n,"coefficient bound");
 mpz_class P=pack_binom(t+1,width)+shift(mpz_class(1),width*(t-1))+shift(mpz_class(1),width*t);
 mpz_class Q=pack_binom(t+1,width)+shift(mpz_class(1),width*t);
 mpz_class B=pack_binom(t,width);
 P=powi(P,m);Q=powi(Q,m);B=powi(B,m);
 mpz_class F=shift(P,width)+Q-B,Fplus=shift(P,width)+shift(P,width*2)+shift(Q,width);
 auto a=unimodal_modes(F,N+1,words,m),b=unimodal_modes(Fplus,N+2,words,m);
 require(a==vector<unsigned long>{3976},"unexpected smaller-tree modes");
 require(b==vector<unsigned long>{3978},"unexpected larger-tree modes");
 cout<<"orders "<<n-1<<" "<<n<<"\n";
 cout<<"modes T: "<<a.front()<<"\n";
 cout<<"modes T+leaf: "<<b.front()<<"\n";
 cout<<"exact unimodality and mode gap certified\n";
}
