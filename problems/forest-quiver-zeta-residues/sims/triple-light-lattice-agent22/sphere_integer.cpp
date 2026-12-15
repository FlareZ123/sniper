// Exact enumeration with the conservative integer GSO costs prepared in Python.
// A budget exhaustion is a failure, never an exclusion. All returned points
// are decoded and checked in Python. No floating-point pruning is used.
#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
using Z=mpz_class;
Z floorq(const Z&a,const Z&b){assert(b>0);Z z;mpz_fdiv_q(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return z;}
int n;unsigned long long stop,nodes=0,leaves=0;Z radius;
std::vector<Z>den,cent,num,bot,z,x0;
std::vector<std::vector<Z>>coef,b;
std::vector<int>active;
void rec(int i,const Z&left){
 if(++nodes>stop)throw 1;
 if(i<0){
  std::vector<Z>x=x0;Z norm=0;
  for(int k:active)for(int j=0;j<n;++j)x[j]+=z[k]*b[k][j];
  for(const Z&a:x)norm+=a*a;
  if(norm<=radius){
   if(++leaves>100000)throw 1;
   std::cout<<"point";for(const Z&a:x)std::cout<<' '<<a;std::cout<<'\n';
  }
  return;
 }
 Z C=cent[i];for(int k:active)C+=coef[k][i]*z[k];
 Z H=floorq((left+1)*bot[i]-1,num[i]);assert(H>=0);mpz_sqrt(H.get_mpz_t(),H.get_mpz_t());
 Z lo=-floorq(H+C,den[i]),hi=floorq(H-C,den[i]);
 for(Z zi=lo;zi<=hi;++zi){
  z[i]=zi;Z Y=zi*den[i]+C,rem=left-floorq(num[i]*Y*Y,bot[i]);assert(rem>=0);
  if(zi!=0)active.push_back(i);
  rec(i-1,rem);
  if(zi!=0)active.pop_back();
 }
 z[i]=0;
}
int main(){
 Z budget;std::cin>>n>>stop>>radius>>budget;assert(n>0&&n<=500&&radius>=0&&budget>=0);
 den.resize(n);cent.resize(n);num.resize(n);bot.resize(n);z.resize(n);x0.resize(n);
 coef.assign(n,std::vector<Z>(n));b.assign(n,std::vector<Z>(n));
 for(int i=0;i<n;++i){std::cin>>den[i]>>cent[i]>>num[i]>>bot[i];assert(den[i]>0&&num[i]>0&&bot[i]>0);}
 for(int i=0;i<n;++i)for(int j=0;j<i;++j)std::cin>>coef[i][j];
 for(auto& row:b)for(auto& x:row)std::cin>>x;
 for(auto& x:x0)std::cin>>x;
 assert(std::cin.good());
 try{rec(n-1,budget);}catch(int){std::cerr<<"enumeration budget, NOT an exclusion\n";return 3;}
 std::cout<<"complete "<<nodes<<' '<<leaves<<'\n';
}
