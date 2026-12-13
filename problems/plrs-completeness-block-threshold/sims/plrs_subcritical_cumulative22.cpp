// A22 exact literal-prefix census: cumulative surplus E_t=sum_{j=2}^t(b_j-1)<=2.
// C++17; bounded arithmetic proof supplied in manuscript.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
using I=int64_t;
using U=uint64_t;
constexpr int MAXM=20;
struct Counts {U prefix=0, positive=0, terminals=0, trigger=0, nonpos=0, delayed=0;};
Counts cnt[MAXM+1][MAXM+3];
std::array<I,2*MAXM+4> h{},c{},b{},r{},aa{},bb{};
I floordiv(I a,I d){assert(d>0);return a>=0?a/d:-((-a+d-1)/d);}
I ceildiv(I a,I d){return -floordiv(-a,d);}
void check(int m,int D,I Q,I T){
  int L=m+1; auto &z=cnt[m][D+MAXM]; ++z.prefix;
  I lo=1,hi=2*r[m]-1;
  // Up to 2m, h_n and T_n are affine in N. Use literal recurrence.
  for(int j=0;j<=m;++j){aa[j]=h[j];bb[j]=0;}
  I A=T,B=0;
  for(int n=L;n<=2*m && lo<=hi;++n){
    aa[n]=0;bb[n]=h[n-L];
    for(int i=1;i<=m;++i){aa[n]+=c[i]*aa[n-i];bb[n]+=c[i]*bb[n-i];}
    I X=A-aa[n],Y=B-bb[n];
    if(Y>0)lo=std::max(lo,ceildiv(-X,Y));
    else if(Y<0)hi=std::min(hi,floordiv(X,-Y));
    else if(X<0)hi=0;
    A+=aa[n];B+=bb[n];
  }
  if(lo>hi)return;
  ++z.positive;
  for(I N=lo;N<=hi;++N){
    ++z.terminals;
    I s=Q+N-L-1;
    if(s<=0){++z.nonpos;continue;}
    c[L]=N;
    int ell=2;while(c[ell]==0)++ell;
    assert(ell<=L);
    // Any nonnegative tail value >=ell*s heals forever by the two-lag trigger.
    std::array<I,MAXM+2> ring{};
    for(int j=0;j<L;++j)ring[j]=b[j];
    for(int n=L;;++n){
      I x=-s;
      for(int i=1;i<=L;++i)x+=c[i]*ring[(n-i)%L];
      if(x<0){
        if(n<=2*m)throw std::runtime_error("affine interval mismatch");
        ++z.delayed;
        std::cerr<<"DELAYED m="<<m<<" N="<<N<<" index="<<n<<" c:";
        for(int i=1;i<=L;++i){std::cerr<<" "<<c[i];}std::cerr<<"\n";
        break;
      }
      if(x>=ell*s){++z.trigger;break;}
      ring[n%L]=x;
      // Fail closed; analytic termination bound is far smaller here.
      if(n>200000)throw std::runtime_error("nonterminating branch");
    }
  }
}
void dfs(int m,int D,I Q,I T){
  check(m,D,Q,T);
  if(m==MAXM)return;
  int j=m+1;
  I base=1;
  for(int i=1;i<j;++i)base+=c[i]*h[j-i];
  for(int bj=0;bj<=3-D;++bj){
    I hj=T-bj,cj=hj-base;
    if(cj<0 || hj<=h[m])continue;
    I rj=2*r[m]-cj;
    if(rj<1)continue;
    int D2=D+bj-1;
    if(D2>2)continue;
    c[j]=cj;h[j]=hj;b[j]=bj;r[j]=rj;
    dfs(j,D2,Q+cj,T+hj);
    if(j==2)std::cerr<<"finished c2="<<cj<<" b2="<<bj<<"\n";
  }
}
int main(){
  h[0]=1;h[1]=2;c[1]=1;r[0]=r[1]=1;b[0]=b[1]=0;
  dfs(1,0,1,4);
  Counts total{};
  for(int m=1;m<=MAXM;++m){
    std::cout<<m;
    for(int D=-MAXM;D<=2;++D){auto z=cnt[m][D+MAXM];std::cout<<" | "<<z.prefix<<","<<z.positive<<","<<z.terminals<<","<<z.trigger<<","<<z.nonpos<<","<<z.delayed;
      total.prefix+=z.prefix;total.positive+=z.positive;total.terminals+=z.terminals;total.trigger+=z.trigger;total.nonpos+=z.nonpos;total.delayed+=z.delayed;}
    std::cout<<"\n";
  }
  std::cout<<"TOTAL "<<total.prefix<<","<<total.positive<<","<<total.terminals<<","<<total.trigger<<","<<total.nonpos<<","<<total.delayed<<"\n";
  return total.delayed!=0;
}
