// g++ -O3 -std=c++17 sgs-hankel-scan-agent33.cpp -lgmpxx -lgmp -o scan
#include <gmpxx.h>
#include <algorithm>
#include <iostream>
#include <vector>
#include <string>
#include <cstdint>
using namespace std;
using Z=mpz_class;
Z fact(int n){Z x;mpz_fac_ui(x.get_mpz_t(),n);return x;}
Z powz(const Z &x,int n){Z z;mpz_pow_ui(z.get_mpz_t(),x.get_mpz_t(),n);return z;}
long negdigit(const Z &z, int w){
 if(z<0)return -2;
 size_t len=(mpz_sizeinbase(z.get_mpz_t(),2)+63)/64, got=0;
 vector<uint64_t> v(len+2*w,0);
 mpz_export(v.data(),&got,-1,8,0,0,z.get_mpz_t());
 for(size_t p=0;p<got;p+=w){if(v[p+w-1]>>63)return p/w;}
 return -1;
}
vector<Z> moments(int M,string mode,const Z& V,long aa,long bb,long xx){
 Z a=aa,b=bb,x=xx,q=1;
 if(mode=="q")q=V+1;
 else if(mode=="a"||mode=="6.2a"||mode=="6.2b"||mode=="6.1c")a=V;
 else if(mode=="x")x=V;
 vector<Z> m(M+1,1), Q(M+2,1), I(M+2,0);
 for(int i=1;i<=M+1;++i){Q[i]=q*Q[i-1];I[i]=I[i-1]+Q[i-1];}
 bool tree=mode=="6.2a"||mode=="6.2b"||mode=="6.1c";
 Z common=(mode=="6.2a"||mode=="6.2b")?fact(M+1):Z(1);
 for(int n=0;n<=M;++n){
  if(tree){
   Z p=common;for(int i=1;i<=n;++i)p*=i*a+(n+1-i)*b;
   if(mode=="6.2a")p/=fact(n);else if(mode=="6.2b")p/=fact(n+1);m[n]=p;
  }else if(n){Z p=x;for(int i=1;i<n;++i)p*=Q[i]*x+I[i]*a+Q[i]*I[n-i]*b;m[n]=p;}
 }
 return m;
}
int main(int argc,char**argv){
 if(argc!=7){cerr<<"usage: N maxshift mode a b x\n";return 2;}
 int N=stoi(argv[1]), S=stoi(argv[2]), M=2*(N-1)+S;string mode=argv[3];long a=stol(argv[4]),b=stol(argv[5]),x=stol(argv[6]);
 auto ones=moments(M,mode,1,a,b,x);Z mx=1;for(auto&m:ones)if(m>mx)mx=m;
 Z bound=fact(N)*powz(mx,N);int K=64*((mpz_sizeinbase(bound.get_mpz_t(),2)+2+63)/64);int w=K/64;
 Z base=1;mpz_mul_2exp(base.get_mpz_t(),base.get_mpz_t(),K);
 auto prev=moments(M,mode,base,a,b,x);vector<Z> prev2(M+3,1);
 cout<<"mode="<<mode<<" N="<<N<<" S="<<S<<" a,b,x="<<a<<","<<b<<","<<x<<" K="<<K<<"\n"<<flush;
 for(int k=2;k<=N;++k){
  vector<Z> cur(prev.size()-2);
  for(int s=0;s<(int)cur.size();++s){
   cur[s]=prev[s]*prev[s+2]-prev[s+1]*prev[s+1];
   if(prev2[s+2]==0){cerr<<"zero condensation denominator k="<<k<<" s="<<s<<"\n";return 3;}
   if(!mpz_divisible_p(cur[s].get_mpz_t(),prev2[s+2].get_mpz_t())){cerr<<"nonexact division\n";return 4;}
   mpz_divexact(cur[s].get_mpz_t(),cur[s].get_mpz_t(),prev2[s+2].get_mpz_t());
   long neg=negdigit(cur[s],w);if(neg!=-1){cout<<"NEG k="<<k<<" s="<<s<<" digit="<<neg<<"\n"<<flush;return 1;}
  }
  cout<<"k="<<k<<" all shifts 0.."<<cur.size()-1<<" OK; maxbit="<<mpz_sizeinbase(cur.back().get_mpz_t(),2)<<"\n"<<flush;
  prev2=move(prev);prev=move(cur);
 }
}
