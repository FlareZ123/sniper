#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <numeric>
#include <limits>
#include <fstream>
#include <map>
#include <string>
#include <gmpxx.h>
using namespace std;
using L=int64_t;
constexpr int MAX=25000, K=12;
int T[K][32][20], C[32][32], U[20], M[20][MAX], r,n,m=20,a;
int choose(int n,int k){return n>=0&&k>=0&&k<=n?C[n][k]:0;}
int kk(int a,int k){int b=0;for(int j=k;j>=1&&a;j--){int t=j-1;while(C[t+1][j]<=a)t++;if(t<j)break;a-=C[t][j];b+=C[t][j+1];}return b;}
int ffk(int a,int k,int r){int b=0;for(;k>=1&&a;k--,r--){int t=k;while(T[r][t+1][k]<=a){++t;assert(t<30);}assert(T[r][t][k]>0);a-=T[r][t][k];b+=T[r][t][k+1];}assert(!a);return b;}
mpz_class pw(int x,int k){mpz_class y;mpz_ui_pow_ui(y.get_mpz_t(),x,k);return y;}
void prep(int R){r=R;fill(U,U+20,0);U[0]=1;for(int i=0;i<r;i++){int s=n/r+(i<n%r);for(int k=r;k>=1;k--)U[k]+=s*U[k-1];}
 for(int k=1;k<r;k++){
  const mpz_class P=pw(C[r][k],k+1),Q=pw(C[r][k+1],k);
  for(int x=C[r][k];x<=U[k];x++){
   int b=min({U[k+1],(n-k)*x/(k+1),kk(x,k),ffk(x,k,r),C[r][k+1]+(n-k)*(x-C[r][k])/k});
   const mpz_class rhs=pw(x,k+1)*Q;int lo=0,hi=b;
   while(lo<hi){int mid=(lo+hi+1)/2;if(pw(mid,k)*P<=rhs)lo=mid;else hi=mid-1;}
   M[k][x]=lo;assert(x==C[r][k]||M[k][x]>=M[k][x-1]);
  }
 }
}
int ceildiv(L x,L y){return x<=0?0:(x+y-1)/y;}
int lowerRec(int n,int k,int prev,int cur){return prev?ceildiv((L)k*k*cur*cur-(L)n*prev*cur,(L)(k*k-1)*prev):0;}
L mixed(int N,int D,int R,int k){if(N<=0)return 0;int q=min(R,D/N),rem=q==R?0:D%N;return (L)(N-rem)*choose(R-q,k)+(L)rem*choose(R-q-1,k);}
int lower[21][20],EL[21][20],EU[21][20]; uint32_t allow[20][MAX],all;
void prepLower(){int t=n-r;all=0;for(int e=0;e<=m&&e<=choose(t,2);e++){
 int cross=m-e;if(cross<t||cross>t*r)continue;
 int h=choose(t,2)-e;int E[20]{1,t,h},V[20]{1,t,h};
 for(int j=3;j<=r;j++){V[j]=min(choose(t,j),kk(V[j-1],j-1));E[j]=max(choose(t,j)-e*choose(t-2,j-2),lowerRec(t,j-1,V[j-2],E[j-1]));}
 for(int j=0;j<=r;j++){EL[e][j]=E[j];EU[e][j]=V[j];}
 all|=1u<<e;
 for(int k=3;k<=r;k++){
   L L0=choose(r,k);for(int j=1;j<=k&&j<=t;j++){
    int N=E[j]; if(j==k){L0+=N;continue;}
    L0+=mixed(N,(cross-t)*choose(t-1,j-1),r-j,k-j);
   }
   lower[e][k]=L0;
 }
 }
 for(int k=3;k<=r;k++)for(int x=0;x<MAX;x++){allow[k][x]=0;for(int e=0;e<=m;e++)if((all>>e&1)&&lower[e][k]<=x)allow[k][x]|=1u<<e;}
}

