// Fixed-a finite prime residue certificates, adapted from the a=3 solver.
// Exact Barrett reduction: 0<=x<p^2<2^32, floor(x*floor(2^32/p)/2^32)
// is floor(x/p) or one less, so one conditional subtraction suffices.
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <numeric>
#include <vector>
using namespace std;
using P=vector<int>;
struct Field {
  int p; uint64_t recip; vector<int> inv;
  explicit Field(int prime):p(prime),recip((1ULL<<32)/p),inv(p){inv[1]=1;for(int i=2;i<p;i++)inv[i]=p-(long long)(p/i)*inv[p%i]%p;}
  int add(int a,int b)const{int s=a+b;return s>=p?s-p:s;}
  int sub(int a,int b)const{int s=a-b;return s<0?s+p:s;}
  int mul(int a,int b)const{uint32_t x=uint32_t(a)*uint32_t(b);uint32_t q=(x*recip)>>32;uint32_t r=x-q*p;return r>=uint32_t(p)?r-p:r;}
  int pow(int a,int n)const{int v=1;for(;n;n/=2,a=mul(a,a))if(n%2)v=mul(v,a);return v;}
  static void trim(P &a){while(!a.empty()&&!a.back())a.pop_back();}
  P rem(P a,const P &b)const{assert(!b.empty());const int k=inv[b.back()];while(a.size()>=b.size()){int offset=int(a.size()-b.size()),f=mul(a.back(),k);a.pop_back();if(f)for(int j=0;j<int(b.size())-1;j++)a[offset+j]=sub(a[offset+j],mul(f,b[j]));trim(a);}return a;}
  int gcddeg(P a,P b)const{trim(a);trim(b);while(!b.empty()){P r=rem(move(a),b);a=move(b);b=move(r);}return int(a.size())-1;}
};
// A94's special nonnegative residues, with exact bounds using even gcd degree.
int positive(const Field &f,int a,int b,int c){
  int L=b-a,M=c-b,g=gcd(L,M),p=f.p;
  if(g>2){P C(g);for(int j=a+1;j<=c;j++){int w=f.mul(j<=b?M:p-L,f.inv[j]);C[0]=f.add(C[0],w);int k=(g-j%g)%g;C[k]=f.sub(C[k],w);}if(f.gcddeg(P(g,1),C)>=2)return 0;}
  int fa=1,fb=1,fc=1;
  for(int r=1;r<=b;r++){
    fa=r<=a?f.mul(fa,a-r+1):0;fb=f.mul(fb,b-r+1);fc=f.mul(fc,c-r+1);
    if(g>=2&&r<=a&&f.pow(fb,(L+M)/g)==f.mul(f.pow(fa,M/g),f.pow(fc,L/g)))return r;
    if(r>=2&&f.mul(L,f.sub(fc,fb))==f.mul(M,f.sub(fb,fa)))return r;
  }
  return -1;
}
// Exact ordinary-residue modular gcd. Reduce the second difference using
// the first equality and the iterated affine recurrence over the last gap.
int ordinary(const Field &f,int a,int b,int c,int r){
  int M=c-b;vector<int>B(c+1,1);for(int j=1;j<=c;j++)B[j]=f.mul(f.mul(B[j-1],r-j),f.inv[j]);
  assert(B[a]&&B[b]&&B[c]);P A(b);for(int j=0;j<b;j++)A[b-1-j]=B[j];
  int u=f.mul(B[b],f.inv[B[a]]),v=f.mul(B[c],f.inv[B[a]]);
  for(int j=0;j<a;j++)A[a-1-j]=f.sub(A[a-1-j],f.mul(u,B[j]));
  P H(a+M);for(int j=0;j<a;j++){
    H[a-1-j]=f.add(H[a-1-j],f.mul(v,B[j]));
    H[a+M-1-j]=f.sub(H[a+M-1-j],f.mul(u,B[j]));
  }
  for(int j=b;j<c;j++)H[c-1-j]=f.sub(H[c-1-j],B[j]);
  return f.gcddeg(move(A),move(H));
}
// At d=-1, eliminate each double root with z^g=1,z!=1 where the
// first-d derivative combination J=M(D_b-D_a)-L(D_c-D_b) is nonzero.
// Direct harmonic coefficient formula for D_m, reduced mod z^g-1.
int eliminated_minus_one(const Field &f,int a,int b,int c){
  const int g=gcd(gcd(a+1,b+1),c+1);if(g==1)return 0;
  vector<int> h(c+2);for(int i=1;i<=c+1;i++)h[i]=f.add(h[i-1],f.inv[i]);
  auto dot=[&](int m){P d(g);for(int j=0;j<=m;j++){
    int v=f.mul(f.inv[m+1],f.sub(f.sub(h[m+1],1),h[j]));
    d[(m-j)%g]=f.add(d[(m-j)%g],v);
  }return d;};
  P A=dot(a),B=dot(b),C=dot(c),J(g);int L=b-a,M=c-b;
  for(int j=0;j<g;j++)J[j]=f.sub(f.mul(M,f.sub(B[j],A[j])),f.mul(L,f.sub(C[j],B[j])));
  int bad=f.gcddeg(P(g,1),J);assert(bad>=0&&bad<=g-1);
  return 2*(g-1-bad);
}
bool prime(int n){if(n<2)return false;for(int j=2;j*j<=n;j++)if(n%j==0)return false;return true;}
int test(const Field &f,int a,int b,int c){int bad=positive(f,a,b,c);if(bad>=0)return bad;
  for(int r=c+1;r<f.p;r++){
    int deg=ordinary(f,a,b,c,r);
    if(r==f.p-1){int elim=eliminated_minus_one(f,a,b,c);assert(deg>=elim);deg-=elim;}
    if(deg>=2)return r;
  }return -1;
}
int main(int argc,char **argv){
 assert(argc==5); const int a=atoi(argv[1]),lo=atoi(argv[2]),hi=atoi(argv[3]),maxp=atoi(argv[4]);
 assert(3<=a&&a<=100&&a<lo&&lo<=hi&&hi<min(24*a*a,240*a)&&maxp<=10000);
 vector<Field> fs;for(int p=2;p<=maxp;p++)if(prime(p)&&p>lo+1)fs.emplace_back(p);
 int ok=0,miss=0,maxused=0,maxt=0;long long tries=0;
 for(int b=lo;b<=hi;b++){
   int row=0,missrow=0;
   for(int c=b+1;c<5*(a+b-1);c++){
     bool found=false;int attempt=0,firstbad=-1,lastbad=-1;
     for(const auto &f:fs)if(f.p>c){attempt++;tries++;int bad=test(f,a,b,c);if(attempt==1)firstbad=bad;lastbad=bad;if(bad==-1){printf("%d,%d,%d,%d\n",b,c,f.p,attempt);ok++;row++;maxused=max(maxused,f.p);maxt=max(maxt,attempt);found=true;break;}}
     if(!found){miss++;missrow++;fprintf(stderr,"MISS b=%d c=%d attempts=%d firstbad=%d lastbad=%d\n",b,c,attempt,firstbad,lastbad);}
   }
   fprintf(stderr,"b=%d closed=%d missed=%d cumulative=%d maxp=%d maxtries=%d\n",b,row,missrow,ok,maxused,maxt);
 }
 fprintf(stderr,"TOTAL a=%d closed=%d missed=%d attempts=%lld maxp=%d maxtries=%d\n",a,ok,miss,tries,maxused,maxt);return miss?1:0;
}
