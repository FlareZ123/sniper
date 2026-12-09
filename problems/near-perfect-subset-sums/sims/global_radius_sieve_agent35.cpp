#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <cstdio>
#include <numeric>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using boost::multiprecision::cpp_int;using i64=long long;using i128=__int128;
constexpr int M=5892, MOD=1000000007;
vector<int> primes,lp(M+1),inv(M+1);vector<vector<int>> divs(M+1);
int vp_binom(int m,int r,int p){int a=r,b=m-r,v=0;while(m){m/=p;a/=p;b/=p;v+=m-a-b;}return v;}
int vp_int(int n,int p){int v=0;while(n&&n%p==0){++v;n/=p;}return v;}
bool lucas_nonzero(int n,int k,int p){if(k<0||k>n)return false;while(k){if(k%p>n%p)return false;n/=p;k/=p;}return true;}
int Jp(int m,int r,int p){int a=r,b=m-r,w=1,J=0;while(a||b){w*=p;if(a%p+b%p>=p)J=r%w+(m-r)%w+1-w;a/=p;b/=p;}return J;}
int ppow(int p,int v){int x=1;while(v--)x*=p;return x;}
bool smooth_ok(int m,int r){if(lp[m]<=r)return true;int h=m,d=1;while(h>1){int p=lp[h];h/=p;if(p<=r)d*=p;}if(2*d<=r)return false;for(int a=m-r+1;a<m;++a)if(lp[a]>r)return false;return true;}
bool aug_ok(int m,int r){for(int p:primes){if(p*p>m)break;int v=vp_binom(m,r,p);if(v&&Jp(m,r,p)>=ppow(p,v))return false;}return true;}
bool common_ok(int m,int r){int g=gcd(m,r);while(g>1){int p=lp[g];if(p>2&&vp_binom(m,r,p)==1)return false;do{g/=p;}while(g%p==0);}return true;}
int modpow(int x,int n,int p){i64 a=x,b=1;for(;n;n>>=1,a=a*a%p)if(n&1)b=b*a%p;return b;}
int order(int x,int p){int d=p-1,k=d;while(k>1){int q=lp[k];while(d%q==0&&modpow(x,d/q,p)==1)d/=q;do{k/=q;}while(k%q==0);}return d;}
bool one_exception_ok(int m,int r){int h=m-1;while(h>1){int p=lp[h];do{h/=p;}while(h%p==0);if(p<=r)continue;int c=m/p;if(c<1||c>min(p-2,r/2))continue;int L=order((i64)r*modpow(r-1,p-2,p)%p,p),d=(p-1)/L;if(L>=3&&(d==1||(L>=d&&d>=2&&(i64)2*(d-1)*m<(i64)d*L*(L-d+1))))return false;}return true;}
bool balanced_cert(int m,int r,int t,bool parity=false){if(m%t||gcd(r,t)!=1)return false;for(int d:divs[t]){if(d==1||(parity&&d==2))continue;bool good=false;int h=d;while(h>1){int p=lp[h];if(lucas_nonzero(m/d-1,r/d,p)){good=true;break;}do{h/=p;}while(h%p==0);}if(!good)return false;}return true;}
cpp_int powi(cpp_int a,int n){cpp_int p=1;for(;n;n>>=1,a*=a)if(n&1)p*=a;return p;}
bool power_gt(i64 a,int n,i128 threshold){i128 p=1;while(n--){if(p>threshold/a)return true;p*=a;}return p>threshold;}
bool bound_at(int m,int r,int w){i64 den=(i64)m*(r+1-w)+(i64)w*w;if(den<=0)return false;i64 K=(i64)m*(r+1)/den;int k=w-r,a=m-w+1;i128 th=(i128)2*(w+1)*K*K;if(power_gt(a/w,2*k,th))return true;return powi(a,2*k)>cpp_int(2)*(w+1)*K*K*powi(w,2*k);}
cpp_int C(int n,int k){if(k<0||k>n)return 0;k=min(k,n-k);cpp_int a=1;for(int j=1;j<=k;++j){a*=n-k+j;a/=j;}return a;}
bool coding_ok(int m,int r){int s=m/2;if(r>=s)return true;
 // All near-half regimes: use whole-layer Plotkin bound where denominator positive.
 if(4*(r+1)>m){int K=4*(r+1)/(4*(r+1)-m);if(3*(r+1)>m)K=min(K,2);cpp_int lhs=C(m,s),rhs=C(m,r);if(lhs>K*rhs)return false;
  if(K<=2){cpp_int count=0;int e=m%2,Q=ppow(2,vp_binom(m,r,2));for(int t=0;t<s-r;++t){count+=C(m,2*t+e)*C(2*t+e,t);if(count*Q>=lhs-rhs)break;}if(count*Q<lhs-rhs)return false;}
 }
 // Shell bound. Start near r+r^2/m, also allow exact shell test at smaller values if useful.
 int w=r+(i64)r*r/m;w=min(w,m/2);for(;w<=m/2;++w){if((i64)m*(r+1-w)+(i64)w*w<=0)break;if(bound_at(m,r,w))return false;}
 return true;
}
vector<int> parity_roots_mod(int m,int r){vector<int> b;int a=1,u=(i64)(m-2*r)*inv[m]%MOD; if(u==0)b.push_back(1);for(int j=1;j<m/2;++j){i64 v=((i64)(m-2*r)*u-(i64)j*a)%MOD;if(v<0)v+=MOD;v=v*inv[m-j]%MOD;a=u;u=v;if(!u)b.push_back(j+1);}return b;}
int main(int argc,char**argv){for(int d=2;(i64)d*d<=MOD;++d)assert(MOD%d!=0);int lo=argc>1?atoi(argv[1]):2,hi=argc>2?atoi(argv[2]):M/2;
 for(int x=2;x<=M;++x)if(!lp[x]){primes.push_back(x);for(int y=x;y<=M;y+=x)lp[y]=x;}
 inv[1]=1;for(int i=2;i<=M;++i)inv[i]=MOD-(i64)(MOD/i)*inv[MOD%i]%MOD;
 for(int i=1;i<=M;++i)for(int j=i;j<=M;j+=i)divs[j].push_back(i);
 i64 count[8]={};int top=0;vector<int> central={2,3,4,5,8,9,11,23,32,39};
 for(int m=4;m<=M;++m){
  for(int r=max(lo,max(2,m/71+1));r<=min(hi,m/2);++r){++count[0];if(m==2*r+1)continue;if(m==2*r&&find(central.begin(),central.end(),r)==central.end())continue;
   if(!smooth_ok(m,r))continue;++count[1];
   if(!aug_ok(m,r))continue;++count[2];
   if(!common_ok(m,r))continue;++count[3];
   if(!one_exception_ok(m,r))continue;++count[4];
   if(!coding_ok(m,r))continue;++count[5];
   bool parity=false;int v2=vp_binom(m,r,2);if(v2){auto b=parity_roots_mod(m,r);if(b.empty())continue;parity=(m%2==0&&b.size()==1&&b[0]==m/2);}
   ++count[6];
   if(balanced_cert(m,r,m,parity)||(m%2==0&&balanced_cert(m,r,m/2,parity)))continue;
   ++count[7];top=max(top,r);
   printf("%d %d %d\n",m,r,parity); // parity=1 certifies unique half root modulo MOD; hence balanced over integers
  }
  if(m%500==0)fprintf(stderr,"m=%d, survivors=%lld top_radius=%d\n",m,count[7],top);
 }
 fprintf(stderr,"counts");for(auto c:count)fprintf(stderr," %lld",c);fprintf(stderr," top=%d\n",top);
 if(lo==2&&hi==M/2){const i64 expected[]={8437234,5964191,25064,24381,13309,2338,1447,1082};for(int i=0;i<8;++i)assert(count[i]==expected[i]);assert(top==81);}
 if(lo==101&&hi==M/2){const i64 expected[]={8099716,5842476,11169,10990,6625,0,0,0};for(int i=0;i<8;++i)assert(count[i]==expected[i]);}
 if(lo==2&&hi==100){const i64 expected[]={337518,121715,13895,13391,6684,2338,1447,1082};for(int i=0;i<8;++i)assert(count[i]==expected[i]);assert(top==81);}
}
