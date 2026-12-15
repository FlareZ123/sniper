// Independent exact finite Eulerian/long-cycle interlacing certificate.
// Direct primitive-word subtraction, multiset-product DP, homogeneous
// dyadic evaluation and root bracketing using the Eulerian recurrence.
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
std::vector<std::vector<Poly>> long_rows(int N){
  std::vector<std::vector<Poly>> rows(N+1);
  for(int n=3;n<=N;n++)rows[n].assign(std::max(3,n/2+1)-2,Poly(n+1));
  for(int q=1;q<=N+1;q++){
    // q^j=sum_{d|j} d M_d(q). Subtract primitive words of proper periods.
    Poly words(N+1), necklaces(N+1);Z power=1;
    for(int j=1;j<=N;j++){
      power*=q;Z primitive=power;
      for(int d=1;d<j;d++)if(j%d==0)primitive-=words[d];
      check(primitive>=0&&mpz_divisible_ui_p(primitive.get_mpz_t(),j),"primitive necklace divisibility");
      words[j]=primitive;necklaces[j]=primitive/j;
    }
    Poly f(N+1);f[0]=1;
    for(int k=N;k>=3;k--){
      // Product of multisets of k-necklaces. binomial(M+r-1,r).
      Poly g=f;Z c=1;
      for(int r=1;r*k<=N;r++){
        c*=necklaces[k]+r-1;check(mpz_divisible_ui_p(c.get_mpz_t(),r),"multiset divisibility");c/=r;
        if(c==0)break;
        for(int i=0;i+r*k<=N;i++)if(f[i]!=0)mpz_addmul(g[i+r*k].get_mpz_t(),f[i].get_mpz_t(),c.get_mpz_t());
      }
      f=std::move(g);
      for(int n=k;n<=N;n++)if(k<=std::max(3,n/2+1)&&q<=n+1)rows[n][k-3][q-1]=f[n];
    }
  }
  for(int n=3;n<=N;n++)for(auto& row:rows[n]){
    Poly d(n+1);for(int j=0;j<=n;j++)for(int i=0;i<=j;i++){Z u=choose(n+1,i)*row[j-i];if(i%2)d[j]-=u;else d[j]+=u;}
    check(d[0]==0&&d[n-1]==0&&d[n]==0&&d[1]>0&&d[n-2]>0,"degree");
    for(auto& u:d)check(u>=0,"negative coefficient");row.assign(d.begin()+1,d.begin()+n-1);
  }
  // Literal definition check, independently counting permutation and orbit lengths.
  for(int n=3;n<=std::min(N,9);n++){
    std::vector<int> p(n);std::iota(p.begin(),p.end(),0);std::vector<Poly> c(n+1,Poly(n-2));
    do{int k=n,j=0;for(int a=0;a<n;a++){int u=p[a],m=1;while(u!=a){u=p[u];m++;}k=std::min(k,m);if(a&&p[a-1]>p[a])j++;}if(k>=3){check(j>=1&&j<=n-2,"literal extremes");for(int l=3;l<=k;l++)c[l][j-1]++;}}while(std::next_permutation(p.begin(),p.end()));
    for(int k=3;k<=n;k++)check(c[k]==rows[n][std::min(k-3,int(rows[n].size())-1)],"literal mismatch");
  }
  return rows;
}
int main(int argc,char** argv){try{
  const int N=argc>=2?std::atoi(argv[1]):128;check(N>=5&&N<=128,"range");
  auto rows=long_rows(N);Poly a{1};std::vector<Interval> old;unsigned long long reps=0,labels=0;
  int start=2; if(argc==3){std::ifstream in(argv[2]);check(bool(in),"resume checkpoint");int n,sz;in>>n>>sz>>reps>>labels>>checks;check(n>=5&&n<N&&sz==n-2,"resume shape");start=n;a.assign(sz+1,0);old.assign(sz,Interval{});for(auto& x:a)in>>x;for(auto& r:old)in>>r.a>>r.b;check(bool(in),"resume data");}
  for(int m=start;m<N;m++){
    Poly b(m);for(int j=0;j<m-1;j++){b[j]+=(j+1)*a[j];b[j+1]+=(m-1-j)*a[j];}a=std::move(b);
    Poly p=homogeneous(a);std::vector<Interval> roots;Z l=0;
    for(auto r:old){roots.push_back(bracket(p,l,r.a));l=r.b;}roots.push_back(bracket(p,l,unit));
    check(roots.size()==a.size()-1,"root count");
    for(unsigned j=0;j<roots.size();j++){check(roots[j].a<roots[j].b&&at(p,roots[j].a)*at(p,roots[j].b)==-1,"bracket verification");if(j)check(roots[j-1].b<roots[j].a,"disjoint reference roots");}
    old=std::move(roots);const int n=m+1;
    if(n==5){check(a==Poly{1,11,11,1}&&rows[n][0]==Poly{6,12,6},"exception");continue;}
    for(const auto& row:rows[n]){
      const Poly h=homogeneous(row);check(h.size()+1==a.size(),"degree relation");
      for(unsigned j=1;j<old.size();j++)check(at(h,old[j-1].b)*at(h,old[j].a)==-1,"gap sign failure");
      ++reps;
    }
    labels+=n-2;
    if(n==N){std::ofstream out("eulerian-review10.checkpoint");out<<n<<" "<<old.size()<<" "<<reps<<" "<<labels<<" "<<checks<<"\n";for(auto& x:a)out<<x<<" ";out<<"\n";for(auto& r:old)out<<r.a<<" "<<r.b<<"\n";}
    if(n%10==0||n==N)std::cerr<<"PASS n="<<n<<" signs="<<checks<<"\n";
  }
  std::cout<<"PASS exact independent multiset bridge; n=3.."<<N<<", exception n=5; represented rows="<<reps<<", cutoff labels="<<labels<<", sign checks="<<checks<<"\n";
}catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}}
