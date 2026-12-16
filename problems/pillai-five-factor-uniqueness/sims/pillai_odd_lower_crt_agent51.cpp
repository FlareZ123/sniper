#include <bits/stdc++.h>
#include <omp.h>
#include <gmpxx.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using U=__uint128_t;using L=uint64_t;using Z=boost::multiprecision::cpp_int;
L C=122,P=17; const L SL=2000000;vector<bool> isp(SL+1,true);vector<L> ps;
void init(){isp[0]=isp[1]=false;for(L p=2;p<=SL;++p)if(isp[p]){ps.push_back(p);if(p<=SL/p)for(L q=p*p;q<=SL;q+=p)isp[q]=false;}}
bool prime(L n){if(n<=SL)return isp[n];for(L p:ps){if(p>n/p)return true;if(n%p==0)return false;}for(L p=(SL+1)|1;p<=n/p;p+=2)if(n%p==0)return false;return true;}
L nextp(L n){if(n<SL){auto t=upper_bound(ps.begin(),ps.end(),n);if(t!=ps.end())return *t;}for(L v=(n+1)|1;v>n;v+=2)if(prime(v))return v;throw runtime_error("nextp");}
U gc(U a,U b){while(b){U t=a%b;a=b;b=t;}return a;}bool compat(L A,L B,L p){return B%p&&gc(U(C)*A,2*U(p)-1)==1;}
L narrow(U v){if(v>UINT64_MAX)throw runtime_error("overflow");return L(v);}bool ratio_test(L B,U CA,L q,int r){Z a=B,b=CA;for(int i=0;i<r;++i){a*=2*Z(q)-1;b*=q;}return a<b;}
struct Pref{L A,B,a,lo,hi;array<L,4> p;};vector<Pref> prefs;array<L,4> path;L total=0,wide=0;
void dfs(L A,L B,int r,L prev){U CA=U(C)*A,T=U(B)<<r;if(T<=CA||gc(C,B)!=1)return;U D=T-CA;L lo=narrow(max(U(prev)+1,(U(B)<<(r-1))/D+1)),hi=narrow((r*(U(B)<<(r-1))-1)/D);if(lo>hi||!ratio_test(B,CA,lo,r))return;L a=lo,b=hi;while(a<b){L m=a+(b-a+1)/2;if(ratio_test(B,CA,m,r))a=m;else b=m-1;}hi=a;L q=lo-1;Z Q=1,R=1;for(int i=0;i<r;++i){do{q=nextp(q);}while(!compat(A,B,q));if(i==0&&q>hi)return;Q*=q;R*=2*Z(q)-1;}if(Z(B)*R>=Z(CA)*Q)return;if(r==3){++total;if(hi-lo+1>1000000){++wide;prefs.push_back({A,B,narrow(D/2),lo,hi,path});}return;}for(L p=nextp(lo-1);p<=hi;p=nextp(p))if(compat(A,B,p)){path[7-r]=p;dfs(narrow(U(A)*p),narrow(U(B)*(2*U(p)-1)),r-1,p);}}
using I=__int128_t;constexpr U MAX=~U(0);constexpr L LM=~L(0);
U mul(U a,U b){if(b&&a>MAX/b)throw overflow_error("mul");return a*b;}U ceildiv(U a,U b){return a/b+(a%b!=0);}
L inv(L a,L m){I s=0,t=1;L x=m,y=a%m;while(y){L q=x/y,r=x%y;x=y;y=r;I u=s-I(q)*t;s=t;t=u;}if(x!=1)throw logic_error("inverse");s%=I(m);if(s<0)s+=m;return L(s);}
L root(U n){long double f=sqrtl((long double)n);L r=f>=ldexpl(1.0L,64)?LM:L(f);while(U(r)*r>n)--r;while(r<LM&&U(r+1)*(r+1)<=n)++r;return r;}
using W=boost::multiprecision::uint256_t;
const W WMAX=W(MAX);
string us(U n){if(!n)return "0";string s;while(n){s+=char('0'+n%10);n/=10;}reverse(s.begin(),s.end());return s;}
U fromw(const W& n){if(n>WMAX)throw overflow_error("W to U");return U(n);}
U ceilwide(U a,U b){return a/b+(a%b!=0);}
U max128(U a,U b){return max(a,b);}
struct Acc{L width=0,primes=0,compatible=0,empty=0,tasks=0,skipped=0,split=0,direct_tasks=0,sum_tasks=0;U direct=0,rawdirect=0,sum=0,squarechecks=0,rawsum=0;L integral=0,ftry=0,fpass=0;vector<string> hits,unresolved;};
struct Task{const Pref&t;L q,d;U b,e,x0,tlo,res;W H;U hsmall=0;bool smallH=false;};
// The two-factor equation: d*x*y = b*(x+y)-e, w=(d*x-b)/2.
U tmax(const Task&t,U x){U dx=mul(t.d,x);if(dx<=t.b)throw logic_error("tmax denominator");U den=2*(dx-t.b);if(x<=MAX/dx){U n=dx*x;if(n<t.e)return 0;return (n-t.e)/den;}W n=W(dx)*W(x);if(n<t.e)return 0;return fromw((n-W(t.e))/den);}
U firstres(U lo,U r,L d){U off=(r+d-lo%d)%d;if(lo>MAX-off)throw overflow_error("residue");return lo+off;}
U countsum(U hi,U first,L d){return hi<first?0:(hi-first)/d+1;}
U wof(const Task&t,U x){U dx=mul(t.d,x);if(dx<=t.b||((dx-t.b)&1))throw logic_error("w");return (dx-t.b)/2;}
void hit(const Task&t,U x,U y,Acc&v){if(x<t.x0||x>=y||!(x&1)||!(y&1))return;Z lhs=Z(t.t.B)*(2*Z(t.q)-1)*(2*Z(x)-1)*(2*Z(y)-1)+1,rhs=Z(C)*t.t.A*t.q*Z(x)*Z(y);if(lhs!=rhs)throw logic_error("bad pair");++v.integral;
 string s="PAIR";for(L p:t.t.p)s+=" "+to_string(p);s+=" "+to_string(t.q)+" "+us(x)+" "+us(y);if(x>LM||y>LM){s+=" UNRESOLVED";}else{s+=prime(L(x))&&prime(L(y))?" PRIME":" COMPOSITE";}v.hits.push_back(s);}
