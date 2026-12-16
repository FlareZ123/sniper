#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <limits>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <tuple>
#include <vector>
using U=uint64_t; using V=__uint128_t; using I=__int128_t;
std::string str(V n){if(n==0)return "0";std::string s;while(n){s.push_back('0'+n%10);n/=10;}std::reverse(s.begin(),s.end());return s;}
V gcd(V a,V b){while(b){V r=a%b;a=b;b=r;}return a;}
V lcm(V a,V b){return a/gcd(a,b)*b;}
V absI(I x){return x<0?V(-x):V(x);}
std::vector<unsigned> spf,primes;
void init(unsigned N){spf.resize(N+1);for(unsigned i=2;i<=N;i++){if(!spf[i]){spf[i]=i;primes.push_back(i);}for(unsigned p:primes){if(p>spf[i] || (U)p*i>N)break;spf[p*i]=p;}}}
void addfac(std::map<U,int>& f,U n){while(n>1){U p;if(n<spf.size())p=spf[n];else{p=n;for(U q:primes){if(q>n/q)break;if(n%q==0){p=q;break;}}}while(n%p==0){++f[p];n/=p;}}}
std::vector<U> divisors(std::map<U,int> f,U lim=~U(0)){std::vector<U>d{1};for(auto [p,e]:f){size_t z=d.size();U m=1;for(int a=1;a<=e;++a){if(m>lim/p)break;m*=p;for(size_t i=0;i<z;i++)if(d[i]<=lim/m)d.push_back(d[i]*m);}}return d;}
std::array<U,15> Hbound{0,0,0,4,6,9,12,16,21,27,34,42,51,59,68};
std::array<U,15> Pmin{};
U h_min_w(U h){for(U w=4;w<=14;w++)if(h<=Hbound[w])return w;return 99;}
V strip(V n,V D){while(true){V g=gcd(n,D);if(g==1)return n;n/=g;}}
struct Counts{U bases=0,divisors=0,cong=0,axis=0,sieve=0,distinct=0;};
Counts cnt;
// Necessary full prime-power trace AND determinant conditions at the
// order-p frequencies. x=k-l, y=2t, z=x+(sigma-l)=2x-y.
// A non-grid candidate must have every prime power coprime to D in x.
bool axis(V n,V D,V x,V y){
 if(x%n==0)return false; // n|x already proved impossible
 V good=strip(n,D);if(x%good)return false;
 V g1=gcd(n,x),g2=gcd(n,y),g3=gcd(gcd(n,absI(I(2*x)-I(y))),D*D);
 if(lcm(lcm(g1,g2),g3)!=n)return false;
 return true;
}
// Factor n using the provably sufficient small supporting integers, not
// trial division up to sqrt(n). The axis test implies all its primes divide
// x,y,z. In the large-D0 case all primes divide H0*s.
std::map<U,int> get_n_factors(V n,const std::vector<U>& supports){
 std::map<U,int> f,ff;for(U a:supports)if(a>1)addfac(ff,a);
 V rem=n;for(auto [p,e]:ff){(void)e;while(rem%p==0){rem/=p;++f[p];}}
 if(rem!=1){std::cerr<<"factor support inconsistency rem="<<str(rem)<<"\n";std::exit(2);}return f;
}
// Sieve at actual primes, rounded UP, then exact bound from PSD spike.
bool actual_h(U h,const std::map<U,int>& fac){
 std::vector<U>p;for(auto [x,a]:fac){(void)a;if(x==2)return false;p.push_back(x);}U w=p.size();if(w<4||w>14||h>Hbound[w])return false;
 constexpr U Q=1000000;for(U k=1;k<w;k++){U S=0;for(U i=k;i<w;i++)S+=(Q+p[i]-1)/p[i];if(S>=Q)continue;V C=V(w-k+1)<<(k-1);if(V(h-1)*(Q-S)>(C-1)*Q)return false;}
 return true;
}
std::set<std::tuple<U,V,V,V,bool>> survivors;
void test(U h,V D,V n,V c,V q,const std::vector<U>* supports){
 if(n%2==0||D<=h||c==V(h)*(h-1)||q==V(h)*(h-1))return;
 V e=D-h,A=V(h-1)*e,B=V(h)*(e+1);
 if(c*q!=A*B||2*n!=c+q+A+B){std::cerr<<"parameterization inconsistent\n";std::exit(2);}
 ++cnt.cong;
 for(bool xB:{false,true}){
  V x=c+(xB?B:A),y=c+(xB?A:B);
  if(!axis(n,D,x,y))continue;
  ++cnt.axis;
  std::vector<U> sup;
  if(supports)sup=*supports;
  else {assert(x<=~U(0)&&y<=~U(0)&&absI(I(2*x)-I(y))<=~U(0));sup={U(x),U(y),U(absI(I(2*x)-I(y)))};}
  auto fac=get_n_factors(n,sup);++cnt.distinct;
  if(!actual_h(h,fac))continue;
  ++cnt.sieve;
  if(!survivors.emplace(h,D,n,c,xB).second)continue;
  std::cout<<"SURV h="<<h<<" D="<<str(D)<<" n="<<str(n)<<" c="<<str(c)<<" q="<<str(q)<<" xB="<<xB<<" fac=";
  for(auto [p,a]:fac)std::cout<<p<<"^"<<a<<",";
  std::cout<<std::endl;
 }
}
void small(U h){
 U H=h*(h-1),w=h_min_w(h),P=Pmin[w];std::map<U,int> hf;addfac(hf,H);
 for(U g:divisors(hf))for(U d0=1;d0<=H;d0+=2){
  if(std::gcd(d0,H/g)!=1)continue;
  U D=g*d0;if(D<=h)continue;
  U e=D-h;V A=V(h-1)*e,B=V(h)*(e+1),AB=A*B;
  if(AB+1+A+B<2*V(P))continue;
  ++cnt.bases;
  // c<=q, hence c<=sqrt(AB); use AB/c + c + A+B>=2P.
  U cm=0,hi=1;while(V(hi)*hi<=AB&&hi<((U)1<<32))hi*=2;
  U lo=0;while(lo+1<hi){U mid=(lo+hi)/2;if(V(mid)*mid<=AB)lo=mid;else hi=mid;}cm=lo;
  if(2*V(P)>A+B+cm)cm=std::min<V>(cm,AB/(2*V(P)-A-B-cm));
  if(!cm)continue;
  std::map<U,int> fac=hf;addfac(fac,e);addfac(fac,e+1);
  for(U c:divisors(fac,cm)){
    ++cnt.divisors;if(c%d0!=H%d0)continue;V q=AB/c;if(q%d0!=H%d0||V(c)>q)continue;
    V n2=c+q+A+B;if(n2%2)continue;V n=n2/2;if(n<P)continue;
    if(n%d0||V(n)*H%(V(d0)*d0))continue;
    test(h,D,n,c,q,nullptr);
  }
 }
}
void large(U h){
 U H=h*(h-1),w=h_min_w(h),P=Pmin[w];std::map<U,int> hf;addfac(hf,H);
 for(U g:divisors(hf)){
   U M=H*g*g,C=(2*h-1)*g;
   if(V(H)*(M+C)<P)continue;
   for(U u=1;u*u<M;u++){
     U smax=u+(M-1)/u+C;
     // rad(n) divides H*s, so this is a necessary lower bound.
     if(V(H)*smax<P)break;
     ++cnt.bases;
     std::map<U,int> fac=hf;addfac(fac,u+(h-1)*g);addfac(fac,u+h*g);
     U lim=std::min<U>(M-u*u,smax-1); // D0>H implies K<s
     for(U K:divisors(fac,lim)){
       ++cnt.divisors;if((M-K)%u)continue;U v=(M-K)/u;if(v<u||!v)continue;
       U s=u+v+C;if(s%4!=2||V(H)*s<P)continue;
       V num=V(H)*s;if(num%K)continue;V d0=num/K;if(d0<=H||d0%2==0||gcd(d0,H/g)!=1)continue;
       V D=d0*g,n=d0*(s/2);if(n<P)continue;
       V c=H+d0*u,q=H+d0*v;
       std::vector<U> sup{H,s};test(h,D,n,c,q,&sup);
     }
   }
 }
}
int main(int argc,char**argv){
 U maxh=argc>1?std::strtoull(argv[1],nullptr,10):68;
 if(maxh>68)return 2;
 init(68*67*68*67+2);U p=3;Pmin[0]=1;for(U w=1;w<=14;w++){while(spf[p]!=p)p+=2;Pmin[w]=Pmin[w-1]*p;p+=2;}
 for(U h=2;h<=maxh;h++){
  small(h);if(h<=42)large(h);
  std::cerr<<"h="<<h<<" bases="<<cnt.bases<<" div="<<cnt.divisors<<" congr="<<cnt.cong<<" axis="<<cnt.axis<<" sieve="<<cnt.sieve<<" survivors="<<survivors.size()<<std::endl;
 }
 std::cout<<"DONE bases="<<cnt.bases<<" div="<<cnt.divisors<<" congr="<<cnt.cong<<" axis="<<cnt.axis<<" factored="<<cnt.distinct<<" sieve="<<cnt.sieve<<" survivors="<<survivors.size()<<std::endl;
 return survivors.empty()?0:1;
}
