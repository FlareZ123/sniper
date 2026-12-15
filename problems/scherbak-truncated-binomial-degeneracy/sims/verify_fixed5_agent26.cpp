// Independent certificate replay for Agent26's fixed-first-index sieve.
// Direct normalized S coefficients, full polynomial differences, monic
// Euclidean algorithm, derivative recurrence at d=0,-1. No Barrett arithmetic.
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using namespace std;
using P=vector<int>;
struct F{
 int p;vector<int> inv,fac,ifac;
 explicit F(int q):p(q),inv(q),fac(q,1),ifac(q,1){
  for(int j=1;j<q;++j){inv[j]=power(j,q-2);fac[j]=norm((long long)fac[j-1]*j);ifac[j]=norm((long long)ifac[j-1]*inv[j]);}
 }
 int norm(long long x)const{x%=p;return x<0?x+p:x;}
 int power(int a,int e)const{int r=1;while(e){if(e&1)r=norm((long long)r*a);a=norm((long long)a*a);e/=2;}return r;}
 int fall(int m,int r)const{return r>m?0:norm((long long)fac[m]*ifac[m-r]);}
 static void trim(P& a){while(!a.empty()&&!a.back())a.pop_back();}
 P monic(P a)const{trim(a);if(!a.empty()){int u=inv[a.back()];for(int& x:a)x=norm((long long)x*u);}return a;}
 int gcddeg(P a,P b)const{
  a=monic(move(a));b=monic(move(b));
  while(!b.empty()){
   if(a.size()<b.size())swap(a,b);
   while(a.size()>=b.size()){
    size_t sh=a.size()-b.size();int u=a.back();
    for(size_t j=0;j<b.size();++j)a[sh+j]=norm((long long)a[sh+j]-(long long)u*b[j]);
    trim(a);
   }
   a=monic(move(a));swap(a,b);
  }
  return int(a.size())-1;
 }
 P S(int m,int d)const{P a(m);int r=1;for(int j=0;j<m;++j){r=norm((long long)r*(m-j)*inv[d-m+j]);a[j]=r;}return a;}
 P diff(P a,const P& b)const{assert(a.size()>=b.size());for(size_t j=0;j<b.size();++j)a[j]=norm(a[j]-b[j]);return a;}
};
// Compute F_m and dF_m/dd in F_p[u]/(u^g-1), from the exact recurrence
// (d-m)F_m=d-m*u*F_(m-1).
P derivative(const F& f,int a,int b,int c,int g,int d){
 P R(g),D(g),A(g),B(g);R[0]=1;
 for(int m=1;m<=c;++m){P S(g),E(g);int u=f.inv[f.norm(d-m)];assert(u);
  for(int j=0;j<g;++j){int k=(j+g-1)%g;S[j]=f.norm((long long)u*((j?0:d)-(long long)m*R[k]));E[j]=f.norm((long long)u*((j?0:1)-S[j]-(long long)m*D[k]));}
  R=move(S);D=move(E);if(m==a)A=D;if(m==b)B=D;
 }
 P J(g);for(int j=0;j<g;++j)J[j]=f.norm((long long)(c-b)*(B[j]-A[j])-(long long)(b-a)*(D[j]-B[j]));return J;
}
void verify(const F& f,int a,int b,int c,long long& ordinary,long long& lifted,long long& removed){
 int L=b-a,M=c-b,g=gcd(L,M);
 if(g>2)assert(f.gcddeg(P(g,1),derivative(f,a,b,c,g,0))<=1);
 for(int r=1;r<=b;++r){int A=f.fall(a,r),B=f.fall(b,r),C=f.fall(c,r);
  if(r<=a&&g>=2){P X(L+1),Y(M+1);X[L]=Y[M]=1;X[0]=f.norm(-(long long)A*f.inv[B]);Y[0]=f.norm(-(long long)B*f.inv[C]);assert(f.gcddeg(move(X),move(Y))<=1);}
  if(r>=2)assert(f.norm((long long)L*(C-B)-(long long)M*(B-A))!=0);
 }
 for(int d=c+1;d<f.p;++d){++ordinary;P A=f.S(a,d),B=f.S(b,d),C=f.S(c,d);int k=f.gcddeg(f.diff(B,A),f.diff(C,A));
  if(d==f.p-1){int h=gcd(gcd(a+1,b+1),c+1);if(h>1){++lifted;int elim=2*(h-1-f.gcddeg(P(h,1),derivative(f,a,b,c,h,-1)));assert(elim>=0&&k>=elim);k-=elim;removed+=elim;}}
  assert(k>=0&&k<=1);
 }
}
bool prime(int x){if(x<2)return false;for(int i=2;i*i<=x;++i)if(x%i==0)return false;return true;}
int main(int argc,char**argv){
 assert(argc==4);int a=atoi(argv[1]),lo=atoi(argv[2]),hi=atoi(argv[3]);assert(15<=a&&a<=100&&a<lo&&lo<=hi&&hi<5*a);
 vector<F> fs;vector<int> idx(10001,-1);for(int p=2;p<=10000;++p)if(prime(p)){idx[p]=int(fs.size());fs.emplace_back(p);}
 long long rows=0,ordinary=0,lift=0,removed=0;int maxp=0;
 for(int b=lo;b<=hi;++b){int last=min(9*b,5*(a+b-1))-1;for(int c=b+1;c<=last;++c){if(c*(b-a)>=5*b*(b-1))break;
   int x,y,p,attempt;assert(scanf("%d,%d,%d,%d",&x,&y,&p,&attempt)==4);assert(x==b&&y==c&&p>c&&p<=10000&&idx[p]>=0&&attempt>=1);
   verify(fs[idx[p]],a,b,c,ordinary,lift,removed);++rows;if(p>maxp)maxp=p;
  }
 }
 int extra;assert(scanf("%d",&extra)==EOF);
 printf("PASS a=%d rows=%lld ordinary=%lld lifted=%lld removed=%lld maxp=%d\n",a,rows,ordinary,lift,removed,maxp);
}