void fromdiv(const Task&t,U w,Acc&v){if(!w)throw logic_error("zero w");W vv=t.H/w;if(vv<=w||vv*w!=t.H)return;U vv128=fromw(vv);if(vv128>(MAX-t.b)/2)throw overflow_error("v too wide");U X=t.b+2*w,Y=t.b+2*vv128;if(X%t.d||Y%t.d)return;hit(t,X/t.d,Y/t.d,v);}

using G=mpz_class;
struct Factorer {
 unsigned long budget; L seed=0x9e3779b97f4a7c15ULL;
 L random(){seed^=seed<<13;seed^=seed>>7;seed^=seed<<17;return seed;}
 bool spend(unsigned long n=1){if(budget<n){budget=0;return false;}budget-=n;return true;}
 G rho(const G&n){if(mpz_even_p(n.get_mpz_t()))return 2;for(int tries=0;tries<8&&budget;tries++){
   G y=G(random())%(n-1)+1,c=G(random())%(n-1)+1,x,ys,q=1,g=1,tmp;unsigned long r=1;
   auto step=[&](G&v){v=(v*v+c)%n;};
   while(g==1&&budget){x=y;for(unsigned long i=0;i<r;i++){if(!spend())return 0;step(y);}unsigned long k=0;
    while(k<r&&g==1){ys=y;unsigned long b=std::min(64UL,r-k);q=1;for(unsigned long i=0;i<b;i++){if(!spend())return 0;step(y);tmp=x-y;if(tmp<0)tmp=-tmp;q=(q*tmp)%n;}mpz_gcd(g.get_mpz_t(),q.get_mpz_t(),n.get_mpz_t());k+=b;}if(r>budget+1)break;r*=2;}
   if(g==n){do{if(!spend())return 0;step(ys);tmp=x-ys;if(tmp<0)tmp=-tmp;mpz_gcd(g.get_mpz_t(),tmp.get_mpz_t(),n.get_mpz_t());}while(g==1);}if(g>1&&g<n&&n%g==0)return g;}return 0;}
 bool cert(const G&n,int depth){if(n<=SL)return n>=2&&isp[n.get_ui()];if(depth>60||!budget)return false;if(mpz_probab_prime_p(n.get_mpz_t(),15)==0)return false;
  vector<G> f;if(!factor(n-1,f,depth+1))return false;G product=1;for(auto&p:f)product*=p;if(product!=n-1)throw logic_error("bad n-1 factors");sort(f.begin(),f.end());f.erase(unique(f.begin(),f.end()),f.end());G nm=n-1,power,g,ex;
  for(auto&p:f){bool pass=false;ex=nm/p;for(unsigned long a=2;a<=128&&a<n;++a){if(!spend(4))return false;G base=a;mpz_powm(power.get_mpz_t(),base.get_mpz_t(),nm.get_mpz_t(),n.get_mpz_t());if(power!=1)continue;mpz_powm(power.get_mpz_t(),base.get_mpz_t(),ex.get_mpz_t(),n.get_mpz_t());power-=1;mpz_gcd(g.get_mpz_t(),power.get_mpz_t(),n.get_mpz_t());if(g==1){pass=true;break;}}if(!pass)return false;}return true;}
 bool factor(G n,vector<G>&out,int depth=0){if(n==1)return true;if(n<1||depth>60||!budget)return false;if(n<=SL){L v=n.get_ui();for(L p:ps){if(p>v/p)break;while(v%p==0){out.push_back(G(p));v/=p;}}if(v>1)out.push_back(G(v));return true;}for(L p:ps){if(p>97)break;while(mpz_divisible_ui_p(n.get_mpz_t(),p)){out.push_back(G(p));n/=p;}}if(n==1)return true;if(n<=SL)return factor(n,out,depth+1);if(mpz_probab_prime_p(n.get_mpz_t(),15)>0){if(!cert(n,depth+1))return false;out.push_back(n);return true;}G g=rho(n);if(g<=1||g>=n||n%g!=0)return false;return factor(g,out,depth+1)&&factor(n/g,out,depth+1);}
};
L FBUDGET=200000,FTHRESH=100000,WEIGHT=16;
bool factscan(const Task&t,Acc&v){++v.ftry;Factorer f{FBUDGET,t.q^0x9e3779b97f4a7c15ULL};vector<G> fs;G H(t.H.convert_to<string>());if(!f.factor(H,fs))return false;G prod=1;map<W,int> powers;for(auto&p:fs){prod*=p;++powers[W(p.get_str())];}if(prod!=H)throw logic_error("incomplete factorization");vector<pair<W,int>> fs2(powers.begin(),powers.end());U wl=wof(t,t.x0),wh=t.b/2;
 auto dfs=[&](auto&&self,size_t j,W w)->void{if(w>wh)return;if(j==fs2.size()){if(w>=wl&&(w-wl)%t.d==0)fromdiv(t,U(w),v);return;}auto[p,k]=fs2[j];for(int i=0;i<=k;i++){self(self,j+1,w);if(i==k||w>W(wh)/p)break;w*=p;}};dfs(dfs,0,W(1));++v.fpass;return true;}

