// Search-only integer factorization accelerator (not a primality certificate).
// GMP for probable-prime screening and inverses; 2-limb Montgomery ECM.
// g++ -O3 -march=native -std=c++17 factor42.cpp -lgmp -lgmpxx -o factor42
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>
using L=uint64_t;using U=__uint128_t;
U parse(const std::string&s){U n=0;for(char c:s){if(c<'0'||c>'9')throw std::runtime_error("not integer");if(n>(~U(0)-(c-'0'))/10)throw std::runtime_error("overflow");n=n*10+c-'0';}return n;}
std::string str(U n){if(!n)return "0";std::string s;while(n){s+=char('0'+n%10);n/=10;}std::reverse(s.begin(),s.end());return s;}
mpz_class z(U n){std::array<L,2>a{L(n),L(n>>64)};mpz_class x;mpz_import(x.get_mpz_t(),2,-1,sizeof(L),0,0,a.data());return x;}
U fromz(const mpz_class&x){std::array<L,2>a{0,0};size_t count=0;if(mpz_sizeinbase(x.get_mpz_t(),2)>128)throw std::runtime_error("mpz overflow");mpz_export(a.data(),&count,-1,sizeof(L),0,0,x.get_mpz_t());return U(a[0])+(U(a[1])<<64);}
U gcd(U a,U b){while(b){U c=a%b;a=b;b=c;}return a;}
struct Mod{
 U n,r2,one;L n0,n1,ni;
 explicit Mod(U m):n(m),n0(L(m)),n1(L(m>>64)),ni(1){if(!(m&1)||m>=U(1)<<127)throw std::runtime_error("modulus domain");for(int i=0;i<6;++i)ni*=2-n0*ni;ni=-ni;r2=1;for(int i=0;i<256;++i)r2=add(r2,r2);one=mul(1,r2);}
 inline U add(U a,U b)const{U c=a+b;return c>=n?c-n:c;}
 inline U sub(U a,U b)const{return a>=b?a-b:n-(b-a);}
 inline U mul(U a,U b)const{
   L a0=a,a1=a>>64,b0=b,b1=b>>64;
   U p=U(a0)*b0;L t0=p;U q=U(a0)*b1+(p>>64);L t1=q,t2=q>>64;
   p=U(a1)*b0+t1;t1=p;q=U(a1)*b1+t2+(p>>64);t2=q;L t3=q>>64;
   L m=t0*ni; p=U(m)*n0+t0; q=U(m)*n1+t1+(p>>64);t1=q; p=U(t2)+(q>>64);t2=p;t3+=L(p>>64);
   m=t1*ni;p=U(m)*n0+t1;q=U(m)*n1+t2+(p>>64);t2=q;p=U(t3)+(q>>64);t3=p;
   U out=(U(t3)<<64)|t2;return out>=n?out-n:out;
 }
 inline U sq(U a)const{return mul(a,a);}
 inline U enc(U a)const{return mul(a%n,r2);}
 inline U dec(U a)const{return mul(a,1);}
 U pow(U a,L k)const{U r=one;while(k){if(k&1)r=mul(r,a);k>>=1;if(k)a=sq(a);}return r;}
};
struct Pt{U x,z;};
struct Curve{const Mod&m;U a24;Pt dbl(Pt a)const{U p=m.sq(m.add(a.x,a.z)),q=m.sq(m.sub(a.x,a.z)),r=m.sub(p,q);return {m.mul(p,q),m.mul(r,m.add(q,m.mul(a24,r)))};}
 Pt add(Pt a,Pt b,Pt d)const{U p=m.mul(m.sub(a.x,a.z),m.add(b.x,b.z)),q=m.mul(m.add(a.x,a.z),m.sub(b.x,b.z));return {m.mul(d.z,m.sq(m.add(p,q))),m.mul(d.x,m.sq(m.sub(p,q)))};}
 Pt mul(Pt a,L k)const{if(!k)return {m.one,0};if(k==1)return a;Pt l=a,r=dbl(a);for(int i=62-__builtin_clzll(k);i>=0;--i){Pt s=add(l,r,a);if((k>>i)&1){l=s;r=dbl(r);}else{r=s;l=dbl(l);}}return l;}
};
std::vector<int> primes;
void initprime(int hi){std::vector<bool> a(hi+1,true);a[0]=a[1]=false;for(int p=2;p<=hi;++p)if(a[p]){primes.push_back(p);if(p<=hi/p)for(int j=p*p;j<=hi;j+=p)a[j]=false;}}
struct Plan{int b1,b2,D;std::vector<L> pows;std::vector<std::vector<int>> deltas;Plan(int a,int b):b1(a),b2(b){D=std::min(int(std::sqrt(b2)),b1/2-1);for(int p:primes){if(p>b1)break;L k=p;while(k<=L(b1)/p)k*=p;pows.push_back(k);}auto it=std::upper_bound(primes.begin(),primes.end(),b1);for(int r=b1+2*D;r<b2+2*D;r+=4*D){std::vector<int> d;while(it!=primes.end()&&*it<r+2*D&&*it<=b2){d.push_back(std::abs(*it-r)/2);++it;}std::sort(d.begin(),d.end());d.erase(std::unique(d.begin(),d.end()),d.end());deltas.push_back(std::move(d));}}};
L next(L&seed){L z=(seed+=0x9e3779b97f4a7c15ULL);z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31);}
U ecm(const Mod&m,const Plan&p,L&seed){
 U s=m.enc(6+next(seed)%1000000000ULL),u=m.sub(m.sq(s),m.enc(5)),v=m.mul(m.enc(4),s),u3=m.mul(m.sq(u),u),v3=m.mul(m.sq(v),v),w=m.sub(v,u);
 U den=m.mul(m.enc(16),m.mul(u3,v)),g=gcd(den,m.n);if(g!=1)return g==m.n?0:g;
 mpz_class dz=z(m.dec(den)),nz=z(m.n),iz;if(!mpz_invert(iz.get_mpz_t(),dz.get_mpz_t(),nz.get_mpz_t()))return 0;
 U a24=m.mul(m.mul(m.mul(m.sq(w),w),m.add(m.mul(m.enc(3),u),v)),m.enc(fromz(iz)));
 Curve c{m,a24};Pt Q{u3,v3};for(L k:p.pows)Q=c.mul(Q,k);g=gcd(Q.z,m.n);if(g!=1)return g==m.n?0:g;
 std::vector<Pt>S(p.D);std::vector<U>beta(p.D);S[0]=Q;Pt Q2=c.dbl(Q);S[1]=c.add(Q2,Q,Q);for(int d=2;d<p.D;++d)S[d]=c.add(S[d-1],Q2,S[d-2]);for(int d=0;d<p.D;++d)beta[d]=m.mul(S[d].x,S[d].z);
 Pt W=c.mul(Q,4*p.D),T=c.mul(Q,p.b1-2*p.D),R=c.mul(Q,p.b1+2*p.D);U acc=m.one;int j=0;
 for(const auto&ds:p.deltas){U alpha=m.mul(R.x,R.z);for(int d:ds){U f=m.add(m.sub(m.mul(m.sub(R.x,S[d].x),m.add(R.z,S[d].z)),alpha),beta[d]);acc=m.mul(acc,f);}Pt old=R;R=c.add(R,W,T);T=old;
  if(++j%32==0){g=gcd(acc,m.n);if(g!=1)return g==m.n?0:g;acc=m.one;}}
 g=gcd(acc,m.n);return g!=1&&g!=m.n?g:0;
}
U rho(const Mod&m,L&seed,L limit){U y=m.enc(2+next(seed)%1000000000ULL),c=m.enc(1+next(seed)%1000000000ULL),x=0,ys=0,g=1;L r=1,used=0;auto f=[&](U a){return m.add(m.sq(a),c);};while(g==1&&used<limit){x=y;for(L i=0;i<r;++i)y=f(y);used+=r;for(L k=0;k<r&&g==1;k+=128){ys=y;U a=m.one;for(L j=0;j<std::min<L>(128,r-k);++j){y=f(y);a=m.mul(a,m.sub(x,y));}g=gcd(a,m.n);}if(r>limit/2)break;r*=2;}if(g==m.n){for(L i=0;i<128;++i){ys=f(ys);g=gcd(m.sub(x,ys),m.n);if(g!=1)break;}}return g>1&&g<m.n?g:0;}
std::vector<Plan> plans;
int effort=1;
bool split(U n,std::vector<U>&out,L&seed){if(n==1)return true;for(int p:primes){if(p>1000)break;while(n%p==0){out.push_back(p);n/=p;}}if(n==1)return true;mpz_class nz=z(n);if(mpz_probab_prime_p(nz.get_mpz_t(),20)){out.push_back(n);return true;}if(n>=U(1)<<127)return false;
 Mod m(n);U g=0;
 // A cheap Pollard p-1 step, followed by bounded Brent rho and ECM.
 U a=m.enc(2);for(L k:plans[0].pows)a=m.pow(a,k);g=gcd(m.sub(a,m.one),n);if(g==n)g=0;if(g==1)g=0;
 if(!g)g=rho(m,seed,n<U(1)<<76?262144:32768);
 const int count[4]={8,18,40,90};for(size_t i=0;i<plans.size()&&!g;++i){for(int j=0;j<count[i]*effort&&!g;++j)g=ecm(m,plans[i],seed);}
 if(!g)return false;if(n%g||g==1||g==n)throw std::runtime_error("invalid factor");return split(g,out,seed)&&split(n/g,out,seed);
}
int main(int argc,char**argv){try{if(argc>=2)effort=std::stoi(argv[1]);if(effort<1||effort>100)throw std::runtime_error("effort");initprime(1200000);plans.emplace_back(800,50000);plans.emplace_back(2500,150000);plans.emplace_back(8000,500000);plans.emplace_back(16000,1200000);std::string line;while(std::cin>>line){U n=parse(line);if(n<2)throw std::runtime_error("n<2");L seed=L(n)^L(n>>64);std::vector<U>out;if(!split(n,out,seed)){std::cout<<line<<": UNRESOLVED\n"<<std::flush;continue;}std::sort(out.begin(),out.end());U q=n;for(U f:out){if(q%f)throw std::runtime_error("factor product");q/=f;}if(q!=1)throw std::runtime_error("factor product incomplete");std::cout<<line<<":";for(U f:out)std::cout<<" "<<str(f);std::cout<<"\n"<<std::flush;}}
catch(const std::exception&e){std::cerr<<e.what()<<"\n";return 1;}}
