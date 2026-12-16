#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <string>
#include <cassert>
using Z=mpz_class;
int main(){
 std::ios::sync_with_stdio(false);std::cin.tie(nullptr);
 int M,N,dw,dz,cut;std::string hs;
 if(!(std::cin>>M>>N>>dw>>dz>>cut>>hs))return 1;
 assert(M>=0&&N>=0&&dw>=0&&dz>=0&&cut>=1);
 Z prev(hs,16);assert(prev>=0);
 std::vector<std::vector<Z>> f(dw+1,std::vector<Z>(dz+1));
 for(auto& row:f)for(auto& x:row)assert(bool(std::cin>>x));
 // Build exact product with binary merging: O(log(number of factors)) live partial products.
 std::vector<Z> bin;
 for(int w=-M;w<=M;w++){
  std::vector<Z> r(dz+1);
  for(int j=0;j<=dz;j++)for(int i=dw;i>=0;i--)r[j]=r[j]*w+f[i][j];
  for(int z=-N;z<=N;z++){
   Z v=0;for(int j=dz;j>=0;j--)v=v*z+r[j];
   if(v==0){std::cout<<"ZERO\n";return 0;}
   if(v<0)v=-v;
   // Strip the most frequent nuisance primes early; never strip >= cut+1.
   for(int p:{2,3,5,7,11,13})if(p<=cut){Z pp=p;mpz_remove(v.get_mpz_t(),v.get_mpz_t(),pp.get_mpz_t());}
   size_t i=0;while(i<bin.size()&&bin[i]!=0){v*=bin[i];bin[i]=0;i++;}
   if(i==bin.size())bin.emplace_back(0);bin[i]=std::move(v);
  }
 }
 Z prod=1;for(auto& z:bin)if(z)prod*=z;
 Z g;mpz_gcd(g.get_mpz_t(),prev.get_mpz_t(),prod.get_mpz_t());assert(g>0);
 // Exact primorial via sieve; cut is bounded and well below candidate base.
 std::vector<bool> prime(cut+1,true);prime[0]=prime[1]=false;
 Z P=1;
 for(int p=2;p<=cut;p++)if(prime[p]){P*=p;if((long long)p*p<=cut)for(int k=p*p;k<=cut;k+=p)prime[k]=false;}
 Z b;mpz_gcd(b.get_mpz_t(),g.get_mpz_t(),P.get_mpz_t());
 while(b>1){assert(mpz_divisible_p(g.get_mpz_t(),b.get_mpz_t()));g/=b;b*=b;mpz_gcd(b.get_mpz_t(),g.get_mpz_t(),b.get_mpz_t());}
 std::cout<<g.get_str(16)<<"\n";
}
