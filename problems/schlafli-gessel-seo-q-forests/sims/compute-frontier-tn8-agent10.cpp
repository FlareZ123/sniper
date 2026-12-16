#include <gmpxx.h>
#include <vector>
#include <array>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <chrono>
#include <cassert>
#include <cstdlib>
#include <string>
// Exact Kronecker evaluation of polynomial Hankel determinants.
// Run separately: ./compute8 D ; ./compute8 U
using namespace std;using Z=mpz_class;
constexpr unsigned QSTR=640,TSTR=64,BITS=704,ZS=QSTR*TSTR;
Z sh(const Z&a,unsigned long b){Z r;mpz_mul_2exp(r.get_mpz_t(),a.get_mpz_t(),b);return r;}
Z qp(int n){Z r=0,c=1;for(int i=0;i<=n;++i){r+=sh(c,BITS*i);if(i<n){c*=n-i;c/=i+1;}}return r;}
void clearZ(Z&x){Z a;x.swap(a);}
Z determinant(bool unshift){
 int k=8,s=unshift?0:1;
 Z z=sh(Z(1),(unsigned long)BITS*ZS),T=sh(Z(1),BITS*QSTR);
 vector<Z> h(2*k+s-1,1);
 for(int n=1;n<(int)h.size();++n)for(int j=1;j<n;++j){Z qj=qp(j);h[n]*=z+sh(qj,BITS*QSTR)-qj+qp(n);}
 // Use shared h entries only to initialize, symmetric Bareiss.
 vector<vector<Z>> a(k,vector<Z>(k));
 for(int i=0;i<k;++i)for(int j=i;j<k;++j){a[i][j]=h[s+i+j];if(unshift&&i+j>0)a[i][j]=sh(a[i][j],BITS*QSTR);}
 h.clear();h.shrink_to_fit();clearZ(z);clearZ(T);
 Z prev=1;
 for(int l=0;l<k-1;++l){
  cerr<<"stage "<<l<<" pivot MB "<<mpz_sizeinbase(a[l][l].get_mpz_t(),2)/8e6<<endl;
  assert(a[l][l]!=0);
  for(int i=l+1;i<k;++i)for(int j=i;j<k;++j){
    Z temp=a[l][l]*a[i][j]-a[l][i]*a[l][j];
    if(l)mpz_divexact(a[i][j].get_mpz_t(),temp.get_mpz_t(),prev.get_mpz_t());else a[i][j].swap(temp);
  }
  prev.swap(a[l][l]);for(int i=l;i<k;++i)clearZ(a[l][i]);
 }
 Z d;d.swap(a[k-1][k-1]);
 if(unshift){unsigned long v=(unsigned long)BITS*QSTR*(k-1);assert(mpz_scan1(d.get_mpz_t(),0)>=v);mpz_tdiv_q_2exp(d.get_mpz_t(),d.get_mpz_t(),v);}
 return d;
}
template<class F> void digits(const Z&v,unsigned bits,F f){
 Z a=abs(v);size_t n=0;unsigned words=bits/64;
 vector<uint64_t>w((mpz_sizeinbase(a.get_mpz_t(),2)+63)/64);
 mpz_export(w.data(),&n,-1,8,0,0,a.get_mpz_t());clearZ(a);w.resize((n+words-1)/words*words);
 Z c,base=sh(Z(1),bits);unsigned carry=0;
 for(size_t i=0;i<w.size()/words;++i){
   mpz_import(c.get_mpz_t(),words,-1,8,0,0,w.data()+words*i);c+=carry;
   if(mpz_tstbit(c.get_mpz_t(),bits-1)||mpz_tstbit(c.get_mpz_t(),bits)){c-=base;carry=1;}else carry=0;
   if(v<0)c=-c;
   if(c!=0)f(i,c);
 }
 assert(carry==0);
}
int main(int argc,char**argv){bool unshift=argc>1&&string(argv[1])=="U";auto d=determinant(unshift);cerr<<"det computed MB "<<mpz_sizeinbase(d.get_mpz_t(),2)/8e6<<endl;ofstream o(unshift?"U8.terms":"D8.terms");array<int,64> pos{},neg{};long count=0;
 digits(d,BITS,[&](size_t i,const Z&c){unsigned q=i%QSTR,t=i/QSTR%TSTR,z=i/ZS;assert(q<=(unshift?504:616)&&t+z<=(unshift?49:56));assert(z<64);o<<q<<' '<<t<<' '<<z<<' '<<c<<'\n';(c>0?pos[z]:neg[z])++;count++;});
 assert(count==(unshift?363563:562369));assert((pos[unshift?38:42]+neg[unshift?38:42])>0);for(int j=(unshift?39:43);j<64;++j)assert(pos[j]+neg[j]==0);cerr<<"terms "<<count<<endl;for(int i=0;i<64;++i)if(pos[i]||neg[i])cout<<i<<' '<<pos[i]<<' '<<neg[i]<<endl;
}
