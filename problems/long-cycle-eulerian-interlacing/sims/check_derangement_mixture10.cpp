// Reuse the independently checked primitive-word/multiset-product implementation.
#define main eulerian_review10_main
#include "finite_eulerian_review10.cpp"
#undef main
int main(){try{
  const int N=128;auto rows=long_rows(N);unsigned checked=0;
  for(int n=6;n<=N;n+=2){Z q;mpz_ui_pow_ui(q.get_mpz_t(),3,(n-2)/2);for(auto p:rows[n]){Z x=p.back();for(int i=int(p.size())-2;i>=0;i--)x=p[i]-q*x;check(x<0,"common negative point failure");checked++;}}
  std::cout<<"PASS even minimum-cycle k>=3 negative at t=-3^((n-2)/2); "<<checked<<" represented rows\n";
}catch(const std::exception&e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}}
