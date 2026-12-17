// Independent verifier of gap (2,3) all-ambient witness primes.
// Derives cubic from weighted blocks; binomial coefficients + Horner,
// rather than expanded cubic and affine S_j recurrence of generator.
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using P=vector<int>;
struct Field{
 int p;vector<int>iv,fac,ifac;
 int n(long long x)const{x%=p;return x<0?x+p:x;}
 int pow(int x,int a)const{int r=1;for(;a;a/=2,x=n((long long)x*x))if(a&1)r=n((long long)r*x);return r;}
 Field(int q):p(q),iv(q),fac(q,1),ifac(q,1){for(int i=1;i<q;i++){iv[i]=pow(i,q-2);fac[i]=n((long long)fac[i-1]*i);ifac[i]=n((long long)ifac[i-1]*iv[i]);}}
 int fall(int m,int j)const{return j>m?0:n((long long)fac[m]*ifac[m-j]);}
 static void trim(P &a){while(!a.empty()&&!a.back())a.pop_back();}
 P monic(P a)const{trim(a);if(!a.empty()){int k=iv[a.back()];for(int&x:a)x=n((long long)x*k);}return a;}
 int gcddeg(P a,P b)const{
   a=monic(move(a));b=monic(move(b));while(!b.empty()){
     while(a.size()>=b.size()){int k=a.size()-b.size(),v=a.back();for(int j=0;j<(int)b.size();j++)a[k+j]=n((long long)a[k+j]-(long long)v*b[j]);trim(a);}
     P r=monic(move(a));a=move(b);b=move(r);
   }return (int)a.size()-1;
 }
 P cubic(int b,int r)const{
   int c=b+3,q=r-b;
   P g={1,n((long long)b*iv[q+1])};
   P h={1,n((long long)c*iv[q-2]),n((long long)c*(c-1)*iv[q-2]*iv[q-1])};
   P k(4);for(int i=0;i<2;i++)for(int j=0;j<3;j++)k[i+j]=n((long long)k[i+j]+(long long)(3+i-j)*g[i]*h[j]);
   assert(k.back());return monic(k);
 }
 P section(int m,const P &B,const P &k)const{
   P v(3);for(int i=0;i<m;i++){
     int lead=v[2];v[2]=n((long long)v[1]-(long long)lead*k[2]);v[1]=n((long long)v[0]-(long long)lead*k[1]);v[0]=n((long long)B[i]-(long long)lead*k[0]);
   }
   for(int &x:v)x=n((long long)x*iv[B[m]]);
   return v;
 }
};
bool prime(int x){if(x<2)return false;for(int j=2;j<=x/j;j++)if(x%j==0)return false;return true;}
int main(int argc,char**argv){
 int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):3999;assert(1<=lo&&lo<=hi&&hi<=3999);
 long long ordinary=0,special=0,rows=0;int maxp=0;vector<Field> fs;vector<int> ix(10001,-1);
 for(int p=2;p<=10000;p++)if(prime(p)){ix[p]=fs.size();fs.emplace_back(p);}
 for(int a=lo;a<=hi;a++){
   int x,p,att;assert(scanf("%d,%d,%d",&x,&p,&att)==3&&x==a&&p>a+5&&p<=10000&&ix[p]>=0&&att>=1);
   int b=a+2,c=a+5;const auto&f=fs[ix[p]];
   for(int r=2;r<=b;r++){
     assert(f.n(2LL*(f.fall(c,r)-f.fall(b,r))-3LL*(f.fall(b,r)-f.fall(a,r)))!=0);special++;
   }
   for(int r=c+1;r<p;r++){
     P k=f.cubic(b,r),B(c+1,1);for(int j=1;j<=c;j++)B[j]=f.n((long long)B[j-1]*(r-j)*f.iv[j]);
     P A=f.section(a,B,k),D=f.section(b,B,k),E=f.section(c,B,k);
     for(int j=0;j<3;j++){D[j]=f.n(D[j]-A[j]);E[j]=f.n(E[j]-A[j]);}
     assert(f.gcddeg(k,D)<=1);
     // A second independent consistency check using both original differences.
     P g=k,h=D;g=f.monic(g);h=f.monic(h);while(!h.empty()){
       while(g.size()>=h.size()){int t=g.size()-h.size(),v=g.back();for(int j=0;j<(int)h.size();j++)g[t+j]=f.n((long long)g[t+j]-(long long)v*h[j]);Field::trim(g);}P u=f.monic(g);g=move(h);h=move(u);
     }
     assert(f.gcddeg(g,E)<=1);ordinary++;
   }
   rows++;maxp=max(maxp,p);
 }
 int x;assert(scanf("%d",&x)==EOF);printf("PASS rows=%lld special=%lld ordinary=%lld maxp=%d\n",rows,special,ordinary,maxp);
}
