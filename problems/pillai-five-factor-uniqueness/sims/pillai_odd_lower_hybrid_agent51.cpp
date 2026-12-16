#include <bits/stdc++.h>
#include <omp.h>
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
struct Acc{L width=0,primes=0,compatible=0,empty=0,tasks=0,skipped=0,split=0,direct_tasks=0,sum_tasks=0;U direct=0,rawdirect=0,sum=0,squarechecks=0,rawsum=0;L integral=0;vector<string> hits;};
struct Task{const Pref&t;L q,d;U b,e,x0,tlo,res;W H;U hsmall=0;bool smallH=false;};
// The two-factor equation: d*x*y = b*(x+y)-e, w=(d*x-b)/2.
U tmax(const Task&t,U x){U dx=mul(t.d,x);if(dx<=t.b)throw logic_error("tmax denominator");U den=2*(dx-t.b);if(x<=MAX/dx){U n=dx*x;if(n<t.e)return 0;return (n-t.e)/den;}W n=W(dx)*W(x);if(n<t.e)return 0;return fromw((n-W(t.e))/den);}
U firstres(U lo,U r,L d){U off=(r+d-lo%d)%d;if(lo>MAX-off)throw overflow_error("residue");return lo+off;}
U countsum(U hi,U first,L d){return hi<first?0:(hi-first)/d+1;}
U wof(const Task&t,U x){U dx=mul(t.d,x);if(dx<=t.b||((dx-t.b)&1))throw logic_error("w");return (dx-t.b)/2;}
void hit(const Task&t,U x,U y,Acc&v){if(x<t.x0||x>=y||!(x&1)||!(y&1))return;Z lhs=Z(t.t.B)*(2*Z(t.q)-1)*(2*Z(x)-1)*(2*Z(y)-1)+1,rhs=Z(C)*t.t.A*t.q*Z(x)*Z(y);if(lhs!=rhs)throw logic_error("bad pair");++v.integral;
 string s="PAIR";for(L p:t.t.p)s+=" "+to_string(p);s+=" "+to_string(t.q)+" "+us(x)+" "+us(y);if(x>LM||y>LM){s+=" UNRESOLVED";}else{s+=prime(L(x))&&prime(L(y))?" PRIME":" COMPOSITE";}v.hits.push_back(s);}
