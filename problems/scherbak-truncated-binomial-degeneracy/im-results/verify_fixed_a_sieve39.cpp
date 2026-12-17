// Independent verifier: normalized affine recurrence, full differences, and
// cyclic derivative recurrences, not the generator's binomial/tail formulas.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using namespace std;
using Poly=vector<int>; // ascending
struct Mod {
 int p; uint64_t recip; vector<int> inv,fac,ifac;
 int norm(long long x)const{x%=p;return x<0?x+p:x;}
 int mul(int a,int b)const{uint32_t x=uint32_t(a)*uint32_t(b);uint32_t q=(x*recip)>>32;uint32_t r=x-q*p;return r>=uint32_t(p)?r-p:r;}
 int sub(int a,int b)const{int s=a-b;return s<0?s+p:s;}
 int pow(int x,int n)const{int r=1;while(n){if(n&1)r=norm((long long)r*x);x=norm((long long)x*x);n>>=1;}return r;}
 Mod(int q):p(q),recip((1ULL<<32)/q),inv(q),fac(q,1),ifac(q,1){for(int j=1;j<q;j++){inv[j]=pow(j,q-2);fac[j]=norm((long long)fac[j-1]*j);ifac[j]=norm((long long)ifac[j-1]*inv[j]);}}
 int fall(int m,int r)const{return r>m?0:norm((long long)fac[m]*ifac[m-r]);}
 static void trim(Poly &a){while(!a.empty()&&!a.back())a.pop_back();}
 Poly monic(Poly a)const{trim(a);if(!a.empty()){int k=inv[a.back()];for(int &x:a)x=mul(x,k);}return a;}
 int gcddeg(Poly a,Poly b)const{
   a=monic(move(a));b=monic(move(b));
   while(!b.empty()){
     while(a.size()>=b.size()){
       int k=int(a.size()-b.size()),top=a.back();
       for(int j=0;j<int(b.size());j++)a[k+j]=sub(a[k+j],mul(top,b[j]));
       trim(a);
     }
     Poly r=monic(move(a));a=move(b);b=move(r);
   }
   return int(a.size())-1;
 }
 Poly s(int m,int d)const{Poly a(m);int u=1;for(int j=0;j<m;j++){u=norm((long long)u*(m-j)*inv[d-m+j]);a[j]=u;}return a;}
 Poly diff(Poly a,const Poly &b)const{assert(a.size()>=b.size());for(int j=0;j<int(b.size());j++)a[j]=norm(a[j]-b[j]);return a;}
};
// Compute derivative at d=0 or -1 in F_p[u]/(u^g-1), differentiating
// (d-m) F_m = d - m*u*F_(m-1), with F_0=1.
Poly derivative_combo(const Mod &f,int a,int b,int c,int g,int d){
  Poly R(g),D(g),Ra(g),Rb(g);R[0]=1;
  for(int m=1;m<=c;m++){
    Poly r(g),s(g);int k=f.inv[f.norm(d-m)];
    for(int j=0;j<g;j++){
      int i=(j+g-1)%g;
      r[j]=f.norm((long long)k*((j==0?d:0)-(long long)m*R[i]));
      s[j]=f.norm((long long)k*((j==0?1:0)-r[j]-(long long)m*D[i]));
    }
    R=move(r);D=move(s);if(m==a)Ra=D;if(m==b)Rb=D;
  }
  Poly J(g);for(int j=0;j<g;j++)J[j]=f.norm((long long)(c-b)*(Rb[j]-Ra[j])-(long long)(b-a)*(D[j]-Rb[j]));
  return J;
}
void verify(const Mod &f,int a,int b,int c,long long &ordinary,long long &lift,long long &removed){
 int L=b-a,M=c-b,g=gcd(L,M);
 if(g>2)assert(f.gcddeg(Poly(g,1),derivative_combo(f,a,b,c,g,0))<=1);
 for(int r=1;r<=b;r++){
   int fa=f.fall(a,r),fb=f.fall(b,r),fc=f.fall(c,r);
   if(r<=a&&g>=2){Poly A(L+1),B(M+1);A[L]=1;B[M]=1;A[0]=f.norm(-(long long)fa*f.inv[fb]);B[0]=f.norm(-(long long)fb*f.inv[fc]);assert(f.gcddeg(A,B)<=1);}
   if(r>=2)assert(f.norm((long long)L*(fc-fb)-(long long)M*(fb-fa))!=0);
 }
 for(int d=c+1;d<f.p;d++){
   Poly A=f.s(a,d),B=f.s(b,d),C=f.s(c,d);
   int k=f.gcddeg(f.diff(B,A),f.diff(C,A));ordinary++;
   if(d==f.p-1){int h=gcd(gcd(a+1,b+1),c+1);if(h>1){
     int bad=f.gcddeg(Poly(h,1),derivative_combo(f,a,b,c,h,-1));
     int good=h-1-bad;assert(good>=0);assert(k>=2*good);k-=2*good;lift++;removed+=2*good;
   }}
   assert(k>=0&&k<=1);
 }
}
int main(int argc,char **argv){
 assert(argc==5);const int a=atoi(argv[1]),lo=atoi(argv[2]),hi=atoi(argv[3]),maxp=atoi(argv[4]);
 assert(3<=a&&a<=100&&a<lo&&lo<=hi&&hi<min(24*a*a,240*a)&&maxp<=10000);
 long long rows=0,ordinary=0,lift=0,removed=0;int maxused=0;vector<int> idx(maxp+1,-1);vector<Mod> fs;
 for(int p=lo+2;p<=maxp;p++){bool prime=true;for(int j=2;j*j<=p;j++)if(p%j==0){prime=false;break;}if(prime){idx[p]=int(fs.size());fs.emplace_back(p);}}
 for(int b=lo;b<=hi;b++){
   for(int c=b+1;c<5*(a+b-1);c++){
     int x,y,p,attempt;assert(scanf("%d,%d,%d,%d",&x,&y,&p,&attempt)==4);assert(x==b&&y==c&&p>c&&p<=maxp&&idx[p]>=0&&attempt>=1);
     verify(fs[idx[p]],a,b,c,ordinary,lift,removed);rows++;if(p>maxused)maxused=p;
   }
   if(b%20==0)fprintf(stderr,"verified a=%d b=%d, rows=%lld\n",a,b,rows);
 }
 int x;assert(scanf("%d",&x)==EOF);
 assert(rows==(long long)(hi-lo+1)*(2LL*(lo+hi)+5LL*a-6));
 printf("PASS a=%d rows=%lld ordinary residues=%lld negative lift rows=%lld removed multiplicities=%lld maxp=%d\n",a,rows,ordinary,lift,removed,maxused);
 return 0;
}
