// Exact bounded h,r search from the quadratic discriminants, no prime-block scan.
// g++ -O3 -std=c++17 equal_order_cofactor141.cpp -lgmpxx -lgmp -o scan
// ./scan 8192 65535
#include <gmpxx.h>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U = unsigned long;
struct Filter { U mod, x; std::vector<unsigned char> square; };
int main(int argc,char** argv){
  U H=argc>1?std::strtoul(argv[1],nullptr,10):8192;
  U R=argc>2?std::strtoul(argv[2],nullptr,10):65535;
  if(H>100000 || R>10000000 || sizeof(U)<8) return 2;
  std::vector<Filter> filters;
  for(U M: {256UL,7UL,11UL,13UL,17UL,19UL,23UL,29UL,31UL,37UL,41UL,43UL,47UL,53UL,59UL,61UL}){
    Filter f{M,0,std::vector<unsigned char>(M,0)};
    for(U v=0;v<M;v++)f.square[v*v%M]=1;
    filters.push_back(std::move(f));
  }
  unsigned long long same=0,opp=0,arith=0,undecided=0,root_tests=0;
  mpz_class x, xm, D, v, p,q,z, tmp, m,n;
  auto inspect = [&](U h,U r,int s,int t){
    if(p<=5 || q-p!=h || mpz_fdiv_ui(p.get_mpz_t(),h)!=1) return;
    if((x-s)%p!=0 || (x-t)%q!=0){std::cerr<<"INTERNAL IDENTITY ERROR\n";std::exit(3);}
    arith++;
    for(U l=3;l<=10000;l+=2){
      if((p!=l && mpz_divisible_ui_p(p.get_mpz_t(),l)) || (q!=l && mpz_divisible_ui_p(q.get_mpz_t(),l))){
        std::cout<<"arithmetic candidate h="<<h<<" r="<<r<<" signs="<<s<<","<<t<<" p="<<p<<" q="<<q<<" divisor="<<l<<"\n";return;
      }
    }
    std::cout<<"UNDECIDED h="<<h<<" r="<<r<<" signs="<<s<<","<<t<<" p="<<p<<" q="<<q<<"\n";
    undecided++;
  };
  for(U h=4;h<=H;h+=2){
    if(h%3==0 || h%8==0) continue;
    x=1; mpz_mul_2exp(x.get_mpz_t(),x.get_mpz_t(),h/2);
    for(auto& f:filters) f.x=mpz_fdiv_ui(x.get_mpz_t(),f.mod);
    for(int s: {-1,1}){
      if(s==1 && h%4==0)continue;
      xm=x-s;
      for(U r=1;r<=R;r+=2){
        same++;
        if(!mpz_divisible_ui_p(xm.get_mpz_t(),r))continue;
        mpz_divexact_ui(D.get_mpz_t(),xm.get_mpz_t(),r);
        D*=4;D+=h*h;
        root_tests++;
        if(!mpz_perfect_square_p(D.get_mpz_t()))continue;
        mpz_sqrt(v.get_mpz_t(),D.get_mpz_t());
        if(v<=h || mpz_odd_p(v.get_mpz_t()))continue;
        p=(v-h)/2;q=p+h;
        inspect(h,r,s,s);
      }
    }
    if(h%4!=2)continue;
    for(int t: {-1,1}){
      for(U r=1;r<=R;r+=2){
        opp++;
        U c=r*h;
        if(t<0)c-=2;else c+=2;
        U Z=c*(h/2);
        bool ok=true;
        for(const auto& f:filters){
          U a=Z%f.mod;
          if(!f.square[(a*a+1+2*a*f.x)%f.mod]){ok=false;break;}
        }
        if(!ok)continue;
        z=Z;D=z*z+1+2*z*x;
        root_tests++;
        if(!mpz_perfect_square_p(D.get_mpz_t()))continue;
        mpz_sqrt(v.get_mpz_t(),D.get_mpz_t());
        tmp=v+t;
        if(!mpz_divisible_ui_p(tmp.get_mpz_t(),c))continue;
        q=tmp/c+h/2;p=q-h;
        inspect(h,r,-t,t);
      }
    }
  }
  std::cout<<"H="<<H<<" R="<<R<<" same="<<same<<" opposite="<<opp<<" exact_square_tests="<<root_tests<<" arithmetic_candidates="<<arith<<" undecided="<<undecided<<"\n";
  return undecided?1:0;
}