constexpr L QR64=0x202021202030213ULL;
L qrmod(int n){L s=0;for(int j=0;j<n;++j)s|=L(1)<<((j*j)%n);return s;}
const L QR63=qrmod(63),QR61=qrmod(61);

struct LocalWheel {int p; vector<L> direct,sum;vector<int> shiftD,shiftQ;};
struct Wheel {static constexpr int M=1155;vector<L> direct,sum;vector<LocalWheel> ls;array<int,M> qindex;};
thread_local unique_ptr<Wheel> wheel;
int invsmall(int a,int p){for(int i=1;i<p;++i)if(a*i%p==1)return i;throw logic_error("small inverse");}
LocalWheel localwheel(const Pref&t,int p){LocalWheel w{p,vector<L>(p*p),vector<L>(p*p),vector<int>(p),vector<int>(p)};L qr=qrmod(p);bool rt=(U(C)*t.A)%p==0;for(int q=0;q<p;++q){int b=(t.B%p)*(2*q+p-1)%p,d=((t.a%p)*q+2*p-2*(t.B%p))%p,e=(b+1)*invsmall(2,p)%p;int di=d?invsmall(d,p):0,bi=b?invsmall(2*b%p,p):0;w.shiftD[q]=di;w.shiftQ[q]=d?0:bi;L gd=0,gs=0;for(int j=0;j<p;++j){int x=2*j%p,u=(d*x+p-b)%p,n=(b*x+p-e)%p;if(x&&(!rt||(2*x+p-1)%p)&&((!u&&!n)||(u&&n&&(!rt||(2*n+p-u)%p))))gd|=L(1)<<j;if(!b&&!d)continue;int T=d?d*j%p:e*bi%p,Q=d?(2*b*j+p-e*di%p)%p:2*b*j%p;if(Q&&(!rt||(4*Q+4*p+1-4*T)%p)&&((qr>>((T*T+p-Q)%p))&1))gs|=L(1)<<j;}
 U rd=gd,rs=gs;for(int k=p;k<64+p;k*=2){rd|=rd<<k;rs|=rs<<k;}for(int j=0;j<p;++j){w.direct[q*p+j]=L(rd>>j);w.sum[q*p+j]=L(rs>>j);}}
 return w;}
