// Exact, uncapped support-neighborhood census around the known six-factor exception.
// g++ -O3 -std=c++17 six_neighborhood.cpp -lgmpxx -lgmp -o six_neighborhood
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <vector>
using Z=mpz_class; using U=unsigned long; using I=__int128_t; using W=__uint128_t;
static_assert(sizeof(U)==8);
static Z fq(const Z&a,const Z&b){assert(b>0);Z z;mpz_fdiv_q(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return z;}
static Z cq(const Z&a,const Z&b){assert(b>0);Z z;mpz_cdiv_q(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return z;}
static Z mod(const Z&a,const Z&b){Z z;mpz_mod(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return z;}
static U mu(const Z&a,U b){return mpz_fdiv_ui(a.get_mpz_t(),b);}
static bool cop(const Z&a,const Z&b){Z z;mpz_gcd(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return z==1;}
static Z inv(const Z&a,const Z&b){Z z;if(!mpz_invert(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t()))throw std::runtime_error("inverse");return z;}
static U asU(const Z&a){if(a<0||!mpz_fits_ulong_p(a.get_mpz_t()))throw std::runtime_error("integer capacity INCOMPLETE");return a.get_ui();}
static U mm(U a,U b,U m){return (W)a*b%m;}
static U iu(U a,U m){I x=1,y=0;U b=m;a%=m;while(b){U q=a/b,r=a%b;a=b;b=r;I z=x-(I)q*y;x=y;y=z;}if(a!=1)throw std::runtime_error("small inverse");x%=I(m);if(x<0)x+=m;return U(x);}
static U root(U n){U l=0,h=std::min<U>(n,4294967295UL);while(l<h){U x=l+(h-l+1)/2;if(x<=n/x)l=x;else h=x-1;}return l;}
static bool prime(U n){if(n<2||n%2==0)return n==2;for(U d=3;d<=n/d;d+=2)if(n%d==0)return false;return true;}
struct Sieve{U limit=1;std::vector<U> ps;
 void ensure(U h){if(h<=limit)return;if(h>1000000000)throw std::runtime_error("sieve capacity INCOMPLETE");h=std::max<U>(h,std::max<U>(10000,std::min<U>(1000000000,2*limit)));std::vector<bool> f(h+1,true);f[0]=f[1]=false;for(U p=2;p<=h/p;p++)if(f[p])for(U j=p*p;j<=h;j+=p)f[j]=false;ps.clear();for(U p=2;p<=h;p++)if(f[p])ps.push_back(p);limit=h;}
 template<class F> void each(U l,U h,F f){if(l>h)return;l=std::max<U>(l,2);if(l>h)return;if(h<=2000000){ensure(h);std::vector<U> v(std::lower_bound(ps.begin(),ps.end(),l),std::upper_bound(ps.begin(),ps.end(),h));for(U p:v)f(p);return;}if(h-l<50){for(U p=l;;p++){if(prime(p))f(p);if(p==h)break;}return;}ensure(root(h));std::vector<U> v(ps.begin(),std::upper_bound(ps.begin(),ps.end(),root(h)));for(U a=l;;){U b=a+std::min<U>(h-a,1999999);std::vector<bool> mark(b-a+1,true);for(U p:v){if(p>b/p)break;U st=std::max<U>(p*p,a+(p-a%p)%p);if(st>b)continue;for(U j=st;;){mark[j-a]=false;if(b-j<p)break;j+=p;}}for(U j=0;j<mark.size();j++)if(mark[j])f(a+j);if(b==h)break;a=b+1;}}
};
struct Search{
 const std::array<U,6> base={2,13,151,34649,64783,929765438293UL};Z n=1,B0=1,N=1,BN=1,R=1,Tmin=1;U mask;int b;U firstlo,firsthi;Sieve sieve;std::map<std::string,U> cnt;std::vector<U> pre;
 Search(U m,int k,U lo,U hi):mask(m),b(k),firstlo(lo),firsthi(hi){assert(mask>0&&mask<63&&b>=1&&b<=4);for(U i=0;i<base.size();i++){U p=base[i];assert(prime(p));N*=p;BN*=2*p-1;if(mask>>i&1)R*=2*p-1;else{n*=p;B0*=2*p-1;}}assert(BN+1==46*N&&n>1&&cop(n,B0));
 // The complete equal-transform competitor pool is support(N) union {23}; 2 already occurs.
 auto pool=std::vector<U>(base.begin(),base.end());pool.push_back(23);assert(prime(23));U equal=0;for(U i=0;i<(1UL<<pool.size());i++){Z A=1,B=1;for(U j=0;j<pool.size();j++)if(i>>j&1){A*=pool[j];B*=2*pool[j]-1;}if(B==BN){assert(A==N);equal++;}}assert(equal==1);
 Z step=n*(mu(n,2)?2:1);Tmin=mod(R,step);assert(mu(Tmin,2));while(Tmin==1||Tmin==R)Tmin+=step;
 }
 bool good(const Z&A,const Z&B,U C,U q){if(q>~U(0)/2)throw std::runtime_error("transform capacity INCOMPLETE");U t=2*q-1;return mu(N,q)&&mu(A,q)&&mu(B,q)&&std::gcd(mu(A,t),t)==1&&std::gcd(C,t)==1;}
 void hit(U C,const Z&A,const Z&B,const Z&x,const Z&y){if(!cop(x,N)||!cop(y,N))return;assert(B*(2*x-1)*(2*y-1)+1==C*A*x*y);cnt["pairs"]++;std::cout<<"PAIR "<<mask<<" "<<b<<" "<<C;for(U p:pre)std::cout<<" "<<p;std::cout<<" "<<x<<" "<<y<<std::endl;}
 void terminal(const Z&A,const Z&B,U C,const Z* inv0=nullptr,const Z* oldB=nullptr,U q=0){
 cnt["terminal"]++;Z d=2*B-C*A/2,H=(B+1)/2;if(d<=0)return;assert(mu(B,2)==1&&mu(C*A,2)==0);if(mu(d+H,2)){cnt["parity"]++;return;}
 Z l=fq(B,d)+1,lower=pre.empty()?3:pre.back()+1;if(l<lower)l=lower;if(l<3)l=3;if(mu(l,2)==0)l++;
 Z h=fq(2*B-1,d);if(l>h)return;Z den=d*l-B,yn=B*l-H;if(yn<=l*den)return;
 Z qhi=fq(l*yn,den),qmin=cq(B0*Tmin+1,C*A);if(qmin>qhi){cnt["minimum"]++;return;}
 // First check the smaller fixed modulus at a triple node. It is an exact
 // necessary condition on Q, and often avoids computing the larger inverse.
 Z residue;
 if(inv0){assert(oldB&&q>2);const Z&ob=*oldB;U t=2*q-1;
  U k=mm((q-mu(*inv0,q))%q,iu(mu(ob,q),q),q);Z u=(*inv0+ob*k)/q;assert(u>0&&u<ob);
  Z ufirst=u;if(mu(ufirst,2)==0)ufirst+=ob;if(ufirst>qhi){cnt["small_residue"]++;return;}
  Z a=(C*A*u-1)/ob;U j=mm((t-mu(a,t))%t,iu(mm(C,mu(A,t),t),t),t);residue=u+ob*j;
 }else residue=inv(C*A,B);
 if(mu(residue,2)==0)residue+=B;if(residue>qhi){cnt["full_residue"]++;return;}
 auto ordered=[&](const Z&x){return d*x*x-2*B*x+H<0;};if(!ordered(h)){Z x=l,y=h;while(y-x>1){Z m=(x+y)/2;if(ordered(m))x=m;else y=m;}h=x;}if(mu(h,2)==0)h--;if(h<l)return;
 Z dh=d*h-B,yh=B*h-H,qlo=cq(h*yh,dh),tlo=cq(h*dh+yh,2*dh),thi=fq(l*den+yn,2*den);if(qlo<qmin)qlo=qmin;if(qlo>qhi||tlo>thi)return;
 Z qm=2*B,qf=qlo+mod(residue-qlo,qm);if(qf>qhi)return;Z qc=fq(qhi-qf,qm)+1;
 Z tr=d==1?Z(0):mod(((H+d)/2)*inv(B,d),d),tf=tlo+mod(tr-tlo,d);if(tf>thi)return;Z tc=fq(thi-tf,d)+1,width=(h-l)/2+1;
 auto report=[&](const Z&x,const Z&y){if(x>=l&&x<=h&&y>x&&mu(x,2)&&mu(y,2))hit(C,A,B,x,y);};
 auto fromsum=[&](const Z&t,const Z&Q){Z D=t*t-Q;if(Q<=0||D<=0||!mpz_perfect_square_p(D.get_mpz_t()))return;Z z;mpz_sqrt(z.get_mpz_t(),D.get_mpz_t());report(t-z,t+z);};
 if(tc<=qc&&tc<=width){for(Z t=tf;t<=thi;t+=d){cnt["sum_trials"]++;Z zz=2*B*t-H;assert(mod(zz,d)==0);Z Q=zz/d;if(Q>=qlo&&Q<=qhi&&mu(Q,2))fromsum(t,Q);}}
 else if(qc<=width){for(Z Q=qf;Q<=qhi;Q+=qm){cnt["product_trials"]++;Z zz=d*Q+H;if(mod(zz,2*B)==0){Z t=zz/(2*B);if(t>=tlo&&t<=thi)fromsum(t,Q);}}}
 else{sieve.each(asU(l),asU(h),[&](U x){cnt["prime_trials"]++;Z dz=d*x-B,yz=B*x-H;if(mod(yz,dz)==0)report(Z(x),yz/dz);});}
 }
 void search(const Z&A,const Z&B,U C,int s){cnt["nodes"]++;if(!cop(A,B)||!cop(Z(C),B))return;Z D=(B<<s)-C*A;if(D<=0||mu(B+1-C*A,4))return;
 if(s==1){if(mod(B-1,D)==0){Z x=(B-1)/D;if(x>=3&&mu(x,2)&&x>(pre.empty()?2:pre.back())&&cop(x,N)&&cop(x,A)){assert(B*(2*x-1)+1==C*A*x);cnt["one"]++;std::cout<<"ONE "<<mask<<" "<<b<<" "<<C;for(U p:pre)std::cout<<" "<<p;std::cout<<" "<<x<<std::endl;}}return;}
 if(s==2){terminal(A,B,C);return;}
 Z l=fq(B<<(s-1),D)+1,h=fq(s*(B<<(s-1))-1,D),lower=pre.empty()?3:pre.back()+1;if(l<lower)l=lower;if(pre.empty()){if(l<firstlo)l=firstlo;if(h>firsthi)h=firsthi;}if(l>h)return;
 auto feasible=[&](const Z&x){Z p=1,t=1;for(int j=0;j<s;j++){p*=x+j;t*=2*(x+j)-1;}return B*t+1<=C*A*p;};if(!feasible(l))return;Z ll=l,hh=h;while(ll<hh){Z x=(ll+hh+1)/2;if(feasible(x))ll=x;else hh=x-1;}h=ll;U L=asU(l),H=asU(h);cnt["raw_width"]+=H-L+1;
 if(s==3){Z i0=inv(C*A,B);sieve.each(L,H,[&](U q){cnt["prefix_primes"]++;if(!good(A,B,C,q))return;cnt["compatible"]++;pre.push_back(q);terminal(A*q,B*(2*q-1),C,&i0,&B,q);pre.pop_back();});}
 else{sieve.each(L,H,[&](U q){cnt["first_primes"]++;if(!good(A,B,C,q))return;cnt["first_compatible"]++;pre.push_back(q);search(A*q,B*(2*q-1),C,s-1);pre.pop_back();});}
 }
 void run(U cl,U ch){auto start=std::chrono::steady_clock::now();U cap=asU(cq((B0+1)<<b,n));ch=std::min(ch,cap);for(U C=cl+(cl%2);C<ch;C+=2){if(mu(n,2)&&C%8!=2)continue; // 2 belongs to reference, so is never a new prime.
  search(n,B0,C,b);
  if(C%20==0||C==368){std::cout<<"PROGRESS "<<mask<<" "<<b<<" "<<C<<" nodes="<<cnt["nodes"]<<" terminal="<<cnt["terminal"]<<std::endl;}}
 std::cout<<"COMPLETE "<<mask<<" "<<b<<" "<<cl<<" "<<ch<<" "<<firstlo<<" "<<firsthi;for(auto&x:cnt)std::cout<<" "<<x.first<<"="<<x.second;std::cout<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;
 }
};
int main(int argc,char**argv){try{if(argc!=7)throw std::runtime_error("usage mask b c_lo c_hi first_lo first_hi");Search s(std::stoul(argv[1]),std::stoi(argv[2]),std::stoul(argv[5]),std::stoul(argv[6]));s.run(std::stoul(argv[3]),std::stoul(argv[4]));}catch(const std::exception&e){std::cerr<<"INCOMPLETE "<<e.what()<<std::endl;return 1;}}
