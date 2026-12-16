// Exact proof for p^h q^2 r, h>=3, all distinct primes.
// g++ -O3 -std=c++17 -Wall -Wextra -Werror PrimePowerSquarePrime17.cpp -lgmpxx -lgmp -o pspr
// ./pspr residual.txt   (assertions enabled)
#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdint>
#include <fstream>
#include <gmpxx.h>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using u64=uint64_t;using u128=__uint128_t;
static_assert(ULONG_MAX>=0xffffffffffffffffull,"GMP needs uint64_t limbs");
constexpr u64 SCALE=1ull<<32;
u64 ceildiv(u128 a,u128 b){assert(b);return (a+b-1)/b;}
u64 mulceil(u64 a,u64 b){return ceildiv((u128)a*b,SCALE);}
u64 powceil(u64 a,unsigned n){u64 r=SCALE;while(n){if(n&1)r=mulceil(r,a);n>>=1;if(n)a=mulceil(a,a);}return r;}
u64 power(u64 p,unsigned a){u64 r=1;while(a--){assert(r<=UINT64_MAX/p);r*=p;}return r;}
u64 capped(u64 p,unsigned a,u64 cap){u64 r=1;while(a--){if((u128)r*p>=cap)return cap;r*=p;}return r;}
u64 phi(u64 p,unsigned a){return a?(p-1)*power(p,a-1):1;}
u64 upper(u64 D,u64 z,unsigned k){
 if(z<2||D-z<k-1)return 0;
 u64 b=min(ceildiv((u128)SCALE*z,2*D),ceildiv(SCALE,2*(k+1)));
 if((u128)(z-1)*(k+1)>D){
  u64 t=powceil(ceildiv((u128)SCALE*(D-z),D-2),k-1);
  t=mulceil(t,ceildiv((u128)SCALE*z,D));t=mulceil(t,ceildiv((u128)SCALE*(z-1),D-1));
  b=min(b,ceildiv((u128)t*k,2));
 }return b;
}
bool early(u64 N,u64 E2,unsigned j){return (u128)(j-1)*(2*N+4*E2)<=(u128)N*N&&(u128)2*E2*((u64)j*j-1)<(u128)N*(N+1);}
unsigned earlymax(u64 N,u64 E2,unsigned K){unsigned l=1,r=K-1;while(l<r){unsigned m=(l+r+1)/2;if(early(N,E2,m))l=m;else r=m-1;}return l;}
struct Bound{
 unsigned h,L,H,A,K,T;u64 C;
 explicit Bound(unsigned h_):h(h_),L((h+1)/2),H(h/2),A(0),T(6*(h+1)){
  for(int f=-1;f<(int)L;++f)for(int e=-1;e<(int)L;++e){int m=(int)h-f-max(f,e)-1,s=(f>=0)+(e>=0);assert(m>=0);A+=s?((1u<<(s-1))*(1+2*m)):m+1;}
  --A; // at least one positive row attains alpha
  assert(A<=(h+3)*(h+3)*(h+3));K=(12*A+4)/5;C=(2ull*(T-2)+1)*K*K;
 }
};
using Rows=map<u64,long>;
struct Eval{
 const Bound&B;u64 p,q,r,P,Q,R,N,E2,D;array<u64,6>w;vector<u64> pw,Uvec;
 Rows row0,row1;vector<pair<u64,u64>> zpos;u64 bp=0,bm=0;
 Eval(const Bound&b,u64 p_,u64 q_,u64 r_,u64 n,u64 N_,u64 E2_):B(b),p(p_),q(q_),r(r_),P(power(p,B.h)),Q(q-1),R(r-1),N(N_),E2(E2_),D(0),w{q*Q*R,Q*R,R,q*Q,Q,1},pw(B.h+1),Uvec(B.h+1){
  pw[0]=1;for(unsigned i=1;i<=B.h;++i)pw[i]=pw[i-1]*p;
  for(unsigned i=0;i<=B.h;++i)Uvec[i]=(i==B.h)?P:P-pw[B.h-i-1];
  assert(accumulate(w.begin(),w.end(),0ull)==q*q*r);
  u64 ncheck=0,echeck=0,doubled=0;
  for(unsigned i=0;i<=B.h;++i)for(unsigned j=0;j<=2;++j)for(unsigned k=0;k<=1;++k){
   if((!i&&!j&&!k)||(i==B.h&&j==2&&k))continue;
   unsigned l=k?3+j:j,lc=(1-k)?3+(2-j):2-j;
   u64 wt=w[l]*ph(B.h-i),other=w[lc]*ph(i),g=pw[i]*power(q,j)*power(r,k);
   ncheck+=wt;echeck+=wt*(g-1-(2*i>=B.h&&j>=1&&k==1));doubled+=max(wt,other);
  }
  assert(ncheck==N&&echeck==E2&&doubled%2==0&&n==P*q*q*r);D=doubled/2;assert(2*D>=N);
  makeRows();long i0=0;__int128 i1=0;bool top=false;u64 A=0;
  for(auto [d,c]:row0){assert(d<=D);i0+=c;i1+=(__int128)c*d;if(c>0){if(d==D)top=true;if(D-d>=2){zpos.push_back({D-d,(u64)c});A+=c;}}}
  for(auto [d,c]:row1){assert(d+1<=D);i1+=c;if(d+1<D){if(c>0)bp+=c;else bm-=c;}}
  assert(top&&A<=B.A&&i0==1&&i1==N&&3*(bp+bm)<=D&&2*(bp+2*bm)<=D);
 }
 u64 ph(unsigned s)const{return s?pw[s]-pw[s-1]:1;}
 u64 U(int i)const{return i<0?0:Uvec[i];}
 u64 W(unsigned l,int i)const{return w[l]*ph(B.h-i);}
 void add(Rows&dest,u64 d,long c){dest[d]+=c;}
 // H(c,d): C,D prefix polynomial; multiply by up to two mandatory factors.
 void H(Rows&dest,int c,int d,u64 base,long scale,const vector<u64>&req){
  auto emit=[&](u64 degree,long sign){for(unsigned m=0;m<(1u<<req.size());++m){u64 e=degree+base;for(unsigned j=0;j<req.size();++j)if(m>>j&1)e+=req[j];long s=(req.size()-__builtin_popcount(m))%2?-sign:sign;add(dest,e,s*scale);}};
  emit(w[2]*U(min(c,(int)B.h-d-1))+w[3]*U(d),1);
  for(int i=max(0,(int)B.h-d);i<=c;++i){u64 u=w[3]*U(min(d,(int)B.h-i-1));emit(w[2]*U(i)+u,1);emit(w[2]*U(i-1)+u,-1);}
 }
 void makeRows(){
  for(int f=-1;f<(int)B.L;++f)for(int e=-1;e<(int)B.L;++e){int a=(int)B.h-f-1,b=(int)B.h-max(f,e)-1;u64 base=w[0]*(U(a)-U(0))+w[1]*U(b)+U(f-1)+w[4]*U(e-1);vector<u64>req;if(f>=0)req.push_back(W(5,f));if(e>=0)req.push_back(W(4,e));H(row0,b,a,base,1,req);}
  for(unsigned s=0;s<=B.H;++s){int m=(int)s-1;
   for(int f=-1;f<=m;++f){int a=(int)B.h-f-1;u64 base=w[0]*(U(a)-U(0))+(w[1]+w[4])*U(m)+U(f-1);vector<u64>req;if(f>=0)req.push_back(W(5,f));H(row1,m,a,base,Q*ph(s),req);}
   if(s) add(row1,q*q*r*U(m)-w[0]*U(0),ph(s));
  }
  for(Rows*rs:{&row0,&row1})for(auto it=rs->begin();it!=rs->end();){if(!it->second)it=rs->erase(it);else ++it;}
 }
 bool gate(unsigned k)const{
  assert(k>=6);
  // For all high-half indices >=k: both k+1 and floor(D/2)+1 lower-bound the denominator.
  u64 j=max<u64>(k,D/2);u64 A=0;for(auto [z,c]:zpos)if(D-z>=j-1)A+=c;
  if(4*((u128)A*D+(u128)(bp+bm)*(j+1))>(u128)3*D*(j+1))return false;
  if(D<2ull*(k+1))return true;
  u64 sum=ceildiv((u128)SCALE*(bp+2*bm),2*D);for(auto [z,c]:zpos){sum+=c*upper(D,z,k);if(21*sum>10*SCALE)return false;}return 21*sum<=10*SCALE;
 }
 void verify(unsigned lo,unsigned hi)const{
  assert(lo>=2&&lo<=hi&&hi<D);unsigned L=lo-1,H=hi+1;vector<mpz_class>coef(H-L+1);
  for(unsigned s=0;s<2;++s)for(auto [d,c]:(s?row1:row0)){if(!c||d+s<L)continue;unsigned start=max(L,s);mpz_class t;mpz_bin_uiui(t.get_mpz_t(),d,start-s);
   for(unsigned k=start;k<=H;++k){if(c>0)mpz_addmul_ui(coef[k-L].get_mpz_t(),t.get_mpz_t(),c);else mpz_submul_ui(coef[k-L].get_mpz_t(),t.get_mpz_t(),-c);
    if(k==H||k>=d+s)break;
    mpz_mul_ui(t.get_mpz_t(),t.get_mpz_t(),d-k+s);mpz_divexact_ui(t.get_mpz_t(),t.get_mpz_t(),k+1-s);
   }
  }
  for(auto &a:coef)assert(a>0);
  for(unsigned k=lo;k<=hi;++k){unsigned j=k-L;if(coef[j]*coef[j]<=coef[j-1]*coef[j+1]){cerr<<"LC FAIL "<<B.h<<' '<<p<<' '<<q<<' '<<r<<" k="<<k<<'\n';exit(1);}}
 }
};
vector<u64> primes(unsigned maxprime){vector<bool>a(maxprime+1,true);a[0]=a[1]=false;for(unsigned p=2;(u64)p*p<=maxprime;++p)if(a[p])for(unsigned j=p*p;j<=maxprime;j+=p)a[j]=false;vector<u64>ps;for(unsigned p=2;p<=maxprime;++p)if(a[p])ps.push_back(p);return ps;}
struct Run{
 const Bound&B;const vector<u64>&ps;ofstream&out;array<unsigned,3> exp;array<u64,3> sorted;
 u64 total=0,ef=0,fast=0,res=0,checks=0,maxn=0,maxwin=0,maxen=0;
 Run(const Bound&b,const vector<u64>&p,ofstream&o):B(b),ps(p),out(o),exp{1,2,b.h}{}
 void process(u64 n){u64 p=0,q=0,r=0;for(unsigned j=0;j<3;++j){if(exp[j]==B.h)p=sorted[j];else if(exp[j]==2)q=sorted[j];else r=sorted[j];}assert(p&&q&&r);
  u64 P=power(p,B.h),phip=phi(p,B.h),phiq=phi(q,2),N=n-phip*phiq*(r-1)-1,Q=power(p,B.H)*q;
  u64 E2=(P+B.h*phip)*(q*q+2*phiq)*(2*r-1)-2*n+1-(Q-1);assert(E2<=(B.T-2)*n);total++;maxen=max(maxen,n);
  // We need only interior indices; D>=N/2, but the early criterion is valid on its support.
  if(early(N,E2,B.K-1)){ef++;return;}unsigned J=earlymax(N,E2,B.K),lo=max(6u,J+1),hi=B.K;Eval ev(B,p,q,r,n,N,E2);
  if(J+1>=ev.D){ef++;return;}
  // K may exceed D; D itself is a trivial tail cutoff with no interior indices.
  hi=min<u64>(hi,ev.D);lo=min(lo,hi);
  if(ev.gate(lo)){hi=lo;fast++;}else{while(lo+1<hi){unsigned mid=(lo+hi)/2;if(ev.gate(mid))hi=mid;else lo=mid;}}
  if(J+1<hi){res++;unsigned w=hi-J-1;checks+=w;maxn=max(maxn,n);maxwin=max(maxwin,(u64)w);ev.verify(J+1,hi-1);out<<B.h<<' '<<p<<' '<<q<<' '<<r<<' '<<J+1<<' '<<hi-1<<'\n';}
 }
 void rec(unsigned i,unsigned start,u64 partial,u64 lim){if(i==3){process(partial);return;}unsigned remain=accumulate(exp.begin()+i,exp.end(),0u);u64 cap=ceildiv(lim,partial);
  for(unsigned j=start;j<ps.size();++j){u64 p=ps[j];if(capped(p,remain,cap)>=cap)break;sorted[i]=p;rec(i+1,j+1,partial*power(p,exp[i]),lim);}
 }
 void run(){do{for(unsigned i=0;i<ps.size();++i){u64 p=ps[i];if(capped(p,B.h+1,B.C)>=B.C)break;sorted[0]=p;rec(1,i+1,power(p,exp[0]),B.C*p*p);}}while(next_permutation(exp.begin(),exp.end()));}
};
int main(int argc,char**argv){vector<Bound> bs;u64 mp=2;for(unsigned h=3;h<44;++h){bs.emplace_back(h);mp=max(mp,bs.back().C/power(2,h)+1);}assert(mp<1000000);auto ps=primes(mp);ofstream out(argc>1?argv[1]:"pspr-residual.txt");assert(out);u64 tt=0,te=0,tf=0,tr=0,tc=0,mn=0,mw=0,me=0;
 for(auto &b:bs){Run x(b,ps,out);x.run();tt+=x.total;te+=x.ef;tf+=x.fast;tr+=x.res;tc+=x.checks;mn=max(mn,x.maxn);mw=max(mw,x.maxwin);me=max(me,x.maxen);cout<<"h="<<b.h<<" A="<<b.A<<" K="<<b.K<<" C="<<b.C<<" total="<<x.total<<" early="<<x.ef<<" gate="<<x.fast<<" res="<<x.res<<" checks="<<x.checks<<" maxwin="<<x.maxwin<<" maxn="<<x.maxn<<endl;}
 cout<<"TOTAL "<<tt<<" EARLY "<<te<<" GATE "<<tf<<" RESIDUAL "<<tr<<" CHECKS "<<tc<<" MAXWIN "<<mw<<" MAXRESN "<<mn<<" MAXENUMN "<<me<<endl;
}
