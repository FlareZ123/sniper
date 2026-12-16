// A9 exact cumulative bank search, based on A3 literal startup enumeration.
// First-negative convolution, telescoped non-first-lag constraints and exact affine terminal interval.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cmath>
#include <iostream>
#include <stdexcept>
#include <string>
using I=int64_t; using W=__int128_t; using U=uint64_t;
constexpr int MAXM=52;
std::array<I,2*MAXM+4> h{},c{},b{},r{},p{},E{},mx{},mxj{};
std::array<W,2*MAXM+4> aa{},bb{};
I lossrow[MAXM+1][MAXM+1]{}, hs[MAXM+1]{};
W rrrow[MAXM+1][2*MAXM+1]{}, ccrow[MAXM+1][2*MAXM+1]{};
int shards=1, shard=0, sharddepth=5;
I ratio_num[MAXM+1]{}, ratio_den[MAXM+1]{};
int best_t[MAXM+1]{};
double ratio_rate[MAXM+1]{};
struct Count{U nodes=0,pruned=0,leaves=0,term=0,done=0,delayed=0,first=0,pairs=0;} cnt;
int m,L,K,ellmax;
I poly[MAXM+1];
template<class T>T floordiv(T a,T d){assert(d>0);return a>=0?a/d:-((-a+d-1)/d);}
template<class T>T ceildiv(T a,T d){return -floordiv(-a,d);}
I cap(int j){return j==2?0:j==3?2:K;}
I trigger(I s,int ell,I mult){return (ell-1)*s+ceildiv(s,mult);}
I A(int j){return I(j+1)*(j+2)/2;}
// b[q-i] at predecessor q of first negative. n*=q+1.
// For c_j>0, j<=i+1, n=n*-(i+1-j) >= L and
// c_j b[q-i] <= b[n]+s <= min((i+2-j)s-1,G+s-1).
I uppergap(int i,int k,I s,I G,int ell,I mult,I bcap){
  I v=std::min(I(i+1)*s-1, i==m?std::max(bcap,G-1):G-1);
  auto take=[&](int j,I cj){if(j>0&&j<=i+1&&cj>0)v=std::min(v,std::min(I(i+2-j)*s-1,G+s-1)/cj);};
  int t=std::min(k,i+1);take(mxj[t],mx[t]);
  if(i+1<=k)take(i+1,c[i+1]);
  if(ell)take(ell,mult);
  return v;
}
// For delayed failures, sum (M_i-1)b[q-i] <= ms-1 (telescoping c_1=1).
// And d*r_i<=8*A_i+8*(K-2)*(M_i-1), i>=2, d=22-K.
// Actual prefix r_i used rather than the universal upper bound there.
W pred_upper(int k,I P,I s,I G,int ell,I mult,I bcap){
  W direct=0,mass=0; I high=0;
  for(int i=0;i<=m;++i){
    I v=uppergap(i,k,s,G,ell,mult,bcap);
    if(i<=k)direct+=W(r[i])*v;
    else{high=std::max(high,v);mass+=W(8)*A(i)*v;}
  }
  W u=direct+W(P-p[k])*high;
  if(k<m)u=std::min(u,direct+(mass+W(8)*(K-2)*(I(m)*s-1))/(22-K));
  return u;
}
// All possible descendants' residual bound at m. T=1+sum h[0..k].
bool possible(int k,I T,int ell,I mult){
  I tlo;
  if(k==m)tlo=T-h[m]-1;
  else if(k+1==m)tlo=T-1;
  else tlo=(I(1)<<(m-k-2))*(2*(T-1)-K+E[k]);
  tlo=std::max(tlo,I(m)*(m+1)/2);
  if(m>=5)tlo=std::max(tlo,I(22-K)<<(m-5));
  // Actual-prefix dyadic block majorant: for t with positive lambda_t,
  // lambda_t sum_{i=0}^t r[n-i] <= sum a_i r[n-i]
  // <= A_n+(K-2)P[n-t-1]. Choose a useful t; choice affects speed only.
  int t=k>1?best_t[k-1]:0;
  if(k>=4&&k<=24&&E[k]<=1){
    I num=0,den=0,an=0,ad=1;bool valid=true;
    for(int j=k;j>=0;--j){
      I a=j==0?1:j==1?2:2-E[j];
      I w=I(1)<<(k-j);num+=a*w;den+=w;
      if(num<=0){valid=false;break;}
      if(an==0||W(num)*ad<W(an)*den){an=num;ad=den;}
    }
    if(valid){ratio_num[k]=an;ratio_den[k]=ad;ratio_rate[k]=std::log1p(double(K-2)*double(ad)/double(an))/double(k+1);if(t==0||ratio_rate[k]<ratio_rate[t])t=k;}
  }
  best_t[k]=t;
  std::array<I,MAXM+1> u{};
  for(int j=0;j<=k;++j)u[j]=p[j];
  for(int n=k+1;n<=m;++n){
    I loss=0;
    if(k>1){
      int j=n-k;
      I d=cap(k)-E[k];assert(d>=0);
      loss=lossrow[k-1][n]+d*(j<=k?r[j]:1);
      if(j>=2&&j<k)loss+=(cap(j)-E[j])*(r[k]-1);
    }
    lossrow[k][n]=loss;
    I z=A(n)+(n>=4?(K-2)*u[n-4]:0)-loss;
    if(z<0)return false;
    u[n]=(n>=3?u[n-3]:0)+(7*z)/10;
    // At first unknown coordinate the two earlier r values are exact.
    if(n==k+1){I rv=std::min(2*r[k],z-2*r[k]-2*r[k-1]);if(rv<1)return false;u[n]=std::min(u[n],p[k]+rv);}
    // r_n<=2^(n-k)r_k; exact known prefix mass.
    u[n]=std::min(u[n],p[k]+((I(1)<<(n-k+1))-2)*r[k]);
    if(t){I v=u[n-t-1];I w=I((W(A(n))+W(K-2)*v)*ratio_den[t]/ratio_num[t]);u[n]=std::min(u[n],v+w);}
    if(u[n]<p[k]+n-k)return false;
  }
  I P=u[m],s=P-L-1;
  if(P<p[k]+m-k)return false;
  if(s<=0)return false;
  // Upper s from first two homogeneous gap inequalities. For unknown c_i,
  // sum_{i>k} c_i <= P_{m-1}-M_k, r_m>=1. Future b_j from bank cap.
  auto bg=[&](int j)->I{return j<=k?b[j]:K-E[k]+j-k;};
  W known0=0,known01=0; I high0=0,high01=0;
  for(int i=1;i<=m;++i){
    int j=L-i;I v=bg(j),w=v+(i>=2?bg(j+1):0);
    if(i<=k){known0+=W(c[i])*v;known01+=W(c[i])*w;}
    else{high0=std::max(high0,v);high01=std::max(high01,w);}
  }
  I remain=0;if(k<m){I M=p[k-1]+1-r[k];remain=u[m-1]-M;if(remain<0)return false;}
  s=I(std::min(W(s),known0+W(remain)*high0));
  if(m>=2)s=I(std::min(W(s),(known01+W(remain)*high01)/2));
  if(s<=0)return false;
  I G=ell?trigger(s,ell,mult):std::min(ellmax,L)*s;
  I bcap=k==m?b[m]:m-k+K-E[k];
  W up=W(std::max(bcap,G-1))*P;
  if(tlo>up)return false;
  // Cheap global linear-mass bound, then stronger prefix-specific predecessor.
  W lin=( W(22-K)*3*s+W(8)*(poly[m]-4)*std::max(bcap,G-1)+W(8)*(K-2)*(I(m)*s-1))/(22-K);
  up=std::min(up,lin);
  if(tlo>up){++cnt.first;return false;}
  up=std::min(up,pred_upper(k,P,s,G,ell,mult,bcap));
  if(tlo>up){++cnt.first;return false;}
  // Use known nonnegative startup convolution pairs at the first 2L-1 gaps.
  // delta <= up/tlo, and s>0. All unknown contributions nonnegative.
  // (RB)_n=P_m-L+delta*(T[n-L+1]-1), n>=L.
  // (CB)_n=b_n+s <= G+s-1.
  // Incremental lower convolution rows (all unknown r_i>=1, c_i>=0).
  // Parent rows are valid on surviving prefixes; when 2k<L, cc is zero,
  // but rr includes known b_j and unknown r_i>=1.
  I dmax=I(std::min(W(P-L-1),up/tlo));
  for(int n=L;n<=m+k;++n){
    W rr=0,cc=0;
    if(k>1){
      int i=n-k;
      if(n<=m+k-1){rr=rrrow[k-1][n];cc=ccrow[k-1][n];}
      rr+=W(i<=k?r[i]:1)*b[k];if(i<=k)cc+=W(c[i])*b[k];
      if(i>=2&&i<k){rr+=W(r[k]-1)*b[i];cc+=W(c[k])*b[i];}
    }
    rrrow[k][n]=rr;ccrow[k][n]=cc;
    if(cc>G+s-1){++cnt.pairs;return false;}
    if(rr>W(P-L)+W(dmax)*hs[n-L]){++cnt.pairs;return false;}
  }
  return true;
}
void check(I T,int ell,I mult){
  ++cnt.leaves;
  const I P=p[m],U0=T-h[m]-1;
  I dlo=1,dhi=std::min(2*r[m]-1,P-L-1);
  if(!ell){ell=L;mult=1;} // conservative if ell=L is terminal
  auto feasible=[&](I d){I s=P-L-d;if(s<=0)return false;I G=trigger(s,ell,mult);return W(d)*U0<=std::min(W(std::max(b[m],G-1))*P,pred_upper(m,P,s,G,ell,mult,b[m]));};
  I a=dlo,z=dhi;while(a<=z){I mid=(a+z)/2;if(feasible(mid))a=mid+1;else z=mid-1;}
  dhi=z;if(dlo>dhi)return;
  W lo=2*r[m]-dhi,hi=2*r[m]-dlo;
  // Literal term coefficient affine in N through 2m.
  for(int j=0;j<=m;++j){aa[j]=h[j];bb[j]=0;}
  W At=T,B=0;
  for(int n=L;n<=2*m && lo<=hi;++n){
    aa[n]=0;bb[n]=h[n-L];
    for(int i=1;i<=m;++i){aa[n]+=c[i]*aa[n-i];bb[n]+=c[i]*bb[n-i];}
    W X=At-aa[n],Y=B-bb[n];
    auto ge=[&](W X,W Y){if(Y>0)lo=std::max(lo,ceildiv(-X,Y));else if(Y<0)hi=std::min(hi,floordiv(X,-Y));else if(X<0)hi=0;};
    ge(X,Y);
    I S0=P-L-2*r[m];
    ge(W(mult*(ell-1)+1)*S0-1-mult*X, W(mult*(ell-1)+1)-mult*Y);
    At+=aa[n];B+=bb[n];
  }
  if(lo>hi)return;
  for(I N=I(lo);N<=hi;++N){
    ++cnt.term;
    I s=P-L-2*r[m]+N;
    c[L]=N;
    int actual=2;while(c[actual]==0)++actual;
    I target=trigger(s,actual,c[actual]);
    std::array<I,MAXM+2> ring{};
    for(int j=0;j<L;++j)ring[j]=b[j];
    for(I n=L;;++n){
      W x=-s;
      for(int i=1;i<=L;++i)x+=W(c[i])*ring[(n-i)%L];
      if(x<0){if(n<=2*m)throw std::runtime_error("interval mismatch");++cnt.delayed;std::cerr<<"DELAYED m="<<m<<" index="<<n<<" c:";for(int i=1;i<=L;++i)std::cerr<<" "<<c[i];std::cerr<<"\n";break;}
      if(x>=target){++cnt.done;break;}
      ring[n%L]=I(x);
      if(n>L+4*P)throw std::runtime_error("violated convolution growth bound");
    }
  }
}
void dfs(int k,I T,int ell,I mult){
  if(shards>1&&k==std::min(sharddepth,m)){
    U z=0;for(int j=2;j<=k;++j)z=z*1315423911ULL+U(b[j]+1);
    if(z%U(shards)!=U(shard))return;
  }
  ++cnt.nodes;
  if(!possible(k,T,ell,mult)){++cnt.pruned;return;}
  if(k==m){check(T,ell,mult);return;}
  int j=k+1;
  I base=1;for(int i=1;i<j;++i)base+=c[i]*h[j-i];
  for(I bj=0;bj<=K+1-E[k];++bj){
    I hj=T-bj,cj=hj-base;
    if(cj<0 || hj<=h[k])continue;
    I rj=2*r[k]-cj;if(rj<1)continue;
    I bank=E[k]+bj-1;if(bank>K)continue;
    c[j]=cj;h[j]=hj;b[j]=bj;r[j]=rj;p[j]=p[k]+rj;E[j]=bank;hs[j]=hs[k]+hj;
    if(cj>=mx[k]){mx[j]=cj;mxj[j]=j;}else{mx[j]=mx[k];mxj[j]=mxj[k];}
    dfs(j,T+hj,ell?ell:(cj?j:0),ell?mult:(cj?cj:0));
  }
}
int main(int argc,char**argv){
  K=argc>1?std::stoi(argv[1]):4;int lo=argc>2?std::stoi(argv[2]):1,hi=argc>3?std::stoi(argv[3]):(K==3?24:K==4?27:K==5?32:K==6?37:K==7?45:52);
  if(argc>4)shards=std::stoi(argv[4]);
  if(argc>5)shard=std::stoi(argv[5]);
  if(argc>6)sharddepth=std::stoi(argv[6]);
  if(K<3||K>8||lo<1||hi>MAXM||lo>hi||shards<1||shard<0||shard>=shards||sharddepth<1)return 2;
  ellmax=2;while(I(ellmax+1)*ellmax*(ellmax-1)/6-(ellmax-1)<=K)++ellmax;
  for(int i=0;i<=MAXM;++i)poly[i]=(i+3)*(i+2)*(i+1)/6;
  h[0]=1;h[1]=2;c[1]=1;r[0]=r[1]=1;b[0]=b[1]=0;p[0]=1;p[1]=2;E[0]=E[1]=0;mx[1]=1;mxj[1]=1;hs[0]=1;hs[1]=3;
  U delayed=0;
  for(m=lo;m<=hi;++m){L=m+1;cnt={};dfs(1,4,0,0);std::cout<<K<<","<<m<<","<<cnt.nodes<<","<<cnt.pruned<<","<<cnt.leaves<<","<<cnt.term<<","<<cnt.done<<","<<cnt.delayed<<","<<cnt.first<<","<<cnt.pairs<<std::endl;delayed+=cnt.delayed;}
  return delayed!=0;
}
