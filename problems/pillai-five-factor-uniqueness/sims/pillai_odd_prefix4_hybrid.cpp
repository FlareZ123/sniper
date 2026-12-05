// Exact uncapped terminal search on selected complete four-prime-prefix branches.
// g++ -O3 -march=native -std=c++17 -fopenmp pillai_odd_prefix4_hybrid.cpp -lgmpxx -lgmp -o odd4
// OMP_NUM_THREADS=4 ./odd4 C P minWidth maxWidth [sieveLimit]
#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
#include <gmpxx.h>
#include <omp.h>
using U=__uint128_t;using L=uint64_t;using Z=mpz_class;
constexpr U UM=~U(0);constexpr L LM=~L(0);constexpr L QR64=0x202021202030213ULL;
U mul(U a,U b){if(b&&a>UM/b)throw std::overflow_error("u128 multiply");return a*b;}
U add(U a,U b){if(a>UM-b)throw std::overflow_error("u128 add");return a+b;}
L narrow(U a){if(a>LM)throw std::overflow_error("u64 narrow");return L(a);}
std::string str(U a){if(!a)return "0";std::string s;while(a){s+=char('0'+a%10);a/=10;}std::reverse(s.begin(),s.end());return s;}
Z big(U a){return Z(str(a));}
U powi(U a,int k){U z=1;while(k--)z=mul(z,a);return z;}
U gc(U a,U b){while(b){U r=a%b;a=b;b=r;}return a;}
U ceildiv(U a,U b){return a/b+(a%b!=0);}
L root(U n){long double f=sqrtl((long double)n);L r=f>=ldexpl(1.0L,64)?LM:L(f);while(U(r)*r>n)--r;while(r<LM&&U(r+1)*(r+1)<=n)++r;return r;}
L invmod(L a,L m){if(m==1)return 0;using I=__int128_t;L r0=m,r1=a%m;I t0=0,t1=1;while(r1){L q=r0/r1,r=r0%r1;I t=t0-I(q)*t1;r0=r1;r1=r;t0=t1;t1=t;}if(r0!=1)throw std::logic_error("nonunit inverse");I z=t0%I(m);if(z<0)z+=m;return L(z);}
L S;std::vector<bool> isp;std::vector<L> small;L c;
void init(L s){if(s<1000||s>1000000000)throw std::runtime_error("sieve limit outside supported range");S=s;isp.assign(S+1,true);isp[0]=isp[1]=false;for(L p=2;p<=S;++p)if(isp[p]){small.push_back(p);if(p<=S/p)for(L q=p*p;q<=S;q+=p)isp[q]=false;}}
L divisor(L n){if(n<2)return n;if(n<=S&&isp[n])return n;for(L p:small){if(p>n/p)return n;if(n%p==0)return p;}for(L p=(S+1)|1;p<=n/p;p+=2)if(n%p==0)return p;return n;}
bool prime(L n){return n>=2&&(n<=S?isp[n]:divisor(n)==n);}
L nextp(L n){if(n<2)return 2;if(n<S){auto it=std::upper_bound(small.begin(),small.end(),n);if(it!=small.end())return *it;}if(n>=LM-2)throw std::overflow_error("next prime");L q=(n+1)|1;while(!prime(q)){if(q>LM-2)throw std::overflow_error("next prime");q+=2;}return q;}
bool compat(L A,L B,L p){return B%p!=0&&gc(mul(A,c),2*U(p)-1)==1;}
struct Prefix4{L A,B,lo,hi;std::array<L,4> ps;};
std::vector<Prefix4> prefs;std::array<L,4> path{};std::array<L,7> counts{};
bool lessratio(L B,U C,L q,int r){try{return mul(B,powi(2*U(q)-1,r))<mul(C,powi(q,r));}catch(const std::overflow_error&){Z Q=big(q),R=2*Q-1,l,h;mpz_pow_ui(l.get_mpz_t(),R.get_mpz_t(),r);mpz_pow_ui(h.get_mpz_t(),Q.get_mpz_t(),r);return big(B)*l<big(C)*h;}}
void dfs(L A,L B,int r,L prev){
 if(gc(c,B)!=1)return;U T=U(B)<<r,C=mul(c,A);if(T<=C)return;U D=T-C;counts[r]++;
 if(r<3)throw std::logic_error("prefix depth");
 L low=narrow(std::max(U(prev)+1,(U(B)<<(r-1))/D+1));L high=narrow((mul(r,U(B)<<(r-1))-1)/D);if(low>high||!lessratio(B,C,low,r))return;
 L a=low,b=high;while(a<b){L m=a+(b-a)/2+(b-a)%2;if(lessratio(B,C,m,r))a=m;else b=m-1;}high=a;
 std::array<L,6> future{};L q=low-1;for(int i=0;i<r;++i){do{q=nextp(q);}while(!compat(A,B,q));future[i]=q;}
 if(future[0]>high)return;
 bool reject;try{U Q=1,R=1;for(int i=0;i<r;++i){Q=mul(Q,future[i]);R=mul(R,2*U(future[i])-1);}reject=mul(B,R)>=mul(C,Q);}catch(const std::overflow_error&){Z Q=1,R=1;for(int i=0;i<r;++i){Z qq=big(future[i]);Q*=qq;R*=2*qq-1;}reject=big(B)*R>=big(C)*Q;}if(reject)return;
 if(r==3){prefs.push_back({A,B,low,high,path});return;}
 for(L p=nextp(low-1);p<=high;p=nextp(p))if(compat(A,B,p)){path[7-r]=p;dfs(narrow(mul(A,p)),narrow(mul(B,2*U(p)-1)),r-1,p);}
}
struct Task{L A,B,d,lo,hi;U H;std::array<L,5> ps;};
struct SumRange{U first=0,last=0,count=0;};
SumRange sumrange(const Task&t){
 L xhi=t.lo+2*((t.hi-t.lo)/2);U wlo=(mul(t.d,t.lo)-t.B)/2,whi=(mul(t.d,xhi)-t.B)/2;
 U tlo=ceildiv(add(t.B,add(whi,ceildiv(t.H,whi))),t.d),thi=add(t.B,add(wlo,t.H/wlo))/t.d;
 L e=narrow((U(t.B)+1)/2);L res=L((U(e%t.d)*invmod(L((2*U(t.B))%t.d),t.d))%t.d);
 U first=add(tlo,(U(res)+t.d-tlo%t.d)%t.d);if(first>thi)return {};return {first,thi,(thi-first)/t.d+1};
}
struct Acc{U direct=0,sum=0,raw=0;L next=0,tasks=0,empty=0,wide=0;std::vector<std::string> hits;};
void record(const Task&t,U x,U y,Acc&a){
 if(x<t.lo||x>t.hi||x<=t.ps[4]||y<=x||!(x&1)||!(y&1))return;
 U u=mul(t.d,x),v=mul(t.d,y);if(u<=t.B||v<=t.B)throw std::logic_error("terminal positivity");u=(u-t.B)/2;v=(v-t.B)/2;if(!u||t.H%u||t.H/u!=v)throw std::logic_error("terminal product mismatch");
 std::string dx="UNRESOLVED-u64",dy="not-needed";if(x<=LM){L fx=divisor(L(x));dx=std::to_string(fx);if(fx==x){if(y<=LM)dy=std::to_string(divisor(L(y)));else dy="UNRESOLVED-u64";}}
 std::string s="PAIR";for(L p:t.ps)s+=" "+std::to_string(p);s+=" "+str(x)+" "+str(y)+" dx="+dx+" dy="+dy;a.hits.push_back(s);
}
void directscan(const Task&t,Acc&a){
 L M=1;std::vector<L> offsets{0};L width=(t.hi-t.lo)/2+1;U w0=(mul(t.d,t.lo)-t.B)/2;
 if(t.H&1){offsets={L((w0&1)?0:1)};M=2;}
 for(L p:{3,5,7,11,13,17}){
  if(t.lo<=p)continue;if(p==13&&width<10000)break;if(p==17&&width<1000000)break;if(width<32)break;
  std::vector<bool> allowed(p,false);bool rt=mul(t.A,c)%p==0;L d=t.d%p,B=t.B%p,e=narrow((U(t.B)+1)/2)%p;
  for(L j=0;j<p;++j){L x=(t.lo%p+2*j)%p;if(x==0||(rt&&(2*x+p-1)%p==0))continue;L u=(d*x+p-B)%p,rhs=(B*x+p-e)%p;for(L y=1;y<p;++y)if((!rt||(2*y+p-1)%p!=0)&&u*y%p==rhs){allowed[j]=true;break;}}
  std::vector<L> newer;for(L o:offsets)for(L k=0;k<p;++k){L j=o+M*k;if(j<width&&allowed[j%p])newer.push_back(j);}offsets.swap(newer);M*=p;if(offsets.empty())return;
 }
 for(L off:offsets){if(off>=width)continue;L j=off;U w=w0+U(t.d)*off,step=U(t.d)*M;
  while(true){++a.direct;if(t.H%w==0){U v=t.H/w,Y=add(2*v,t.B);if(Y%t.d)throw std::logic_error("integrality invariant");U y=Y/t.d;L x=t.lo+2*j;if(y<=x||!(y&1))throw std::logic_error("ordering/parity invariant");record(t,x,y,a);}if(width-1-j<M)break;j+=M;w+=step;}
 }
}
void sumscan(const Task&t,const SumRange&r,Acc&a){
 if(!r.count){++a.empty;return;}if(r.last>LM||r.count>LM)throw std::overflow_error("sum scan representation");L width=narrow(r.count);U z=mul(2*U(t.B),r.first),e=(U(t.B)+1)/2;if(z<=e||(z-e)%t.d)throw std::logic_error("sum congruence");U Q0=(z-e)/t.d,Qstep0=2*U(t.B);add(Q0,mul(Qstep0,width-1));
 L M=1;std::vector<L> offsets{0};
 auto extend=[&](L m,const std::vector<bool>&allowed){std::vector<L> newer;for(L o:offsets)for(L k=0;k<m;++k){L j=o+M*k;if(j<width&&allowed[j%m])newer.push_back(j);}offsets.swap(newer);M*=m;};
 if(width>=128){std::vector<bool> allowed(64,false);for(L j=0;j<64;++j){L t0=L((r.first%64+(t.d%64)*j)%64),q=L((Q0%64+(Qstep0%64)*j)%64);allowed[j]=(q&1)&&((QR64>>((t0*t0+64-q)%64))&1ULL);}extend(64,allowed);}
 for(L p:{3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61}){
  if(U(width)<32*U(M)||offsets.empty()||U(offsets.size())*p>20000000||M>LM/p)break;
  std::vector<bool> allowed(p,false),qr(p,false);for(L h=0;h<p;++h)qr[h*h%p]=true;bool rt=mul(t.A,c)%p==0;
  for(L j=0;j<p;++j){L t0=L((r.first%p+(t.d%p)*j)%p),q=L((Q0%p+(Qstep0%p)*j)%p);if(t.lo>p&&q==0)continue;if(rt&&(4*q+4*p+1-4*t0)%p==0)continue;allowed[j]=qr[(t0*t0+p-q)%p];}extend(p,allowed);
 }
 for(L off:offsets){U T=r.first+U(t.d)*off,Q=Q0+Qstep0*off,step=U(t.d)*M,qstep=Qstep0*M;L j=off;
  while(true){++a.sum;U tt=T*T;if((Q&1)&&tt>Q){U delta=tt-Q;if((QR64>>unsigned(delta%64))&1ULL){L h=root(delta);if(U(h)*h==delta&&h<T)record(t,T-h,T+h,a);}}if(width-1-j<M)break;j+=M;T+=step;Q+=qstep;}
 }
}
void scan(const Task&t,Acc&a){
 auto sr=sumrange(t);if(!sr.count){++a.empty;return;}U raw=(t.hi-t.lo)/2+1;
 U wlo=(mul(t.d,t.lo)-t.B)/2,whi=wlo+U(t.d)*(raw-1),cut=root(t.H/t.d/(raw>=1000000?16:1));
 if(cut<wlo){if(sr.last<=LM)sumscan(t,sr,a);else directscan(t,a);return;}if(cut>=whi){directscan(t,a);return;}
 L k=narrow((cut-wlo)/t.d+1);Task x=t,y=t;x.hi=t.lo+2*(k-1);y.lo=t.lo+2*k;auto sb=sumrange(y);
 if(sr.last<=LM&&sr.count<=16*raw&&sr.count<=16*U(k)+sb.count){sumscan(t,sr,a);return;}if(sb.last>LM||16*raw<=16*U(k)+sb.count){directscan(t,a);return;}directscan(x,a);sumscan(y,sb,a);
}
void terminal(const Prefix4&p,L q,Acc&a){
 ++a.next;L A=narrow(mul(p.A,q)),B=narrow(mul(p.B,2*U(q)-1));U C=mul(c,A),T=4*U(B);if(T<=C)return;L d=narrow((T-C)/2);if(!(d&1)||!(B&1)||gc(d,B)!=1)throw std::runtime_error("terminal invariant");U B2=U(B)*B,Z=mul(d,(U(B)+1)/2);if(B2<=Z)return;U K=B2-Z;if(K%4)throw std::runtime_error("H invariant");U H=K/4;
 L lo=narrow(std::max(U(q)+1,U(B)/d+1));if(!(lo&1))lo=narrow(U(lo)+1);L hi=narrow((U(B)+2*U(root(H-1)))/d);if(lo>hi)return;
 Task t{A,B,d,lo,hi,H,{p.ps[0],p.ps[1],p.ps[2],p.ps[3],q}};++a.tasks;a.raw+=(hi-lo)/2+1;scan(t,a);
}
int main(int argc,char**argv){try{
 if(argc<5||argc>6)throw std::runtime_error("C P minWidth maxWidth [sieveLimit]");c=std::stoull(argv[1]);L p=std::stoull(argv[2]),W0=std::stoull(argv[3]),W1=std::stoull(argv[4]);if(c%8!=2||p<3||!(p&1)||!W0||W0>W1)throw std::runtime_error("invalid parameters");init(argc==6?std::stoull(argv[5]):1000000);if(!prime(p))throw std::runtime_error("first p not prime");auto begin=std::chrono::steady_clock::now();path[0]=p;dfs(p,narrow(2*U(p)-1),6,p);
 L all=prefs.size(),selected=0;U raw4=0,allraw4=0;std::vector<Prefix4> jobs;for(const auto&t:prefs){L w=t.hi-t.lo+1;allraw4+=w;if(W0<=w&&w<=W1){jobs.push_back(t);raw4+=w;}}selected=jobs.size();prefs.clear();
 std::cout<<"BRANCH c="<<c<<" p="<<p<<" widths=["<<W0<<","<<W1<<"] prefixes="<<selected<<"/"<<all<<" raw4="<<str(raw4)<<"/"<<str(allraw4)<<" nodes=";for(int r=6;r>=3;--r)std::cout<<counts[r]<<",";std::cout<<std::endl;
 // A deterministic descending-width schedule puts expensive prefix intervals first.
 std::stable_sort(jobs.begin(),jobs.end(),[](auto&a,auto&b){return a.hi-a.lo>b.hi-b.lo;});
 Acc total;std::atomic<L> done{0};std::string err;
 #pragma omp parallel
 {
 Acc loc;
 #pragma omp for schedule(dynamic,1)
 for(size_t i=0;i<jobs.size();++i){auto&t=jobs[i];try{if(t.hi<=S){for(auto it=std::lower_bound(small.begin(),small.end(),t.lo);it!=small.end()&&*it<=t.hi;++it)if(compat(t.A,t.B,*it))terminal(t,*it,loc);}else{for(L q=nextp(t.lo-1);q<=t.hi;q=nextp(q))if(compat(t.A,t.B,q))terminal(t,q,loc);}}catch(const std::exception&e){
 #pragma omp critical
 {if(err.empty()){err=e.what();for(L q:t.ps)err+=" "+std::to_string(q);}}
 }
 L n=++done;if(n%10000==0){
 #pragma omp critical
 std::cout<<"PROGRESS "<<n<<"/"<<jobs.size()<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
 }}
 #pragma omp critical
 {total.direct+=loc.direct;total.sum+=loc.sum;total.raw+=loc.raw;total.next+=loc.next;total.tasks+=loc.tasks;total.empty+=loc.empty;total.hits.insert(total.hits.end(),loc.hits.begin(),loc.hits.end());}
 }
 if(!err.empty())throw std::runtime_error(err);if(done!=jobs.size())throw std::logic_error("missing prefix");std::sort(total.hits.begin(),total.hits.end());for(auto&s:total.hits)std::cout<<s<<"\n";
 std::cout<<"COMPLETE prefixes="<<selected<<" next-primes="<<total.next<<" terminal="<<total.tasks<<" raw="<<str(total.raw)<<" direct="<<str(total.direct)<<" sum="<<str(total.sum)<<" sumempty="<<total.empty<<" pairs="<<total.hits.size()<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
 return 0;
 }catch(const std::exception&e){std::cerr<<"ABORT "<<e.what()<<std::endl;return 1;}}