void preparewheel(const Pref&t){auto w=make_unique<Wheel>();for(int p:{3,5,7,11,13,17,19,23,29,31})w->ls.push_back(localwheel(t,p));w->qindex.fill(-1);for(int q=0;q<Wheel::M;++q){if(gcd(q,Wheel::M)!=1)continue;int idx=w->direct.size()/Wheel::M;w->qindex[q]=idx;vector<unsigned char> gd(Wheel::M),gs(Wheel::M);for(int j=0;j<Wheel::M;++j){bool x=true,y=true;for(int k=0;k<4;++k){auto&v=w->ls[k];x=x&&(v.direct[(q%v.p)*v.p+j%v.p]&1);y=y&&(v.sum[(q%v.p)*v.p+j%v.p]&1);}gd[j]=x;gs[j]=y;}L d=0,s=0;for(int j=0;j<64;++j){d|=L(gd[j])<<j;s|=L(gs[j])<<j;}for(int j=0;j<Wheel::M;++j){w->direct.push_back(d);w->sum.push_back(s);d=(d>>1)|(L(gd[(j+64)%Wheel::M])<<63);s=(s>>1)|(L(gs[(j+64)%Wheel::M])<<63);}}wheel=move(w);}
// With CRT-normalized coordinates all residue tests are invariant under the starting point.
// Direct coordinate x/2 mod p; sum coordinate T/d mod p, or Q/(2b) if d=0.
template<class F> void wheelscan(const Task&t,L N,U x,U T,U Q,bool sums,bool oddW,U w0,F test){if(!wheel)throw logic_error("wheel absent");constexpr int M=Wheel::M;int idx=wheel->qindex[t.q%M];if(idx<0)throw logic_error("wheel q");int phase[10],row[10];int bigphase=0;for(int k=0;k<10;++k){auto&v=wheel->ls[k];int p=v.p,q=t.q%p;row[k]=q*p;if(!sums)phase[k]=(x%p)*((p+1)/2)%p;else{if(v.shiftD[q])phase[k]=(T%p)*v.shiftD[q]%p;else{if(!v.shiftQ[q])throw logic_error("wheel nonunit");phase[k]=(Q%p)*v.shiftQ[q]%p;}}if(k<4)bigphase=(bigphase+phase[k]*(M/p)*invsmall((M/p)%p,p))%M;}
 const L*table=(sums?wheel->sum:wheel->direct).data()+idx*M;int last=sums?10:8;L base=0;while(base<N){L m=table[bigphase];for(int k=4;k<last;++k){auto&v=wheel->ls[k];m&=(sums?v.sum:v.direct)[row[k]+phase[k]];int a=phase[k]+64%v.p;phase[k]=a>=v.p?a-v.p:a;}if(oddW)m&=(w0&1)?0x5555555555555555ULL:0xaaaaaaaaaaaaaaaaULL;L rem=N-base;if(rem<64)m&=(L(1)<<rem)-1;while(m){int z=__builtin_ctzll(m);test(base+z);m&=m-1;}if(rem<=64)break;base+=64;bigphase+=64;if(bigphase>=M)bigphase-=M;}}
// Exact base-2^64 long division; x86 divq precondition hi<den ensures quotient fits.
L rem128(L hi,L lo,L den){if(hi>=den)hi%=den;L q,r;asm("divq %4":"=a"(q),"=d"(r):"a"(lo),"d"(hi),"r"(den));return r;}
bool squarefast(U delta,U&h){if(!((QR64>>(delta%64))&1)||!((QR63>>(delta%63))&1)||!((QR61>>(delta%61))&1))return false;L r=root(delta);if(U(r)*r!=delta)return false;h=r;return true;}
// Check all T in the residue progression, with exact wide fallback.

