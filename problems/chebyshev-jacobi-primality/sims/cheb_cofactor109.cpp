// Exact unlimited-largest-prime cofactor certificate.
// g++ -O3 -std=c++17 cheb_semiprime109.cpp -lgmpxx -lgmp -o cheb_semiprime109
#include <gmpxx.h>
#include <cstdint>
#include <iostream>
#include <vector>
#include <utility>
#include <cassert>
#include <algorithm>
#include <numeric>
#include <functional>
using U=unsigned long; using W=__uint128_t; using Z=mpz_class;
using R=std::pair<Z,Z>; using P=std::pair<R,R>;
std::vector<U> primes;
void sieve(U B){std::vector<bool> a(B+1,true);a[0]=a[1]=false;for(U i=2;i<=B;++i)if(a[i]){primes.push_back(i);if(i<=B/i)for(U j=i*i;j<=B;j+=i)a[j]=false;}}
U mul(U a,U b,U p){return (W)a*b%p;}
U pw(U a,U n,U p){U b=1;for(;n;n>>=1,a=mul(a,a,p))if(n&1)b=mul(a,b,p);return b;}
int leg(long a,U p){U x=pw((a%(long)p+p)%p,(p-1)/2,p);return x==1?1:x==p-1?-1:0;}
U sqrtp(U a,U p){assert(leg(a,p)==1);if(p%4==3)return pw(a,(p+1)/4,p);U q=p-1,s=0;while(q%2==0){++s;q/=2;}U z=2;while(leg(z,p)!=-1)++z;U c=pw(z,q,p),t=pw(a,q,p),r=pw(a,(q+1)/2,p),m=s;while(t!=1){U i=1,b=mul(t,t,p);while(b!=1){b=mul(b,b,p);++i;}assert(i<m);b=pw(c,1UL<<(m-i-1),p);r=mul(r,b,p);c=mul(b,b,p);t=mul(t,c,p);m=i;}assert(mul(r,r,p)==a%p);return r;}
U T(U n,U x,U p){U a=1,b=x;if(!n)return a;for(int i=63-__builtin_clzl(n);i>=0;--i){U d=(2*mul(a,b,p)+p-x)%p;if(n>>i&1){a=d;b=(2*mul(b,b,p)+p-1)%p;}else{a=(2*mul(a,a,p)+p-1)%p;b=d;}}return a;}
std::vector<U> pf(U n){std::vector<U> a;for(U q:primes){if(q>n/q)break;if(n%q==0){a.push_back(q);while(n%q==0)n/=q;}}if(n>1)a.push_back(n);return a;}
U order(U x,U p,U d){assert(T(d,x,p)==1);for(U q:pf(d))while(d%q==0&&T(d/q,x,p)==1)d/=q;return d;}
R reduce(R x,const Z& mod){if(mod!=0){x.first%=mod;x.second%=mod;if(x.first<0)x.first+=mod;if(x.second<0)x.second+=mod;}return x;}
R dbl(const R& a,const R& b,const R& x,U c,const Z& mod){return reduce({2*(a.first*b.first+c*a.second*b.second)-x.first,2*(a.first*b.second+a.second*b.first)-x.second},mod);}
P pairT(U n,U c,const Z& mod=0){if(!n)return {{1,0},{1,1}};auto [a,b]=pairT(n/2,c,mod);R ab=dbl(a,b,{1,1},c,mod);if(n&1)return {ab,dbl(b,b,{1,0},c,mod)};return {dbl(a,a,{1,0},c,mod),ab};}
U first_c(const Z& n,U c){for(U a:primes){if(a<3)continue;if(a>c)break;Z z=a;if(mpz_jacobi(z.get_mpz_t(),n.get_mpz_t())==-1)return a;}return 0;}

