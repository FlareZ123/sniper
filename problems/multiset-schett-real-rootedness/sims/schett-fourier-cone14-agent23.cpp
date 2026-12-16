#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <climits>
#include <cmath>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using I=boost::multiprecision::cpp_int;
#ifndef HH
#define HH 12
#endif
#ifndef NN
#define NN 1103
#endif
constexpr int H=HH,N=NN,Q=1048576; constexpr long long factorial(int h){return h<=1?1:h*factorial(h-1);} constexpr long long FAC=factorial(H);
using R=array<I,H+1>; struct Bound{long long lo,hi;};
I cf[2*H+3][2*H+3][N+1]; I cb[N+2][H+1]; long long low[N+1][H+1]; Bound F[N+1][H+1][H+1]; vector<R> rays[N+1];
int hn(int n){return min(H,(n+1)/2);}
I c(int m,int p,int s){assert(m>=0&&m<=2*H+2&&p>=0&&p<=m&&s<=N);return s<0?I(0):cf[m][p][s];}
I C(int n,int k){return n>=0&&k>=0&&k<=n&&k<=H?cb[n][k]:I(0);}
I W(int a,int j,int h,int k0,int k,int s){int m=2*h,p=2*k,x0=2*j-4*k0;return a*c(m,p,s)+x0*c(m+2,p+1,s-1)+2*j*c(m+2,p+1,s-2);}
I floorq(const I& a,const I& b){assert(b>0);I q=a/b;if(a<0&&a%b!=0)--q;return q;}
I ceilq(const I& a,const I& b){return -floorq(-a,b);}
void prep(){for(int n=0;n<=N+1;n++){cb[n][0]=1;for(int k=1;k<=H;k++)if(k<=n)cb[n][k]=cb[n-1][k-1]+cb[n-1][k];}for(int m=1;m<=2*H+2;m++)for(int p=0;p<=m;p++){cf[m][p][0]=1;int x=m-2*p;cf[m][p][1]=x;for(int s=2;s<=N;s++){I z=x*cf[m][p][s-1]+(m+s-2)*cf[m][p][s-2];assert(z%s==0);cf[m][p][s]=z/s;}} R root{};root[0]=1;rays[0].push_back(root);F[0][0][0]={Q,Q};}
void make_rays(int n){int v=hn(n);for(int j0=1;j0<=v;j0++){ R r{};I val=1;for(int j=j0;j<=v;j++){if(j>j0)val*=low[n][j];r[j]=val;for(int t=j;t<v;t++)r[j]*=Q;}rays[n].push_back(move(r));}}
struct Complex{I re,im;}; Complex mul(const Complex&a,const Complex&b){return {a.re*b.re-a.im*b.im,a.re*b.im+a.im*b.re};} Complex cpow(Complex a,int n){Complex z{1,0};while(n-- >0)z=mul(z,a);return z;}
I sign_at(int n,int h,int e,int a,int b){I z=0;for(int k=0;k<=h;k++){auto v=mul(cpow({b,a},2*h-2*k),cpow({b,-a},2*k));I w=n%2?v.im:v.re;if(e&1)w=-w;z+=w*(w<0?F[n][h][k].hi:F[n][h][k].lo);}return z;}
bool signs(int n,int h){int eps=n&1; const double pi=acos(-1.0);int ap=-1,bp=1;for(int e=0;e<=h-eps;e++){int a,b=100000;if(!eps&&e==h){a=1;b=0;}else a=lround(b*tan((e+.5*eps)*pi/(2*h)));bool ok=(long long)a*bp>(long long)ap*b&&sign_at(n,h,e,a,b)>0;if(!ok){double best=-1e100;int besta=0,bestb=0;for(int u=0;u<=2000;u++){double th=(e+.5*eps+((double)u/2000-.5))*pi/(2*h);if(th<0||th>=pi/2)continue;double aa0=100000*tan(th);if(aa0>INT_MAX-1)continue;int aa=lround(aa0),bb=100000;if((long long)aa*bp<=(long long)ap*bb)continue;double z=0;for(int k=0;k<=h;k++){double w=eps?sin((2*h-4*k)*th):cos((2*h-4*k)*th);if(e&1)w=-w;z+=w*(w<0?F[n][h][k].hi:F[n][h][k].lo);}if(z>best){best=z;besta=aa;bestb=bb;}}if(bestb&&sign_at(n,h,e,besta,bestb)>0){ok=true;a=besta;b=bestb;}}if(!ok)return false;ap=a;bp=b;}return true;}
int main(int argc,char**argv){int lim=argc>1?stoi(argv[1]):N;assert(lim<=N);prep();long long count=0;int lastfail=0;long long maxerr=0;for(int n=1;n<=lim;n++){int v=hn(n);for(int h=1;h<=v;h++){low[n][h]=LLONG_MAX;for(int k=0;k<=h;k++)F[n][h][k]={LLONG_MAX,LLONG_MIN};}for(int K=1;K<=n;K++){int L=n-K,v0=hn(L),jmin=L?1:0;I t[H+1][H+1]{};I nl[H+1][H+1][H+1]{},nu[H+1][H+1][H+1]{};for(int h=1;h<=v;h++)for(int j=jmin;j<=min(v0,h);j++){int a=L+1-2*j,r=h-j,s=K-r,m=2*h;if(s<0||a+s<r||(j==0&&r==0))continue;I scale=r?I(FAC/r)*C(a+s-1,r-1):I(FAC);if(scale==0)continue;I wt=r?W(a,j,h,0,0,s):c(m,0,s);if(wt==0)continue;assert(wt>0);t[h][j]=scale*wt;for(int k=1;k<=h/2;k++){if(2*k==h&&(n&1))continue;auto coeff=[&](int k0)->I{int k1=k-k0;if(k1<0||k1>r)return 0;I z=r?W(a,j,h,k0,k,s):c(m,2*k,s);z*=C(r,k1);if(k1&1)z=-z;return z;};for(int k0=0;k0<=j/2;k0++){I z=coeff(k0);if(j-k0!=k0){I w=coeff(j-k0);z+=(L&1)?-w:w;}else if(L&1)continue;Bound b=F[L][j][k0];assert(b.lo<=b.hi);nl[h][j][k]+=z*(z<0?b.hi:b.lo);nu[h][j][k]+=z*(z<0?b.lo:b.hi);}nl[h][j][k]*=scale;nu[h][j][k]*=scale;}}
for(const auto& ray:rays[L]){I den[H+1]{};for(int h=1;h<=v;h++)for(int j=jmin;j<=min(v0,h);j++)if(ray[j]!=0)den[h]+=ray[j]*t[h][j];for(int h=1;h<=v;h++){if(h>1&&den[h-1]>0){I x=(den[h]*Q)/den[h-1];if(x<low[n][h])low[n][h]=x.convert_to<long long>();}if(den[h]==0)continue;for(int k=1;k<=h/2;k++){if(2*k==h&&(n&1))continue;I l=0,u=0;for(int j=jmin;j<=min(v0,h);j++)if(ray[j]!=0){l+=ray[j]*nl[h][j][k];u+=ray[j]*nu[h][j][k];}Bound& b=F[n][h][k];if(l<I(b.lo)*den[h])b.lo=floorq(l,den[h]).convert_to<long long>();if(u>I(b.hi)*den[h])b.hi=ceilq(u,den[h]).convert_to<long long>();}}}}
for(int h=1;h<=v;h++){assert(h==1||(low[n][h]>=0&&low[n][h]<LLONG_MAX));F[n][h][0]={Q,Q};F[n][h][h]={(n&1)?-Q:Q,(n&1)?-Q:Q};if((n&1)&&h%2==0)F[n][h][h/2]={0,0};for(int k=1;k<=h/2;k++){auto& b=F[n][h][k];long long cap=C(h,k).convert_to<long long>()*Q;b.lo=max(b.lo,-cap);b.hi=min(b.hi,cap);assert(b.lo<=b.hi);if(k!=h-k)F[n][h][h-k]=(n&1)?Bound{-b.hi,-b.lo}:b;}long long err=0;for(int k=1;k<h;k++){auto b=F[n][h][k];err+=max(llabs(b.lo),llabs(b.hi));}if(n>=65){assert(err<2*Q||signs(n,h));count++;}if(n>=1252){assert(err<2*Q);maxerr=max(maxerr,err);}}
make_rays(n);if(n%20==0||n==lim)cout<<"n="<<n<<" certified rows="<<count<<" lastfail="<<lastfail<<" max tail error numerator="<<maxerr<<" / "<<Q<<endl;}if(H==12&&lim==1103)assert(count==12636);cout<<"n<= "<<lim<<", h<= "<<H<<" certified rows="<<count<<", tail error <= "<<maxerr<<"/"<<Q<<endl;}
