// Exact outward fixed-point arithmetic and compressed decomposition certificate.
// Compiler: g++ -O3 -std=c++17. No floating point, no external libraries.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <limits>
using U=uint64_t; using V=__uint128_t;
constexpr U S=U(1)<<56;
struct I { U lo,hi; };
I z{0,0},one{S,S};
I add(I a,I b){assert(a.lo<=UINT64_MAX-b.lo && a.hi<=UINT64_MAX-b.hi);return {a.lo+b.lo,a.hi+b.hi};}
I sub(I a,I b){ // exact underlying difference is nonnegative
 assert(a.hi>=b.lo);return {a.lo>b.hi?a.lo-b.hi:0,a.hi-b.lo};
}
I mul(I a,I b){V x=V(a.lo)*b.lo,y=V(a.hi)*b.hi;assert((y>>56)<UINT64_MAX);return {U(x>>56),U((y+S-1)>>56)};}
I times(I a,U k){assert(k==0||a.hi<=UINT64_MAX/k);return {a.lo*k,a.hi*k};}
I divs(I a,U k){assert(k);return {a.lo/k,a.hi/k+U(a.hi%k!=0)};}
I cap(I a,U hi=S){assert(a.lo<=hi);return {a.lo,std::min(a.hi,hi)};}
I rat(V a,V b){assert(b&&a<=b&&b<(V(1)<<127));if(a==b)return one;U f=0;for(int i=0;i<56;i++){a*=2;f*=2;if(a>=b){a-=b;f++;}}return {f,f+U(a!=0)};}
// atanh series for log(y), y in [1,2], 25 terms; tail < 2^-56.
I log_unit_series(U y){assert(S<=y&&y<=2*S);I r=rat(y-S,y+S),r2=mul(r,r),t=r,a=z;for(U i=0;i<25;i++){a=add(a,divs(times(t,2),2*i+1));t=mul(t,r2);}return {a.lo,a.hi+1};}
constexpr int TAB=4096;
I tab[TAB+1],log2i;
void initlog(){for(int j=0;j<=TAB;j++)tab[j]=log_unit_series(S+U(j)*(S/TAB));log2i=tab[TAB];}
// Taylor log(1+u), u<=1/4096. Alternating lower through u^4, upper through u^5.
I log_unit(U y){assert(S<=y&&y<=2*S);U j=(y-S)/(S/TAB),a=S+j*(S/TAB);I u=rat(y-a,a),u2=mul(u,u),u3=mul(u2,u),u4=mul(u3,u),u5=mul(u4,u);
 I v=sub(u,divs(u2,2));v=sub(add(v,divs(u3,3)),divs(u4,4));return add(tab[j],I{v.lo,v.hi+divs(u5,5).hi});}
I log_int(U n){assert(n>0&&n<256);int k=63-__builtin_clzll(n);return add(times(log2i,k),log_unit(n<<(56-k)));}
I gpt(U x){if(x==0||x==S)return z;assert(x<S);int k=56-(63-__builtin_clzll(x));I l=sub(times(log2i,k),log_unit(x<<k));return mul({x,x},l);}
// g(x)=-x log x. Increasing on [0,1/3], decreasing on [1/2,1].
// Else concavity bounds the minimum by endpoints, and |g'|<=2 on [1/4,1].
I g(I x){x=cap(x);if(x.hi<=S/3)return {gpt(x.lo).lo,gpt(x.hi).hi};if(x.lo>=S/2)return {gpt(x.hi).lo,gpt(x.lo).hi};
 I a=gpt(x.lo),b=gpt(x.hi);U upper=x.lo>=S/4?std::max(a.hi,b.hi)+2*(x.hi-x.lo):S;return {std::min(a.lo,b.lo),std::min(S,upper)};}
