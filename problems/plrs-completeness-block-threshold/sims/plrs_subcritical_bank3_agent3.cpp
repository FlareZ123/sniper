// A3 exact bank<=3 delayed-failure search; zero-based literal PLRS.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <stdexcept>
using I=int64_t; using U=uint64_t;
constexpr int MAXM=26;
std::array<I,2*MAXM+4> h{},c{},b{},r{},p{},E{},aa{},bb{};
struct Count{U nodes=0,pruned=0,leaves=0,term=0,done=0,delayed=0;} cnt;
int m, L;
I floordiv(I a,I d){assert(d>0);return a>=0?a/d:-((-a+d-1)/d);}
I ceildiv(I a,I d){return -floordiv(-a,d);}
I cap(int j){return j==2?0:j==3?2:3;}
I trigger(I s,int ell,I mult){return (ell-1)*s+ceildiv(s,mult);}
// All possible descendants' residual bound at m. T=1+sum h[0..k].
bool possible(int k,I T,int ell,I mult){
  I tlo;
  if(k==m)tlo=T-h[m]-1;
  else if(k+1==m)tlo=T-1;
  else tlo=(I(1)<<(m-k-2))*(2*(T-1)-3+E[k]);
  if(m>=5)tlo=std::max(tlo,I(19)<<(m-5));
  std::array<I,MAXM+1> u{};
  for(int j=0;j<=k;++j)u[j]=p[j];
  for(int n=k+1;n<=m;++n){
    I a=I(n+1)*(n+2)/2;
    I loss=0;
    for(int j=2;j<=k && j<=n;++j) {
      I d=cap(j)-E[j]; assert(d>=0);
      loss+=d*(n-j<=k?r[n-j]:1);
    }
    I z=a+(n>=4?u[n-4]:0)-loss;
    if(z<0)return false;
    u[n]=(n>=3?u[n-3]:0)+(7*z)/10;
    if(u[n]<n+1)return false;
  }
  I P=u[m],s=P-L-1;
  if(s<=0)return false;
  I upper=ell?trigger(s,ell,mult)-1:4*s-1;
  upper=std::max(upper,I(m+2));
  return tlo<=upper*P;
}
void check(I T,int ell,I mult){
  ++cnt.leaves;
  const I P=p[m],U0=T-h[m]-1;
  I dlo=1,dhi=std::min(2*r[m]-1,P-L-1); // delta=2r_m-N, s=P-L-delta
  if(!ell){ell=L;mult=1;} // actual terminal multiplier only improves bound
  // Necessary residual bound: delta*U0 <= max(b_m,trigger(s)-1)*P.
  // Monotone in delta; find last possible delta.
  auto feasible=[&](I d){I s=P-L-d;return s>0 && d*U0<=std::max(b[m],trigger(s,ell,mult)-1)*P;};
  I a=dlo,z=dhi;while(a<=z){I mid=(a+z)/2;if(feasible(mid))a=mid+1;else z=mid-1;}
  dhi=z;if(dlo>dhi)return;
  I lo=2*r[m]-dhi,hi=2*r[m]-dlo;
  // literal term coefficient affine in N through 2m
  for(int j=0;j<=m;++j){aa[j]=h[j];bb[j]=0;}
  I A=T,B=0;
  for(int n=L;n<=2*m && lo<=hi;++n){
    aa[n]=0;bb[n]=h[n-L];
    for(int i=1;i<=m;++i){aa[n]+=c[i]*aa[n-i];bb[n]+=c[i]*bb[n-i];}
    I X=A-aa[n],Y=B-bb[n];
    // Passing requires 0<=b_n<trigger(s); s=N+Q-L-1, s=P-L-2r_m+N.
    auto ge=[&](I X,I Y){if(Y>0)lo=std::max(lo,ceildiv(-X,Y));else if(Y<0)hi=std::min(hi,floordiv(X,-Y));else if(X<0)hi=0;};
    ge(X,Y);
    // Exact b_n <= (ell-1)*s + ceil(s/mult)-1 iff mult*(b_n-(ell-1)*s)<s.
    const I S0=P-L-2*r[m];
    ge((mult*(ell-1)+1)*S0-1-mult*X, (mult*(ell-1)+1)-mult*Y);
    A+=aa[n];B+=bb[n];
  }
  for(I N=lo;N<=hi;++N){
    ++cnt.term;
    I s=P-L-2*r[m]+N;
    c[L]=N;
    int actual=2;while(c[actual]==0)++actual;
    I target=trigger(s,actual,c[actual]);
    std::array<I,MAXM+2> ring{};
    for(int j=0;j<L;++j)ring[j]=b[j];
    for(int n=L;;++n){
      I x=-s;
      for(int i=1;i<=L;++i)x+=c[i]*ring[(n-i)%L];
      if(x<0){if(n<=2*m)throw std::runtime_error("interval mismatch");++cnt.delayed;std::cerr<<"DELAYED m="<<m<<" index="<<n<<" c:";for(int i=1;i<=L;++i)std::cerr<<" "<<c[i];std::cerr<<"\n";break;}
      if(x>=target){++cnt.done;break;}
      ring[n%L]=x;
      if(n>200000)throw std::runtime_error("nonterminating branch");
    }
  }
}
void dfs(int k,I T,int ell,I mult){
  ++cnt.nodes;
  if(!possible(k,T,ell,mult)){++cnt.pruned;return;}
  if(k==m){check(T,ell,mult);return;}
  int j=k+1;
  I base=1;for(int i=1;i<j;++i)base+=c[i]*h[j-i];
  for(I bj=0;bj<=4-E[k];++bj){
    I hj=T-bj,cj=hj-base;
    if(cj<0 || hj<=h[k])continue;
    I rj=2*r[k]-cj;if(rj<1)continue;
    I bank=E[k]+bj-1;if(bank>3)continue;
    c[j]=cj;h[j]=hj;b[j]=bj;r[j]=rj;p[j]=p[k]+rj;E[j]=bank;
    dfs(j,T+hj,ell?ell:(cj?j:0),ell?mult:(cj?cj:0));
  }
}
int main(int argc,char**argv){
  int lo=argc>1?std::stoi(argv[1]):1,hi=argc>2?std::stoi(argv[2]):MAXM;
  if(lo<1||hi>MAXM||lo>hi)return 2;
  h[0]=1;h[1]=2;c[1]=1;r[0]=r[1]=1;b[0]=b[1]=0;p[0]=1;p[1]=2;E[0]=E[1]=0;
  U delayed=0;
  for(m=lo;m<=hi;++m){L=m+1;cnt={};dfs(1,4,0,0);std::cout<<m<<","<<cnt.nodes<<","<<cnt.pruned<<","<<cnt.leaves<<","<<cnt.term<<","<<cnt.done<<","<<cnt.delayed<<std::endl;delayed+=cnt.delayed;}
  return delayed!=0;
}
