// Exact segmented Pillai support-neighborhood census. GMP integers throughout all identities.
// Compile: g++ -O3 -std=c++17 extension_fast.cpp -lgmpxx -lgmp -o extension_fast
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
using Z=mpz_class; using U=unsigned long; using I=__int128_t; using W=__uint128_t;
static_assert(sizeof(U)==8);
static Z floorq(const Z&a,const Z&b){assert(b>0);Z z;mpz_fdiv_q(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return z;}
static Z ceilq(const Z&a,const Z&b){assert(b>0);Z z;mpz_cdiv_q(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return z;}
static Z mod(const Z&a,const Z&b){assert(b>0);Z z;mpz_mod(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return z;}
static U modui(const Z&a,U b){assert(b>0);return mpz_fdiv_ui(a.get_mpz_t(),b);}
static bool gcd1(const Z&a,const Z&b){Z g;mpz_gcd(g.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return g==1;}
static Z inv(const Z&a,const Z&b){Z z;assert(b>1);if(!mpz_invert(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t()))throw std::runtime_error("inverse");return z;}
static U asU(const Z&a){if(a<0||!mpz_fits_ulong_p(a.get_mpz_t()))throw std::runtime_error("prefix exceeds uint64; INCOMPLETE");return a.get_ui();}
static U mulmod(U a,U b,U m){return (W)a*b%m;}
static U invui(U a,U m){assert(m>1);I x=1,y=0;U b=m;a%=m;while(b){U q=a/b,r=a%b;a=b;b=r;I z=x-(I)q*y;x=y;y=z;}if(a!=1)throw std::runtime_error("small inverse");x%=I(m);if(x<0)x+=m;return U(x);}
static U isqrtU(U n){U lo=0,hi=std::min<U>(n,4294967295UL);while(lo<hi){U x=lo+(hi-lo+1)/2;if(x<=n/x)lo=x;else hi=x-1;}return lo;}
static bool isprime_trial(U n){if(n<2)return false;if(n%2==0)return n==2;for(U d=3;d<=n/d;d+=2)if(n%d==0)return false;return true;}
struct Sieve{U limit=1;std::vector<U> primes;void ensure(U n){if(n<=limit)return; if(n>1000000000UL)throw std::runtime_error("base sieve capacity; INCOMPLETE");n=std::max<U>(n,std::min<U>(1000000000UL,std::max<U>(10000,2*limit)));std::vector<bool> f(n+1,true);f[0]=f[1]=false;for(U p=2;p<=n/p;p++)if(f[p])for(U j=p*p;j<=n;j+=p)f[j]=false;primes.clear();for(U p=2;p<=n;p++)if(f[p])primes.push_back(p);limit=n;}
 template<class F> void each(U l,U h,F f){if(l>h)return;l=std::max<U>(l,2);if(h<=2000000){ensure(h); // Copy because recursive calls may grow sieve.
  auto it=std::lower_bound(primes.begin(),primes.end(),l),end=std::upper_bound(primes.begin(),primes.end(),h);std::vector<U> v(it,end);for(U q:v)f(q);return;}
  if(h-l<100){for(U q=l;;q++){if(isprime_trial(q))f(q);if(q==h)break;}return;}
  U sq=isqrtU(h);ensure(sq);auto it=std::upper_bound(primes.begin(),primes.end(),sq);std::vector<U> ps(primes.begin(),it);
  for(U a=l;;){U b=a+std::min<U>(h-a,1999999);std::vector<bool> mark(b-a+1,true);for(U p:ps){if(p>b/p)break;U st=std::max<U>(p*p,a+(p-a%p)%p);if(st>b)continue;for(U j=st;;){mark[j-a]=false;if(b-j<p)break;j+=p;}}for(U i=0;i<mark.size();i++)if(mark[i])f(a+i);if(b==h)break;a=b+1;}
 }
};
struct Search{
 Z n=1,P=1,reference=1,Pref=1,Tremoved=1,Tmin=1;U c; std::vector<U> base,removed; U mask;Sieve sieve;std::map<std::string,U> st;std::vector<U> pre;std::string name;int r;
 Search(std::string nm,U m):name(nm),mask(m){
  if(nm=="first")base={3,37,43,42307,116341};else if(nm=="second")base={17,41,127,277,4549,20323,2830433};else if(nm=="six")base={2,13,151,34649,64783,929765438293UL};else throw std::runtime_error("base");
  assert(mask<(1UL<<base.size()));
  for(U i=0;i<base.size();i++){U p=base[i];assert(isprime_trial(p));reference*=p;Pref*=2*p-1;if(mask>>i&1){removed.push_back(p);Tremoved*=2*p-1;}else{n*=p;P*=2*p-1;}}
  assert(mod(Pref+1,reference)==0&&n>1);c=asU(floorq(Pref+1,reference));
  // Every equal-transform exceptional competitor is a squarefree divisor of Pref+1.
  // Check all such subsets before using the strict exclusion of Tremoved itself.
  std::vector<U> pool=base;U v=c;for(U d=2;d<=v/d;d++)if(v%d==0){pool.push_back(d);while(v%d==0)v/=d;}if(v>1)pool.push_back(v);
  std::sort(pool.begin(),pool.end());pool.erase(std::unique(pool.begin(),pool.end()),pool.end());U equal=0;
  for(U j=0;j<(1UL<<pool.size());j++){Z x=1,b=1;for(U i=0;i<pool.size();i++)if(j>>i&1){x*=pool[i];b*=2*pool[i]-1;}if(b==Pref){assert(x==reference);equal++;}}
  assert(equal==1);
  Z step=n*(modui(n,2)?2:1);Tmin=mod(Tremoved,step);assert(modui(Tmin,2)==1);if(Tmin==1||Tmin==Tremoved)Tmin+=step;if(Tmin==Tremoved)Tmin+=step;
 }

 bool good(const Z&A,const Z&B,U C,U q){if(q>~U(0)/2)throw std::runtime_error("transform exceeds uint64");return modui(reference,q)!=0&&modui(A,q)!=0&&modui(B,q)!=0&&std::gcd(modui(A,2*q-1),2*q-1)==1&&std::gcd(C,2*q-1)==1;}
 void hit(U C,const Z&x,const Z&y,const Z&A,const Z&B){if(!gcd1(reference,x)||!gcd1(reference,y))return;assert(x<y&&modui(x,2)==1&&modui(y,2)==1);assert(B*(2*x-1)*(2*y-1)+1==C*A*x*y);st["integer_pairs"]++;std::cout<<"PAIR "<<name<<" "<<mask<<" "<<r<<" "<<C;for(U p:pre)std::cout<<" "<<p;std::cout<<" "<<x<<" "<<y<<std::endl;}
 void terminal(const Z&A,const Z&B,U C,const Z* known_res=nullptr){
  st["terminal"]++;Z D=4*B-C*A;if(D<=0)return;assert(modui(D,2)==0&&modui(B,2)==1);Z d=D/2,H=(B+1)/2;
  if(modui(H+d,2)){st["parity_reject"]++;return;}
  Z l=floorq(2*B,D)+1;Z lower=pre.empty()?3:pre.back()+1;if(l<lower)l=lower;if(l<3)l=3;if(modui(l,2)==0)l++;
  Z h=floorq(4*B-1,D);if(l>h)return;
  Z den=D*l-2*B,yn=2*B*l-B-1;assert(den>0);if(yn<=l*den)return;
  // Product residue is computed by a two-stage modular inverse lift at s=3.
  Z qres=known_res?*known_res:inv(C*A,B);if(modui(qres,2)==0)qres+=B;assert(qres>0&&qres<2*B);
  Z maxnum=l*yn;
  if(qres*den>maxnum){st["quick_product_reject"]++;return;}
  Z qmin=ceilq(P*Tmin+1,C*A);if(qmin*den>maxnum){st["nested_reject"]++;return;}
  st["full_terminal"]++;
  auto ord=[&](const Z&x){return D*x*x+B+1<4*B*x;};
  if(!ord(h)){Z lo=l,hi=h;while(hi-lo>1){Z mid=(lo+hi)/2;if(ord(mid))lo=mid;else hi=mid;}h=lo;}
  Z hd=D*h-2*B,hy=2*B*h-B-1;
  Z qlo=ceilq(h*hy,hd);if(qlo<qmin)qlo=qmin;
  Z qhi=floorq(maxnum,den),tlo=ceilq(h*hd+hy,2*hd),thi=floorq(l*den+yn,2*den);
  if(qlo>qhi||tlo>thi)return;
  Z qm=2*B,qf=qlo+mod(qres-qlo,qm),qc=0;if(qf<=qhi)qc=floorq(qhi-qf,qm)+1;if(qc==0){st["product_reject"]++;return;}
  Z sr=d==1?Z(0):mod(((H+d)/2)*inv(B,d),d),sf=tlo+mod(sr-tlo,d),sc=0;if(sf<=thi)sc=floorq(thi-sf,d)+1;if(sc==0){st["sum_reject"]++;return;}
  auto candidate=[&](const Z&x,const Z&y){if(x>=l&&x<=h&&y>x&&modui(x,2)==1&&modui(y,2)==1)hit(C,x,y,A,B);};
  auto fromsum=[&](const Z&t,const Z&Q){Z disc=t*t-Q;if(Q<=0||disc<=0)return;if(!mpz_perfect_square_p(disc.get_mpz_t()))return;Z z;mpz_sqrt(z.get_mpz_t(),disc.get_mpz_t());candidate(t-z,t+z);};
  Z width=h-l+1;
  if(sc<=qc&&sc<=width){for(Z t=sf;t<=thi;t+=d){st["sum_trials"]++;Z zz=2*B*t-H;assert(mod(zz,d)==0);Z Q=zz/d;if(Q>=qlo&&Q<=qhi&&modui(Q,2))fromsum(t,Q);}}
  else if(qc<=width){for(Z Q=qf;Q<=qhi;Q+=qm){st["product_trials"]++;Z zz=d*Q+H;if(mod(zz,2*B)==0){Z t=zz/(2*B);if(t>=tlo&&t<=thi)fromsum(t,Q);}}}
  else{sieve.each(asU(l),asU(h),[&](U x){st["prime_trials"]++;Z den2=D*x-2*B,yn2=2*B*x-B-1;if(mod(yn2,den2)==0)candidate(Z(x),yn2/den2);});}
 }
 void search(const Z&A,const Z&B,U C,int s){
  st["nodes"]++;if(!gcd1(A,B)||!gcd1(Z(C),B))return;
  if(s==0){if(B+1==C*A){st["integral_zero"]++;std::cout<<"ZERO "<<name<<" "<<mask<<" "<<r<<" "<<C;for(U q:pre)std::cout<<" "<<q;std::cout<<std::endl;}return;}
  Z D=(B<<s)-C*A;if(D<=0)return;
  // All remaining primes are odd (2 is branched explicitly).
  if(modui(B+1-C*A,4)){st["prefix_parity_reject"]++;return;}
  if(s==1){Z num=B-1;if(num>0&&mod(num,D)==0){Z q=num/D;if(q>=3&&modui(q,2)&&q>(pre.empty()?2:pre.back())&&gcd1(reference,q)&&gcd1(A,q)){assert(B*(2*q-1)+1==C*A*q);st["integral_one"]++;std::cout<<"ONE "<<name<<" "<<mask<<" "<<r<<" "<<C;for(U x:pre)std::cout<<" "<<x;std::cout<<" "<<q<<std::endl;}}return;}
  if(s==2){terminal(A,B,C);return;}assert(s>=3);
  Z ll=floorq(B<<(s-1),D)+1,hh=floorq(s*(B<<(s-1))-1,D);
  Z lower=pre.empty()?3:pre.back()+1;if(ll<lower)ll=lower;if(ll<3)ll=3;
  if(ll>hh)return;
  auto test=[&](const Z&q){Z Q=1,T=1;for(int i=0;i<s;i++){Q*=q+i;T*=2*(q+i)-1;}return B*T+1<=C*A*Q;};
  if(!test(ll))return;Z lo=ll,hi=hh;while(lo<hi){Z q=(lo+hi+1)/2;if(test(q))lo=q;else hi=q-1;}hh=lo;
  U l=asU(ll),h=asU(hh);st["max_prefix"]=std::max(st["max_prefix"],h);st["max_width"]=std::max(st["max_width"],h-l+1);
  if(s==3){
   Z AC=C*A,inv0=inv(AC,B);st["triple_intervals"]++;st["triple_width"]+=h-l+1;
   if(h-l+1>10000000)std::cout<<"WIDE "<<name<<" "<<mask<<" "<<r<<" "<<C<<" "<<l<<" "<<h<<std::endl;
   sieve.each(l,h,[&](U q){st["triple_primes"]++;if(!good(A,B,C,q))return;st["triple_compatible"]++;
    // q > 2, t=2q-1, gcd(AC*q,B*t)=1 by good() and prior gcds.
    U t=2*q-1;U k=mulmod((q-modui(inv0,q))%q,invui(modui(B,q),q),q);
    Z u=(inv0+B*k)/q;assert(u>0&&u<B);
    Z ACq=AC*q;
    // (ACq*u-1)/B is integral, no large modular inverse needed.
    Z a=(ACq*u-1)/B;
    U j=mulmod((t-modui(a,t))%t,invui(modui(ACq,t),t),t);
    Z res=u+B*j;
    pre.push_back(q);terminal(A*q,B*t,C,&res);pre.pop_back();
   });
  }else sieve.each(l,h,[&](U q){if(!good(A,B,C,q))return;pre.push_back(q);search(A*q,B*(2*q-1),C,s-1);pre.pop_back();});
 }
 void run(int rr,U lo,U hi){r=rr;auto start=std::chrono::steady_clock::now();assert(r>=1&&r<60);U cap=asU(ceilq((P+1)<<r,n));hi=std::min(hi,cap);for(U C=lo+(lo%2);C<hi;C+=2){if(modui(n,2)){if(C%8==2){st["odd_quotients"]++;search(n,P,C,r);}if(good(n,P,C,2)){st["even_quotients"]++;pre.push_back(2);search(n*2,P*3,C,r-1);pre.pop_back();}}else{st["even_quotients"]++;search(n,P,C,r);}if(C%100==0){std::cout<<"PROGRESS "<<name<<" "<<mask<<" "<<r<<" "<<C<<" nodes "<<st["nodes"]<<" terminal "<<st["terminal"]<<std::endl;}}
 std::cout<<"COMPLETE "<<name<<" "<<mask<<" "<<r<<" range "<<lo<<" "<<hi;for(auto&x:st)std::cout<<" "<<x.first<<"="<<x.second;std::cout<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;}
};
int main(int argc,char**argv){try{if(argc<4)throw std::runtime_error("usage: name mask added [lo hi]");Search s(argv[1],std::stoul(argv[2]));s.run(std::stoi(argv[3]),argc>4?std::stoul(argv[4]):2,argc>5?std::stoul(argv[5]):~U(0));}catch(const std::exception&e){std::cerr<<"INCOMPLETE "<<e.what()<<std::endl;return 1;}}
