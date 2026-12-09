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
struct Acc{L width=0,primes=0,compatible=0,candidate=0,discriminants=0,squares=0,integral=0;vector<string> hits;};
// Middle segment a*q >= 4*B: exact T interval and residue progression.
using W=boost::multiprecision::uint256_t;
string us(U n){if(!n)return "0";string s;while(n){s+=char('0'+n%10);n/=10;}reverse(s.begin(),s.end());return s;}
void terminal(const Pref&t,L q,Acc&v){++v.primes;if(!compat(t.A,t.B,q))return;++v.compatible;U Bp=U(t.B)*(2*U(q)-1);L d=narrow(U(t.a)*q-2*U(t.B));if(!(d&1)||d<2*U(t.B))throw logic_error("d invariant");L x0=q+2;U dx=U(d)*x0;if(dx<=Bp)throw logic_error("positive denominator");U e=(Bp+1)/2;
 U num=mul(dx,x0);if(num<e)return;U hi=(num-e)/(2*(dx-Bp)),lo=q+3;if(lo>hi)return;
 L i=inv(narrow(Bp%d),d);U r=i+1;while(r%4)r+=d;r=(r/4)%d;U first=lo+(r+d-lo%d)%d;if(first>hi)return;
 for(U T=first;T<=hi;){++v.candidate;U Q=0;W bigQ;bool big=false;if(2*T<=MAX/Bp){U n=Bp*(2*T);if(n<=e)throw logic_error("nonpositive Q");if((n-e)%d)throw logic_error("sum congruence");Q=(n-e)/d;}else{W n=W(Bp)*2*W(T)-W(e);if(n%d)throw logic_error("wide congruence");bigQ=n/d;if(bigQ>W(MAX))big=true;else Q=U(bigQ);}
 U h=0;bool square=false;
 if(!big&&T<=LM){U TT=T*T;if((Q&1)&&Q<TT){++v.discriminants;U del=TT-Q;L hh=root(del);if(U(hh)*hh==del){square=true;h=hh;}}}else{W TT=W(T)*T,QQ=big?bigQ:W(Q);if((QQ&1)!=0&&QQ<TT){++v.discriminants;W del=TT-QQ,hh=sqrt(del);if(hh*hh==del){square=true;if(hh>W(MAX))throw overflow_error("root");h=U(hh);}}}
 if(square){++v.squares;U x=T-h,y=T+h;if(x>q&&x<y&&(x&1)&&(y&1)){++v.integral;Z left=Z(t.B)*(2*Z(q)-1)*(2*Z(x)-1)*(2*Z(y)-1)+1,right=Z(C)*t.A*q*Z(x)*Z(y);if(left!=right)throw logic_error("equation mismatch");if(x>LM||y>LM){string s="UNRESOLVED";for(L p:t.p)s+=" "+to_string(p);s+=" "+to_string(q)+" "+us(x)+" "+us(y);v.hits.push_back(s);}else if(prime(L(x))&&prime(L(y))&&gc(U(C)*t.A*q,2*x-1)==1&&gc(U(C)*t.A*q,2*y-1)==1&&gc(Bp,x)==1&&gc(Bp,y)==1&&gc(x,2*y-1)==1&&gc(y,2*x-1)==1){string s="HIT";for(L p:t.p)s+=" "+to_string(p);s+=" "+to_string(q)+" "+us(x)+" "+us(y);v.hits.push_back(s);}}}
 if(hi-T<d)break;T+=d;}}
void run(const Pref&t,Acc&v){L lo=narrow(max(U(t.lo),ceildiv(4*U(t.B),t.a))),hi=narrow(min(U(t.hi),ceildiv(5*U(t.B),t.a)-1));if(lo>hi)return;v.width+=hi-lo+1;if(!(lo&1))++lo;if(!(hi&1))--hi;if(lo>hi)return;if(U(hi)>U(SL)*SL)throw logic_error("sieve bound");constexpr L N=1<<19;vector<unsigned char> mark(N);
 for(L l=lo;l<=hi;){L h=min(hi,l+2*(N-1)),n=(h-l)/2+1;fill(mark.begin(),mark.begin()+n,0);for(L p:ps){if(p==2)continue;if(p>h/p)break;L start=narrow(max(U(p)*p,ceildiv(l,p)*p));if(!(start&1))start+=p;if(start>h)continue;for(L j=(start-l)/2;j<n;j+=p)mark[j]=1;}for(L j=0;j<n;++j)if(!mark[j])terminal(t,l+2*j,v);if(h==hi)break;l=h+2;}}
void merge(Acc&a,const Acc&b){a.width+=b.width;a.primes+=b.primes;a.compatible+=b.compatible;a.candidate+=b.candidate;a.discriminants+=b.discriminants;a.squares+=b.squares;a.integral+=b.integral;a.hits.insert(a.hits.end(),b.hits.begin(),b.hits.end());}
int main(int argc,char**argv){try{if(argc!=3)throw runtime_error("width_min width_max");L W0=stoull(argv[1]),W1=stoull(argv[2]);if(W0<=1000000||W0>W1)throw runtime_error("bad range");init();path[0]=P;dfs(P,2*P-1,6,P);vector<Pref> jobs;for(auto&t:prefs){L w=t.hi-t.lo+1;if(w>=W0&&w<=W1)jobs.push_back(t);}cout<<"BRANCH c=122 p=17 widths="<<W0<<".."<<W1<<" prefixes="<<jobs.size()<<"/"<<total<<endl;Acc sum;string error;L done=0;auto start=chrono::steady_clock::now();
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
 if(!error.empty())throw runtime_error(error);if(done!=jobs.size())throw logic_error("coverage");sort(sum.hits.begin(),sum.hits.end());for(auto&s:sum.hits)cout<<s<<'\n';cout<<"COMPLETE prefixes="<<done<<" raw="<<sum.width<<" primes="<<sum.primes<<" compatible="<<sum.compatible<<" sum_candidates="<<sum.candidate<<" discriminants="<<sum.discriminants<<" squares="<<sum.squares<<" integral="<<sum.integral<<" hits="<<sum.hits.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return 0;}catch(const exception&e){cerr<<"ABORT "<<e.what()<<'\n';return 1;}}
