// Agent26: exact finite residue generator for rank-three normalized binomials.
// Mathematical singular-residue tests are from Agent94 and Agent39.
// Fast Barrett field arithmetic, binomial construction and reduced tail gcd.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using P=vector<int>;
struct F {
 int p; uint64_t rec; vector<int> inv;
 explicit F(int q):p(q),rec((1ULL<<32)/q),inv(q) {
  inv[1]=1; for(int i=2;i<p;++i) inv[i]=p-mul(p/i,inv[p%i]);
 }
 int mul(int a,int b) const {uint32_t x=uint32_t(a)*uint32_t(b); uint32_t z=x-uint32_t((uint64_t(x)*rec)>>32)*uint32_t(p);return z>=uint32_t(p)?int(z-p):int(z);}
 int add(int a,int b)const{int s=a+b;return s>=p?s-p:s;}
 int sub(int a,int b)const{int s=a-b;return s<0?s+p:s;}
 int pow(int a,int e)const{int x=1;for(;e;e>>=1,a=mul(a,a))if(e&1)x=mul(x,a);return x;}
 static void trim(P &a){while(!a.empty()&&!a.back())a.pop_back();}
 int gcddeg(P a,P b,bool early=false)const{
  trim(a);trim(b);if(a.size()<b.size())swap(a,b);
  while(!b.empty()){
   if(early&&b.size()<=2)return int(b.size())-1; // upper bound suffices
   const int c=inv[b.back()];
   while(a.size()>=b.size()){
    const size_t sh=a.size()-b.size(); int f=mul(a.back(),c);a.pop_back();
    if(f)for(size_t j=0;j+1<b.size();++j)a[sh+j]=sub(a[sh+j],mul(f,b[j]));
    trim(a);
   }
   swap(a,b);
  }
  return int(a.size())-1;
 }
};
bool prime(int x){if(x<2)return false;for(int i=2;i*i<=x;++i)if(x%i==0)return false;return true;}
bool included(int a,int b,int c){return c<9*b&&c<5*(a+b-1)&&c*(b-a)<5*b*(b-1);}
// Harmonic derivative combination at d=0.  In each exponent class modulo g,
// sum (1-u^{-j})/j over the two intervals, weighted by M and -L.
P zero_combo(const F& f,int a,int b,int c,int g){
 P J(g);int L=b-a,M=c-b;
 for(int j=a+1;j<=c;++j){int x=f.mul(j<=b?M:f.p-L,f.inv[j]);J[0]=f.add(J[0],x);J[(g-j%g)%g]=f.sub(J[(g-j%g)%g],x);}
 return J;
}
// Derivative of F_m(d,u)=R_m(-u) at d=-1, harmonic coefficient formula.
int minus_elim(const F& f,int a,int b,int c){
 int g=gcd(gcd(a+1,b+1),c+1);if(g==1)return 0;
 vector<int> H(c+2);for(int j=1;j<=c+1;++j)H[j]=f.add(H[j-1],f.inv[j]);
 auto dot=[&](int m){P v(g);for(int j=0;j<=m;++j){int x=f.mul(f.inv[m+1],f.sub(f.sub(H[m+1],1),H[j]));v[(m-j)%g]=f.add(v[(m-j)%g],x);}return v;};
 P A=dot(a),B=dot(b),C=dot(c),J(g);for(int j=0;j<g;++j)J[j]=f.sub(f.mul(c-b,f.sub(B[j],A[j])),f.mul(b-a,f.sub(C[j],B[j])));
 int bad=f.gcddeg(P(g,1),J);assert(0<=bad&&bad<g);return 2*(g-1-bad);
}
bool positive(const F& f,int a,int b,int c){
 int L=b-a,M=c-b,g=gcd(L,M);
 if(g>2&&f.gcddeg(P(g,1),zero_combo(f,a,b,c,g),true)>1)return false;
 int A=1,B=1,C=1;
 for(int r=1;r<=b;++r){
  A=r<=a?f.mul(A,a-r+1):0;B=f.mul(B,b-r+1);C=f.mul(C,c-r+1);
  if(r<=a&&g>=2&&f.pow(B,(L+M)/g)==f.mul(f.pow(A,M/g),f.pow(C,L/g)))return false;
  if(r>=2&&f.mul(L,f.sub(C,B))==f.mul(M,f.sub(B,A)))return false;
 }
 return true;
}
int ordinary(const F& f,int a,int b,int c,int d,bool early){
 const int M=c-b;vector<int> B(c+1,1);
 for(int j=1;j<=c;++j)B[j]=f.mul(f.mul(B[j-1],d-j),f.inv[j]);
 int u=f.mul(B[b],f.inv[B[a]]),v=f.mul(B[c],f.inv[B[a]]);
 P A(b),H(a+M);
 for(int j=0;j<b;++j)A[b-1-j]=B[j];
 for(int j=0;j<a;++j){A[a-1-j]=f.sub(A[a-1-j],f.mul(u,B[j]));H[a-1-j]=f.add(H[a-1-j],f.mul(v,B[j]));H[a+M-1-j]=f.sub(H[a+M-1-j],f.mul(u,B[j]));}
 for(int j=b;j<c;++j)H[c-1-j]=f.sub(H[c-1-j],B[j]);
 return f.gcddeg(move(A),move(H),early);
}
bool test(const F& f,int a,int b,int c){
 if(!positive(f,a,b,c))return false;
 for(int d=c+1;d<f.p;++d){
  const bool lift=d==f.p-1&&gcd(gcd(a+1,b+1),c+1)>1;
  int degree=ordinary(f,a,b,c,d,!lift);
  if(lift){int removed=minus_elim(f,a,b,c);assert(degree>=removed);degree-=removed;}
  if(degree>1)return false;
 }
 return true;
}
int main(int argc,char**argv){
 assert(argc==5);int a=atoi(argv[1]),lo=atoi(argv[2]),hi=atoi(argv[3]),cap=atoi(argv[4]);
 assert(15<=a&&a<=100&&a<lo&&lo<=hi&&hi<5*a&&cap<=10000);
 vector<F> fs;for(int p=2;p<=cap;++p)if(prime(p))fs.emplace_back(p);
 long long rows=0,miss=0,attempts=0;int maxp=0,maxtries=0;
 for(int b=lo;b<=hi;++b){int row=0;for(int c=b+1;included(a,b,c);++c){
   bool ok=false;int count=0;
   for(const auto& f:fs)if(f.p>c){++count;++attempts;if(test(f,a,b,c)){cout<<b<<','<<c<<','<<f.p<<','<<count<<'\n';++rows;++row;maxp=max(maxp,f.p);maxtries=max(maxtries,count);ok=true;break;}}
   if(!ok){cerr<<"MISS a="<<a<<" b="<<b<<" c="<<c<<"\n";++miss;}
  }
  if(b%10==0||b==hi)cerr<<"a="<<a<<" b="<<b<<" row="<<row<<" total="<<rows<<" misses="<<miss<<"\n";
 }
 cerr<<"TOTAL a="<<a<<" rows="<<rows<<" misses="<<miss<<" attempts="<<attempts<<" maxp="<<maxp<<" maxtries="<<maxtries<<"\n";return miss?1:0;
}