struct Cut { int i,j,p,q; array<int,21> bound; };
vector<Cut> cuts;
int floorDiv(L a,L b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
// Signed support bound for c_i*p + c_j*q, conditional on e.
// A j-clique of the exterior with h common core neighbors contributes binomial(h,k-j).
void addcut(int i,int j,int p,int q){
 int t=n-r;Cut cut{i,j,p,q,{}};cut.bound.fill(-1000000000);
 int f[20][20]{};for(int z=0;z<=min(t,r);z++)for(int h=0;h<=r-z;h++)f[z][h]=p*choose(h,i-z)+q*choose(h,j-z);
 // Exact singleton support at fixed total common-core degree.
 int dp[20][200];for(auto& row:dp)fill(begin(row),end(row),-1000000000);dp[0][0]=0;
 for(int l=1;l<=t;l++)for(int x=0;x<=l*(r-1);x++)for(int h=0;h<=r-1&&h<=x;h++)dp[l][x]=max(dp[l][x],dp[l-1][x-h]+f[1][h]);
 for(int e=0;e<=m;e++)if(all>>e&1){
  int W=m-e-t,H=t*r-(m-e),B=f[0][r]+dp[t][H];
  for(int z=2;z<=min(t,r);z++){
   int R=r-z,Lb=EL[e][z],Ub=EU[e][z];if(!Ub)continue;
   int D=W*choose(t-1,z-1),Htot=H*choose(t-1,z-1)/z;
   // Bound f(z,h) by alpha + beta*(R-h). Positive slopes use total excess <= D;
   // negative slopes use total common core <= Htot.
   int best=1000000000;
   auto slope=[&](int num,int den){assert(den>0);int alpha=-1000000000;for(int h=0;h<=R;h++)alpha=max(alpha,den*f[z][h]-num*(R-h));
    L value;if(num>=0)value=(L)num*D+(L)alpha*(alpha>=0?Ub:Lb);
    else{int a=alpha+num*R;value=-(L)num*Htot+(L)a*(a>=0?Ub:Lb);}best=min(best,floorDiv(value,den));};
   slope(0,1);for(int h=0;h<=R;h++){if(R!=h)slope(f[z][h],R-h);if(h)slope(-f[z][h],h);for(int g=h+1;g<=R;g++)slope(f[z][h]-f[z][g],g-h);}
   B+=best;
  }
  cut.bound[e]=B;
 }
 cuts.push_back(cut);
}
void prepCuts(){
 for(int i=3;i<=r;i++){addcut(i,i,1,0);addcut(i,i,-1,0);}
 for(int i=3;i<=r;i++)for(int j=i+1;j<=r;j++)for(int p=1;p<=4;p++)for(int q=1;q<=4;q++)if(gcd(p,q)==1){addcut(i,j,p,-q);addcut(i,j,-p,q);}
}


struct MultiCut { array<L,20> a{}; array<L,21> b; };
vector<MultiCut> multicuts;
constexpr L INF=(1LL<<60);
L floorL(L a,L b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
void loadcuts(const char*path){ifstream in(path);assert(in);map<array<L,20>,int>idx;int e;while(in>>e){assert(e>=0&&e<=20);array<L,20>a{};for(int k=3;k<=r;k++){in>>a[k];assert(in&&llabs(a[k])<=1000000000);}L b;in>>b;assert(in&&llabs(b)<INF);if(!idx.count(a)){idx[a]=multicuts.size();MultiCut c;c.a=a;c.b.fill(INF);multicuts.push_back(c);}auto &c=multicuts[idx[a]];c.b[e]=min(c.b[e],b);}}

using Vec=array<int,20>;
struct Box { Vec lo,hi; uint32_t mask; };
uint64_t nodes=0,pruned=0,certified=0,tests=0,bad=0,limit=0;bool incomplete=false;
// Exact fraction-free Routh. The scaled rows S_i have denominators S_(i-1)[0].
bool stable(const Vec &v){
 ++tests;
 mpz_class R[4][K]; int cols=(r+2)/2;
 for(int j=0;j<cols;j++){if(r-2*j>=0)R[0][j]=v[r-2*j];if(r-1-2*j>=0)R[1][j]=v[r-1-2*j];}
 for(int i=2;i<=r;i++){
  auto *out=R[i%4],*x=R[(i-2)%4],*y=R[(i-1)%4];const auto&den=R[(i-3+4)%4][0];
  for(int j=0;j<cols-1;j++){
   out[j]=y[0]*x[j+1]-x[0]*y[j+1];
   if(i>=4){assert(mpz_divisible_p(out[j].get_mpz_t(),den.get_mpz_t()));mpz_divexact(out[j].get_mpz_t(),out[j].get_mpz_t(),den.get_mpz_t());}
   if(j==0&&out[j]<=0)return false;
  }
  out[cols-1]=0;
 }
 return true;
}
// Convexity along a single parity of coefficients implies that stable corners certify the whole box.
bool corners(const Box &b){
 // The four Kharitonov endpoint polynomials simultaneously extremize
 // the real and imaginary parts on the positive imaginary axis.
 for(int E=0;E<2;E++)for(int O=0;O<2;O++){
  Vec v=b.lo;for(int k=3;k<=r;k++){
   bool high=((k%2?O:E)!=0)^((k/2)%2!=0);
   v[k]=high?b.hi[k]:b.lo[k];
  }
  if(!stable(v))return false;
 }return true;
}
bool tighten(Box&b){bool changed=true;while(changed){changed=false;
 for(int k=3;k<=r;k++){auto mask=b.mask&allow[k][b.hi[k]];if(!mask)return false;if(mask!=b.mask){b.mask=mask;changed=true;}}
 for(int k=3;k<=r;k++){
  int lowerE=MAX;for(int e=0;e<=m;e++)if(b.mask>>e&1)lowerE=min(lowerE,lower[e][k]);
  int lo=max({b.lo[k],lowerE,lowerRec(n,k-1,b.hi[k-2],b.lo[k-1])});
  int hi=min(b.hi[k],M[k-1][b.hi[k-1]]);
  if(lo>hi)return false;
  if(lo!=b.lo[k]||hi!=b.hi[k]){b.lo[k]=lo;b.hi[k]=hi;changed=true;}
  // Inverse upper and moment constraints on c_(k-1).
  int p=b.lo[k-1],q=b.hi[k-1];while(p<q){int mid=(p+q)/2;if(M[k-1][mid]>=lo)q=mid;else p=mid+1;}
  if(M[k-1][p]<lo)return false;
  if(p!=b.lo[k-1]){b.lo[k-1]=p;changed=true;}
  q=b.hi[k-1];while(p<q){int mid=(p+q+1)/2;if(lowerRec(n,k-1,b.hi[k-2],mid)<=hi)p=mid;else q=mid-1;}
  if(lowerRec(n,k-1,b.hi[k-2],p)>hi)return false;
  if(p!=b.hi[k-1]){b.hi[k-1]=p;changed=true;}
 }
 for(auto& c:cuts){
  int p=c.p,q=c.q,i=c.i,j=c.j;int x=p>=0?b.lo[i]:b.hi[i],y=q>=0?b.lo[j]:b.hi[j];int minlhs=p*x+q*y;
  int bound=-1000000000;uint32_t mask=0;for(int e=0;e<=m;e++)if((b.mask>>e&1)&&minlhs<=c.bound[e]){mask|=1u<<e;bound=max(bound,c.bound[e]);}
  if(!mask)return false;if(mask!=b.mask){b.mask=mask;changed=true;}
  auto adj=[&](int k,int coef,int oth){if(coef>0){int hi=min(b.hi[k],floorDiv(bound-oth,coef));if(hi<b.lo[k])return false;if(hi!=b.hi[k]){b.hi[k]=hi;changed=true;}}
   else if(coef<0){int lo=max(b.lo[k],-floorDiv(bound-oth,-coef));if(lo>b.hi[k])return false;if(lo!=b.lo[k]){b.lo[k]=lo;changed=true;}}return true;};
  if(!adj(i,p,q*y)||!adj(j,q,p*x))return false;
 }
 for(auto& c:multicuts){L minlhs=0;array<L,20> terms{};for(int k=3;k<=r;k++){terms[k]=c.a[k]*(c.a[k]>=0?b.lo[k]:b.hi[k]);minlhs+=terms[k];}L bound=-INF;uint32_t mask=0;for(int e=0;e<=m;e++)if((b.mask>>e&1)&&minlhs<=c.b[e]){mask|=1u<<e;bound=max(bound,c.b[e]);}if(!mask)return false;if(mask!=b.mask){b.mask=mask;changed=true;}if(bound==INF)continue;
  for(int k=3;k<=r;k++){L coef=c.a[k];if(!coef)continue;L oth=minlhs-terms[k];if(coef>0){L hi=min<L>(b.hi[k],floorL(bound-oth,coef));if(hi<b.lo[k])return false;if(hi!=b.hi[k]){b.hi[k]=hi;changed=true;}}
   else{L lo=max<L>(b.lo[k],-floorL(bound-oth,-coef));if(lo>b.hi[k])return false;if(lo!=b.lo[k]){b.lo[k]=lo;changed=true;}}}
 }
 }return true;
}
// Depth-first exhaustive finite integer box partition. Every accepted box has stable corners.
void walk(Box b){if(limit&&bad>=limit){incomplete=true;return;}++nodes;if(!tighten(b)){++pruned;return;}if(corners(b)){++certified;return;}int split=-1;for(int k=3;k<=r;k++){if(b.lo[k]==b.hi[k])continue;if(split<0||(L)(b.hi[k]-b.lo[k])*(b.lo[split]+b.hi[split])>(L)(b.hi[split]-b.lo[split])*(b.lo[k]+b.hi[k]))split=k;}
 if(split<0){++bad;if(true){for(int j=0;j<=r;j++)cout<<b.lo[j]<<',';cout<<" mask="<<b.mask<<'\n';}return;}
 int mid=(b.lo[split]+b.hi[split])/2;Box c=b;c.hi[split]=mid;b.lo[split]=mid+1;walk(c);walk(b);
}
int main(int argc,char**argv){for(int i=0;i<32;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 for(int q=1;q<=11;q++)for(int j=0;j<32;j++){T[q][j][0]=1;for(int i=0;i<q;i++){int p=j/q+(i<j%q);for(int k=q;k>=1;k--)T[q][j][k]+=p*T[q][j][k-1];}}
 assert(argc==3||argc==5||argc==6||argc==7||argc==8);n=atoi(argv[1]);r=atoi(argv[2]);assert(n>=13&&n<=17&&r>=6&&r<=11&&r<n);a=choose(n,2)-m;prep(r);prepLower();prepCuts();if(argc>=5){loadcuts(argv[3]);limit=strtoull(argv[4],nullptr,10);}Box b{};b.mask=all;if(argc==6||argc==8){int e=atoi(argv[5]);assert(e>=0&&e<=20);b.mask&=1u<<e;}b.lo[0]=b.hi[0]=1;b.lo[1]=b.hi[1]=n;b.lo[2]=b.hi[2]=a;for(int k=3;k<=r;k++){b.lo[k]=C[r][k];b.hi[k]=U[k];}
 if(argc==7||argc==8){b.lo[3]=max(b.lo[3],atoi(argv[argc-2]));b.hi[3]=min(b.hi[3],atoi(argv[argc-1]));}if(b.mask&&b.lo[3]<=b.hi[3]&&a>=C[r][2]&&a<=M[1][n])walk(b);
 cout<<"n="<<n<<" r="<<r<<" nodes="<<nodes<<" pruned="<<pruned<<" certified="<<certified<<" tests="<<tests<<" bad="<<bad<<" complete="<<(!incomplete)<<" cuts="<<multicuts.size()<<endl;
}
