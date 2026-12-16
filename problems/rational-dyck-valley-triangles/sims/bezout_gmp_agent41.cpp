// Exact polynomial principal minors by evaluation in a carry-safe integer radix.
#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cassert>
#include <string>
using Z=mpz_class;
// Input: d, number of active variables, radix bits, degree caps, then c_h as
// sparse integer monomials (index, coefficient). All caps are mathematically justified.
int main(){
 int d,v,bits;if(!(std::cin>>d>>v>>bits))return 2;assert(d>0&&v>=0&&bits>0&&bits%8==0);
 std::vector<size_t> caps(v),stride(v,1);size_t size=1;
 for(int i=0;i<v;i++){std::cin>>caps[i];stride[i]=size;size*=caps[i]+1;}
 std::vector<Z> f(d+1),g(d+1);
 for(int h=0;h<=d;h++){
  size_t count;std::cin>>count;
  for(size_t k=0;k<count;k++){size_t i;Z c;std::cin>>i>>c;assert(i<size);f[h]+=c<<(bits*i);}
 }
 for(int h=0;h<d;h++)g[h]=(h+1)*f[h+1];
 std::vector<std::vector<Z>> B(d,std::vector<Z>(d));
 for(int k=1;k<=d;k++)for(int l=0;l<k;l++){
  Z c=f[k]*g[l]-f[l]*g[k];
  for(int j=0;j<k-l;j++)B[k-1-j][l+j]+=c;
 }
 const size_t bytes=bits/8;const Z base=Z(1)<<bits,half=Z(1)<<(bits-1);
 auto check=[&](const Z& a,int s){
  Z abs=a>=0?a:-a;size_t count=0;
  std::vector<unsigned char> data((mpz_sizeinbase(abs.get_mpz_t(),2)+bits-1)/bits*bytes+bytes,0);
  mpz_export(data.data(),&count,-1,bytes,-1,0,abs.get_mpz_t());
  assert(count<=size);
  bool carry=false;size_t neg=0,pos=0;Z constant=0;std::vector<std::pair<size_t,Z>> bad;
  for(size_t i=0;i<count||carry;i++){
   assert(i<size);Z z=0;if(i<count)mpz_import(z.get_mpz_t(),1,-1,bytes,-1,0,data.data()+i*bytes);
   if(carry)z+=1;carry=z>=half;if(carry)z-=base;
   if(a<0)z=-z;
   if(i==0)constant=z;
   if(z<0){neg++;if(bad.size()<3)bad.push_back({i,z});}
   if(z>0)pos++;
  }
  std::cout<<"MINOR "<<s<<" pos "<<pos<<" neg "<<neg<<" constant_sign "<<mpz_sgn(constant.get_mpz_t());
  for(auto& it:bad){std::cout<<" neg_at ";size_t x=it.first;for(int j=0;j<v;j++){std::cout<<x%(caps[j]+1)<<",";x/=caps[j]+1;}}
  std::cout<<std::endl;
  return neg==0&&constant>0;
 };
 Z prev=1;
 for(int k=0;k<d;k++){
  Z pivot=B[k][k];if(!check(pivot,k+1)){std::cout<<"FAIL"<<std::endl;return 0;}
  for(int i=k+1;i<d;i++)for(int j=i;j<d;j++){
   Z num=B[i][j]*pivot-B[i][k]*B[k][j];
   assert(mpz_divisible_p(num.get_mpz_t(),prev.get_mpz_t()));
   mpz_divexact(B[i][j].get_mpz_t(),num.get_mpz_t(),prev.get_mpz_t());
   if(i!=j)B[j][i]=B[i][j];
  }
  prev=std::move(pivot);
 }
 std::cout<<"PASS"<<std::endl;
}
