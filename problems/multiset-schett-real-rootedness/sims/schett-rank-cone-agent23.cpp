#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <climits>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using I=boost::multiprecision::cpp_int;
constexpr int H=8, N=640, Q=1048576, FAC=40320;
using R=array<I,H+1>;
struct Bound{long long lo,hi;};
I cf[2*H+3][2*H+3][N+1];
I cb[N+2][H+1];
long long low[N+1][H+1];
Bound F[N+1][H+1][H+1];
vector<R> rays[N+1];
int hn(int n){return min(H,(n+1)/2);}
I c(int m,int p,int s){assert(m>=0&&m<=2*H+2&&p>=0&&p<=m&&s<=N);return s<0?I(0):cf[m][p][s];}
I C(int n,int k){return n>=0&&k>=0&&k<=n&&k<=H?cb[n][k]:I(0);}
I W(int a,int j,int h,int k0,int k,int s){int m=2*h,p=2*k,x0=2*j-4*k0;return a*c(m,p,s)+x0*c(m+2,p+1,s-1)+2*j*c(m+2,p+1,s-2);}
I floorq(const I& a,const I& b){assert(b>0);I q=a/b;if(a<0&&a%b!=0)--q;return q;}
I ceilq(const I& a,const I& b){return -floorq(-a,b);}
void prep(){
 for(int n=0;n<=N+1;n++){cb[n][0]=1;for(int k=1;k<=H;k++)if(k<=n)cb[n][k]=cb[n-1][k-1]+cb[n-1][k];}
 for(int m=1;m<=2*H+2;m++)for(int p=0;p<=m;p++){
  cf[m][p][0]=1;int x=m-2*p;cf[m][p][1]=x;
  for(int s=2;s<=N;s++){I z=x*cf[m][p][s-1]+(m+s-2)*cf[m][p][s-2];assert(z%s==0);cf[m][p][s]=z/s;}
 }
 R root{};root[0]=1;rays[0].push_back(root);F[0][0][0]={Q,Q};
}
void make_rays(int n){int v=hn(n);for(int j0=1;j0<=v;j0++){
 R r{};I val=1;for(int j=j0;j<=v;j++){if(j>j0)val*=low[n][j];r[j]=val;for(int t=j;t<v;t++)r[j]*=Q;}rays[n].push_back(move(r));
}}
struct Complex{I re,im;};
Complex mul(const Complex&a,const Complex&b){return {a.re*b.re-a.im*b.im,a.re*b.im+a.im*b.re};}
Complex cpow(Complex a,int n){Complex z{1,0};while(n-- >0)z=mul(z,a);return z;}
// Fixed rational tan(theta) test points approximating the reference extrema.
// Entries (numerator,denominator); denominator=0 means the limit at infinity.
const int TP[2][H+1][H+1][2]={
{ {},
 {{0,10000},{1,0}},
 {{0,10000},{10000,10000},{1,0}},
 {{0,10000},{5774,10000},{17321,10000},{1,0}},
 {{0,10000},{4142,10000},{10000,10000},{24142,10000},{1,0}},
 {{0,10000},{3249,10000},{7265,10000},{13764,10000},{30777,10000},{1,0}},
 {{0,10000},{2679,10000},{5774,10000},{10000,10000},{17321,10000},{37321,10000},{1,0}},
 {{0,10000},{2282,10000},{4816,10000},{7975,10000},{12540,10000},{20765,10000},{43813,10000},{1,0}},
 {{0,10000},{1989,10000},{4142,10000},{6682,10000},{10000,10000},{14966,10000},{24142,10000},{50273,10000},{1,0}},
},
{ {},
 {{10000,10000}},
 {{4142,10000},{24142,10000}},
 {{2679,10000},{10000,10000},{37321,10000}},
 {{1989,10000},{6682,10000},{14966,10000},{50273,10000}},
 {{1584,10000},{5095,10000},{10000,10000},{19626,10000},{63138,10000}},
 {{1317,10000},{4142,10000},{7673,10000},{13032,10000},{24142,10000},{75958,10000}},
 {{1127,10000},{3499,10000},{6283,10000},{10000,10000},{15915,10000},{28578,10000},{88752,10000}},
 {{985,10000},{3033,10000},{5345,10000},{8207,10000},{12185,10000},{18709,10000},{32966,10000},{101532,10000}},
},
};
bool signs(int n,int h){
 int eps=n&1;
 for(int e=0;e<=h-eps;e++){
  int a=TP[eps][h][e][0],b=TP[eps][h][e][1];I z=0;
  if(e){int a0=TP[eps][h][e-1][0],b0=TP[eps][h][e-1][1];assert((long long)a*b0>(long long)a0*b);}
  for(int k=0;k<=h;k++){
   auto v=mul(cpow({b,a},2*h-2*k),cpow({b,-a},2*k));I w=eps?v.im:v.re;
   if(e&1)w=-w;z+=w*(w<0?F[n][h][k].hi:F[n][h][k].lo);
  }
  if(z<=0)return false;
 }
 return true;
}
int main(int argc,char**argv){
 int lim=argc>1?stoi(argv[1]):N;assert(lim<=N);prep();long long count=0;int maxerr=0;
 for(int n=1;n<=lim;n++){
  int v=hn(n);for(int h=1;h<=v;h++){low[n][h]=LLONG_MAX;for(int k=0;k<=h;k++)F[n][h][k]={LLONG_MAX,LLONG_MIN};}
  for(int K=1;K<=n;K++){
   int L=n-K,v0=hn(L),jmin=L?1:0;
   I t[H+1][H+1]{};I nl[H+1][H+1][H+1]{},nu[H+1][H+1][H+1]{};
   for(int h=1;h<=v;h++)for(int j=jmin;j<=min(v0,h);j++){
    int a=L+1-2*j,r=h-j,s=K-r,m=2*h;if(s<0||a+s<r||(j==0&&r==0))continue;
    I scale=r?I(FAC/r)*C(a+s-1,r-1):I(FAC);if(scale==0)continue;
    I wt=r?W(a,j,h,0,0,s):c(m,0,s);if(wt==0)continue;assert(wt>0);t[h][j]=scale*wt;
    for(int k=1;k<=h/2;k++){
     if(2*k==h&&(n&1))continue;
     auto coeff=[&](int k0)->I{int k1=k-k0;if(k1<0||k1>r)return 0;I z=r?W(a,j,h,k0,k,s):c(m,2*k,s);z*=C(r,k1);if(k1&1)z=-z;return z;};
     for(int k0=0;k0<=j/2;k0++){
      I z=coeff(k0);if(j-k0!=k0){I w=coeff(j-k0);z+=(L&1)?-w:w;}else if(L&1)continue;
      Bound b=F[L][j][k0];assert(b.lo<=b.hi);
      nl[h][j][k]+=z*(z<0?b.hi:b.lo);nu[h][j][k]+=z*(z<0?b.lo:b.hi);
     }
     nl[h][j][k]*=scale;nu[h][j][k]*=scale;
    }
   }
   for(const auto& ray:rays[L]){
    I den[H+1]{};for(int h=1;h<=v;h++)for(int j=jmin;j<=min(v0,h);j++)if(ray[j]!=0)den[h]+=ray[j]*t[h][j];
    for(int h=1;h<=v;h++){
     if(h>1&&den[h-1]>0){I x=(den[h]*Q)/den[h-1];if(x<low[n][h])low[n][h]=x.convert_to<long long>();}
     if(den[h]==0)continue;
     for(int k=1;k<=h/2;k++){
      if(2*k==h&&(n&1))continue;I l=0,u=0;
      for(int j=jmin;j<=min(v0,h);j++)if(ray[j]!=0){l+=ray[j]*nl[h][j][k];u+=ray[j]*nu[h][j][k];}
      Bound& b=F[n][h][k];
      if(l<I(b.lo)*den[h])b.lo=floorq(l,den[h]).convert_to<long long>();
      if(u>I(b.hi)*den[h])b.hi=ceilq(u,den[h]).convert_to<long long>();
     }
    }
   }
  }
  for(int h=1;h<=v;h++){
   assert(h==1||(low[n][h]>=0&&low[n][h]<LLONG_MAX));
   F[n][h][0]={Q,Q};F[n][h][h]={(n&1)?-Q:Q,(n&1)?-Q:Q};
   if((n&1)&&h%2==0)F[n][h][h/2]={0,0};
   for(int k=1;k<=h/2;k++){auto& b=F[n][h][k];long long cap=C(h,k).convert_to<long long>()*Q;b.lo=max(b.lo,-cap);b.hi=min(b.hi,cap);assert(b.lo<=b.hi);if(k!=h-k)F[n][h][h-k]=(n&1)?Bound{-b.hi,-b.lo}:b;}
   long long err=0;for(int k=1;k<h;k++){auto b=F[n][h][k];err+=max(llabs(b.lo),llabs(b.hi));}
   if(n>=27){if(err>=2*Q&&!signs(n,h)){cerr<<"SIGN FAIL n="<<n<<" h="<<h<<" error="<<err<<"\n";return 1;}count++;}
   if(n>=550){assert(err<2*Q);maxerr=max(maxerr,(int)err);}
  }
  make_rays(n);if(n%20==0||n==lim)cout<<"n="<<n<<" certified rows="<<count<<" max tail error numerator="<<maxerr<<" / "<<Q<<endl;
 }
 static_assert(2*H*(2*H)*(2*H)<=(80-H+2*H-1)*(80-H+2*H-1));
 static_assert(477LL*477*477>=8LL*(550+80)*19200);
 cout<<"exact signed cone certificate passed; n<= "<<lim<<", h<= "<<H<<"; tail threshold 629"<<endl;
}
