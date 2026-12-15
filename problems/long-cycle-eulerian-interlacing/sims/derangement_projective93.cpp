// Independent exact certificate. No imported checker, floating arithmetic, or root library.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using Z=mpz_class; using V=std::vector<Z>;
struct Br {Z lo, hi;};
static long long calls=0;
static void req(bool b,const char* s){if(!b)throw std::runtime_error(s);}
Z choose(int n,int k){if(k<0||k>n)return 0; Z z; mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
Z powz(Z a,unsigned n){Z z;mpz_pow_ui(z.get_mpz_t(),a.get_mpz_t(),n);return z;}
int sg(const Z&z){return mpz_sgn(z.get_mpz_t());}
// Q_m(y)=y^(m-1) A_m((y-1)/y), hence Q_m=(2y-1)Q_{m-1}+y(y-1)Q'_{m-1}.
V euler_step(const V&p){V a(p.size()+1);for(size_t j=0;j<a.size();j++){
 if(j>0)a[j]+=p[j-1]*(j+1);if(j<p.size())a[j]-=p[j]*(j+1); }return a;}
// Independent coefficient recurrence for [z^n](1-z)^q/(1-qz).
Z f(int n,int q){Z x=1;for(int i=1;i<=n;i++){x*=q;Z b=choose(q,i);x+=(i%2?-b:b);}return x;}
V desc(int n){V fv(n+2);for(int q=1;q<=n+1;q++)fv[q]=f(n,q);V d(n+1);for(int j=0;j<=n;j++)for(int k=0;k<=j;k++){Z c=choose(n+1,k)*fv[j-k+1];d[j]+=(k%2?-c:c);}req(d[0]==0&&d[n]==0,"wrong degree endpoints");for(auto&c:d)req(c>=0,"negative coefficient");while(d.size()>1&&d.back()==0)d.pop_back();return d;}
V literal(int n){std::vector<int> a(n);std::iota(a.begin(),a.end(),0);V v(n);do{bool ok=true;int d=0;for(int i=0;i<n;i++){if(a[i]==i){ok=false;break;}if(i&&a[i-1]>a[i])++d;}if(ok)++v[d];}while(std::next_permutation(a.begin(),a.end()));while(v.size()>1&&v.back()==0)v.pop_back();return v;}
V projective(const V&p){int d=(int)p.size()-1;V a(d+1);for(int k=0;k<=d;k++){for(int j=k;j<=d;j++)a[d-k]+=p[j]*choose(j,k);if(k%2)a[d-k]=-a[d-k];}return a;}
struct Eval{V a;Eval(const V&p,int bits):a(p){int d=(int)a.size()-1;for(int j=0;j<=d;j++)mpz_mul_2exp(a[j].get_mpz_t(),a[j].get_mpz_t(),bits*(d-j));}int operator()(const Z&x)const{++calls;Z v=a.back();for(int j=(int)a.size()-2;j>=0;j--)v=v*x+a[j];return sg(v);}};
int main(int argc,char**argv){int maxn=argc>1?std::stoi(argv[1]):128;const int bits=maxn+64;const Z den=Z(1)<<bits;V Q{1};std::vector<Br> prev;long long roots=0,isolated=0;for(int n=2;n<=maxn;n++){
  const int m=n-1; if(m>1)Q=euler_step(Q); Eval E(Q,bits);V d=desc(n);if(n<=9)req(d==literal(n),"literal mismatch");V p(d.begin()+1,d.end());req(!p.empty()&&p.front()>0&&p.back()>0,"positive ends");int pd=(int)p.size()-1;req(pd==(n%2?n-3:n-2),"parity degree");Eval P(projective(p),bits);
  std::vector<Z> sep{0};for(auto&b:prev)sep.push_back((b.lo+b.hi)/2);sep.push_back(den);std::vector<Br> now;const int deg=(int)Q.size()-1;
  if(deg){req((int)sep.size()==deg+1,"separator count");for(int k=0;k<deg;k++){
   Z lo=sep[k],hi=sep[k+1];int sl=E(lo),sh=E(hi);req(sl*sh==-1,"separator sign failure");
   int ps=sh;if(n%2==0&&n>=6&&k==0)ps=-ps;
   // Refine to relative width <2^-28, additionally require the precise P signs.
   for(;;){Z scale=std::min(lo,Z(den-hi));Z width=hi-lo;
     bool close=(width<<28)<=scale || width<=2;
     if(close&&(n==4 || (P(lo)==ps && P(hi)==ps)))break;
     req(width>1,"dyadic precision or P sign failure");Z mid=(lo+hi)/2;int sm=E(mid);
     if(sm==0){lo=hi=mid;req(n==4||P(mid)==ps,"exact root P sign");break;}
     if(sm==sl)lo=mid;else if(sm==sh)hi=mid;else req(false,"sign logic");
   }
   if(lo==hi)req(E(lo)==0,"exact bracket");else req(E(lo)*E(hi)==-1,"final bracket");
   if(!now.empty())req(now.back().hi<lo,"brackets overlap");now.push_back({lo,hi});++isolated;
  }}
  if(n==2){req(p==V{1},"n2");}
  else if(n==4){req(p==V({4,4,1}),"n4 double");req(Q==V({1,-6,6}),"A3 transformed");}
  else {
    if(n%2==0){Z h=powz(3,(n-2)/2),den0=1+h;req(now[0].hi*den0<den&&den<now[1].lo*den0,"split outside gap");Z value=0;for(auto it=p.rbegin();it!=p.rend();++it)value=value*(-h)+*it;req(value<0,"split sign");req(P(now[0].hi)>0&&P(now[1].lo)>0,"split endpoint sign");roots+=2;}
    for(int k=n%2?0:1;k+1<deg;k++){req(P(now[k].hi)*P(now[k+1].lo)==-1,"gap sign");++roots;}
    req(pd==(n%2?deg-1:deg),"root exhaust degree");
  }
  prev=std::move(now);if(n%16==0||n==maxn)std::cout<<"n="<<n<<" Eulerian brackets="<<isolated<<" P roots="<<roots<<" exact evaluations="<<calls<<std::endl;
 }std::cout<<"PASS independent projective recurrence n=2.."<<maxn<<"; literal n<=9; "<<roots<<" nonexceptional roots; "<<calls<<" exact evaluations\n";
}
