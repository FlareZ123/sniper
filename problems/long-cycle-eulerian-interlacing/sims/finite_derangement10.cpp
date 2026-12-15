// Reuses Agent10 exact projective bisection helpers.
#include <gmpxx.h>
#include <algorithm>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using Z=mpz_class;
using Poly=std::vector<Z>;
struct Interval {Z a,b;};
constexpr unsigned precision=208;
const Z unit=Z(1)<<precision;
unsigned long long checks=0;
void check(bool x,const char* why){if(!x)throw std::runtime_error(why);}
int sign(const Z& x){return mpz_sgn(x.get_mpz_t());}
Z choose(unsigned n,unsigned k){Z a;mpz_bin_uiui(a.get_mpz_t(),n,k);return a;}
Poly homogeneous(const Poly& a){ // y^d * a((y-1)/y), coefficients in y
  const unsigned d=a.size()-1; Poly b(d+1);
  for(unsigned i=0;i<=d;i++)for(unsigned j=0;j<=i;j++){
    Z term=a[i]*choose(i,j);if(j%2)b[d-j]-=term;else b[d-j]+=term;
  }return b;
}
int at(const Poly& p,const Z& a){
  ++checks;if(a==0)return sign(p.front());if(a==unit)return sign(std::accumulate(p.begin(),p.end(),Z(0)));
  const unsigned tz=mpz_scan1(a.get_mpz_t(),0), bits=precision-tz;const Z x=a>>tz;
  Z v=p.back(),w;
  for(unsigned j=1;j<p.size();j++) {v*=x;mpz_mul_2exp(w.get_mpz_t(),p[p.size()-1-j].get_mpz_t(),bits*j);v+=w;}
  return sign(v);
}
Interval bracket(const Poly& p,Z a,Z b){
  int sa=at(p,a),sb=at(p,b);check(sa*sb==-1,"reference endpoints");
  while(true){
    const Z e=std::min(a,Z(unit-b));
    if(e>0 && (b-a)*32768*p.size()<e)return{a,b};
    const Z m=(a+b)/2;check(a<m&&m<b,"precision exhausted");const int sm=at(p,m);
    if(sm==0){Z h=std::min(Z(m-a),Z(b-m));do{h/=2;}while(h>1&&h*65536*p.size()>std::min(m,Z(unit-m)));check(h>0&&at(p,m-h)*at(p,m+h)==-1,"exact root bracket");return{m-h,m+h};}
    if(sm==sa)a=m;else{check(sm==sb,"unexpected sign");b=m;}
  }
}
// Exact alphabet polynomial from (1-z)^q/(1-q*z).
Poly derangement(unsigned n){
  Poly a(n+1);for(unsigned q=1;q<=n+1;q++){
    Z power;mpz_ui_pow_ui(power.get_mpz_t(),q,n);Z f=0;
    for(unsigned j=0;j<=std::min(q,n);j++){Z u=choose(q,j)*power;if(j%2)f-=u;else f+=u;if(j<n)power/=q;}
    a[q-1]=f;
  }
  Poly d(n+1);for(unsigned j=0;j<=n;j++)for(unsigned i=0;i<=j;i++){Z u=choose(n+1,i)*a[j-i];if(i%2)d[j]-=u;else d[j]+=u;}
  for(const auto& x:d)check(x>=0,"negative coefficient");
  check(d[0]==0&&d[1]>0&&d[n]==0,"endpoints");
  check((n%2?d[n-1]==0:d[n-1]==1),"reversed degree");
  if(n%2)check(d[n-2]>0,"odd degree");
  return Poly(d.begin()+1,d.begin()+(n%2?n-1:n));
}
int at_integer(const Poly& p,const Z& t){++checks;Z v=p.back();for(int i=int(p.size())-2;i>=0;i--)v=v*t+p[i];return sign(v);}
int main(int argc,char**argv){try{
  const int N=argc>=2?std::atoi(argv[1]):128;check(N>=9&&N<=128,"range");
  std::vector<Poly> rows(N+1);for(int n=2;n<=N;n++)rows[n]=derangement(n);
  for(int n=2;n<=9;n++){
    std::vector<int> p(n);std::iota(p.begin(),p.end(),0);Poly c(rows[n].size());
    do{bool valid=true;unsigned j=0;for(int a=0;a<n;a++){if(p[a]==a)valid=false;if(a&&p[a-1]>p[a])j++;}if(valid){check(j>=1&&j<=c.size(),"literal degree");c[j-1]++;}}while(std::next_permutation(p.begin(),p.end()));
    check(c==rows[n],"literal mismatch");
  }
  check(rows[2]==Poly{1},"n=2");Poly a{1};std::vector<Interval> old;unsigned odd=0,even=0,gaps=0;
  for(int m=2;m<N;m++){
    Poly b(m);for(int j=0;j<m-1;j++){b[j]+=(j+1)*a[j];b[j+1]+=(m-1-j)*a[j];}a=std::move(b);
    Poly p=homogeneous(a);std::vector<Interval> roots;Z l=0;
    for(auto r:old){roots.push_back(bracket(p,l,r.a));l=r.b;}roots.push_back(bracket(p,l,unit));
    check(roots.size()==a.size()-1,"root count");
    for(unsigned j=0;j<roots.size();j++){check(roots[j].a<roots[j].b&&at(p,roots[j].a)*at(p,roots[j].b)==-1,"bracket");if(j)check(roots[j-1].b<roots[j].a,"disjoint reference roots");}
    old=std::move(roots);const int n=m+1;const auto& row=rows[n];const Poly h=homogeneous(row);
    if(n%2){check(h.size()+1==a.size(),"odd degree relation");for(unsigned j=1;j<old.size();j++){check(at(h,old[j-1].b)*at(h,old[j].a)==-1,"odd gap");gaps++;}odd++;}
    else if(n==4){check(a==Poly{1,4,1}&&row==Poly{4,4,1},"n=4");}
    else {check(h.size()==a.size(),"even degree relation");Z q;mpz_ui_pow_ui(q.get_mpz_t(),3,(m-1)/2);check(old[0].b*(1+q)<unit&&unit<old[1].a*(1+q),"even interior point");check(at(h,old[0].b)>0&&at(h,old[1].a)>0&&at_integer(row,-q)<0,"even double gap");for(unsigned j=2;j<old.size();j++){check(at(h,old[j-1].b)*at(h,old[j].a)==-1,"even single gap");gaps++;}gaps+=2;even++;}
    if(n%10==0||n==N)std::cerr<<"PASS n="<<n<<" signs="<<checks<<"\n";
  }
  std::cout<<"PASS derangement finite bridge; n=2.."<<N<<", odd="<<odd<<", even>=6="<<even<<", certified roots="<<gaps<<", sign checks="<<checks<<"\n";
}catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}}
