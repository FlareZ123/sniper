
// Agent42: fixed-c even seven-prime exact uncapped search.
// g++ -O3 -march=native -std=c++17 -fopenmp even7.cpp -lgmpxx -lgmp -o even7
#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <map>
#include <sstream>
#include <functional>
#include <cstdio>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
#include <gmpxx.h>
#include <omp.h>
using L=uint64_t; using U=__uint128_t; using I=__int128_t;
constexpr U UM=~U(0); constexpr L LM=~L(0);
void req(bool b,const char*s){if(!b)throw std::runtime_error(s);}
U mul(U a,U b){req(!b||a<=UM/b,"u128 multiply overflow");return a*b;}
U add(U a,U b){req(a<=UM-b,"u128 add overflow");return a+b;}
L nar(U a){req(a<=LM,"u64 overflow");return L(a);}
std::string str(U a){if(!a)return "0";std::string s;while(a){s+=char('0'+a%10);a/=10;}std::reverse(s.begin(),s.end());return s;}
U gcd(U a,U b){while(b){U r=a%b;a=b;b=r;}return a;}
U pw(U a,int k){U z=1;while(k--)z=mul(z,a);return z;}
U ceildiv(U a,U b){return a/b+(a%b!=0);}
L sqrtU(U n){long double f=sqrtl((long double)n);L r=f>=ldexpl(1.0L,64)?LM:L(f);while(U(r)*r>n)--r;while(r<LM&&U(r+1)*(r+1)<=n)++r;return r;}
L invmod(L a,L m){if(m==1)return 0;L r0=m,r1=a%m;I t0=0,t1=1;while(r1){L q=r0/r1,r=r0%r1;I t=t0-I(q)*t1;r0=r1;r1=r;t0=t1;t1=t;}req(r0==1,"nonunit inverse");I z=t0%I(m);if(z<0)z+=m;return L(z);}
constexpr L S=10000000;
std::vector<bool> isp(S+1,true);
std::vector<L> ps;
void init(){isp[0]=isp[1]=false;for(L p=2;p<=S;++p)if(isp[p]){ps.push_back(p);if(p<=S/p)for(L q=p*p;q<=S;q+=p)isp[q]=false;}}
bool prime(L p){if(p<=S)return isp[p];for(L q:ps){if(q>p/q)return true;if(p%q==0)return false;}for(L q=(S+1)|1;q<=p/q;q+=2)if(p%q==0)return false;return true;}

constexpr L BS=1<<20;
L block=LM;std::vector<bool> segment;
L nextp(L p){
 if(p<2)return 2;
 if(p<S){auto it=std::upper_bound(ps.begin(),ps.end(),p);if(it!=ps.end())return *it;}
 // Sufficient base primes for this exact segmented sieve.
 if(p<=1000000000000ULL){
  L q=(p+1)|1;
  for(;;q+=2){
   L b=q/BS*BS;
   if(b!=block){
    block=b;segment.assign(BS,true);L end=b+BS-1;
    for(L t:ps){if(t>end/t)break;L start=std::max(t*t,((b+t-1)/t)*t);for(L j=start;j<=end;j+=t)segment[j-b]=false;}
   }
   if(segment[q-block])return q;
  }
 }
 req(p<LM-2,"prime overflow");L q=(p+1)|1;while(!prime(q)){req(q<LM-2,"prime overflow");q+=2;}return q;
}

