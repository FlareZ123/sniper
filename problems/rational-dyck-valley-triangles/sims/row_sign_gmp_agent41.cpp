// Exact bivariate packed recurrence. Build: g++ -O3 -std=c++17 row_sign_gmp.cpp -lgmpxx -lgmp -o row_sign_gmp
#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
#include <algorithm>
using Z=mpz_class;
Z choose(unsigned n,unsigned k){ if(k>n)return 0; Z z; mpz_bin_uiui(z.get_mpz_t(),n,k); return z; }
Z pos(unsigned u,unsigned p){if(!u)return Z(p==0);if(!p||p>u)return 0;return choose(u-1,p-1);}
Z powui(unsigned c,unsigned r){Z z;mpz_ui_pow_ui(z.get_mpz_t(),c,r);return z;}
int main(int argc,char**argv){
  if(argc!=5)return 2;
  int n=std::stoi(argv[1]),c=std::stoi(argv[2]),delta=std::stoi(argv[3]),a=std::stoi(argv[4]);
  assert(n>=1&&c>=1&&delta>=0&&a>=1);
  int K=n*c+2*delta,stride=K+1;
  std::vector<std::vector<std::pair<int,Z>>> J(n+1); std::vector<Z> fact(n+1),cp(n+1),JP(n+1),F(n+1);
  std::vector<std::vector<Z>> sums(n+1,std::vector<Z>(delta+1)),T=sums;
  fact[0]=cp[0]=T[0][0]=F[0]=1;
  for(int r=1;r<=n;r++){fact[r]=fact[r-1]*r;cp[r]=cp[r-1]*c;}
  for(int r=1;r<=n;r++)for(int w=0;w<=delta;w++){
    int l=r*a-w,U=r*c+w,V=w;if(l<=0)continue;
    int d=std::min(l,U+V);
    for(int k=1;k<=d;k++){
      Z count=0;
      for(int p=0;p<=k;p++)count+=choose(k,p)*pos(U,p)*pos(V,k-p);
      Z num=r*c*choose(l,k)*count;
      assert(mpz_divisible_ui_p(num.get_mpz_t(),l));
      Z v=num/l;
      if(v!=0){J[r].emplace_back(w*stride+k,v);sums[r][w]+=v;}
    }
  }
  std::vector<std::vector<Z>> weights(n+1);
  size_t bits=1;
  for(int r=1;r<=n;r++){
    for(int s=1;s<=r;s++){
      Z b=(fact[r-1]/fact[r-s])*cp[s-1];weights[r].push_back(b);
      for(int v=0;v<=delta;v++)for(int w=0;w<=v;w++)T[r][v]+=b*sums[s][w]*T[r-s][v-w];
    }
    for(int v=0;v<=delta;v++)bits=std::max(bits,mpz_sizeinbase(T[r][v].get_mpz_t(),2)+1);
  }
  const size_t lim=bits*stride*(delta+1);
  for(int r=1;r<=n;r++)for(auto& it:J[r])JP[r]+=it.second<<(bits*it.first);
  for(int r=1;r<=n;r++){
    Z val=0;
    for(int s=1;s<=r;s++)val+=weights[r][s-1]*JP[s]*F[r-s];
    mpz_fdiv_r_2exp(F[r].get_mpz_t(),val.get_mpz_t(),lim);
  }
  Z v=F[n]>>(bits*stride*delta);
  for(int k=0;k<=K;k++){
    Z z;mpz_fdiv_r_2exp(z.get_mpz_t(),v.get_mpz_t(),bits);std::cout<<z<<"\n";v>>=bits;
  }
}