struct Local {int sign=0;U d=0;std::vector<U> swaps;};
Local make_local(U c,U p){int s=leg(c,p);if(s==0)return {};if(s==-1){int eps=leg((long)c*((long)c-4),p);assert(eps);U d=p*p-eps;Z mod=p;auto one=[&](U n){return pairT(n,c,mod).first==R{1,0};};assert(one(d));for(U q:pf(d))while(d%q==0&&one(d/q))d/=q;return {s,d,{}};}
if(p%4!=1||leg(4-(long)c,p)!=1)return {};
U r=sqrtp(c%p,p),x=(1+r)%p,y=(1+p-r)%p;int a=leg((long)mul(x,x,p)-1,p),b=leg((long)mul(y,y,p)-1,p);assert(a!=0&&a==b);U d=order(x,p,p-a);if(d!=order(y,p,p-a))return {};
std::vector<U> v;for(U m=1;m<d;++m){U s2=mul(m,m,d);if((s2==1||s2==d-1)&&T(m,x,p)==y&&T(m,y,p)==x)v.push_back(m);}if(v.empty())return {};return {s,d,v};}
U inverse(U a,U m){Z z=a,mod=m,r;assert(mpz_invert(r.get_mpz_t(),z.get_mpz_t(),mod.get_mpz_t()));return r.get_ui();}
// Generalized CRT: a simultaneous solution exists iff some choice of
// residues is pairwise compatible modulo the gcd of their moduli.
bool compatible(const std::vector<std::pair<U,std::vector<U>>>& cs){std::vector<U> chosen;std::function<bool(size_t)> go=[&](size_t k){if(k==cs.size())return true;for(U r:cs[k].second){bool ok=true;for(size_t j=0;j<k;++j){U g=std::gcd(cs[k].first,cs[j].first);if(r%g!=chosen[j]%g){ok=false;break;}}if(ok){chosen.push_back(r);if(go(k+1))return true;chosen.pop_back();}}return false;};return go(0);}
int main(int argc,char** argv){assert(argc==5);U L=std::stoul(argv[1]),C=std::stoul(argv[2]),B=std::stoul(argv[3]),minc=std::stoul(argv[4]);assert(B>=L+1&&B>=C&&sizeof(U)==8);sieve(B);U all=0,all_tested=0,all_unresolved=0,all_pass=0,all_hits=0,all_factor=0,maxq=0,maxbits=0,all_compat=0;
std::vector<U> spf(L+1);for(U p:primes){if(p>L)break;for(U i=p;i<=L;i+=p)if(!spf[i])spf[i]=p;}
for(U c:primes){if(c<3||c<minc)continue;if(c>C)break;std::vector<Local> loc(L+1);std::vector<U> maxpow(L+1);for(U p:primes){if(p<3)continue;if(p>L)break;loc[p]=make_local(c,p);if(!loc[p].sign)continue;maxpow[p]=p;while(maxpow[p]<=L/p){U pp=maxpow[p]*p;R v=pairT(p,c,Z(pp)).first;if(v!=R{1,loc[p].sign==1?Z(1):Z(pp-1)})break;maxpow[p]=pp;}}
U considered=0,tested=0,unresolved=0,pass=0,hits=0,factors=0,pre=0;
for(U m=3;m<=L;m+=2){++considered;U a=m,maxp=0;int sm=1;bool ok=true;std::vector<std::pair<U,std::vector<U>>> constraints;
while(a>1){U p=spf[a],pe=1,e=0;assert(p>=3);do{a/=p;pe*=p;++e;}while(a%p==0);maxp=p;const Local& lp=loc[p];if(!lp.sign||pe>maxpow[p]){ok=false;break;}if(e%2)sm*=lp.sign;
U d=lp.d,k=m/pe;if(std::gcd(k,d)!=1){ok=false;break;}U inv=inverse(k%d,d);std::vector<U> residues;if(lp.sign==1)residues=lp.swaps;else{U t=(e%2?1:p)%d;residues={t,(d-t)%d};}for(U& r:residues)r=mul(r,inv,d);constraints.push_back({d,residues});}
if(!ok)continue;++pre;if(!compatible(constraints))continue;++tested;
R v=pairT(m,c).first;Z aa=v.first-1,bb=v.second-sm;Z g;mpz_gcd(g.get_mpz_t(),aa.get_mpz_t(),bb.get_mpz_t());assert(g>0);maxbits=std::max(maxbits,(U)mpz_sizeinbase(g.get_mpz_t(),2));
auto check=[&](U q){if(q<=maxp)return;++factors;maxq=std::max(maxq,q);if(leg(c,q)!=-sm)return;Z n=Z(m)*q;assert(mpz_fits_ulong_p(n.get_mpz_t()));R w=pairT(n.get_ui(),c,n).first;if(w.first==1&&w.second==n-1){++pass;U d=first_c(n,c);std::cout<<"congruence c="<<c<<" m="<<m<<" q="<<q<<" n="<<n<<" least_c="<<d<<"\n";if(d==c)++hits;}};
for(U q:primes){if(g==1)break;Z q2=Z(q)*q;if(q2>g){assert(mpz_fits_ulong_p(g.get_mpz_t()));check(g.get_ui());g=1;break;}if(mpz_divisible_ui_p(g.get_mpz_t(),q)){check(q);do{mpz_divexact_ui(g.get_mpz_t(),g.get_mpz_t(),q);}while(mpz_divisible_ui_p(g.get_mpz_t(),q));}}
if(g!=1){Z bound=Z(B)*B;if(g<=bound){assert(mpz_fits_ulong_p(g.get_mpz_t()));check(g.get_ui());}else{++unresolved;std::cout<<"unresolved "<<c<<" "<<m<<" "<<g<<"\n";}}}
all+=considered;all_compat+=pre;all_tested+=tested;all_unresolved+=unresolved;all_pass+=pass;all_hits+=hits;all_factor+=factors;std::cout<<"c="<<c<<" considered="<<considered<<" local="<<pre<<" tested="<<tested<<" larger_factors="<<factors<<" unresolved="<<unresolved<<" congruences="<<pass<<" least_hits="<<hits<<std::endl;}
std::cout<<"TOTAL considered="<<all<<" local="<<all_compat<<" tested="<<all_tested<<" larger_factors="<<all_factor<<" unresolved="<<all_unresolved<<" congruences="<<all_pass<<" least_hits="<<all_hits<<" maxq="<<maxq<<" maxbits="<<maxbits<<std::endl;return all_unresolved||all_hits?1:0;}