L c;
struct Task {L A,B,d,lo,hi;U K;std::array<L,5> path;};
std::array<L,5> path;
std::vector<Task> tasks;
std::array<L,7> nodes{};
L maxprefix=0;int skipr=-1;std::set<L> skip;void flushTasks();
bool compat(L A,L B,L p){return B%p!=0&&gcd(U(c)*A,2*U(p)-1)==1;}
// GMP fallback for exact monotone ratio bounds when cross products exceed 128 bits.
mpz_class zz(U a){mpz_class z=(L)(a>>64);z<<=64;z+=(L)a;return z;}
bool ratioLess(L B,U C,U q,int r){
 try{return mul(B,pw(2*q-1,r))<mul(C,pw(q,r));}
 catch(const std::runtime_error&){mpz_class Q=zz(q),R=2*Q-1,a,b;mpz_pow_ui(a.get_mpz_t(),R.get_mpz_t(),r);mpz_pow_ui(b.get_mpz_t(),Q.get_mpz_t(),r);return B*a<zz(C)*b;}
}
void dfs(L A,L B,int r,L prev){
 if(gcd(c,B)!=1)return;
 U T=U(B)<<r,C=U(c)*A;if(T<=C)return;U D=T-C;nodes[r]++;
 if(!ratioLess(B,C,U(prev)+1,r))return;
 U low=std::max(U(prev)+1,(U(B)<<(r-1))/D+1);
 // first r individually admissible primes, respecting the positive-gap lower endpoint
 if(r>2){std::array<L,6> ahead{}; L p=nar(low-1);
 for(int i=0;i<r;++i){do{p=nextp(p);}while(!compat(A,B,p));ahead[i]=p;}
 bool reject=false;
 try{U Q=1,R=1;for(int i=0;i<r;++i){Q=mul(Q,ahead[i]);R=mul(R,2*U(ahead[i])-1);}reject=mul(B,R)>=mul(C,Q);}
 catch(const std::runtime_error&){mpz_class Q=1,R=1;for(int i=0;i<r;++i){Q*=ahead[i];R*=2*zz(ahead[i])-1;}reject=B*R>=zz(C)*Q;}
 if(reject)return;}
 if(r==2){
  req(D%4==0,"even terminal gap");L d=nar(D/2);req(!(d&1)&&B%4==3&&gcd(d,B)==1,"terminal invariant");
  U B2=U(B)*B,Z=mul(d,(U(B)+1)/2);if(B2<=Z)return;U K=B2-Z;
  L lo=nar(low);if(!(lo&1))lo=nar(U(lo)+1);
  L hi=nar((U(B)+sqrtU(K-1))/d);if(lo>hi)return;
  hi=lo+2*((hi-lo)/2);tasks.push_back({A,B,d,lo,hi,K,path});if(tasks.size()>=200000)flushTasks();return;
 }
 L l=nar(low),h=nar((r*(U(B)<<(r-1))-1)/D);if(l>h||!ratioLess(B,C,l,r))return;
 L a=l,b=h;while(a<b){L m=a+(b-a)/2+(b-a)%2;if(ratioLess(B,C,m,r))a=m;else b=m-1;}h=a;maxprefix=std::max(maxprefix,h);
 for(L p=nextp(l-1);p<=h;p=nextp(p))if(!(r==skipr&&skip.count(p))&&compat(A,B,p)){path[7-r]=p;dfs(nar(U(A)*p),nar(U(B)*(2*U(p)-1)),r-1,p);}
}
struct Range {U first=0,last=0,count=0;};
Range sums(const Task&t){
 U u0=mul(t.d,t.lo)-t.B,u1=mul(t.d,t.hi)-t.B;
 req(u0>0&&u0<=u1&&u1*u1<t.K,"positive strict factor interval");
 U lower=ceildiv(add(add(u1,ceildiv(t.K,u1)),2*U(t.B)),2*U(t.d));
 U upper=add(add(u0,t.K/u0),2*U(t.B))/(2*U(t.d));
 // d=2g, H=(B+1)/2, J=H/2. Odd xy => B*T=J+g (mod d).
 L res=L(U((U(t.B)+1)/4+t.d/2)%t.d*invmod(t.B,t.d)%t.d);
 U first=add(lower,(U(res)+t.d-lower%t.d)%t.d);
 if(first>upper)return {};
 return {first,upper,(upper-first)/t.d+1};
}
struct Stats {U xt=0,st=0,ft=0;L fs=0,zero=0,dt=0,ss=0,spl=0;std::vector<std::string> hits;};
void rec(const Task&t,U x,U y,Stats&ans){
 if(x<t.lo||x>t.hi||x<=t.path[4]||y<=x||!(x&1)||!(y&1))return;
 U u=mul(t.d,x)-t.B,v=mul(t.d,y)-t.B;
 req(u>0&&t.K%u==0&&t.K/u==v,"pair product mismatch");
 std::string s="PAIR c="+std::to_string(c)+" prefix=";
 for(L p:t.path)s+=std::to_string(p)+",";
 s+=str(x)+","+str(y);
 if(x<=LM&&y<=LM)s+=" prime="+std::to_string(prime(L(x))&&prime(L(y)));
 else s+=" prime=UNRESOLVED";
 ans.hits.push_back(s);
}
struct Wheel {L M=1;std::vector<L> off{0};};
void extend(Wheel&w,L m,const std::vector<bool>&ok,L width){
 req(gcd(w.M,m)==1,"noncoprime wheel");
 req(U(w.M)*m<=LM,"wheel overflow");
 std::vector<L> out;
 for(L o:w.off)for(L k=0;k<m;++k){L j=o+w.M*k;if(j<width&&ok[j%m])out.push_back(j);}
 w.off.swap(out);w.M*=m;
}
// For an odd modulus p, local original equation plus necessary primality:
// x,y nonzero modulo p whenever x>p, and 2x-1,2y-1 units for p|cA.
// At 2-adic moduli directly check the linear terminal identity for odd x,y.
Stats direct(const Task&t){
 Stats ans;ans.dt=1;L width=(t.hi-t.lo)/2+1;Wheel w;
 U H=(U(t.B)+1)/2;
 // Exact even-branch local wheel mod 64, retaining odd y.
 if(width>=64){L m=64;std::vector<bool> ok(m,false);
  for(L j=0;j<m;++j){L x=(t.lo%128+2*j)%128;L u=(U(t.d)*x+128-t.B%128)%128;L rhs=(U(t.B)*x+128-H%128)%128;
   // j mod64 fixes x mod128. Need odd y solution mod128.
   for(L y=1;y<128;y+=2)if(u*y%128==rhs){ok[j]=true;break;}
  }extend(w,m,ok,width);
 }
 for(L p:{3,5,7,11,13,17,19,23,29,31}){
  if(w.off.empty()||U(width)<U(w.M)*16||U(w.off.size())*p>200000)break;
  if(t.lo<=p)continue;
  std::vector<bool> ok(p,false);bool rt=(U(c)*t.A)%p==0;
  L d=t.d%p,B=t.B%p,e=H%p;
  for(L j=0;j<p;++j){L x=(t.lo%p+2*j)%p;if(x==0||(rt&&(2*x+p-1)%p==0))continue;
   L u=(d*x+p-B)%p,rhs=(B*x+p-e)%p;
   if(!u){if(!rhs)for(L y=1;y<p;++y)if(!rt||(2*y+p-1)%p!=0){ok[j]=true;break;}}
   else{L y=U(rhs)*invmod(u,p)%p;ok[j]=y!=0&&(!rt||(2*y+p-1)%p!=0);}
  }extend(w,p,ok,width);
 }
 for(L o:w.off){if(o>=width)continue;L j=o;U u=mul(t.d,t.lo)-t.B+2*U(t.d)*o,step=2*U(t.d)*w.M;
  while(true){++ans.xt;if(t.K%u==0){U v=t.K/u;U vB=add(v,t.B);req(vB%t.d==0,"automatic congruence failure");U y=vB/t.d;rec(t,U(t.lo)+2*U(j),y,ans);}if(width-1-j<w.M)break;j+=w.M;u+=step;}
 }
 return ans;
}
Stats sumscan(const Task&t,Range r){
 Stats ans;ans.ss=1;if(!r.count){ans.zero=1;return ans;}
 L width=nar(r.count);U H=(U(t.B)+1)/2,z=mul(2*U(t.B),r.first);req(z>H&&(z-H)%t.d==0,"sum congruence");
 U Q0=(z-H)/t.d,Qstep=2*U(t.B);req(Q0&1,"sum odd product");
 // Guard the largest discriminant and product. Rejected representation is fatal.
 U Tmax=add(r.first,mul(t.d,width-1));mul(Tmax,Tmax);add(Q0,mul(Qstep,width-1));
 Wheel w;
 auto qr=[&](L m){std::vector<bool> a(m,false);for(L h=0;h<m;++h)a[h*h%m]=true;return a;};
 auto local=[&](L m,bool restrictP){auto squares=qr(m);std::vector<bool> ok(m,false);
  bool rt=restrictP&&U(c)*t.A%m==0;
  for(L j=0;j<m;++j){L T=(r.first%m+U(t.d%m)*j)%m,Q=(Q0%m+Qstep%m*j)%m;
   if(restrictP&&t.lo>m&&!Q)continue;
   if(rt&&(4*Q+4*m+1-4*T)%m==0)continue;
   // x,y odd => T,h have opposite parity; Q odd already.
   ok[j]=squares[(T*T+m-Q)%m];
  }return ok;};
 if(width>=64)extend(w,64,local(64,false),width);
 for(L p:{3,5,7,11,13,17,19,23,29,31}){
  if(w.off.empty()||U(width)<U(w.M)*16||U(w.off.size())*p>200000)break;
  extend(w,p,local(p,true),width);
 }
 constexpr L SQ64=0x202021202030213ULL;
 for(L o:w.off){if(o>=width)continue;L j=o;U T=r.first+U(t.d)*o,Q=Q0+Qstep*o,step=U(t.d)*w.M,qstep=Qstep*w.M;
  while(true){++ans.st;U tt=T*T;if(tt>Q){U delta=tt-Q;if((SQ64>>L(delta%64))&1){L h=sqrtU(delta);if(U(h)*h==delta&&h<T)rec(t,T-h,T+h,ans);}}if(width-1-j<w.M)break;j+=w.M;T+=step;Q+=qstep;}
 }
 return ans;
}
void merge(Stats&a,Stats b){a.xt+=b.xt;a.st+=b.st;a.ft+=b.ft;a.fs+=b.fs;a.zero+=b.zero;a.dt+=b.dt;a.ss+=b.ss;a.spl+=b.spl;a.hits.insert(a.hits.end(),b.hits.begin(),b.hits.end());}
struct Plan{int method;L k;Range r;U cost;};
Plan plan(const Task&t){
 Range r=sums(t);if(!r.count)return{1,0,r,0};
 U raw=(t.hi-t.lo)/2+1,u0=mul(t.d,t.lo)-t.B,u1=mul(t.d,t.hi)-t.B;
 // Balance x tests against sum tests: T varies ~K/(2du), step d.
 // Weighted split avoids the near-pole long sum progression.
 U cut=sqrtU(t.K/t.d/(raw>=1000000?16:1));
 // Bound cost by simple unfiltered weighted counts. For wide sums,
 // representation constraints are handled with direct scan.
 bool safe=r.first<=LM&&r.last<=LM;
 Plan best{0,0,{},16*raw};
 if(safe&&r.count<best.cost)best={1,0,r,r.count};
 if(cut>=u0&&cut<u1){L k=nar((cut-u0)/(2*U(t.d))+1);
  Task b=t;b.lo=nar(U(t.lo)+2*U(k));Range rb=sums(b);
  U cost=16*U(k)+rb.count;if((!rb.count||rb.last<=LM)&&cost<best.cost)best={2,k,rb,cost};
 }
 return best;
}

