// Exact finite reduction and coefficient certificate for squarefree five-prime moduli.
// g++ -O3 -std=c++17 SquarefreeFive99.cpp -lgmpxx -lgmp -o sf5 && ./sf5 residual.txt
// Never compile with NDEBUG: assertions form part of the certificate.
#include <algorithm>
#include <array>
#include <climits>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <gmpxx.h>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using u64=uint64_t; using u128=__uint128_t; using u32=uint32_t;
static_assert(ULONG_MAX>=0xffffffffffffffffull, "GMP limb input must support uint64_t");
constexpr unsigned F=31, K=246; constexpr u64 C=61ull*K*K, SCALE=1ull<<32;
vector<u32> fam; vector<u32> positive, negative; array<u64,32> wt;
void families(unsigned i,u32 used){
 if(i==16){fam.push_back(used);return;}
 for(unsigned v:{i,F^i}){
  bool ok=true; for(u32 a=used;a;a&=a-1) if((__builtin_ctz(a)|v)==F){ok=false;break;}
  if(ok) families(i+1,used|(1u<<v));
 }
}
void setup(){
 families(1,0); assert(fam.size()==81);
 u32 H=fam[0]; map<u32,int> rows;
 for(auto X:fam){
  u32 U=H&~X; vector<unsigned> req;
  for(u32 a=U;a;a&=a-1){unsigned v=__builtin_ctz(a);bool minimal=true;
   for(u32 b=U&~(1u<<v);b;b&=b-1){unsigned j=__builtin_ctz(b);if((j&v)==j){minimal=false;break;}}
   if(minimal)req.push_back(F^v);
  }
  for(unsigned s=0;s<(1u<<req.size());++s){u32 Y=X;for(unsigned i=0;i<req.size();++i)if(s>>i&1)Y&=~(1u<<req[i]);rows[Y]+=__builtin_popcount(s)%2?-1:1;}
 }
 for(auto [m,c]:rows){assert(c==1||c==-1);(c==1?positive:negative).push_back(m);}
 assert(positive.size()==236&&negative.size()==235);
}
u64 divceil(u128 a,u128 b){return (a+b-1)/b;}
u64 mulceil(u64 a,u64 b){return divceil((u128)a*b,SCALE);}
u64 powceil(u64 a,unsigned n){u64 r=SCALE;while(n){if(n&1)r=mulceil(r,a);n>>=1;if(n)a=mulceil(a,a);}return r;}
u64 upper(u64 D,u64 z,unsigned k){
 if(z<2||D-z<k-1)return 0;
 u64 bound=min(divceil((u128)SCALE*z,2*D),divceil(SCALE,2*(k+1)));
 if((u128)(z-1)*(k+1)>D){
  u64 b=divceil((u128)SCALE*(D-z),D-2), power=powceil(b,k-1);
  u64 other=divceil((u128)power*k*z*(z-1),2*(u128)D*(D-1));
  bound=min(bound,other);
 }
 return bound;
}
u64 weight(u32 m){u64 s=0;for(;m;m&=m-1)s+=wt[__builtin_ctz(m)];return s;}
bool early(u64 N,u64 twiceE,unsigned j){
 return (u128)(j-1)*(2*N+4*twiceE)<=(u128)N*N && (u128)2*twiceE*((u64)j*j-1)<(u128)N*(N+1);
}
unsigned earlymax(u64 N,u64 twiceE){unsigned lo=1,hi=K-1;while(lo<hi){unsigned mid=(lo+hi+1)/2;if(early(N,twiceE,mid))lo=mid;else hi=mid-1;}return lo;}
vector<u64> deficits(array<u64,5> p,u64 &D){
 array<u64,32> products{};products[0]=1;for(unsigned m=1;m<=31;++m){unsigned j=__builtin_ctz(m);products[m]=products[m&(m-1)]*(p[j]-1);}
 for(unsigned m=1;m<31;++m)wt[m]=products[31^m];
 D=0;for(unsigned j=1;j<=15;++j)D+=max(wt[j],wt[31^j]);
 vector<u64> zs;zs.reserve(236);for(auto m:positive){u64 d=weight(m);assert(d<=D);if(D-d>=2)zs.push_back(D-d);}assert(zs.size()<=235);return zs;
}
bool gate(u64 D,const vector<u64>&zs,unsigned k){
 assert(k>=6);if(D<2*(k+1))return true;u64 sum=0;
 for(auto z:zs){sum+=upper(D,z,k);if(21*sum>10*SCALE)return false;}
 return 21*sum<=10*SCALE;
}
void verify(array<u64,5>P,u64 D,u64 N,unsigned lo,unsigned hi){
 // wt is refreshed by deficits(P,D) in the caller. Collect exact signed degree multiplicities.
 map<u64,int> collected;for(auto m:positive)collected[weight(m)]++;for(auto m:negative)collected[weight(m)]--;
 assert(collected.rbegin()->first==D&&collected.rbegin()->second>0);
 long i0=0; __int128 i1=0;for(auto [d,c]:collected){i0+=c;i1+=(__int128)c*d;}assert(i0==1&&i1==N);
 vector<mpz_class> coef(hi-lo+3);unsigned L=lo-1,H=hi+1;
 for(auto [d,c]:collected){if(c==0||d<L)continue;mpz_class term;mpz_bin_uiui(term.get_mpz_t(),d,L);
  for(unsigned k=L;k<=H;++k){if(c>0)mpz_addmul_ui(coef[k-L].get_mpz_t(),term.get_mpz_t(),c);else mpz_submul_ui(coef[k-L].get_mpz_t(),term.get_mpz_t(),-c);
   if(k==H||k>=d)break;
   mpz_mul_ui(term.get_mpz_t(),term.get_mpz_t(),d-k);mpz_divexact_ui(term.get_mpz_t(),term.get_mpz_t(),k+1);
  }
 }
 for(auto &a:coef)assert(a>0);
 for(unsigned k=lo;k<=hi;++k){unsigned j=k-L;if(coef[j]*coef[j]<=coef[j-1]*coef[j+1]){cerr<<"LC FAIL ";for(u64 p:P)cerr<<p<<' ';cerr<<"at "<<k<<'\n';exit(1);}}
}
int main(int argc,char**argv){setup();unsigned maxprime=C/40+1; // for p>=3, p/((p+1)(p+2)(p+3)) <=1/40; for p=2 use 2/105<1/40
 vector<bool> prime(maxprime+1,true);prime[0]=prime[1]=false;for(unsigned j=2;(u64)j*j<=maxprime;++j)if(prime[j])for(unsigned m=j*j;m<=maxprime;m+=j)prime[m]=false;
 vector<u64> ps;for(unsigned j=2;j<=maxprime;++j)if(prime[j])ps.push_back(j);
 ofstream out(argc>1?argv[1]:"/tmp/sf5-residual99.txt");u64 total=0,ef=0,fast=0,res=0,checks=0,maxn=0,maxwin=0;array<u64,5>P{};
 for(unsigned i=0;i<ps.size();++i){u64 p=ps[i];if(p*p*p>=C)break;P[0]=p;u64 lim=C*p;u64 group=0;
 for(unsigned j=i+1;j<ps.size();++j){u64 q=ps[j];if((u128)q*q*q*q>=lim)break;P[1]=q;
 for(unsigned l=j+1;l<ps.size();++l){u64 r=ps[l];if((u128)q*r*r*r>=lim)break;P[2]=r;
 for(unsigned m=l+1;m<ps.size();++m){u64 s=ps[m];if((u128)q*r*s*s>=lim)break;P[3]=s;
 for(unsigned a=m+1;a<ps.size();++a){u64 t=ps[a];if((u128)q*r*s*t>=lim)break;P[4]=t;u64 n=p*q*r*s*t,phi=1,A=1;for(u64 v:P){phi*=v-1;A*=2*v-1;}u64 N=n-phi-1,E2=A-2*n+1;total++;
 if(early(N,E2,K-1)){ef++;continue;}
 unsigned J=earlymax(N,E2),lo=max(6u,J+1),hi=K;u64 D;auto zs=deficits(P,D);assert(D>=915);
 if(gate(D,zs,lo)){hi=lo;fast++;}else{while(lo+1<hi){unsigned mid=(lo+hi)/2;if(gate(D,zs,mid))hi=mid;else lo=mid;}}
 if(J+1<hi){res++;group++;unsigned w=hi-J-1;checks+=w;maxn=max(maxn,n);maxwin=max(maxwin,(u64)w);verify(P,D,N,J+1,hi-1);out<<p<<' '<<q<<' '<<r<<' '<<s<<' '<<t<<' '<<J+1<<' '<<hi-1<<'\n';}
 }}}}
 cerr<<"p="<<p<<" total="<<total<<" early="<<ef<<" gate="<<fast<<" residual="<<res<<" group="<<group<<" checks="<<checks<<" maxwin="<<maxwin<<" maxn="<<maxn<<"\n";
 }
 cout<<"TOTAL "<<total<<" EARLY "<<ef<<" GATE "<<fast<<" RESIDUAL "<<res<<" CHECKS "<<checks<<" MAXWIN "<<maxwin<<" MAXN "<<maxn<<"\n";
}
