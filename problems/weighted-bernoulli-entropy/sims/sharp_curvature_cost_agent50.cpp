// Outward-rounded positive-part cross-class curvature costs.
#include <boost/multiprecision/cpp_int.hpp>
#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <algorithm>
using namespace std;using boost::multiprecision::cpp_int;using I=long long;
const int D=1024,S=1000000;
cpp_int power(cpp_int a,int k){cpp_int x=1;while(k--)x*=a;return x;}
I choose(int n,int k){I a=1;for(int j=1;j<=k;j++)a=a*(n-j+1)/j;return a;}
I F(int n,int k,int a,int b){auto val=[&](I z){return I(k-k*k)*D*D+I(2*k*(n-1))*D*z-I(n*(n-1))*z*z;};I x=max(val(a),val(b));if(I(n)*a<=I(k)*D&&I(k)*D<=I(n)*b)x=max(x,(I(D)*D*k*(n-k)+n-1)/n);return max(I(0),x);}
int main(int argc,char**argv){int nmin=argc>1?atoi(argv[1]):7,nmax=argc>2?atoi(argv[2]):25;assert(nmin>=4&&nmax<=40);for(int n=nmin;n<=nmax;n++)for(int h=2;h<=n;h++){
 vector<I> best(h-1);int m=n-h,e=h/2-1;cpp_int base=power(D,m+2),den=8*base*power(D,2*e)*(h%2?2:1);
 for(int a=0;a<D/2;a++){int b=a+1;vector<cpp_int> w(m+1);for(int j=0;j<=m;j++)w[j]=choose(m,j)*power(b,j)*power(D-a,m-j);cpp_int fac=power(I(b)*(D-b),e)*S;vector<I> f(n+1);for(int k=0;k<=n;k++)f[k]=F(n,k,a,b);
  for(int d=h%2;d<=h-2;d+=2){int u=(h+d)/2,v=(h-d)/2;cpp_int sum=0;for(int j=0;j<=m;j++)sum+=w[j]*(f[j+u]+f[j+v]);cpp_int z=fac*(7*sum+4*base*d*d);I c=((z+den-1)/den).convert_to<I>();best[d]=max(best[d],c);}
 }
 for(int d=h%2;d<=h-2;d+=2)cout<<n<<' '<<h<<' '<<d<<' '<<best[d]<<'\n';
}}