// Optional exact factorization route. GNU factor supplies *untrusted* candidate
// factorizations; the product and every prime factor are independently verified.
// Lucas-Pocklington: for each distinct prime q|n-1 find a with a^(n-1)=1
// mod n and gcd(a^((n-1)/q)-1,n)=1. Full factorization of n-1 implies primality.
U parseU(const std::string&s){
 U n=0;req(!s.empty(),"empty integer");
 for(char c:s){req(c>='0'&&c<='9',"nondecimal factor");n=add(mul(n,10),c-'0');}
 return n;
}
bool supplied(U n,std::vector<U>&f){
 std::string cmd="timeout 4s factor "+str(n);
 FILE *p=popen(cmd.c_str(),"r");if(!p)return false;
 std::string out;char buf[4096];while(fgets(buf,sizeof buf,p))out+=buf;
 int status=pclose(p);if(status!=0)return false;
 auto k=out.find(':');if(k==std::string::npos)return false;
 try{
  std::istringstream pre(out.substr(0,k)),post(out.substr(k+1));std::string a;
  if(!(pre>>a)||parseU(a)!=n)return false;
  U prod=1;while(post>>a){U q=parseU(a);if(q<2||n%q)return false;prod=mul(prod,q);f.push_back(q);}
  if(prod!=n)return false;
  std::sort(f.begin(),f.end());return true;
 }catch(...){return false;}
}
thread_local std::map<U,bool> certified;
bool certify(U n){
 if(n<=S)return n>=2&&isp[L(n)];
 // Direct deterministic trial proof for moderate primes.
 if(n<=1000000000000ULL)return prime(L(n));
 if(certified.count(n))return certified[n];
 if(n%2==0)return false;
 mpz_class N=zz(n);if(mpz_probab_prime_p(N.get_mpz_t(),25)==0)return false;
 // Probable-primality test is only a rejection/optimization, never acceptance.
 std::vector<U> f;if(!supplied(n-1,f))return false;
 for(U q:f)if(!certify(q))return false;
 mpz_class N1=N-1,R,G;
 for(size_t j=0;j<f.size();++j){
  if(j&&f[j]==f[j-1])continue;
  mpz_class E=N1/zz(f[j]);bool witness=false;
  for(unsigned k=2;k<1000;++k){
   mpz_class A=k;
   mpz_powm(R.get_mpz_t(),A.get_mpz_t(),N1.get_mpz_t(),N.get_mpz_t());if(R!=1)continue;
   mpz_powm(R.get_mpz_t(),A.get_mpz_t(),E.get_mpz_t(),N.get_mpz_t());R-=1;
   mpz_gcd(G.get_mpz_t(),R.get_mpz_t(),N.get_mpz_t());if(G==1){witness=true;break;}
  }
  if(!witness)return false;
 }
 certified[n]=true;return true;
}
bool factorcheck(const Task&t,Stats&ans){
 std::vector<U> f;if(!supplied(t.K,f))return false;
 for(U q:f)if(!certify(q))return false;
 // Enumerate all positive divisors (including repeated-prime multiplicities).
 // The sorted list is grouped into prime powers.
 std::vector<std::pair<U,L>> g;for(U q:f){if(g.empty()||g.back().first!=q)g.push_back({q,1});else ++g.back().second;}
 U limit=sqrtU(t.K-1);
 std::function<void(size_t,U)> visit=[&](size_t k,U u){
  if(k==g.size()){
   ++ans.ft;
   if((u+t.B)%t.d)return;
   U x=(u+t.B)/t.d;if(x<t.lo||x>t.hi||!(x&1))return;
   U v=t.K/u;if((v+t.B)%t.d)return;
   rec(t,x,(v+t.B)/t.d,ans);return;
  }
  auto[q,e]=g[k];for(L j=0;j<=e;++j){visit(k+1,u);if(j==e||u>limit/q)break;u*=q;}
 };
 visit(0,1);++ans.fs;return true;
}