constexpr int M=60, FULL=18, CUT=5;
V p2[M+1],p3[M+1],C[M+1][M+1];
I R[M+1],mass0[2][M+1],bcoef[M+1][M+1],tcoef[M+1][M+1],jcoef[M+1][M+1],jtcoef[M+1][M+1],skcoef[M+1][M+1],single[M+1];
I J[M+1],E[M+1];
int a[M],pref[M+1],n,sgn,K;I dp[M][M+1];
I accumJ,accumE,accumMass,accumRoot;uint64_t cnt;
void init(){initlog();p2[0]=p3[0]=1;C[0][0]=1;for(int i=1;i<=M;i++){p2[i]=2*p2[i-1];p3[i]=3*p3[i-1];C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 mass0[0][1]=mass0[1][1]=one;R[1]=z;J[0]=J[1]=E[0]=E[1]=z;
 for(int i=2;i<=M;i++){V den=p3[i]-3;R[i]=rat(p2[i]-2,den);mass0[0][i]=R[i];mass0[1][i]=sub(one,R[i]);single[i]=rat(1,p3[i]);
 for(int j=1;j<i;j++){bcoef[i][j]=rat(C[i][j],den);tcoef[i][j]=rat(C[i][j]*(p2[j]-2),den);jcoef[i][j]=rat(C[i][j],p3[i]);jtcoef[i][j]=rat(C[i][j]*(p2[j]-2),p3[i]);skcoef[i][j]=rat(C[i][j],p2[i]-2);}}
}
void eval(int k){pref[0]=0;for(int i=0;i<k;i++){pref[i+1]=pref[i]+a[i];dp[i][i+1]=mass0[sgn][a[i]];}
 for(int l=2;l<=k;l++)for(int i=0;i+l<=k;i++){int j=i+l,N=pref[j]-pref[i];I T=z;for(int c=i+1;c<j;c++)T=add(T,mul(bcoef[N][pref[c]-pref[i]],mul(dp[i][c],dp[c][j])));if(sgn==0)T=add(times(T,2),mul(tcoef[N][a[j-1]],dp[i][j-1]));dp[i][j]=cap(T);}
 I mass=dp[0][k];accumRoot=add(accumRoot,mass);cnt++;
 if(sgn==1){I tot=z,entropy=z;for(int i=1;i<k;i++){I y=cap(mul(skcoef[n][pref[i]],mul(dp[0][i],dp[i][k])));tot=add(tot,y);entropy=add(entropy,g(y));}tot=cap(tot);accumMass=add(accumMass,tot);accumJ=add(accumJ,sub(entropy,g(tot)));}
 if(n<=FULL){I entropy=times(g(cap(mul(single[n],mass))),3);for(int i=1;i<k;i++){I x=cap(mul(jcoef[n][pref[i]],mul(dp[0][i],dp[i][k])));entropy=add(entropy,times(g(x),sgn==0?2:1));}
 if(sgn==0){I x=cap(mul(jtcoef[n][a[k-1]],dp[0][k-1]));entropy=add(entropy,add(g(x),mul(x,J[a[k-1]])));}
 accumE=add(accumE,sub(entropy,g(mass)));}
}
void gen(int rem,int k){if(!rem){if(k>=2)eval(k);return;}if(k==K)return;if(k==K-1){a[k]=rem;gen(0,k+1);return;}for(int i=1;i<=rem;i++){a[k]=i;gen(rem-i,k+1);}}
void reset(){accumJ=accumE=accumMass=accumRoot=z;cnt=0;}
int main(){init();std::cout<<S<<"\n";for(n=2;n<=M;n++){
 sgn=1;K=n<=FULL?n:std::min(n,CUT);reset();gen(n,0);assert(accumMass.lo<=S);if(n<=FULL){assert(accumMass.hi>=S);assert(accumRoot.lo<=R[n].hi&&accumRoot.hi>=R[n].lo);}U miss=S-accumMass.lo;
 J[n]={accumJ.lo,add(accumJ,mul({miss,miss},log_int(n-1))).hi};I eminus=accumE;
 if(n<=FULL){sgn=0;K=n;reset();gen(n,0);I target=sub(one,R[n]);assert(accumRoot.lo<=target.hi&&accumRoot.hi>=target.lo);E[n]=add(eminus,accumE);}
 std::cout<<n<<" "<<J[n].lo<<" "<<J[n].hi<<" "<<E[n].lo<<" "<<E[n].hi<<" "<<miss<<"\n"<<std::flush;
 }}
