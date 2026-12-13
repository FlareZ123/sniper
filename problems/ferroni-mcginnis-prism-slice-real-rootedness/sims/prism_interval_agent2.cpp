// Independent exact finite phase-sign verifier for fixed k=7 or 8.
// g++ -O3 -std=c++17 prism_interval.cpp -lgmpxx -lgmp -o phase
// ./phase 8 16 399
// Floating point proposes rational sample locations only.  All sign arithmetic
// is exact integer outward-rounded dyadic ball arithmetic in Z[w]/(w^a+1).
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using Z=mpz_class;using I=__int128_t;using U=__uint128_t;
using ll=long long;using Key=std::pair<int,int>;
const int P=53,MAX=8;const ll DEN=1000000;
void req(bool p,const char *s){if(!p)throw std::runtime_error(s);}
I absI(I x){return x<0?-x:x;}
int bits(I x){U a=absI(x);int n=0;while(a>>64){n+=64;a>>=64;}return n+(a?64-__builtin_clzll((unsigned long long)a):0);}
// All coefficients share exponent e and absolute error bound r.
struct Ball{int a,e;std::array<ll,MAX> m{};ll r;};
// Normalize a vector whose true coordinates lie within radius r of x[i].
Ball normalize(int a,int e,const std::array<I,MAX>&x,I r){
 req(0<=r,"negative radius");I mx=r;for(int i=0;i<a;++i)mx=std::max(mx,absI(x[i]));
 int sh=bits(mx)-P; if(mx==0)return Ball{a,0,{},0};
 Ball b{a,e+sh,{},0};
 if(sh>0){req(sh<125,"normalization shift");I D=I(1)<<sh;
  for(int i=0;i<a;++i)b.m[i]=ll(x[i]/D); // truncation error <1
  b.r=ll((r+D-1)/D+1);
 }else{req(-sh<125,"normalization left shift");I D=I(1)<<(-sh);for(int i=0;i<a;++i)b.m[i]=ll(x[i]*D);b.r=ll(r*D);}
 for(int i=0;i<a;++i)req(absI(b.m[i])<=(I(1)<<P),"mantissa range");
 req(b.r<=(1LL<<P)+1,"radius range");return b;
}
Ball scalar(ll m,ll r,int e){std::array<I,MAX>x{};x[0]=m;return normalize(1,e,x,r);}
Ball mul(const Ball&A,const Ball&B){
 req(A.a==B.a,"dimension mismatch");const int a=A.a;std::array<I,MAX>x{};
 I normA=0,normB=0;
 for(int i=0;i<a;++i){normA+=absI(A.m[i]);normB+=absI(B.m[i]);for(int j=0;j<a;++j){int k=i+j;I t=I(A.m[i])*B.m[j];if(k>=a)x[k-a]-=t;else x[k]+=t;}}
 // Each output coefficient uses each input coefficient exactly once. 
 I r=normA*B.r+normB*A.r+I(a)*A.r*B.r;
 return normalize(a,A.e+B.e,x,r);
}
Ball power(Ball A,int n){Ball R{A.a,0,{},0};R.m[0]=1;while(n){if(n&1)R=mul(R,A);n>>=1;if(n)A=mul(A,A);}return R;}
Z powz(const Z&x,int n){Z t;mpz_pow_ui(t.get_mpz_t(),x.get_mpz_t(),n);return t;}
Z powui(unsigned long x,int n){Z t;mpz_ui_pow_ui(t.get_mpz_t(),x,n);return t;}
// Compute floor(2^(-e) (X/Y)^(i/a)) exactly: take the integer a-th root
// of floor(X^i 2^(-a e)/Y^i).  Floor commutes with the outer floor root.
ll root_floor(const Z&X,const Z&Y,int i,int a,int e){Z num=powz(X,i),den=powz(Y,i);int sh=-a*e;if(sh>=0)mpz_mul_2exp(num.get_mpz_t(),num.get_mpz_t(),sh);else mpz_mul_2exp(den.get_mpz_t(),den.get_mpz_t(),-sh);
 Z q=num/den,rt;mpz_root(rt.get_mpz_t(),q.get_mpz_t(),a);req(rt.fits_slong_p(),"root floor overflow");ll r=rt.get_si();req(0<=r&&r<=(1LL<<P),"root mantissa range");return r;}
// Choose a safely conservative common exponent for (X/Y)^(i/a).
// If X/Y<1, the largest coefficient of A_a is 1, so choose i=0.
int root_exp(const Z&X,const Z&Y,int i,int a){Z num=powz(X,i),den=powz(Y,i);int diff=int(mpz_sizeinbase(num.get_mpz_t(),2))-int(mpz_sizeinbase(den.get_mpz_t(),2));
 // log2(num/den)<diff+1. C++ truncation adjusted to mathematical ceiling.
 int t=diff+1;int ce=t/a+(t%a>0);return ce-P;}
