#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <numeric>
#include <stdexcept>
#include <string>
#include <cmath>
#include <gmpxx.h>
#include <chrono>
#include <atomic>
#include <omp.h>
#include <map>
using U=__uint128_t; using L=uint64_t; using Z=mpz_class;
constexpr U MAX=~U(0); constexpr L LIM=~L(0); L C=122, P=17;
std::string str(U v){if(!v)return "0";std::string s;while(v){s+=char('0'+v%10);v/=10;}std::reverse(s.begin(),s.end());return s;}
Z z(U v){return Z(str(v));} U mul(U a,U b){if(b&&a>MAX/b)throw std::overflow_error("mul");return a*b;} L narrow(U a){if(a>LIM)throw std::overflow_error("narrow");return a;} U gc(U a,U b){while(b){U t=a%b;a=b;b=t;}return a;} U powi(U a,int k){U v=1;while(k--)v=mul(v,a);return v;}
const L SL=2000000;std::vector<bool> isp(SL+1,true);std::vector<L> ps;
void init(){isp[0]=isp[1]=false;for(L p=2;p<=SL;++p)if(isp[p]){ps.push_back(p);if(p<=SL/p)for(L q=p*p;q<=SL;q+=p)isp[q]=false;}}
bool prime(L n){if(n<=SL)return isp[n];for(L p:ps){if(p>n/p)return true;if(n%p==0)return false;}for(L p=(SL+1)|1;p<=n/p;p+=2)if(n%p==0)return false;return true;}
L nextp(L n){if(n<SL){auto t=std::upper_bound(ps.begin(),ps.end(),n);if(t!=ps.end())return *t;}for(L v=(n+1)|1;v>n;v+=2)if(prime(v))return v;throw std::overflow_error("nextp");}
bool compat(L A,L B,L p){return B%p&&gc(U(C)*A,2*U(p)-1)==1;}
bool ratio(L B,U CA,L q,int r){try{return mul(B,powi(2*U(q)-1,r))<mul(CA,powi(q,r));}catch(const std::overflow_error&){Z a,b;Z Q=z(q),R=2*Q-1;mpz_pow_ui(a.get_mpz_t(),R.get_mpz_t(),r);mpz_pow_ui(b.get_mpz_t(),Q.get_mpz_t(),r);return z(B)*a<z(CA)*b;}}
struct Pref{L A,B,lo,hi;std::array<L,4> p;};std::vector<Pref> prefs;std::array<L,4> path;
void dfs(L A,L B,int r,L prev){U CA=U(C)*A,T=U(B)<<r;if(T<=CA||gc(C,B)!=1)return;U D=T-CA;L lo=narrow(std::max(U(prev)+1,(U(B)<<(r-1))/D+1)),hi=narrow((r*(U(B)<<(r-1))-1)/D);if(lo>hi||!ratio(B,CA,lo,r))return;L a=lo,b=hi;while(a<b){L m=a+(b-a+1)/2;if(ratio(B,CA,m,r))a=m;else b=m-1;}hi=a;L q=lo-1;Z Q=1,R=1;for(int i=0;i<r;++i){do{q=nextp(q);}while(!compat(A,B,q));if(i==0&&q>hi)return;Q*=z(q);R*=2*z(q)-1;}if(z(B)*R>=z(CA)*Q)return;if(r==3){prefs.push_back({A,B,lo,hi,path});return;}for(L p=nextp(lo-1);p<=hi;p=nextp(p))if(compat(A,B,p)){path[7-r]=p;dfs(narrow(U(A)*p),narrow(U(B)*(2*U(p)-1)),r-1,p);}}
// Factorization accelerator: bounded search; every accepted leaf is certified.
struct Factorer {
 unsigned long budget; L seed=0x9e3779b97f4a7c15ULL;
 L random(){seed^=seed<<13;seed^=seed>>7;seed^=seed<<17;return seed;}
 bool spend(unsigned long n=1){if(budget<n){budget=0;return false;}budget-=n;return true;}
 Z rho(const Z&n){if(mpz_even_p(n.get_mpz_t()))return 2;for(int tries=0;tries<8&&budget;tries++){
   Z y=z(random())%(n-1)+1,c=z(random())%(n-1)+1,x,ys,q=1,g=1,tmp;unsigned long r=1;
   auto step=[&](Z&v){v=(v*v+c)%n;};
   while(g==1&&budget){x=y;for(unsigned long i=0;i<r;i++){if(!spend())return 0;step(y);}unsigned long k=0;
    while(k<r&&g==1){ys=y;unsigned long b=std::min(64UL,r-k);q=1;for(unsigned long i=0;i<b;i++){if(!spend())return 0;step(y);tmp=x-y;if(tmp<0)tmp=-tmp;q=(q*tmp)%n;}mpz_gcd(g.get_mpz_t(),q.get_mpz_t(),n.get_mpz_t());k+=b;}if(r>budget+1)break;r*=2;}
   if(g==n){do{if(!spend())return 0;step(ys);tmp=x-ys;if(tmp<0)tmp=-tmp;mpz_gcd(g.get_mpz_t(),tmp.get_mpz_t(),n.get_mpz_t());}while(g==1);}if(g>1&&g<n&&n%g==0)return g;}return 0;}
 bool cert(const Z&n,int depth){if(n<=SL)return n>=2&&isp[n.get_ui()];if(depth>60||!budget)return false;if(mpz_probab_prime_p(n.get_mpz_t(),15)==0)return false;
  std::vector<Z> f;if(!factor(n-1,f,depth+1))return false;Z product=1;for(auto&p:f)product*=p;if(product!=n-1)throw std::logic_error("bad n-1 factors");std::sort(f.begin(),f.end());f.erase(std::unique(f.begin(),f.end()),f.end());Z nm=n-1,power,g,ex;
  for(auto&p:f){bool pass=false;ex=nm/p;for(unsigned long a=2;a<=128&&a<n;++a){if(!spend(4))return false;Z base=a;mpz_powm(power.get_mpz_t(),base.get_mpz_t(),nm.get_mpz_t(),n.get_mpz_t());if(power!=1)continue;mpz_powm(power.get_mpz_t(),base.get_mpz_t(),ex.get_mpz_t(),n.get_mpz_t());power-=1;mpz_gcd(g.get_mpz_t(),power.get_mpz_t(),n.get_mpz_t());if(g==1){pass=true;break;}}if(!pass)return false;}return true;}
 bool factor(Z n,std::vector<Z>&out,int depth=0){if(n==1)return true;if(n<1||depth>60||!budget)return false;if(n<=SL){L v=n.get_ui();for(L p:ps){if(p>v/p)break;while(v%p==0){out.push_back(Z(p));v/=p;}}if(v>1)out.push_back(Z(v));return true;}for(L p:ps){if(p>97)break;while(mpz_divisible_ui_p(n.get_mpz_t(),p)){out.push_back(Z(p));n/=p;}}if(n==1)return true;if(n<=SL)return factor(n,out,depth+1);if(mpz_probab_prime_p(n.get_mpz_t(),15)>0){if(!cert(n,depth+1))return false;out.push_back(n);return true;}Z g=rho(n);if(g<=1||g>=n||n%g!=0)return false;return factor(g,out,depth+1)&&factor(n/g,out,depth+1);}
};
U fromz(const Z&n){if(n<0||mpz_sizeinbase(n.get_mpz_t(),2)>128)throw std::overflow_error("GMP conversion");U v=0;size_t k=0;mpz_export(&v,&k,-1,sizeof(U),0,0,n.get_mpz_t());if(k>1)throw std::overflow_error("export");return v;}
L root(U n){long double f=sqrtl((long double)n);L r=f>=ldexpl(1.0L,64)?LIM:L(f);while(U(r)*r>n)--r;while(r<LIM&&U(r+1)*(r+1)<=n)++r;return r;}
U add(U a,U b){if(a>MAX-b)throw std::overflow_error("add");return a+b;}
U ceildiv(U a,U b){return a/b+(a%b!=0);}
L inv(L a,L m){if(m==1)return 0;using I=__int128_t;I s=0,t=1;L x=m,y=a%m;while(y){L q=x/y,r=x%y;x=y;y=r;I u=s-I(q)*t;s=t;t=u;}if(x!=1)throw std::logic_error("inverse");s%=I(m);if(s<0)s+=m;return L(s);}
struct Task{L A,B,d,lo,hi;U H;std::array<L,5> p;};struct Range{U first=0,last=0,count=0;};struct Acc{U raw=0,direct=0,sum=0,divisors=0;L next=0,tasks=0,empty=0,ftry=0,fpass=0;std::vector<std::string> hits;};
U wof(const Task&t,L x){U n=mul(t.d,x);if(n<=t.B)throw std::logic_error("w positivity");return (n-t.B)/2;}
Range sumrange(const Task&t){U w0=wof(t,t.lo),w1=wof(t,t.hi);U low=ceildiv(add(t.B,add(w1,ceildiv(t.H,w1))),t.d),high=add(t.B,add(w0,t.H/w0))/t.d;L e=(U(t.B)+1)/2;L res=U(e%t.d)*inv((2*U(t.B))%t.d,t.d)%t.d;U first=add(low,(U(res)+t.d-low%t.d)%t.d);if(first>high)return {};return {first,high,(high-first)/t.d+1};}
void hit(const Task&t,U x,U y,Acc&a){if(x<t.lo||x>t.hi||x>=y||!(x&1)||!(y&1))return;U w=wof(t,narrow(x)),v=(mul(t.d,y)-t.B)/2;if(t.H%w||t.H/w!=v)throw std::logic_error("bad hit");if(!prime(narrow(x)))return;if(y<=LIM&&!prime(L(y)))return;if(gc(U(C)*t.A,2*x-1)!=1||gc(U(C)*t.A,2*y-1)!=1||gc(t.B,x)!=1||gc(t.B,y)!=1||gc(x,2*y-1)!=1||gc(y,2*x-1)!=1)return;std::string s="PAIR";for(L p:t.p)s+=" "+std::to_string(p);s+=" "+str(x)+" "+str(y)+(y>LIM?" UNRESOLVED-y":" CERTIFIED");a.hits.push_back(s);}
void fromw(const Task&t,U w,Acc&a){if(t.H%w)return;U v=t.H/w;if(v<=w)return;U X=add(2*w,t.B),Y=add(mul(2,v),t.B);if(X%t.d||Y%t.d)return;hit(t,X/t.d,Y/t.d,a);}
bool factscan(const Task&t,Acc&a){++a.ftry;Factorer f{100000};std::vector<Z> factors;Z H=z(t.H);if(!f.factor(H,factors))return false;Z product=1;for(auto&p:factors)product*=p;if(product!=H)throw std::logic_error("incomplete factorization");std::map<U,int> powers;for(auto&p:factors)++powers[fromz(p)];std::vector<std::pair<U,int>> fac(powers.begin(),powers.end());U wl=wof(t,t.lo),wh=wof(t,t.hi);auto dfs=[&](auto&&self,size_t j,U w)->void{if(w>wh)return;if(j==fac.size()){if(w>=wl){++a.divisors;fromw(t,w,a);}return;}auto[p,k]=fac[j];for(int i=0;i<=k;i++){self(self,j+1,w);if(i==k||w>wh/p)break;w*=p;}};dfs(dfs,0,1);++a.fpass;return true;}
void direct(const Task&t,Acc&a){L xlo=t.lo,xhi=t.hi;if(xlo<=SL){auto it=std::lower_bound(ps.begin(),ps.end(),xlo);for(;it!=ps.end()&&*it<=xhi;++it){L x=*it;if(!compat(t.A,t.B,x))continue;++a.direct;fromw(t,wof(t,x),a);}if(xhi<=SL)return;xlo=SL+1;if(!(xlo&1))++xlo;}L width=(xhi-xlo)/2+1;U w0=wof(t,xlo);L M=1;std::vector<L> offsets{0};if(t.H&1){offsets={L((w0&1)?0:1)};M=2;}
 for(L p:{3,5,7,11,13,17,19}){if(width<16*M||offsets.size()*p>1000000)break;std::vector<bool> good(p,false);bool rt=U(C)*t.A%p==0;L d=t.d%p,B=t.B%p,e=((U(t.B)+1)/2)%p;for(L j=0;j<p;++j){L x=(xlo%p+2*j)%p;if(!x||(rt&&(2*x+p-1)%p==0))continue;L u=(d*x+p-B)%p,rhs=(B*x+p-e)%p;for(L y=1;y<p;++y)if((!rt||(2*y+p-1)%p!=0)&&u*y%p==rhs){good[j]=true;break;}}std::vector<L> next;for(L o:offsets)for(L k=0;k<p;++k){L j=o+M*k;if(j<width&&good[j%p])next.push_back(j);}offsets.swap(next);M*=p;}
 for(L o:offsets){if(o>=width)continue;U w=w0+U(t.d)*o,step=U(t.d)*M;for(L j=o;;){++a.direct;fromw(t,w,a);if(width-1-j<M)break;j+=M;w+=step;}}}
