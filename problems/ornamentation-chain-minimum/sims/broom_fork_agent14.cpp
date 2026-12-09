#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <cassert>
int main(){
  std::vector<mpz_class> H(215), f(215);H[0]=f[0]=1;
  for(int r=1;r<=214;++r){H[r]=H[r-1];for(int q=r;q<2*r;++q)H[r]*=q;f[r]=f[r-1]*r;}
  mpz_class path=1,fn,power,lhs,rhs;int oldm=0,pass=0,skip=0;
  for(int D=2;D<=214;++D){int m=D*(D+1)/2;
    for(int q=oldm+1;q<=m;++q)path*=q;oldm=m;int oldN=0;fn=1;
    for(int d=2;d<D;++d){int k=D-d,N=d*(d+1)/2+(d-1)*k;
      if(2*k<3*d){++skip;continue;}
      assert(oldN<=N);for(int q=oldN+1;q<=N;++q)fn*=q;oldN=N;
      mpz_pow_ui(power.get_mpz_t(),f[d-1].get_mpz_t(),k);
      lhs=path*H[d]*power;rhs=fn*H[D];assert(lhs>rhs);++pass;
    }
  }
  assert(pass==8904 && skip==13674);std::cout<<"PASS "<<pass<<" comparisons, "<<skip<<" fork-excluded pairs\n";
}