Ball radius_power(const Z&X,const Z&Y,int i,int a){if(i==0)return scalar(1,0,0);int e=root_exp(X,Y,i,a);return scalar(root_floor(X,Y,i,a,e),1,e);}
Ball section_power(const Z&X,const Z&Y,int a,int n){int e=root_exp(X,Y,X>Y?a-1:0,a);std::array<I,MAX> v{};for(int i=0;i<a;++i)v[i]=root_floor(X,Y,i,a,e);return power(normalize(a,e,v,1),n);}
Ball section(const Ball&A,const Z&X,const Z&Y,int j,ll bin){int a=A.a,i=(a-j%a)%a;int sign=((i+j)/a)%2?-1:1;Ball b=scalar(sign*A.m[i],A.r,A.e);b=mul(b,radius_power(X,Y,j,a));return mul(b,scalar(bin,0,0));}
// Convert a scalar interval to a coarser scale. Even shifts beyond all
// mantissa bits are handled without undefined integer shifts.
std::pair<ll,ll> align(const Ball&b,int e){int sh=e-b.e;req(sh>=0,"alignment");if(sh==0)return {b.m[0],b.r};if(sh>=62)return {0,(b.m[0]||b.r)?2:0};I D=I(1)<<sh;return {ll(I(b.m[0])/D),ll((I(b.r)+D-1)/D+1)};}
ll choose(int n,int j){if(j<0||j>n)return 0;Z t;mpz_bin_uiui(t.get_mpz_t(),n,j);req(t.fits_slong_p(),"choose overflow");return t.get_si();}
std::vector<Key> keys(int k){std::vector<Key> v{{k,0}};for(int a=1;a<k;++a)for(int j=1;j<=k-a;++j)v.emplace_back(a,j);return v;}
// Directly enumerate ALL sorted (k-1)-samples and their literal subsets;
// deduplicate rows.  Independent of the high-capacity vertex reduction.
std::vector<std::vector<int>> rows(int k,const std::vector<Key>&keys){
 int r=k-1,S=1;for(int j=0;j<=r;++j)S=std::lcm(S,int(choose(r,j)));
 std::set<std::vector<int>> out;std::vector<int> c(r,1);
 while(true){std::vector<int> row(keys.size());
  for(int mask=0;mask<(1<<r);++mask){int s=0,j=0;for(int i=0;i<r;++i)if(mask>>i&1){s+=c[i];++j;}if(s>=k)continue;
   auto it=std::find(keys.begin(),keys.end(),Key{k-s,j});req(it!=keys.end(),"type missing");row[it-keys.begin()]+=(j%2?-1:1)*S/int(choose(r,j));}
  int norm=0;for(int x:row)norm+=std::abs(x);req(norm<=k*S,"row norm");out.insert(row);
  int i=r-1;while(i>=0&&c[i]==k)--i;if(i<0)break;++c[i];for(int j=i+1;j<r;++j)c[j]=c[i];
 }
 return {out.begin(),out.end()};}
// all rows can be expensive; use exact high-capacity vertex compression only
// after direct enumeration? For k<=8, direct rows are small enough.
int main(int argc,char**argv){req(argc==4,"usage k first last");int k=std::stoi(argv[1]),first=std::stoi(argv[2]),last=std::stoi(argv[3]);req((k==7||k==8)&&first>=2*k&&first<=last&&last<=500,"range");auto K=keys(k);auto W=rows(k,K);std::cout<<"k="<<k<<" direct rows="<<W.size()<<" keys="<<K.size()<<std::endl;
 const long double pi=acosl(-1.0L);Z Y=powui(DEN,k);uint64_t ns=0,ni=0;long double minrel=1;
 // sparse rows avoid work on zero coefficients.
 std::vector<std::vector<std::pair<int,int>>> sparse;for(auto&w:W){std::vector<std::pair<int,int>>s;for(int i=0;i<int(w.size());++i)if(w[i])s.emplace_back(i,w[i]);sparse.push_back(std::move(s));}
 for(int n=first;n<=last;++n){int d=(k-1)*n/k;std::vector<ll> bin(k);for(int j=0;j<k;++j)bin[j]=choose(n,j);long prev=0;
  for(int l=1;l<d;++l){long double phi=l*pi/n;ll p=llroundl(DEN*sinl(phi)/sinl(phi+pi/k));req(p>prev,"samples unordered");prev=p;Z X=powui(p,k);std::array<Ball,MAX+1>A;for(int a=1;a<=k;++a)A[a]=section_power(X,Y,a,n);
   std::vector<Ball>V;int e=std::numeric_limits<int>::min();for(auto [a,j]:K){Ball b=section(A[a],X,Y,j,bin[j]);if(l%2)b.m[0]=-b.m[0];V.push_back(b);e=std::max(e,b.e);}
   std::vector<std::pair<ll,ll>>Q;for(auto&b:V)Q.push_back(align(b,e));
   for(auto&w:sparse){I center=0,err=0;for(auto [i,z]:w){center+=I(z)*Q[i].first;err+=I(std::abs(z))*Q[i].second;}if(center<=err){std::cerr<<"FAIL k="<<k<<" n="<<n<<" l="<<l<<" p="<<p<<" relative center/error="<<(long double)center/(err?err:1)<<std::endl;return 1;}minrel=std::min(minrel,(long double)(center-err)/(center+err));++ni;}
   ++ns;
  }
  if(n%20==0||n==last)std::cout<<"through "<<n<<" samples="<<ns<<" signs="<<ni<<" minrel="<<minrel<<std::endl;
 }
 std::cout<<"PASS k="<<k<<" n="<<first<<".."<<last<<" samples="<<ns<<" inequalities="<<ni<<std::endl;
}