constexpr L QR64=0x202021202030213ULL;
void sums(const Task&t,Range r,Acc&a){if(!r.count)return;if(r.last>LIM||r.count>LIM)throw std::overflow_error("large T");L width=L(r.count);U e=(U(t.B)+1)/2,V=mul(2*U(t.B),r.first);if(V<=e||(V-e)%t.d)throw std::logic_error("T progression");U Q0=(V-e)/t.d,Qstep=2*U(t.B);add(Q0,mul(Qstep,width-1));L M=1;std::vector<L> offsets{0};auto extend=[&](L m,const std::vector<bool>&good){std::vector<L> next;for(L o:offsets)for(L k=0;k<m;++k){L j=o+M*k;if(j<width&&good[j%m])next.push_back(j);}offsets.swap(next);M*=m;};
 if(width>=128){std::vector<bool> good(64,false);for(L j=0;j<64;j++){L T=(r.first%64+(t.d%64)*j)%64,Q=(Q0%64+(Qstep%64)*j)%64;good[j]=(Q&1)&&((QR64>>((T*T+64-Q)%64))&1);}extend(64,good);}
 for(L p:{3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61}){if(width<32*U(M)||offsets.empty()||U(offsets.size())*p>2000000||M>LIM/p)break;std::vector<bool> good(p,false),qr(p,false);for(L j=0;j<p;j++)qr[j*j%p]=true;bool rt=U(C)*t.A%p==0;for(L j=0;j<p;j++){L T=(r.first%p+(t.d%p)*j)%p,Q=(Q0%p+(Qstep%p)*j)%p;if(t.lo>p&&!Q)continue;if(rt&&(4*Q+4*p+1-4*T)%p==0)continue;good[j]=qr[(T*T+p-Q)%p];}extend(p,good);}
 for(L o:offsets){U T=r.first+U(t.d)*o,Q=Q0+Qstep*o,step=U(t.d)*M,qstep=Qstep*M;for(L j=o;;){++a.sum;U tt=T*T;if((Q&1)&&tt>Q){U delta=tt-Q;if((QR64>>unsigned(delta%64))&1){L h=root(delta);if(U(h)*h==delta&&h<T)hit(t,T-h,T+h,a);}}if(width-1-j<M)break;j+=M;T+=step;Q+=qstep;}}}
