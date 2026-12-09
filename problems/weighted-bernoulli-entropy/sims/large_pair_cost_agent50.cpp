#include <boost/multiprecision/cpp_int.hpp>
#include <vector>
#include <array>
#include <iostream>
#include <algorithm>
#include <cassert>
using namespace std;using boost::multiprecision::cpp_int;using I=long long;
constexpr int D=1024,NMAX=64;constexpr I M=1000000,L=1000000000000LL,Z=1000000000000000LL;
cpp_int cd(const cpp_int& x,const cpp_int& y){assert(x>=0&&y>0);return (x+y-1)/y;}
I unitlog(cpp_int A,cpp_int B){assert(B<=A&&A<=2*B);cpp_int x=A-B,y=A+B,xx=x*x,yy=y*y,p=x,q=y,z=0;for(int j=0;j<12;j++){z+=cd(2*L*p,(2*j+1)*q);p*=xx;q*=yy;}z+=cd(2*L*p*yy,25*q*(yy-xx));return z.convert_to<I>();}
I logup(cpp_int A,cpp_int B){assert(A>=B&&B>0);int e=0;while(A>2*B){B*=2;e++;}return e*unitlog(2,1)+unitlog(A,B);}
I F(int n,int k,int a,int b){auto val=[&](I z){return I(k-k*k)*D*D+I(2*k*(n-1))*D*z-I(n*(n-1))*z*z;};I x=max(val(a),val(b));if(I(n)*a<=I(k)*D&&I(k)*D<=I(n)*b)x=max(x,(I(D)*D*k*(n-k)+n-1)/n);return max(I(0),x);}
array<cpp_int,NMAX+1> powers(int a){array<cpp_int,NMAX+1> v{};v[0]=1;for(int i=1;i<=NMAX;i++)v[i]=v[i-1]*a;return v;}
struct P{array<cpp_int,NMAX+1> pb,qa;array<I,NMAX+1> lp{},lm{},fr{};};
int main(int argc,char**argv){assert(argc==3||argc==4);int nmin=atoi(argv[1]),nmax=atoi(argv[2]),hmin=argc==4?atoi(argv[3]):2;assert(nmin>=4&&nmin<=nmax&&nmax<=NMAX);auto pd=powers(D);array<array<cpp_int,NMAX+1>,NMAX+1> choose{};for(int n=0;n<=NMAX;n++){choose[n][0]=choose[n][n]=1;for(int k=1;k<n;k++)choose[n][k]=choose[n-1][k-1]+choose[n-1][k];}
 vector<P> ps(D/2);for(int a=0;a<D/2;a++){auto&p=ps[a];int b=a+1;p.pb=powers(b);p.qa=powers(D-a);auto qb=powers(D-b),pa=powers(a);I lq=a?logup(D-a,a):0;for(int d=0;d<=nmax;d++){cpp_int z=cd(Z*p.pb[d],qb[d]);assert(z<=Z);p.lp[d]=unitlog(Z+z,Z);p.lm[d]=p.lp[d]+d*lq;p.fr[d]=cd(L*p.qa[d],pa[d]+p.qa[d]).convert_to<I>();}}
 for(int n=nmin;n<=nmax;n++){vector<array<I,NMAX+1>> fs(D/2);for(int a=0;a<D/2;a++)for(int k=0;k<=n;k++)fs[a][k]=F(n,k,a,a+1);for(int h=hmin;h<=n;h++){int m=n-h;vector<I> best(h-1);cpp_int base=pd[m+2],den=pd[n]*L;
 // A direct analytic endpoint bound for d>0 on p in [0,1/D]:
 // t^(h/2-1) [7/8 max(n/4,(n-d^2)/2)+d^2/2], t<=1/D.
 for(int d=h%2;d<=h-2;d+=2)if(d>0){I b=7*max(n,2*(n-d*d))+16*d*d;best[d]=cd(I(M)*b,32*pd[h/2-1]*(h%2?32:1)).convert_to<I>();}
 for(int a=0;a<D/2;a++){auto&p=ps[a];vector<cpp_int>w(m+1);for(int j=0;j<=m;j++)w[j]=choose[m][j]*p.pb[j]*p.qa[m-j];vector<cpp_int> fsum(h);for(int u=1;u<h;u++)for(int j=0;j<=m;j++)if(fs[a][j+u])fsum[u]+=w[j]*fs[a][j+u];
 for(int d=h%2;d<=h-2;d+=2){if(a==0&&d>0)continue;int u=(h+d)/2,v=(h-d)/2;cpp_int ma=p.pb[u-1]*p.qa[v-1],mb=p.pb[v-1]*p.qa[u-1];cpp_int num=ma*p.lm[d]*fsum[u]+mb*p.lp[d]*fsum[v]+ma*d*d*base*p.fr[d];I c=cd(num*M,den).convert_to<I>();best[d]=max(best[d],c);}}
 for(int d=h%2;d<=h-2;d+=2)cout<<n<<' '<<h<<' '<<d<<' '<<best[d]<<'\n';}cerr<<"n "<<n<<" complete\n";}}