void fromdiv(const Task&t,U w,Acc&v){if(!w)throw logic_error("zero w");W vv=t.H/w;if(vv<=w||vv*w!=t.H)return;U vv128=fromw(vv);if(vv128>(MAX-t.b)/2)throw overflow_error("v too wide");U X=t.b+2*w,Y=t.b+2*vv128;if(X%t.d||Y%t.d)return;hit(t,X/t.d,Y/t.d,v);}
constexpr L QR64=0x202021202030213ULL;
L qrmod(int n){L s=0;for(int j=0;j<n;++j)s|=L(1)<<((j*j)%n);return s;}
const L QR63=qrmod(63),QR61=qrmod(61);
bool squarefast(U delta,U&h){if(!((QR64>>(delta%64))&1)||!((QR63>>(delta%63))&1)||!((QR61>>(delta%61))&1))return false;L r=root(delta);if(U(r)*r!=delta)return false;h=r;return true;}
// Check all T in the residue progression, with exact wide fallback.
void sumscan(const Task&t,U first,U hi,Acc&v){if(first>hi)return;++v.sum_tasks;v.rawsum+=countsum(hi,first,t.d);
 if(hi<=LM&&2*hi<=MAX/t.b){U n=t.b*(2*first);if(n<t.e||(n-t.e)%t.d)throw logic_error("sum congruence");U Q=(n-t.e)/t.d,T=first,step=2*t.b;
  for(;;){++v.sum;U TT=T*T;if((Q&1)&&Q<TT){U delta=TT-Q,h;if(squarefast(delta,h)){++v.squarechecks;hit(t,T-h,T+h,v);}}if(hi-T<t.d)break;T+=t.d;Q+=step;}
 }else{W n=W(t.b)*2*W(first);if(n<t.e||(n-t.e)%t.d)throw logic_error("sum wide congruence");W Q=(n-t.e)/t.d,step=W(t.b)*2;for(U T=first;;){++v.sum;W TT=W(T)*T;if((Q&1)!=0&&Q<TT){W delta=TT-Q;U h=0;bool good=false;if(delta<=WMAX){good=squarefast(U(delta),h);}else if((QR64>>L(delta%64))&1){W r=sqrt(delta);if(r*r==delta){h=fromw(r);good=true;}}if(good){++v.squarechecks;if(h>=T||T>MAX-h)throw overflow_error("wide pair");hit(t,T-h,T+h,v);}}if(hi-T<t.d)break;T+=t.d;Q+=step;}}
}
// A direct residue mask for each prime: exclude x=0, noninvertible impossible y, y=0, and forbidden transforms.
// The word mask for each residue phase is a periodic 64-bit copy of the allowed-j residues.
struct Mask{L p;array<L,23> m;};
vector<Mask> make_masks(const Task&t,U w0){vector<Mask> out;for(L p:{3,5,7,11,13,17,19,23}){bool rt=(U(C)*t.t.A*t.q)%p==0;L d=t.d%p,b=t.b%p,e=t.e%p,x=t.x0%p;L good=0;for(L j=0;j<p;++j){L z=(x+2*j)%p;if(!z||(rt&&(2*z+p-1)%p==0))continue;L u=(d*z+p-b)%p,n=(b*z+p-e)%p;if(!u){if(n)continue;}else{if(!n)continue;if(rt&&(2*n+p-u)%p==0)continue;}good|=L(1)<<j;}Mask m;m.p=p;for(L j=0;j<p;++j){L z=0;for(L k=0;k<64;++k)if((good>>((j+k)%p))&1)z|=L(1)<<k;m.m[j]=z;}out.push_back(m);}return out;}
void directscan(const Task&t,U count,Acc&v){if(!count)return;++v.direct_tasks;v.rawdirect+=count;U w0=wof(t,t.x0);bool Hodd=(t.H&1)!=0;auto test=[&](U j){U w=w0+U(t.d)*j;if(Hodd&&!(w&1))return;++v.direct;if(t.smallH){if(t.hsmall%w==0)fromdiv(t,w,v);}else{if(t.H%w==0)fromdiv(t,w,v);}};
 if(count<512||count>LM){for(U j=0;j<count;++j)test(j);return;}
 auto masks=make_masks(t,w0);L N=L(count),base=0;while(base<N){L m=~L(0);for(auto&s:masks)m&=s.m[base%s.p];if(Hodd){bool odd=(w0&1)^(base&1);m&=odd?0x5555555555555555ULL:0xaaaaaaaaaaaaaaaaULL;}L rem=N-base;if(rem<64)m&=(L(1)<<rem)-1;while(m){int z=__builtin_ctzll(m);test(base+z);m&=m-1;}if(rem<=64)break;base+=64;}}
// Complete only q with selected cost bound (0 means no cap); skipped tasks are explicitly counted.
L COSTCAP=0;U LO_DNUM=1,HI_DNUM=32,D_DEN=16;L RMIN=0,RMAX=1;
void terminal(const Pref&t,L q,Acc&v){++v.primes;if(!compat(t.A,t.B,q))return;++v.compatible;U bp=U(t.B)*(2*U(q)-1),e=(bp+1)/2;L d=narrow(U(t.a)*q-2*U(t.B));if(!(d&1)||!d||d>=2*U(t.B)||bp<=d)throw logic_error("lower d");U x0=max(U(q)+2,bp/d+1);if(!(x0&1))++x0;U tl=max(U(q)+3,2*bp/d);L i=inv(narrow(bp%d),d);U r=i+1;while(r%4)r+=d;r=(r/4)%d;U first=firstres(tl,r,d);
 Task z{t,q,d,bp,e,x0,tl,r,0,0,false};U hi=tmax(z,x0);U ns=countsum(hi,first,d);if(!ns){++v.empty;return;}++v.tasks;
 U w0=wof(z,x0),wdmax=bp/2;if(w0>wdmax){++v.empty;return;}U ndmax=(wdmax-w0)/d+1;
 long double kf=(long double)bp/(2.L*d*sqrtl((long double)d));U k=kf>=ldexpl(1.0L,128)?MAX:U(kf);if(k>ndmax)k=ndmax;
 // Cost is only an algorithm choice; direct prefix and half-sum suffix cover every possible pair.
 U best=ns,nd=0,nhi=hi;if(ndmax<best){best=ndmax;nd=ndmax;nhi=0;}
 if(k&&k<ndmax){U xa=x0+2*k,hh=tmax(z,xa),n=countsum(hh,first,d);if(k+n<best){best=k+n;nd=k;nhi=hh;}}
 if(COSTCAP&&best>COSTCAP){++v.skipped;return;}
 if(nd){W b2=W(bp)*bp,de=W(d)*e;if(b2<=de)return;W diff=b2-de;if(diff%4)throw logic_error("H parity");z.H=diff/4;if(z.H<=WMAX){z.smallH=true;z.hsmall=U(z.H);}if(nhi>=first)++v.split;directscan(z,nd,v);}
 if(nhi>=first)sumscan(z,first,nhi,v);
}
void run(const Pref&t,Acc&v){U den=U(t.a)*D_DEN;L lo=narrow(max(U(t.lo),ceildiv(U(t.B)*(2*D_DEN+LO_DNUM),den))),hi=narrow(min(U(t.hi),ceildiv(U(t.B)*(2*D_DEN+HI_DNUM),den)-1));if(lo>hi)return;v.width+=hi-lo+1;if(!(lo&1))++lo;if(!(hi&1))--hi;if(lo>hi)return;if(U(hi)>U(SL)*SL)throw logic_error("sieve bound");constexpr L N=1<<19;vector<unsigned char> mark(N);
 for(L l=lo;l<=hi;){L h=min(hi,l+2*(N-1)),n=(h-l)/2+1;fill(mark.begin(),mark.begin()+n,0);for(L p:ps){if(p==2)continue;if(p>h/p)break;L start=narrow(max(U(p)*p,ceildiv(l,p)*p));if(!(start&1))start+=p;if(start>h)continue;for(L j=(start-l)/2;j<n;j+=p)mark[j]=1;}for(L j=0;j<n;++j)if(!mark[j])terminal(t,l+2*j,v);if(h==hi)break;l=h+2;}}
