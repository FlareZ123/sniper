// Exact low-r-band certificate for B* of Agent 2. C++17 + GMP.
// Usage: ./prefix_top_window H [nmin [nmax]]. The analytic theorem covers n>=8H.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Z=mpz_class;
using Mask=uint32_t;
static unsigned width, cap, H, n, K;
static vector<vector<Z>> E;

static uint64_t checked, positions, unsupported;
static void reduce(Z& z){mpz_fdiv_r_2exp(z.get_mpz_t(),z.get_mpz_t(),cap);}
static Z mul(const Z& a,const Z& b){Z z=a*b;reduce(z);return z;}
static Z choose(unsigned a,unsigned b){Z z;if(b>a)return 0;mpz_bin_uiui(z.get_mpz_t(),a,b);return z;}
static unsigned pc(Mask x){return __builtin_popcount(x);}
static unsigned sumidx(Mask x){unsigned s=0;while(x){s+=__builtin_ctz(x)+1;x&=x-1;}return s;}
static bool feasible(Mask a,Mask b){while(a){if(__builtin_ctz(a)<__builtin_ctz(b))return false;a&=a-1;b&=b-1;}return true;}
static vector<vector<Z>> pascal(const vector<Z>& qp,unsigned N,unsigned h){
 vector<vector<Z>> G(N+1,vector<Z>(h+1));G[0][0]=1;
 for(unsigned a=1;a<=N;a++){G[a][0]=1;for(unsigned b=1;b<=min(a,h);b++){G[a][b]=G[a-1][b-1]+mul(qp[b],G[a-1][b]);reduce(G[a][b]);}}
 return G;
}
static void signcheck(const Z& z,unsigned T,Mask a,Mask b){
 // The signed coefficient bound is < 2^(width-1). A negative coefficient
 // would have a high signed bit after subtracting all lower digits. Since
 // all earlier digits passed, no borrow from an earlier negative remains.
 for(unsigned e=0;e<=T;e++){
  if(mpz_tstbit(z.get_mpz_t(),(mp_bitcnt_t)(e+1)*width-1)){
   cerr<<"FAIL n="<<n<<" rows="<<a<<" cols="<<b<<" degree="<<e<<"\n";exit(1);
  }
 }
 checked++;positions+=T+1;
}
// All column minors for a row prefix are reused by the children of that prefix.
static void extend(Mask a,unsigned last,const map<Mask,Z>& old){
 for(unsigned h=last+1;h<=H;h++){
  Mask A=a|(Mask(1)<<(h-1));unsigned m=pc(A), S=sumidx(A);
  map<Mask,Z> cur;
  for(const auto& [B,det]:old){
   for(unsigned j=1;j<=h;j++)if(!(B&(Mask(1)<<(j-1)))){
    Mask C=B|(Mask(1)<<(j-1));Z v=mul(det,E[h][j]);
    // Laplace expansion along the new final row; sign is number of
    // selected columns strictly after the new column.
    if(pc(B>>j)&1)cur[C]-=v;else cur[C]+=v;
   }
  }
  for(auto it=cur.begin();it!=cur.end();){
   if(!feasible(A,it->first)){unsupported++;assert(it->second% (Z(1)<<cap)==0);it=cur.erase(it);continue;}
   reduce(it->second);
   if(m>=2 && n<8*h){unsigned J=sumidx(it->first);unsigned T=3*S-2*J-2;assert(T<=K);signcheck(it->second,T,A,it->first);}
   ++it;
  }
  extend(A,h,cur);
 }
}
int main(int argc,char** argv){
 if(argc<2||argc>4)return 2;unsigned limit=atoi(argv[1]);assert(limit>=1&&limit<=15);
 unsigned nmin=argc>=3?atoi(argv[2]):1,nmax=argc>=4?atoi(argv[3]):8*limit-1;assert(nmin>=1&&nmax>=nmin&&nmax<8*limit);
 uint64_t all=0,allpos=0;
 for(n=nmin;n<=nmax;n++){
  H=min(n,limit);K=0;
  for(unsigned m=2;m<=H;m++){unsigned S=m*(2*H-m+1)/2,J=m*(m+1)/2;K=max(K,3*S-2*J-2);}
  if(H<2)continue;
  // E*=B*/O_h entries have nonnegative ordinary-q coefficients, degree <=2nh.
  // Their value at q=1 is C(h-1,j-1) C(n+j,h+j).
  // Every determinant coefficient through K is bounded in absolute value by
  // H! product(row maxima) * max_{e<=K} C(nH(H+1),e).
  Z bound=1;for(unsigned h=1;h<=H;h++){
   Z M=1;for(unsigned j=1;j<=h;j++){Z v=choose(h-1,j-1)*choose(n+j,h+j);M=max(M,v);}bound*=M*h;
  }
  unsigned deg=n*H*(H+1);bound*=choose(deg,min(K,deg/2));
  width=mpz_sizeinbase(bound.get_mpz_t(),2)+2;cap=width*(K+1);
  Z q=1+(Z(1)<<width);
  vector<Z> qp(2*n*H+H*H+2),q2p(qp.size());qp[0]=q2p[0]=1;
  for(unsigned i=1;i<qp.size();i++){qp[i]=mul(qp[i-1],q);q2p[i]=mul(qp[i],qp[i]);}
  auto G=pascal(qp,n+H,H),G2=pascal(q2p,n+H,H);
  E.assign(H+1,vector<Z>(H+1));
  for(unsigned h=1;h<=H;h++){
   for(unsigned j=1;j<=h;j++){
    Z P=0;for(unsigned e=0;e<=n-h;e++){
     Z v=mul(G[j+e][j],qp[(j+1)*(n-h-e)]);v=mul(v,G[n-1-e][j-1]);v=mul(v,G2[n-e-j][h-j]);P+=v;reduce(P);
    }
    unsigned exponent=h*h-j*(h-j)-j*(j+1)/2;
    E[h][j]=mul(P,qp[exponent]);
   }
  }
  checked=positions=unsupported=0;extend(0,0,{{0,Z(1)}});all+=checked;allpos+=positions;
  cout<<"PASS n="<<n<<" H="<<H<<" K="<<K<<" width="<<width<<" minors="<<checked<<" coefficients="<<positions<<" unsupported="<<unsupported<<endl;
 }
 cout<<"TOTAL minors="<<all<<" coefficients="<<allpos<<endl;
}