struct SumMask{L p;array<L,64> m;};
vector<SumMask> summasks(const Task&t,U first,U Q){vector<SumMask> out;for(L p:{3,5,7,11,13,17,19,23,29,31}){L good=0,qr=qrmod(p);bool rt=(U(C)*t.t.A*t.q)%p==0;L T=first%p,Qm=Q%p,dt=t.d%p,dq=2*(t.b%p)%p;for(L j=0;j<p;++j){if(Qm&&(!rt||(4*Qm+4*p+1-4*T)%p)&&((qr>>((T*T+p-Qm)%p))&1))good|=L(1)<<j;T=(T+dt)%p;Qm=(Qm+dq)%p;}U z=good;for(L k=p;k<64+p;k*=2)z|=z<<k;SumMask m;m.p=p;for(L j=0;j<p;++j)m.m[j]=L(z>>j);out.push_back(m);}return out;}
void sumscan(const Task&t,U first,U hi,Acc&v){if(first>hi)return;++v.sum_tasks;U count=countsum(hi,first,t.d);v.rawsum+=count;
 W n=W(t.b)*2*W(first);if(n<t.e||(n-t.e)%t.d)throw logic_error("sum congruence");W Qw=(n-t.e)/t.d,Qlast=Qw+2*W(t.b)*(count-1);
 if(hi<=LM&&Qlast<=WMAX){U Q0=U(Qw),step=2*t.b;
  auto test=[&](U j){++v.sum;U T=first+U(t.d)*j,Q=Q0+step*j,TT=T*T;if((Q&1)&&Q<TT){U delta=TT-Q,h;if(squarefast(delta,h)){++v.squarechecks;hit(t,T-h,T+h,v);}}};
  if(count<64||count>LM){for(U j=0;j<count;++j)test(j);return;}
  wheelscan(t,L(count),0,first,Q0,true,false,0,test);
 }else{W Q=Qw,step=W(t.b)*2;for(U T=first;;){++v.sum;W TT=W(T)*T;if((Q&1)!=0&&Q<TT){W delta=TT-Q;U h=0;bool good=false;if(delta<=WMAX){good=squarefast(U(delta),h);}else if((QR64>>L(delta%64))&1){W r=sqrt(delta);if(r*r==delta){h=fromw(r);good=true;}}if(good){++v.squarechecks;if(h>=T||T>MAX-h)throw overflow_error("wide pair");hit(t,T-h,T+h,v);}}if(hi-T<t.d)break;T+=t.d;Q+=step;}}
}
// A direct residue mask for each prime: exclude x=0, noninvertible impossible y, y=0, and forbidden transforms.
// The word mask for each residue phase is a periodic 64-bit copy of the allowed-j residues.
struct Mask{L p;array<L,23> m;};
vector<Mask> make_masks(const Task&t,U w0){vector<Mask> out;for(L p:{3,5,7,11,13,17,19,23}){bool rt=(U(C)*t.t.A*t.q)%p==0;L d=t.d%p,b=t.b%p,e=t.e%p,x=t.x0%p;L good=0;for(L j=0;j<p;++j){L z=(x+2*j)%p;if(!z||(rt&&(2*z+p-1)%p==0))continue;L u=(d*z+p-b)%p,n=(b*z+p-e)%p;if(!u){if(n)continue;}else{if(!n)continue;if(rt&&(2*n+p-u)%p==0)continue;}good|=L(1)<<j;}Mask m;m.p=p;for(L j=0;j<p;++j){U z=good;for(L k=p;k<64+p;k*=2)z|=z<<k;m.m[j]=L(z>>j);}out.push_back(m);}return out;}
void directscan(const Task&t,U count,Acc&v){if(!count)return;++v.direct_tasks;v.rawdirect+=count;U w0=wof(t,t.x0);bool Hodd=(t.H&1)!=0;L limbs[4]={L(t.H&LM),L((t.H>>64)&LM),L((t.H>>128)&LM),L((t.H>>192)&LM)};int top=3;while(top>0&&!limbs[top])--top;
 auto test=[&](U j){U w=w0+U(t.d)*j;if(Hodd&&!(w&1))return;++v.direct;bool ok;if(w<=LM){L den=L(w),r=limbs[top]%den;for(int k=top-1;k>=0;--k)r=rem128(r,limbs[k],den);ok=!r;}else if(t.smallH)ok=t.hsmall%w==0;else ok=t.H%w==0;if(ok)fromdiv(t,w,v);};
 if(count<64||count>LM){for(U j=0;j<count;++j)test(j);return;}wheelscan(t,L(count),t.x0,0,0,false,Hodd,w0,test);}
