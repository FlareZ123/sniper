#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <numeric>
#include <vector>
using namespace std;using P=vector<int>;
struct Field{
 int p;vector<int>iv,fac,ifac;
 int n(long long x)const{x%=p;return x<0?x+p:x;}
 int pow(int x,int a)const{int r=1;for(;a;a/=2,x=n((long long)x*x))if(a&1)r=n((long long)r*x);return r;}
 Field(int q):p(q),iv(q),fac(q,1),ifac(q,1){for(int i=1;i<q;i++){iv[i]=pow(i,q-2);fac[i]=n((long long)fac[i-1]*i);ifac[i]=n((long long)ifac[i-1]*iv[i]);}}
 int fall(int m,int j)const{return j>m?0:n((long long)fac[m]*ifac[m-j]);}
 static void trim(P &a){while(!a.empty()&&!a.back())a.pop_back();}
 P monic(P a)const{trim(a);if(!a.empty()){int k=iv[a.back()];for(int&x:a)x=n((long long)x*k);}return a;}
 P gcd(P a,P b)const{
   a=monic(move(a));b=monic(move(b));while(!b.empty()){
     while(a.size()>=b.size()){int k=a.size()-b.size(),v=a.back();for(int j=0;j<(int)b.size();j++)a[k+j]=n((long long)a[k+j]-(long long)v*b[j]);trim(a);}
     P r=monic(move(a));a=move(b);b=move(r);
   }return a;
 }
 P elimination(int a,int b,int c,const P &B)const{
   int L=b-a,M=c-b;P k(L+M);
   for(int j=0;j<L;j++){
     int i=L-1-j;k[i]=n((long long)k[i]+(long long)B[a+j]*B[c]);k[i+M]=n((long long)k[i+M]-(long long)B[a+j]*B[b]);
   }
   for(int j=0;j<M;j++){
     int i=M-1-j;k[i]=n((long long)k[i]-(long long)B[b+j]*B[b]);k[i+L]=n((long long)k[i+L]+(long long)B[b+j]*B[a]);
   }
   assert(k.back()==0);k.pop_back();assert(k.back());return monic(k);
 }
 P section(int m,const P &B,const P &k)const{
   int d=k.size()-1;P v(d);
   for(int i=0;i<m;i++){
     int lead=v.back();for(int j=d-1;j>=1;j--)v[j]=n((long long)v[j-1]-(long long)lead*k[j]);v[0]=n((long long)B[i]-(long long)lead*k[0]);
   }
   for(int &x:v)x=n((long long)x*iv[B[m]]);
   return v;
 }
};
bool prime(int x){if(x<2)return false;for(int j=2;j<=x/j;j++)if(x%j==0)return false;return true;}
int main(int argc,char**argv){
 assert(argc==5);int L=atoi(argv[1]),M=atoi(argv[2]),lo=atoi(argv[3]),hi=atoi(argv[4]);
 assert(L>=1&&M>=2&&L+M<=20&&1<=lo&&lo<=hi&&hi<=20000);
 long long ordinary=0,special=0,compat=0,cyclo=0,neg=0,removed=0,rows=0;int maxp=0;map<int,Field> fs;
 for(int a=lo;a<=hi;a++){
   int x,p,att;assert(scanf("%d,%d,%d",&x,&p,&att)==3&&x==a&&p>a+L+M&&p<=30000&&prime(p)&&att>=1);
   int b=a+L,c=b+M;while(!fs.empty()&&fs.begin()->first<=c)fs.erase(fs.begin());
   const auto&f=fs.try_emplace(p,p).first->second;
   int gap=std::gcd(L,M);
   if(gap>=3){
     P u(gap,1),h(gap,0);
     for(int j=a+1;j<=b;j++){
       int coef=f.n((long long)M*f.iv[j]);h[0]=f.n(h[0]+coef);h[(gap-j%gap)%gap]=f.n(h[(gap-j%gap)%gap]-coef);
     }
     for(int j=b+1;j<=c;j++){
       int coef=f.n((long long)L*f.iv[j]);h[0]=f.n(h[0]-coef);h[(gap-j%gap)%gap]=f.n(h[(gap-j%gap)%gap]+coef);
     }
     assert(f.gcd(u,h).size()<=2);cyclo++;
   }
   if(gap>=2)for(int r=1;r<=a;r++){
     // Independent literal gcd of the two residual power equations in u=-t.
     P first(L+1),second(M+1);first[0]=f.n(-f.fall(a,r));first[L]=f.fall(b,r);
     second[0]=f.n(-f.fall(b,r));second[M]=f.fall(c,r);
     assert(f.gcd(first,second).size()==1);compat++;
   }
   for(int r=2;r<=b;r++){
     assert(f.n((long long)L*(f.fall(c,r)-f.fall(b,r))-(long long)M*(f.fall(b,r)-f.fall(a,r)))!=0);special++;
   }
   const int H=std::gcd(a+1,gap);
   auto neg_removed=[&](){
     assert(H>=2&&p>c+1);
     P Fm(H),dot(H),J(H),U(H,1);Fm[0]=1;
     // Independent derivative of the affine recurrence modulo u^H-1.
     for(int m=1;m<=c;m++){
       P next(H),dnext(H);int inv=f.iv[m+1];
       for(int j=0;j<H;j++)next[j]=f.n((long long)m*Fm[(j+H-1)%H]*inv);
       next[0]=f.n(next[0]+inv);
       for(int j=0;j<H;j++)dnext[j]=f.n(((long long)m*dot[(j+H-1)%H]+next[j]-(j==0))*inv);
       Fm=move(next);dot=move(dnext);
       int wt=m==a?-M:(m==b?L+M:(m==c?-L:0));
       for(int j=0;j<H;j++)J[j]=f.n(J[j]+(long long)wt*dot[j]);
     }
     int bad=(int)f.gcd(U,J).size()-1;assert(bad>=0&&bad<=H-1);return 2*(H-1-bad);
   };
   for(int r=c+1;r<p;r++){
     P B(c+1,1);for(int j=1;j<=c;j++)B[j]=f.n((long long)B[j-1]*(r-j)*f.iv[j]);
     P k=f.elimination(a,b,c,B),A=f.section(a,B,k),D=f.section(b,B,k),E=f.section(c,B,k);
     for(int j=0;j<(int)A.size();j++){D[j]=f.n(D[j]-A[j]);E[j]=f.n(E[j]-A[j]);}
     P common=f.gcd(f.gcd(k,D),E);int deg=(int)common.size()-1;
     if(deg>=2&&r==p-1&&H>=2){int rm=neg_removed();assert(deg>=rm);deg-=rm;neg++;removed+=rm;}
     assert(deg<=1);ordinary++;
   }
   rows++;maxp=max(maxp,p);
 }
 int x;assert(scanf("%d",&x)==EOF);printf("PASS L=%d M=%d rows=%lld special=%lld ordinary=%lld compatibility=%lld cyclotomic=%lld negative=%lld removed=%lld maxp=%d\n",L,M,rows,special,ordinary,compat,cyclo,neg,removed,maxp);
}
