#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
using Z=mpz_class;
// Weighted generalized 3-ballot excursions; H is outer extra count.
int main(int argc,char**argv){
 if(argc!=3){std::cerr<<"usage tandem H maxr\n";return 2;} const int H=std::stoi(argv[1]),R=std::stoi(argv[2]),p=H+1;assert(H>=0&&R>=0);
 std::vector<std::vector<Z>> f(R+1);for(int b=0;b<=R;b++)f[b].resize(b+1);f[0][0]=1;std::cout<<1<<std::endl;
 for(int a=1;a<=p*R;a++){
  f[0][0]=a+1;
  int B=a/p;
  for(int b=1;b<=B;b++){
   auto&row=f[b];auto&prev=f[b-1];
   if(a%p==0&&b==B){Z m=0;for(int c=0;c<b;c++)mpz_addmul_ui(m.get_mpz_t(),prev[c].get_mpz_t(),b-c+1);std::cout<<m<<std::endl;if(b%25==0)std::cerr<<"H="<<H<<" r="<<b<<" bits="<<mpz_sizeinbase(m.get_mpz_t(),2)<<'\n';}
   row[0]+=prev[0];
   for(int c=1;c<b;c++){row[c]+=prev[c];row[c]+=row[c-1];}
   row[b]+=row[b-1];
  }
 }
}