// Complete only q with selected cost bound (0 means no cap); skipped tasks are explicitly counted.
L COSTCAP=0;U LO_DNUM=1,HI_DNUM=32,D_DEN=16;L RMIN=0,RMAX=1;
void terminal(const Pref&t,L q,Acc&v){++v.primes;if(!compat(t.A,t.B,q))return;++v.compatible;U bp=U(t.B)*(2*U(q)-1),e=(bp+1)/2;L d=narrow(U(t.a)*q-2*U(t.B));if(!(d&1)||!d||d>=2*U(t.B)||bp<=d)throw logic_error("lower d");U x0=max(U(q)+2,bp/d+1);if(!(x0&1))++x0;U tl=max(U(q)+3,2*bp/d);L i=inv(narrow(bp%d),d);U r=i+1;while(r%4)r+=d;r=(r/4)%d;U first=firstres(tl,r,d);
 Task z{t,q,d,bp,e,x0,tl,r,0,0,false};U hi=tmax(z,x0);U ns=countsum(hi,first,d);if(!ns){++v.empty;return;}++v.tasks;
 U w0=wof(z,x0),wdmax=bp/2;if(w0>wdmax){++v.empty;return;}U ndmax=(wdmax-w0)/d+1;
 long double kf=(long double)bp/(2.L*d*sqrtl((long double)d*WEIGHT));U k=kf>=ldexpl(1.0L,128)?MAX:U(kf);if(k>ndmax)k=ndmax;
 // Cost is only an algorithm choice; direct prefix and half-sum suffix cover every possible pair.
 U best=ns,nd=0,nhi=hi;if(ndmax<=MAX/WEIGHT&&ndmax*WEIGHT<best){best=ndmax*WEIGHT;nd=ndmax;nhi=0;}
 if(k&&k<ndmax){U xa=x0+2*k,hh=tmax(z,xa),n=countsum(hh,first,d);if(k<=MAX/WEIGHT&&k*WEIGHT<=MAX-n&&k*WEIGHT+n<best){best=k*WEIGHT+n;nd=k;nhi=hh;}}
 W b2=W(bp)*bp,de=W(d)*e;if(b2<=de)return;W diff=b2-de;if(diff%4)throw logic_error("H parity");z.H=diff/4;if(z.H<=WMAX){z.smallH=true;z.hsmall=U(z.H);}
 if(FBUDGET&&best>=FTHRESH&&factscan(z,v))return;
 if(COSTCAP&&best>COSTCAP){++v.skipped;string s="UNRESOLVED";for(L p:t.p)s+=" "+to_string(p);s+=" "+to_string(q)+" "+us(best);v.unresolved.push_back(s);return;}
 if(nd){if(nhi>=first)++v.split;directscan(z,nd,v);}
 if(nhi>=first)sumscan(z,first,nhi,v);
}
void run(const Pref&t,Acc&v){U den=U(t.a)*D_DEN;L lo=narrow(max(U(t.lo),ceildiv(U(t.B)*(2*D_DEN+LO_DNUM),den))),hi=narrow(min(U(t.hi),ceildiv(U(t.B)*(2*D_DEN+HI_DNUM),den)-1));if(lo>hi)return;v.width+=hi-lo+1;preparewheel(t);if(!(lo&1))++lo;if(!(hi&1))--hi;if(lo>hi)return;if(U(hi)>U(SL)*SL)throw logic_error("sieve bound");constexpr L N=1<<19;vector<unsigned char> mark(N);
 for(L l=lo;l<=hi;){L h=min(hi,l+2*(N-1)),n=(h-l)/2+1;fill(mark.begin(),mark.begin()+n,0);for(L p:ps){if(p==2)continue;if(p>h/p)break;L start=narrow(max(U(p)*p,ceildiv(l,p)*p));if(!(start&1))start+=p;if(start>h)continue;for(L j=(start-l)/2;j<n;j+=p)mark[j]=1;}for(L j=0;j<n;++j)if(!mark[j])terminal(t,l+2*j,v);if(h==hi)break;l=h+2;}}