void scan(const Task&t,Acc&a){Range r=sumrange(t);if(!r.count){++a.empty;return;}U raw=(t.hi-t.lo)/2+1,w0=wof(t,t.lo);a.raw+=raw;U cut=root(t.H/t.d/8);L k=0;if(cut>=w0)k=narrow(std::min(raw,(cut-w0)/t.d+1));U costD=raw/8+1,costS=r.last<=LIM?r.count:MAX,costSplit=MAX;Task left=t,right=t;Range rr;if(k>0&&k<raw){left.hi=t.lo+2*(k-1);right.lo=t.lo+2*k;rr=sumrange(right);if(rr.last<=LIM)costSplit=k/8+1+rr.count;}U cost=std::min(costD,std::min(costS,costSplit));if(cost>=200000&&factscan(t,a))return;if(costS<=costD&&costS<=costSplit){sums(t,r,a);return;}if(costSplit<costD){direct(left,a);sums(right,rr,a);return;}direct(t,a);}
void terminal(const Pref&t,L q,Acc&a){++a.next;L A=narrow(U(t.A)*q),B=narrow(U(t.B)*(2*U(q)-1));U CA=U(C)*A,BB=4*U(B);if(BB<=CA)return;L d=narrow((BB-CA)/2);if(!(d&1)||gc(d,B)!=1)throw std::logic_error("d invariant");U b2=U(B)*B,de=U(d)*((U(B)+1)/2);if(b2<=de)return;if((b2-de)%4)throw std::logic_error("H parity");U H=(b2-de)/4;if(!H)return;L lo=narrow(std::max(U(q)+1,U(B)/d+1));if(!(lo&1))++lo;L hi=narrow((U(B)+2*U(root(H-1)))/d);if(!(hi&1))--hi;if(lo>hi)return;Task x{A,B,d,lo,hi,H,{t.p[0],t.p[1],t.p[2],t.p[3],q}};++a.tasks;scan(x,a);}
void merge(Acc&a,const Acc&b){a.raw+=b.raw;a.direct+=b.direct;a.sum+=b.sum;a.divisors+=b.divisors;a.next+=b.next;a.tasks+=b.tasks;a.empty+=b.empty;a.ftry+=b.ftry;a.fpass+=b.fpass;a.hits.insert(a.hits.end(),b.hits.begin(),b.hits.end());}
int main(int argc,char**argv){try{if(argc!=5)throw std::runtime_error("C P width_min width_max");C=std::stoull(argv[1]);P=std::stoull(argv[2]);L W0=std::stoull(argv[3]),W1=std::stoull(argv[4]);if(C%8!=2||P<3||!(P&1)||W0<1||W0>W1)throw std::runtime_error("bad args");init();if(!prime(P))throw std::runtime_error("bad first prime");path[0]=P;dfs(P,2*P-1,6,P);U totalW=0,selectedW=0;std::vector<Pref> jobs;for(auto&t:prefs){L w=t.hi-t.lo+1;totalW+=w;if(w>=W0&&w<=W1){jobs.push_back(t);selectedW+=w;}}std::cout<<"BRANCH c="<<C<<" p="<<P<<" widths="<<W0<<".."<<W1<<" prefixes="<<jobs.size()<<"/"<<prefs.size()<<" raw4="<<str(selectedW)<<"/"<<str(totalW)<<std::endl;auto start=std::chrono::steady_clock::now();std::atomic<L>done{0};std::string err;Acc total;
 #pragma omp parallel
 {Acc loc;
 #pragma omp for schedule(dynamic,1)
 for(size_t i=0;i<jobs.size();i++){auto&t=jobs[i];try{for(L q=nextp(t.lo-1);q<=t.hi;q=nextp(q))if(compat(t.A,t.B,q))terminal(t,q,loc);}catch(const std::exception&e){
 #pragma omp critical
 {if(err.empty()){err=e.what();for(L p:t.p)err+=" "+std::to_string(p);}}}L n=++done;if(n%100==0){
 #pragma omp critical
 std::cout<<"PROGRESS "<<n<<"/"<<jobs.size()<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;}}
 #pragma omp critical
 merge(total,loc);}
 if(!err.empty())throw std::runtime_error(err);if(done!=jobs.size())throw std::logic_error("missing prefix");std::sort(total.hits.begin(),total.hits.end());for(auto&s:total.hits)std::cout<<s<<"\n";std::cout<<"COMPLETE prefixes="<<jobs.size()<<" next="<<total.next<<" terminal="<<total.tasks<<" empty="<<total.empty<<" raw="<<str(total.raw)<<" direct="<<str(total.direct)<<" sum="<<str(total.sum)<<" factors="<<total.fpass<<"/"<<total.ftry<<" divisors="<<str(total.divisors)<<" pairs="<<total.hits.size()<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;return 0;}catch(const std::exception&e){std::cerr<<"ABORT "<<e.what()<<std::endl;return 1;}}