void merge(Acc&a,const Acc&b){a.width+=b.width;a.primes+=b.primes;a.compatible+=b.compatible;a.empty+=b.empty;a.tasks+=b.tasks;a.skipped+=b.skipped;a.split+=b.split;a.direct_tasks+=b.direct_tasks;a.sum_tasks+=b.sum_tasks;a.direct+=b.direct;a.rawdirect+=b.rawdirect;a.sum+=b.sum;a.rawsum+=b.rawsum;a.squarechecks+=b.squarechecks;a.integral+=b.integral;a.hits.insert(a.hits.end(),b.hits.begin(),b.hits.end());}
int main(int argc,char**argv){try{if(argc!=7)throw runtime_error("Rmin Rmax dlow_num dhigh_num dden costcap");RMIN=stoull(argv[1]);RMAX=stoull(argv[2]);LO_DNUM=stoull(argv[3]);HI_DNUM=stoull(argv[4]);D_DEN=stoull(argv[5]);COSTCAP=stoull(argv[6]);if(RMIN>=RMAX||!D_DEN||LO_DNUM>=HI_DNUM||HI_DNUM>2*D_DEN)throw runtime_error("bad range");init();path[0]=P;dfs(P,2*P-1,6,P);vector<Pref> jobs;for(auto&t:prefs)if(U(t.B)>U(RMIN)*t.a*t.a&&U(t.B)<=U(RMAX)*t.a*t.a)jobs.push_back(t);cout<<"BRANCH c=122 p=17 ratio="<<RMIN<<".."<<RMAX<<" d/B="<<us(LO_DNUM)<<".."<<us(HI_DNUM)<<" / "<<us(D_DEN)<<" cap="<<COSTCAP<<" prefixes="<<jobs.size()<<"/"<<prefs.size()<<endl;Acc sum;string error;L done=0;auto start=chrono::steady_clock::now();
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
 if(!error.empty())throw runtime_error(error);if(done!=jobs.size())throw logic_error("coverage");sort(sum.hits.begin(),sum.hits.end());for(auto&s:sum.hits)cout<<s<<'\n';cout<<"COMPLETE prefixes="<<done<<" raw="<<sum.width<<" primes="<<sum.primes<<" compatible="<<sum.compatible<<" empty="<<sum.empty<<" tasks="<<sum.tasks<<" skipped="<<sum.skipped<<" split="<<sum.split<<" direct_tasks="<<sum.direct_tasks<<" sum_tasks="<<sum.sum_tasks<<" rawdirect="<<us(sum.rawdirect)<<" direct="<<us(sum.direct)<<" rawsum="<<us(sum.rawsum)<<" sum="<<us(sum.sum)<<" squares="<<us(sum.squarechecks)<<" integral="<<sum.integral<<" hits="<<sum.hits.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return 0;}catch(const exception&e){cerr<<"ABORT "<<e.what()<<'\n';return 1;}}