void merge(Acc&a,const Acc&b){a.width+=b.width;a.primes+=b.primes;a.compatible+=b.compatible;a.empty+=b.empty;a.tasks+=b.tasks;a.skipped+=b.skipped;a.split+=b.split;a.direct_tasks+=b.direct_tasks;a.sum_tasks+=b.sum_tasks;a.direct+=b.direct;a.rawdirect+=b.rawdirect;a.sum+=b.sum;a.rawsum+=b.rawsum;a.squarechecks+=b.squarechecks;a.integral+=b.integral;a.ftry+=b.ftry;a.fpass+=b.fpass;a.unresolved.insert(a.unresolved.end(),b.unresolved.begin(),b.unresolved.end());a.hits.insert(a.hits.end(),b.hits.begin(),b.hits.end());}
int main(int argc,char**argv){try{if(argc!=10)throw runtime_error("Rmin Rmax dlow_num dhigh_num dden costcap factor_budget factor_threshold weight");RMIN=stoull(argv[1]);RMAX=stoull(argv[2]);LO_DNUM=stoull(argv[3]);HI_DNUM=stoull(argv[4]);D_DEN=stoull(argv[5]);COSTCAP=stoull(argv[6]);FBUDGET=stoull(argv[7]);FTHRESH=stoull(argv[8]);WEIGHT=stoull(argv[9]);if(!WEIGHT)throw logic_error("zero weight");if(RMIN>=RMAX||!D_DEN||LO_DNUM>=HI_DNUM||HI_DNUM>2*D_DEN)throw runtime_error("bad range");init();path[0]=P;dfs(P,2*P-1,6,P);vector<Pref> jobs;for(auto&t:prefs)if(U(t.B)>U(RMIN)*t.a*t.a&&U(t.B)<=U(RMAX)*t.a*t.a)jobs.push_back(t);cout<<"BRANCH c=122 p=17 ratio="<<RMIN<<".."<<RMAX<<" d/B="<<us(LO_DNUM)<<".."<<us(HI_DNUM)<<" / "<<us(D_DEN)<<" cap="<<COSTCAP<<" fbudget="<<FBUDGET<<" fthreshold="<<FTHRESH<<" weight="<<WEIGHT<<" prefixes="<<jobs.size()<<"/"<<prefs.size()<<endl;Acc sum;string error;L done=0;auto start=chrono::steady_clock::now();
#pragma omp parallel
 {Acc loc;
#pragma omp for schedule(dynamic,1)
 for(size_t j=0;j<jobs.size();++j){try{run(jobs[j],loc);}catch(const exception&e){
#pragma omp critical
 {if(error.empty())error=e.what();}} 
#pragma omp atomic
 ++done;}
#pragma omp critical
 merge(sum,loc);}
 if(!error.empty())throw runtime_error(error);if(done!=jobs.size())throw logic_error("coverage");sort(sum.hits.begin(),sum.hits.end());for(auto&s:sum.hits)cout<<s<<'\n';sort(sum.unresolved.begin(),sum.unresolved.end());for(auto&s:sum.unresolved)cout<<s<<'\n';if(sum.unresolved.size()!=sum.skipped)throw logic_error("unresolved manifest");cout<<"COMPLETE prefixes="<<done<<" raw="<<sum.width<<" primes="<<sum.primes<<" compatible="<<sum.compatible<<" empty="<<sum.empty<<" tasks="<<sum.tasks<<" skipped="<<sum.skipped<<" split="<<sum.split<<" direct_tasks="<<sum.direct_tasks<<" sum_tasks="<<sum.sum_tasks<<" rawdirect="<<us(sum.rawdirect)<<" direct="<<us(sum.direct)<<" rawsum="<<us(sum.rawsum)<<" sum="<<us(sum.sum)<<" ftry="<<sum.ftry<<" fpass="<<sum.fpass<<" squares="<<us(sum.squarechecks)<<" integral="<<sum.integral<<" hits="<<sum.hits.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return 0;}catch(const exception&e){cerr<<"ABORT "<<e.what()<<'\n';return 1;}}
