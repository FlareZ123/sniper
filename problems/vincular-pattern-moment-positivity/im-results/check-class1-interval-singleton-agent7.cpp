// Exact coefficientwise certificate for singleton-mask interval inequalities.
// Build: g++ -O3 -std=c++17 check-class1-interval-singleton-agent7.cpp -lgmpxx -lgmp -o interval
// Run: ./interval 2 31
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using Z=mpz_class;
struct Check {
 int n,width,maxdeg; Z q,mask,P;
 std::vector<Z> powers,E,H;
 std::vector<std::vector<Z>> B,C,F;
 uint64_t before=0,last=0;
 bool good(const Z &z) { return z>=0 && (z&mask)==0; }
 Check(int n):n(n),powers(n+1),E(n+1),H(n+1),B(n+1,std::vector<Z>(n+1)),C(B),F(B){
  maxdeg=n*n-n+1;Z fact=1;for(int i=1;i<=n;++i)fact*=i;
  width=maxdeg+2*mpz_sizeinbase(fact.get_mpz_t(),2)+mpz_sizeinbase(Z(4*n).get_mpz_t(),2)+4;
  q=(Z(1)<<width)+1;
  mask=0;for(int i=0;i<=maxdeg;++i)mpz_setbit(mask.get_mpz_t(),(i+1)*width-1);
  powers[0]=1;for(int i=1;i<=n;++i)powers[i]=powers[i-1]*q;
  for(int u=0;u<=n;++u){
   if(u==1)continue;
   C[u][u]=1;
   if(u==n)continue;
   std::vector<Z> v(u+1,1);
   for(int r=u+1;r<=n;++r){
    Z s=0,t=0;for(int h=0;h<r;++h){s+=v[h];t+=v[h]*powers[h];}
    C[u][r]=s;B[u][r]=t;
    if(r==n)break;
    std::vector<Z> w(r+1,s);
    Z z=0;for(int k=1;k<=r;++k){z+=(powers[k-1]-1)*v[k-1];w[k]+=z;}
    v.swap(w);
   }
  }
  P=C[0][n]; E[0]=E[1]=0;
  for(int i=2;i<=n;++i) E[i]=E[i-1]+B[0][i]*C[i][n]-P;
  for(int u=0;u<=n;++u){
   if(u==1)continue;
   for(int v=std::max(2,u+1);v<=n;++v){
    F[u][v]=(powers[v]-1)*B[u][v];
    for(int i=std::max(2,u+1);i<v;++i)F[u][v]+=B[u][i]*B[i][v]-B[u][v];
    assert(good(F[u][v]));
   }
   H[u]=0;for(int i=std::max(2,u+1);i<=n;++i)H[u]+=B[u][i]*C[i][n]-C[u][n];
   assert(good(H[u]));
  }
  assert(H[0]==E[n]);
 }
 bool run(){auto start=std::chrono::steady_clock::now();
  for(int u=0;u<n;++u){if(u==1)continue;
   for(int v=std::max(2,u+1);v<=n;++v){
    Z delta=P*F[u][v]-B[u][v]*(E[v]-E[u]);
    ++before;if(!good(delta)){std::cerr<<"INTERIOR FAIL "<<n<<" "<<u<<" "<<v<<"\n";return false;}
    Z final=delta*C[v][n]+B[u][v]*(P*H[v]-C[v][n]*(E[n]-E[v]));
    ++last;if(!good(final)){std::cerr<<"TAIL FAIL "<<n<<" "<<u<<" "<<v<<"\n";return false;}
   }
  }
  std::cout<<n<<" "<<before<<" "<<last<<" "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"s PASS"<<std::endl;
  assert(before==uint64_t(n)*(n-1)/2&&last==before);return true;
 }
};
int main(int argc,char **argv){int a=argc>1?atoi(argv[1]):2,b=argc>2?atoi(argv[2]):a;for(int n=a;n<=b;++n){if(n<2||n>250)return 2;Check c(n);if(!c.run())return 1;}}
