// Exact finite endpoint certificate after the linear-tail theorem.
// g++ -O3 -std=c++17 rowlinear77.cpp -lgmpxx -lgmp -o rowlinear77
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <utility>
#include <vector>
using Z=mpz_class; using Q=mpq_class; using Vec=std::vector<Z>;
Z binom(unsigned n,unsigned k){Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
Z powz(unsigned n,unsigned k){Z z;mpz_ui_pow_ui(z.get_mpz_t(),n,k);return z;}
Vec shift(const Vec&a,int k){Vec c(a.size()+1);for(size_t i=0;i<a.size();++i){c[i]+=a[i]*k;c[i+1]+=a[i];}return c;}
std::pair<Vec,Z> divshift(const Vec&a,int k){Vec c(a.size()-1);c.back()=a.back();for(int i=(int)c.size()-2;i>=0;--i)c[i]=a[i+1]-k*c[i+1];return {c,a[0]-k*c[0]};}
struct Data{Vec quotient,main;Z rem,den;};
struct Checker {
 int b; Vec P;std::vector<Data> poles;std::map<int,std::vector<Q>> vcache;std::map<int,std::pair<Vec,Z>> zero;
 std::vector<std::vector<Z>> choose;
 Checker(int B):b(B),P{Z(1)},poles(8*B+1),choose(B+1){
  for(int i=1;i<b;++i)P=shift(P,i);
  for(int k=0;k<=8*b;++k){auto [q,h]=divshift(P,k);Data d;d.quotient=q;d.rem=h;d.den=powz(k,b+1);d.main.resize(b+1);d.main[b]=1;for(int j=b-1;j>=0;--j)d.main[j]=-k*d.main[j+1];poles[k]=d;}
  for(int i=0;i<=b;++i){choose[i].resize(i+1);for(int j=0;j<=i;++j)choose[i][j]=binom(i,j);}
 }
 const std::vector<Q>& v(int s){auto it=vcache.find(s);if(it!=vcache.end())return it->second;
  // U_i=(i-1)! V_i; U_(i+1)=(t P_i^monic + i(i+1) U_i)/(s+i+1).
  Vec p{Z(1)};std::vector<Q> u{Q(1,s+1)};
  for(int i=1;i<b;++i){std::vector<Q> next(i+1);for(int j=0;j<i;++j){next[j]+=u[j]*(i*(i+1));next[j+1]+=p[j];}for(auto& x:next){x/=s+i+1;x.canonicalize();}u=next;p=shift(p,i);}
  return vcache.emplace(s,std::move(u)).first->second;
 }
 const std::pair<Vec,Z>& zeromain(int K){auto it=zero.find(K);if(it!=zero.end())return it->second;Vec main(b+1);for(int j=0;j<=b;++j)main[j]=binom(b+1,j+1)*powz(K,b-j);return zero.emplace(K,std::make_pair(main,powz(K,b+1))).first->second;}
 bool check(int r,int s,bool report=false){
  int R=std::max(r,s),m=std::min(r,s),K=std::max(R,b+1)-1,q=r+s,n=q+1;
  assert(m<=8*b);Z C=binom(q+b,b-1),B=binom(q,s),W=C*B;const auto& U=v(s);Vec f(b+1);
  Q a0(s,r+1),mu(r*s,q),a1(n,b);a0.canonicalize();mu.canonicalize();a1.canonicalize();a1-=a0;a0-=mu;
  for(int j=0;j<=b;++j){Q x=0;if(j<b)x+=P[j]*a0+n*U[j];if(j)x+=P[j-1]*a1-n*U[j-1];x*=W;x.canonicalize();assert(x.get_den()==1);f[j]=x.get_num();}
  Z a=C*(r*s);
  for(int k=0;k<m;++k){const auto& d=poles[k];for(int j=0;j<(int)d.quotient.size();++j)mpz_addmul(f[j].get_mpz_t(),a.get_mpz_t(),d.quotient[j].get_mpz_t());
   if(d.rem!=0){Z h=a*d.rem;if(h<0)h=-h;Z cnt;const Vec* main; if(k==0){const auto& z=zeromain(K);cnt=h/z.second;main=&z.first;}else{cnt=h/d.den;main=&d.main;}for(int j=0;j<=b;++j)mpz_submul(f[j].get_mpz_t(),cnt.get_mpz_t(),(*main)[j].get_mpz_t());}
   if(k+1<m){a*= (r-1-k)*(s-1-k);unsigned den=(k+1)*(k+1);assert(mpz_divisible_ui_p(a.get_mpz_t(),den));mpz_divexact_ui(a.get_mpz_t(),a.get_mpz_t(),den);}
  }
  if(report){for(const auto& x:f)std::cout<<x<<" ";std::cout<<"\n";}
  // If f_floor has this reserve, fractional-to-integer residue rounding and the endpoint conductor succeed.
  Z margin=Z(b*(K-1))+m*(powz(2,b+1)+(b+1));Z threshold=margin*powz(K,b);
  Vec g(b+1);Z power=1;for(int j=0;j<=b;++j){g[j]=f[j]*power;power*=K;}
  for(int i=0;i<=b;++i){Z z=0;for(int j=0;j<=i;++j){if((i-j)%2)mpz_submul(z.get_mpz_t(),g[j].get_mpz_t(),choose[b-j][i-j].get_mpz_t());else mpz_addmul(z.get_mpz_t(),g[j].get_mpz_t(),choose[b-j][i-j].get_mpz_t());}if(z<threshold)return false;}
  return true;
 }
};
int main(int argc,char**argv){
 assert(argc>=2);int b=std::stoi(argv[1]);assert(b>=5&&b<=256);Checker C(b);if(argc==4){bool ok=C.check(std::stoi(argv[2]),std::stoi(argv[3]),true);std::cout<<(ok?"RESERVE PASS":"RESERVE MISS")<<"\n";return 0;}long long total=0,bad=0;
 // s<=b is already covered by the short-arm theorem for b<=32.
 // Here test the explicit superset of every remaining both-arm case s>b.
 for(int r=b;r<8*b;++r){
  int stop=8*b; // exclusive upper bound for central square
  if(r+1<2*b){int d=r+1-b;int tail=(4*b*(r+1)+d-1)/d;stop=std::max(stop,tail);}
  for(int s=b+1;s<stop;++s){
   ++total;if(!C.check(r,s)){++bad;std::cout<<"MISS "<<b<<" "<<r<<" "<<s<<"\n";}
  }
 }
 std::cout<<"END "<<b<<" "<<total<<" "<<bad<<"\n";
}
