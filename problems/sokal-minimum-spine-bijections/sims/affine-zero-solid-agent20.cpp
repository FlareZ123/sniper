#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cassert>
#include <cstdlib>
using namespace std; using Z=mpz_class;
vector<Z> moments(int n,const Z& x){
 vector<Z> F(1,1),row(1,1);
 for(int k=1;k<=n;k++){
  vector<Z> nxt(k+1);
  for(int j=k;j>=1;j--){nxt[j]=row[j-1];if(j<k)nxt[j]+=Z(j+1)*nxt[j+1];}
  row.swap(nxt); Z f=0; for(int j=k;j>=1;j--)f=(f+row[j])*x;
  F.push_back(f);
 }
 return F;
}
int main(int argc,char**argv){
 int R=atoi(argv[1]),smax=atoi(argv[2]);int n=2*R+smax-2;
 auto F1=moments(n,1); Z bound=1; for(int i=1;i<=R;i++)bound*=i*F1[n];
 size_t k=mpz_sizeinbase(bound.get_mpz_t(),2)+2;Z x=Z(1)<<k;
 cerr<<"N="<<R*(R-1+smax)<<" width="<<k<<" n="<<n<<endl;
 auto F=moments(n,x); vector<Z>D0(n+1,1),D1=F;
 for(int r=2;r<=R;r++){
  vector<Z>D2(n-2*(r-1)+1);
  for(int s=0;s<(int)D2.size();s++){
   Z num=D1[s]*D1[s+2]-D1[s+1]*D1[s+1];
   assert(D0[s+2]!=0 && mpz_divisible_p(num.get_mpz_t(),D0[s+2].get_mpz_t()));
   mpz_divexact(D2[s].get_mpz_t(),num.get_mpz_t(),D0[s+2].get_mpz_t());
   if(s<=smax){
    Z v=D2[s];int d=r*(r-1+s);Z lo,hi=x/2;
    for(int i=0;v!=0;i++){
     mpz_fdiv_r_2exp(lo.get_mpz_t(),v.get_mpz_t(),k);mpz_fdiv_q_2exp(v.get_mpz_t(),v.get_mpz_t(),k);
     if(lo>=hi){lo-=x;v+=1;}assert(i<=d || lo==0);
     if(lo<0){cout<<"NEG r="<<r<<" shift="<<s<<" x="<<i<<" coeff="<<lo<<endl;return 1;}
    }
   }
  }
  cout<<"pass r="<<r<<" shifts 0.."<<smax<<endl;
  D0.swap(D1);D1.swap(D2);
 }
}
