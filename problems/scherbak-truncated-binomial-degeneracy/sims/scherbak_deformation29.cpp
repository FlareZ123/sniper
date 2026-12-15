// Independent first-order deformation sieve for Scherbak normalized triples.
// All arithmetic is exact in F_p. The proof of the divided-difference lemma
// is in the Agent29 review, not inferred from the finite checks.
// Usage: ./deformation a b_lo b_hi c_multiplier max_prime [min_last_gap]
// Range: b_lo <= b <= b_hi, b+min_last_gap <= c < c_multiplier*(a+b-1).
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;
using P=vector<int>; // ascending coefficients
int p; vector<int> inv;
int norm(int x){x%=p;return x<0?x+p:x;}
int plusm(int a,int b){int x=a+b;return x>=p?x-p:x;}
int minusm(int a,int b){int x=a-b;return x<0?x+p:x;}
int times(int a,int b){return int(int64_t(a)*b%p);}
int power(int a,int n){int z=1;for(;n;n/=2,a=times(a,a))if(n%2)z=times(z,a);return z;}
void setp(int q){p=q;inv.assign(p,0);inv[1]=1;for(int i=2;i<p;++i)inv[i]=p-times(p/i,inv[p%i]);}
struct D{int v,e;}; // value and D-derivative
D add(D x,D y){return {plusm(x.v,y.v),plusm(x.e,y.e)};}
D sub(D x,D y){return {minusm(x.v,y.v),minusm(x.e,y.e)};}
D mul(D x,D y){return {times(x.v,y.v),plusm(times(x.v,y.e),times(x.e,y.v))};}
D scale(int x,D y){return {times(x,y.v),times(x,y.e)};}
void trim(P& x){while(!x.empty()&&x.back()==0)x.pop_back();}
P difference(P a,const P& b){a.resize(max(a.size(),b.size()),0);for(size_t i=0;i<b.size();++i)a[i]=minusm(a[i],b[i]);trim(a);return a;}
P product(const P& a,const P& b){if(a.empty()||b.empty())return {};P z(a.size()+b.size()-1,0);for(size_t i=0;i<a.size();++i)if(a[i])for(size_t j=0;j<b.size();++j)if(b[j])z[i+j]=plusm(z[i+j],times(a[i],b[j]));trim(z);return z;}
pair<P,P> divide(P a,const P& b){assert(!b.empty());trim(a);P q(a.size()>=b.size()?a.size()-b.size()+1:0,0);int z=inv[b.back()];while(a.size()>=b.size()){size_t k=a.size()-b.size();int f=times(a.back(),z);q[k]=f;for(size_t j=0;j+1<b.size();++j)a[k+j]=minusm(a[k+j],times(f,b[j]));a.pop_back();trim(a);}trim(q);return {q,a};}
P mod(P a,const P& b){return divide(move(a),b).second;}
P gcdp(P a,P b){trim(a);trim(b);while(!b.empty()){P r=mod(move(a),b);a=move(b);b=move(r);}if(!a.empty()){int z=inv[a.back()];for(int& x:a)x=times(x,z);}return a;}
int degree(const P& a){return int(a.size())-1;}
P binomPoly(int e,int k){P f(e+1,0);f[0]=minusm(0,k);f[e]=1;return f;}
P alternatingGeometric(int n){P f(n);for(int j=0;j<n;++j)f[j]=(j%2?p-1:1);return f;}
struct Data {
 int a,b,c; vector<D> C; D rab{1,0},rbc{1,0};
 Data(int aa,int bb,int cc,int r):a(aa),b(bb),c(cc),C(c+1){
  C[0]={1,0};
  for(int j=1;j<=c;++j){D f{times(norm(r-j),inv[j]),inv[j]};C[j]=mul(C[j-1],f);if(j>a&&j<=b)rab=mul(rab,f);if(j>b)rbc=mul(rbc,f);}
 }
 D evalP(int m,int t)const{D z{0,0};for(int j=0;j<m;++j)z=add(scale(t,z),C[j]);return z;}
 D evalA(int t)const{return sub(evalP(b,t),mul(rab,evalP(a,t)));}
 D evalB(int t)const{return sub(evalP(c,t),mul(rbc,evalP(b,t)));}
 pair<P,P> coeff(int m,int l,D ratio)const{P v(m),e(m);for(int j=0;j<m;++j){D z=C[m-1-j];if(j<l)z=sub(z,mul(ratio,C[l-1-j]));v[j]=z.v;e[j]=z.e;}trim(v);trim(e);return {v,e};}
 pair<P,P> A()const{return coeff(b,a,rab);}
 pair<P,P> B()const{return coeff(c,b,rbc);}
};
uint64_t total_positive=0,total_ordinary=0,total_zero=0,total_negative=0;
bool lift(const Data& d,const P& H){
 auto [A,Ad]=d.A();auto [B,Bd]=d.B();
 P G=gcdp(A,B);
 auto [U,ra]=divide(A,H);auto [V,rb]=divide(B,H);
 if(!ra.empty()||!rb.empty())throw logic_error("claimed exact divisor failed in reduction");
 // N=(V*A(D,t)-U*B(D,t))/(D-r). At D=r, N=V*A_d-U*B_d.
 // Work modulo G to keep derivative products small.
 if(degree(G)<=1)return true;
 P N=difference(product(mod(V,G),mod(Ad,G)),product(mod(U,G),mod(Bd,G)));
 return degree(gcdp(G,mod(move(N),G)))<=1;
}
bool positive(const Data& d,int r){
 int a=d.a,b=d.b,c=d.c,L=b-a,M=c-b;
 ++total_positive;
 if(r>b){
  // B(r,t)=t^(c-r)(t+1)^(r-1); only these roots can occur.
  return d.evalA(p-1).v!=0&&(r==c||d.evalA(0).v!=0);
 }
 // H=t^k(t+1)^(r-1), exact common divisor.
 int k=(r<=a?a-r:b-r);
 // A/H and B/H are the exact sparse polynomials described below.
 auto W=[&](int t){
  int tl=power(t,L),tm=power(t,M);
  int U=r<=a?minusm(tl,d.rab.v):1;
  int V=times(r<=a?tl:1,minusm(tm,d.rbc.v));
  return minusm(times(V,d.evalA(t).e),times(U,d.evalB(t).e));
 };
 if(k>0&&W(0)==0)return false;
 if(r>1&&W(p-1)==0)return false;
 if(r<=a){
  // The remaining quotient gcd divides the two binomials. Both
  // have nonzero constant coefficient, since p>c and r<=a.
  if(d.rab.v==0||d.rbc.v==0)throw logic_error("unexpected zero ratio");
  if(degree(gcdp(binomPoly(L,d.rab.v),binomPoly(M,d.rbc.v)))>1)return false;
 }
 return true;
}
bool check(int a,int b,int c,int q){
 setp(q);int g=std::gcd(b-a,c-b);
 P H=alternatingGeometric(g);H.insert(H.begin(),a,0);
 ++total_zero;
 if(!lift(Data(a,b,c,0),H))return false;
 // Positive exceptional residues: evaluate exact sparse quotient
 // derivative at 0,-1; this is algebraic elimination, not valuation sampling.
 for(int r=1;r<=a;++r)if(!positive(Data(a,b,c,r),r))return false;
 // Ordinary residues and the exact -1 specialization.
 int gn=std::gcd(a+1,std::gcd(b+1,c+1));
 for(int r=c+1;r<p;++r){
  if(r==p-1&&gn>1){++total_negative;P K=alternatingGeometric(gn);if(!lift(Data(a,b,c,-1),product(K,K)))return false;}
  else{++total_ordinary;Data d(a,b,c,r);if(degree(gcdp(d.A().first,d.B().first))>1)return false;}
 }
 for(int r=a+1;r<=c;++r)if(!positive(Data(a,b,c,r),r))return false;
 return true;
}
bool prime(int x){if(x<2)return false;for(int j=2;j<=x/j;++j)if(x%j==0)return false;return true;}
int main(int argc,char** argv){
 if(argc<6||argc>7){cerr<<"usage: deformation a b_lo b_hi c_multiplier max_prime [min_last_gap]\n";return 2;}
 int a=atoi(argv[1]),lo=atoi(argv[2]),hi=atoi(argv[3]),mult=atoi(argv[4]),cap=atoi(argv[5]),gap=argc==7?atoi(argv[6]):2;
 if(a<1||lo<=a||hi<lo||mult<2||cap<2||cap>100000||gap<1)return 2;
 vector<int> primes;for(int q=2;q<=cap;++q)if(prime(q))primes.push_back(q);
 int count=0,miss=0,attempts=0,maxp=0,extra=0;uint64_t hash=14695981039346656037ull;
 for(int b=lo;b<=hi;++b){
  int row=0;
  for(int c=b+gap;c<mult*(a+b-1);++c){
   bool ok=false;
   for(int q:primes)if(q>c){++attempts;if(check(a,b,c,q)){ok=true;++count;++row;maxp=max(maxp,q);if(c-b<4)++extra;
    cout<<a<<','<<b<<','<<c<<','<<q<<'\n';
    for(int x:{a,b,c,q}){hash^=uint64_t(x);hash*=1099511628211ull;}break;}}
   if(!ok){cerr<<"MISS "<<a<<','<<b<<','<<c<<'\n';++miss;}
  }
  cerr<<"row "<<b<<" closed="<<row<<" cumulative="<<count<<" misses="<<miss<<" maxp="<<maxp<<'\n';
 }
 cerr<<"TOTAL a="<<a<<" b="<<lo<<".."<<hi<<" closed="<<count<<" extra_gap2or3="<<extra<<" missed="<<miss<<" attempts="<<attempts<<" maxp="<<maxp<<" hash="<<hex<<hash<<dec<<" checks_positive="<<total_positive<<" checks_ordinary="<<total_ordinary<<" checks_zero="<<total_zero<<" checks_negative="<<total_negative<<'\n';
 return miss?1:0;
}
