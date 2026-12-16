// Exact low-band order-two minor census; derived from Agent 23's
// prefix_top_window_agent23.cpp (three-Gaussian entry formula).
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using Z=mpz_class;
static unsigned width,cap;
static void reduce(Z& z){mpz_fdiv_r_2exp(z.get_mpz_t(),z.get_mpz_t(),cap);}
static Z mul(const Z& a,const Z& b){Z z=a*b;reduce(z);return z;}
static Z choose(unsigned a,unsigned b){Z z;if(b>a)return 0;mpz_bin_uiui(z.get_mpz_t(),a,b);return z;}
static vector<vector<Z>> pascal(const vector<Z>& qp,unsigned N,unsigned h){
 vector<vector<Z>> G(N+1,vector<Z>(h+1));G[0][0]=1;
 for(unsigned a=1;a<=N;a++){G[a][0]=1;for(unsigned b=1;b<=min(a,h);b++){G[a][b]=G[a-1][b-1]+mul(qp[b],G[a-1][b]);reduce(G[a][b]);}}
 return G;
}
int main(int argc,char** argv){
 unsigned nmin=argc>1?atoi(argv[1]):11,nmax=argc>2?atoi(argv[2]):25;assert(nmin>=2&&nmax>=nmin&&nmax<=100);
 uint64_t all=0,allpos=0;
 for(unsigned n=nmin;n<=nmax;n++){
  unsigned H=n,K=3*(2*H-1)-2*3-2; // covers every low band for m=2
  Z M=1;for(unsigned h=1;h<=H;h++)for(unsigned j=1;j<=h;j++){Z v=choose(h-1,j-1)*choose(n+j,h+j);M=max(M,v);}
  // E*=B*/O_h has nonnegative q coefficients, degree <=2nh.
  // Hence each signed r coefficient is at most 2 M^2 binom(4nH,e).
  Z bound=2*M*M*choose(4*n*H,min(K,2*n*H));
  width=mpz_sizeinbase(bound.get_mpz_t(),2)+2;cap=width*(K+1);
  Z q=1+(Z(1)<<width);
  vector<Z> qp(2*n*H+H*H+2),q2p(qp.size());qp[0]=q2p[0]=1;
  for(unsigned i=1;i<qp.size();i++){qp[i]=mul(qp[i-1],q);q2p[i]=mul(qp[i],qp[i]);}
  auto G=pascal(qp,n+H,H),G2=pascal(q2p,n+H,H);
  vector<vector<Z>> E(H+1,vector<Z>(H+1));
  for(unsigned h=1;h<=H;h++)for(unsigned j=1;j<=h;j++){
   Z P=0;for(unsigned e=0;e<=n-h;e++){
    Z v=mul(G[j+e][j],qp[(j+1)*(n-h-e)]);v=mul(v,G[n-1-e][j-1]);v=mul(v,G2[n-e-j][h-j]);P+=v;reduce(P);
   }
   unsigned exponent=h*h-j*(h-j)-j*(j+1)/2;
   E[h][j]=mul(P,qp[exponent]);
  }
  uint64_t checked=0,positions=0;
  for(unsigned h1=2;h1<H;h1++)for(unsigned h2=h1+1;h2<=H;h2++)for(unsigned j2=2;j2<=h1;j2++)for(unsigned j1=1;j1<j2;j1++){
   unsigned T=3*(h1+h2)-2*(j1+j2)-2;assert(T<=K);
   Z v=E[h1][j1]*E[h2][j2]-E[h1][j2]*E[h2][j1];mpz_fdiv_r_2exp(v.get_mpz_t(),v.get_mpz_t(),(T+1)*width);
   for(unsigned e=0;e<=T;e++)if(mpz_tstbit(v.get_mpz_t(),(mp_bitcnt_t)(e+1)*width-1)){
    cerr<<"FAIL n="<<n<<" h1="<<h1<<" h2="<<h2<<" j1="<<j1<<" j2="<<j2<<" degree="<<e<<endl;return 1;
   }
   checked++;positions+=T+1;
  }
  all+=checked;allpos+=positions;cout<<"PASS n="<<n<<" K="<<K<<" width="<<width<<" minors="<<checked<<" coefficients="<<positions<<endl;
 }
 cout<<"TOTAL minors="<<all<<" coefficients="<<allpos<<endl;
}