Stats scan(const Task&t){Plan p=plan(t);if(p.cost>10000000){Stats fact;if(factorcheck(t,fact))return fact;}if(p.method==0)return direct(t);if(p.method==1)return sumscan(t,p.r);Task a=t,b=t;a.hi=t.lo+2*(p.k-1);b.lo=t.lo+2*p.k;Stats z=direct(a);z.spl=1;merge(z,sumscan(b,p.r));return z;}

Stats total;U rawtotal=0;L tasktotal=0,maxx=0;
auto begin_all=std::chrono::steady_clock::now();
void flushTasks(){
 if(tasks.empty())return;
 for(auto&t:tasks){rawtotal+=((t.hi-t.lo)/2+1);maxx=std::max(maxx,t.hi);}
 Stats all;std::atomic<L> done{0};std::atomic<bool> failed{false};std::string err;
 #pragma omp parallel
 {Stats loc;
 #pragma omp for schedule(dynamic,16)
 for(L i=0;i<tasks.size();++i){if(failed)continue;try{merge(loc,scan(tasks[i]));}catch(const std::exception&e){failed=true;
 #pragma omp critical
 {err="task "+std::to_string(tasktotal+i)+": "+e.what();}}++done;}
 #pragma omp critical
 merge(all,std::move(loc));
 }
 req(!failed,err.c_str());req(done==tasks.size(),"incomplete batch");
 tasktotal+=tasks.size();merge(total,std::move(all));
 std::cout<<"BATCH tasks="<<tasktotal<<" x-tests="<<str(total.xt)<<" sum-tests="<<str(total.st)<<" factor-tasks="<<total.fs<<" hits="<<total.hits.size()<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin_all).count()<<std::endl;
 tasks.clear();
}
int main(int argc,char**argv){try{
 req(argc>=3&&argc<=4,"usage C firstOdd[,secondOdd[,thirdOdd]] (0=all) [skipNextCSV]");
 c=std::stoull(argv[1]);std::string arg=argv[2];req(c==86||c==92||c==94,"unsupported c");init();path[0]=2;
 std::vector<L> prefix;std::stringstream ssarg(arg);std::string piece;while(std::getline(ssarg,piece,','))prefix.push_back(std::stoull(piece));
 L p=prefix[0],A=2,B=3,prev=2;int r=6;
 if(p!=0){req(prefix.size()<=3,"too many fixed primes");for(L q:prefix){
 req(q>prev&&prime(q)&&compat(A,B,q),"bad fixed prefix");path[7-r]=q;A=nar(U(A)*q);B=nar(U(B)*(2*U(q)-1));prev=q;--r;
 }}
 if(argc==4){skipr=r;std::stringstream sk(argv[3]);while(std::getline(sk,piece,','))skip.insert(std::stoull(piece));}
 dfs(A,B,r,prev);flushTasks();
 std::sort(total.hits.begin(),total.hits.end());for(auto&s:total.hits)std::cout<<s<<std::endl;
 std::cout<<"COMPLETE c="<<c<<" prefix="<<arg<<" skip="<<(argc==4?argv[3]:"none")<<" tasks="<<tasktotal<<" odd-width="<<str(rawtotal)<<" maxx="<<maxx<<" maxprefix="<<maxprefix<<" x-tests="<<str(total.xt)<<" sum-tests="<<str(total.st)<<" factor-tasks="<<total.fs<<" divisor-tests="<<str(total.ft)<<" directtasks="<<total.dt<<" sumtasks="<<total.ss<<" splittasks="<<total.spl<<" sumempty="<<total.zero<<" odd-integral="<<total.hits.size()<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin_all).count()<<std::endl;
 }catch(const std::exception&e){std::cerr<<"ABORT "<<e.what()<<std::endl;return 1;}}
