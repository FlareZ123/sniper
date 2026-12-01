// Rigorous pair-specific cross-class curvature costs; integer outward rounding.
#include <boost/multiprecision/cpp_int.hpp>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
using namespace std; using boost::multiprecision::cpp_int; using I=long long;
constexpr int D=1024; constexpr I M=1000000, L=1000000000000LL;
cpp_int powi(cpp_int x,int k){cpp_int r=1;while(k--)r*=x;return r;}
cpp_int ceildiv(const cpp_int& x,const cpp_int& y){assert(x>=0&&y>0);return (x+y-1)/y;}
I choose(int n,int k){I z=1;for(int j=1;j<=k;j++)z=z*(n-j+1)/j;return z;}
I unitlog(cpp_int A,cpp_int B){assert(B<=A&&A<=2*B);cpp_int x=A-B,y=A+B,xx=x*x,yy=y*y,p=x,q=y;cpp_int z=0;for(int j=0;j<12;j++){z+=ceildiv(2*L*p,(2*j+1)*q);p*=xx;q*=yy;}z+=ceildiv(2*L*p*yy,25*q*(yy-xx));return z.convert_to<I>();}
I logup(cpp_int A,cpp_int B){assert(A>=B&&B>0);int e=0;while(A>2*B){B*=2;e++;}return e*unitlog(2,1)+unitlog(A,B);}
I F(int n,int k,int a,int b){auto val=[&](I z){return I(k-k*k)*D*D+I(2*k*(n-1))*D*z-I(n*(n-1))*z*z;};I x=max(val(a),val(b));if(I(n)*a<=I(k)*D&&I(k)*D<=I(n)*b)x=max(x,(I(D)*D*k*(n-k)+n-1)/n);return max(I(0),x);}
int main(int argc,char**argv){int nmin=argc>1?atoi(argv[1]):5,nmax=argc>2?atoi(argv[2]):25;assert(nmin>=4&&nmin<=nmax&&nmax<=40);vector<vector<I>> lp(D/2,vector<I>(nmax)),lm=lp;vector<vector<cpp_int>> za(D/2,vector<cpp_int>(nmax)),zb=za;
for(int a=0;a<D/2;a++){int b=a+1;I lq=a?logup(D-a,a):0;for(int d=0;d<nmax;d++){cpp_int A=powi(b,d),B=powi(D-b,d);lp[a][d]=unitlog(A+B,B);lm[a][d]=lp[a][d]+d*lq;za[a][d]=powi(a,d);zb[a][d]=powi(D-a,d);}}
for(int n=nmin;n<=nmax;n++)for(int h=2;h<=n;h++){int m=n-h;vector<I> best(h-1),oldbest(h-1);cpp_int base=powi(D,m+2),monbase=powi(D,h-2),den=base*monbase*L;
for(int a=0;a<D/2;a++){int b=a+1;vector<cpp_int>w(m+1);for(int j=0;j<=m;j++)w[j]=choose(m,j)*powi(b,j)*powi(D-a,m-j);vector<I> f(n+1);for(int k=0;k<=n;k++)f[k]=F(n,k,a,b);
for(int d=h%2;d<=h-2;d+=2){int u=(h+d)/2,v=(h-d)/2;cpp_int A=0,B=0;for(int j=0;j<=m;j++){A+=w[j]*f[j+u];B+=w[j]*f[j+v];}cpp_int num;
int e=h/2-1;cpp_int x=powi(I(b)*(D-b),e)*M*(7*(A+B)+4*base*d*d), y=8*base*powi(D,2*e)*(h%2?2:1);I c0=ceildiv(x,y).convert_to<I>();oldbest[d]=max(oldbest[d],c0);
if(a==0&&d>0){best[d]=max(best[d],c0);continue;} // old bound at endpoint
cpp_int ma=powi(b,u-1)*powi(D-a,v-1),mb=powi(b,v-1)*powi(D-a,u-1);
// p^u q^v/t * log(1+q^d/p^d), and swapped term.
num=ma*lm[a][d]*A+mb*lp[a][d]*B;
// Fisher term d^2 * p^(u-1)q^(v-1)/(1+(p/q)^d).
num+=ceildiv(ma*d*d*zb[a][d]*base*L,za[a][d]+zb[a][d]);
I c=ceildiv(num*M,den).convert_to<I>();best[d]=max(best[d],c);
}}
for(int d=h%2;d<=h-2;d+=2)cout<<n<<' '<<h<<' '<<d<<' '<<min(best[d],oldbest[d])<<'\n';}
}
