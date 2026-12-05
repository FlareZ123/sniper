// Exact, uncapped fixed-quotient seven-factor branch enumeration.
// g++ -O3 -std=c++17 -fopenmp pillai_odd_first_prime.cpp -o pillai_odd_first_prime
// ./pillai_odd_first_prime C P [start [stop]]   (half-open task-index shard)
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
#include <chrono>
#include <cmath>
#include <atomic>
#include <map>
#include <set>
#include <random>
#include <unordered_set>
#include <omp.h>
using U=__uint128_t; using L=uint64_t;
constexpr U UM=~U(0); constexpr L LM=~L(0);
U mul(U a,U b){if(b&&a>UM/b)throw std::overflow_error("u128 multiply");return a*b;}
U add(U a,U b){if(a>UM-b)throw std::overflow_error("u128 add");return a+b;}
L narrow(U a){if(a>LM)throw std::overflow_error("u64 narrow");return L(a);}
std::string str(U a){if(!a)return "0";std::string s;while(a){s+=char('0'+a%10);a/=10;}std::reverse(s.begin(),s.end());return s;}
U powi(U a,int k){U z=1;while(k--)z=mul(z,a);return z;}
U gc(U a,U b){while(b){U r=a%b;a=b;b=r;}return a;}
L root(U x){L lo=0,hi=LM;while(lo<hi){L m=lo+(hi-lo)/2+(hi-lo)%2;if(U(m)*m<=x)lo=m;else hi=m-1;}return lo;}
// All primality tests exact. The finite sieve is an acceleration, not a cutoff.
constexpr int S=1000000;
std::vector<bool> isp(S+1,true);std::vector<int> small;
void init(){isp[0]=isp[1]=false;for(int p=2;p<=S;++p)if(isp[p]){small.push_back(p);if(p<=S/p)for(int q=p*p;q<=S;q+=p)isp[q]=false;}}
L divisor(L n){if(n<2)return n;if(n<=S&&isp[n])return n;for(L p:small){if(p>n/p)return n;if(n%p==0)return p;}for(L p=(S+1)|1;p<=n/p;p+=2)if(n%p==0)return p;return n;}
bool prime(L n){return n>=2&&(n<=S?isp[n]:divisor(n)==n);}
L nextp(L n){if(n<2)return 2;if(n>=LM-2)throw std::overflow_error("next prime");L q=(n+1)|1;while(!prime(q)){if(q>LM-2)throw std::overflow_error("next prime");q+=2;}return q;}
struct Task{L A,B,d,lo,hi;U H;std::array<L,5> ps;};
std::vector<Task> tasks;std::array<L,7> counts{};L c;
std::array<L,5> path{};
bool compat(L A,L B,L p){return B%p!=0&&gc(mul(A,c),2*U(p)-1)==1;}
void dfs(L A,L B,int r,L prev){
 if(gc(c,B)!=1)return;
 U T=U(B)<<r,C=mul(c,A);if(T<=C)return;U D=T-C;counts[r]++;
 if(r==2){
  if(D%2!=0)throw std::logic_error("D not even");L d=narrow(D/2);if(!(d&1)||!(B&1)||gc(d,B)!=1)throw std::logic_error("odd terminal invariant");
  U B2=U(B)*B,Z=mul(d,(U(B)+1)/2);if(B2<=Z)return;U K=B2-Z;if(K%4)return;U H=K/4;
  L lo=narrow(std::max(U(prev)+1,U(B)/d+1));if(!(lo&1))lo=narrow(U(lo)+1);L hi=narrow((U(B)+2*U(root(H-1)))/d);if(lo>hi)return;
  tasks.push_back({A,B,d,lo,hi,H,path});return;
 }
 L low=narrow(std::max(U(prev)+1,(U(B)<<(r-1))/D+1));L high=narrow((mul(r,U(B)<<(r-1))-1)/D);if(low>high)return;
 auto ok=[&](L q){return mul(B,powi(2*U(q)-1,r))<mul(C,powi(q,r));};
 if(!ok(low))return;L a=low,b=high;while(a<b){L m=a+(b-a)/2+(b-a)%2;if(ok(m))a=m;else b=m-1;}high=a;
 // A lower bound using the first r primes individually compatible with the prefix.
 // No condition between the future primes is imposed in this lookahead.
 U Q=1,R=1;L q=low-1;for(int i=0;i<r;++i){do{q=nextp(q);}while(!compat(A,B,q));Q=mul(Q,q);R=mul(R,2*U(q)-1);}
 if(mul(B,R)>=mul(C,Q))return;
 for(L p=nextp(low-1);p<=high;p=nextp(p))if(compat(A,B,p)){path[7-r]=p;dfs(narrow(mul(A,p)),narrow(mul(B,2*U(p)-1)),r-1,p);}
}
struct Result{L tested=0,sumtested=0,divtested=0;bool sumempty=false,usedsum=false,usedfactor=false;std::vector<std::string> hits;};
L root_fast(U n){long double f=sqrtl((long double)n);L r=f>=ldexpl(1.0L,64)?LM:L(f);while(U(r)*r>n)--r;while(r<LM&&U(r+1)*(r+1)<=n)++r;return r;}
L invmod(L a,L m){if(m==1)return 0;using I=__int128_t;L r0=m,r1=a%m;I t0=0,t1=1;while(r1){L q=r0/r1,r=r0%r1;I t=t0-I(q)*t1;r0=r1;r1=r;t0=t1;t1=t;}if(r0!=1)throw std::logic_error("nonunit inverse");I z=t0%I(m);if(z<0)z+=m;return L(z);}
U ceildiv(U a,U b){return a/b+(a%b!=0);}
struct SumRange{U first=0,last=0,count=0;};
SumRange sumrange(const Task&t){
 L xhi=t.lo+2*((t.hi-t.lo)/2);U wlo=(mul(t.d,t.lo)-t.B)/2,whi=(mul(t.d,xhi)-t.B)/2;
 U tlo=ceildiv(add(t.B,add(whi,ceildiv(t.H,whi))),t.d),thi=add(t.B,add(wlo,t.H/wlo))/t.d;
 L e=narrow((U(t.B)+1)/2);L res=L((U(e%t.d)*invmod(L((2*U(t.B))%t.d),t.d))%t.d);
 U first=add(tlo,(U(res)+t.d-tlo%t.d)%t.d);if(first>thi)return {};
 return {first,thi,(thi-first)/t.d+1};
}
void record(const Task&t,U x,U y,Result&ans){
 if(x<t.lo||x>t.hi||x<=t.ps[4]||y<=x||!(x&1)||!(y&1))return;
 U u=mul(t.d,x),v=mul(t.d,y);if(u<=t.B||v<=t.B)throw std::logic_error("terminal positivity");u=(u-t.B)/2;v=(v-t.B)/2;if(!u||t.H%u||t.H/u!=v)throw std::logic_error("terminal product mismatch");
 std::string dx="UNRESOLVED-u64",dy="not-needed";
 if(x<=LM){L fx=divisor(L(x));dx=std::to_string(fx);if(fx==x){if(y<=LM)dy=std::to_string(divisor(L(y)));else dy="UNRESOLVED-u64";}}
 std::string s="PAIR";for(L p:t.ps)s+=" "+std::to_string(p);s+=" "+str(x)+" "+str(y)+" dx="+dx+" dy="+dy;ans.hits.push_back(s);
}
// Congruence wheel on the half-sum progression T=T0+d*j,
// Q=Q0+2B*j. A square discriminant and nonzero prime factors are necessary.
Result sumscan(const Task&t,const SumRange&r){
 Result ans;ans.usedsum=true;if(!r.count){ans.sumempty=true;return ans;}
 if(r.last>LM||r.count>LM)throw std::overflow_error("sum scan representation");
 L width=narrow(r.count);U z=mul(2*U(t.B),r.first),e=(U(t.B)+1)/2;
 if(z<=e||(z-e)%t.d)throw std::logic_error("sum congruence");
 U Q0=(z-e)/t.d,Qstep0=2*U(t.B);add(Q0,mul(Qstep0,width-1));
 L M=1;std::vector<L> offsets{0};
 auto extend=[&](L m,const std::vector<bool>&allowed){
  std::vector<L> newer;for(L o:offsets)for(L k=0;k<m;++k){L j=o+M*k;if(j<width&&allowed[j%m])newer.push_back(j);}
  offsets.swap(newer);M*=m;
 };
 // A square modulo 64 is necessary. For small widths, use this test in the loop.
 if(width>=128){std::vector<bool> allowed(64,false);for(L j=0;j<64;++j){L a=L((r.first%64+(t.d%64)*j)%64),q=L((Q0%64+(Qstep0%64)*j)%64);L delta=(a*a+64-q)%64;allowed[j]=(q&1)&&((0x202021202030213ULL>>delta)&1ULL);}extend(64,allowed);}
 for(L p:{3,5,7,11,13,17,19,23,29}){
  if(U(width)<32*U(M) || offsets.empty() || offsets.size()*p>20000000)break;
  std::vector<bool> allowed(p,false),qr(p,false);for(L h=0;h<p;++h)qr[h*h%p]=true;
  bool restrict_transform=mul(t.A,c)%p==0;
  for(L j=0;j<p;++j){L a=L((r.first%p+(t.d%p)*j)%p),q=L((Q0%p+(Qstep0%p)*j)%p);
   if(t.lo>p && q==0)continue;
   if(restrict_transform && (4*q+4*p+1-4*a)%p==0)continue;
   allowed[j]=qr[(a*a+p-q)%p];}
  extend(p,allowed);
 }
 for(L off:offsets){U T=r.first+U(t.d)*off,Q=Q0+Qstep0*off,step=U(t.d)*M,qstep=Qstep0*M;L j=off;
  while(true){++ans.sumtested;U tt=T*T;if((Q&1)&&tt>Q){U delta=tt-Q;unsigned a=unsigned(delta%64);if((0x202021202030213ULL>>a)&1ULL){L h=root_fast(delta);if(U(h)*h==delta&&h<T)record(t,T-h,T+h,ans);}}
   if(width-1-j<M)break;j+=M;T+=step;Q+=qstep;
  }
 }
 return ans;
}
Result directscan(const Task&t){
 Result ans; L M=1;std::vector<L> offsets{0};L width=(t.hi-t.lo)/2+1;
 // j indexes x=t.lo+2*j. If H odd then w=(d*x-B)/2 must be odd.
 if(t.H&1){L w0=narrow((mul(t.d,t.lo)-t.B)/2);offsets={L((w0&1)?0:1)};M=2;}
 // Local congruences are necessary, never sufficient. Include all residues
 // satisfying the linear equation in y, with y and x units and with
 // 2x-1,2y-1 units at every prime divisor of cA.
 for(L p:{3,5,7,11,13,17}){
  if(t.lo<=p)continue;
  if(p==13&&width<10000)break;if(p==17&&width<1000000)break;
  if(width<32)break;
  std::vector<bool> allowed(p,false);bool restrict_transform=mul(t.A,c)%p==0;L d=t.d%p,B=t.B%p,e=narrow((U(t.B)+1)/2)%p;
  for(L j=0;j<p;++j){L x=(t.lo%p+2*j)%p;if(x==0||(restrict_transform&&(2*x+p-1)%p==0))continue;
   L u=(d*x+p-B)%p,rhs=(B*x+p-e)%p;
   for(L y=1;y<p;++y)if((!restrict_transform||(2*y+p-1)%p!=0)&&u*y%p==rhs){allowed[j]=true;break;}
  }
  std::vector<L> newer;for(L o:offsets)for(L k=0;k<p;++k){L j=o+M*k;if(allowed[j%p])newer.push_back(j);}
  offsets.swap(newer);M*=p;if(offsets.empty())return ans;
 }
 // Enumerate each permitted arithmetic progression, testing exact division
 // using integer arithmetic only; no approximate or probabilistic filter.
 for(L off:offsets){if(off>=width)continue;L j=off;U w=(mul(t.d,t.lo)-t.B)/2+U(t.d)*off;U step=U(t.d)*M;
  while(true){
   ++ans.tested;
   if(t.H%w==0){U v=t.H/w;U Y=2*v+t.B;if(Y%t.d!=0)throw std::logic_error("integrality invariant");U y=Y/t.d;L x=t.lo+2*j;
    if(y<=x||!(y&1))throw std::logic_error("ordering/parity invariant");
    record(t,x,y,ans);
   }
   if(width-1-j<M)break;j+=M;w+=step;
  }
 }
 return ans;
}
// Balance the two enumerations at sqrt(H/d). The split is only a
// performance choice, not a restriction on the solutions.
Result scan(const Task&t){
 SumRange sr=sumrange(t);if(!sr.count)return sumscan(t,sr);
 U raw=(t.hi-t.lo)/2+1;
 U wlo=(mul(t.d,t.lo)-t.B)/2,whi=wlo+U(t.d)*(raw-1);
 U cut=root_fast(t.H/t.d/(raw>=1000000?16:1));
 if(cut<wlo)return sr.last<=LM?sumscan(t,sr):directscan(t);
 if(cut>=whi)return directscan(t);
 L k=narrow((cut-wlo)/t.d+1);
 Task a=t,b=t;a.hi=t.lo+2*(k-1);b.lo=t.lo+2*k;
 SumRange sb=sumrange(b);
 // Choose the cheapest upper bound on the number of unfiltered tests.
 if(sr.last<=LM && sr.count<=16*raw && sr.count<=16*U(k)+sb.count)return sumscan(t,sr);
 if(sb.last>LM||16*raw<=16*U(k)+sb.count)return directscan(t);
 Result ans=directscan(a),rhs=sumscan(b,sb);ans.sumtested=rhs.sumtested;ans.usedsum=true;ans.sumempty=rhs.sumempty;
 ans.hits.insert(ans.hits.end(),rhs.hits.begin(),rhs.hits.end());return ans;
}
int main(int argc,char**argv){try{
 if(argc<3||argc>5)throw std::runtime_error("usage C P [start [stop]]");c=std::stoull(argv[1]);L p=std::stoull(argv[2]);if(c%8!=2||p<3||!(p&1))throw std::runtime_error("requires odd first prime and c=2 mod8");init();if(!prime(p))throw std::runtime_error("first p not prime");
 auto begin=std::chrono::steady_clock::now();path[0]=p;dfs(p,narrow(2*U(p)-1),6,p);
 bool onlystats=argc==4&&std::string(argv[3])=="stats";
 L start=argc>3&&!onlystats?std::stoull(argv[3]):0,stop=argc>4?std::stoull(argv[4]):tasks.size();if(start>stop||stop>tasks.size())throw std::runtime_error("invalid shard");
 U widths=0;L maxx=0;for(L i=start;i<stop;++i){widths+=((tasks[i].hi-tasks[i].lo)/2+1);maxx=std::max(maxx,tasks[i].hi);}std::cout<<"BRANCH c="<<c<<" p="<<p<<" tasks="<<tasks.size()<<" shard=["<<start<<","<<stop<<") odd-width="<<str(widths)<<" maxx="<<maxx<<" nodes=";for(int r=6;r>=2;--r)std::cout<<counts[r]<<",";std::cout<<std::endl;
 if(onlystats){U sumwidth=0,xwidth=0,large=0,maxmin=0;L zero=0,nsum=0,nsplit=0;std::array<L,6> bins{};std::array<U,6> bwidth{};for(const auto&t:tasks){U raw=(t.hi-t.lo)/2+1;auto sr=sumrange(t);U cost=raw;if(!sr.count){++zero;cost=0;}else{
 U wlo=(mul(t.d,t.lo)-t.B)/2,whi=wlo+U(t.d)*(raw-1),cut=root_fast(t.H/t.d);
 if(cut<wlo){cost=sr.count;++nsum;sumwidth+=cost;}else if(cut>=whi){xwidth+=raw;}else{
 L k=narrow((cut-wlo)/t.d+1);Task b=t;b.lo=t.lo+2*k;auto sb=sumrange(b);
 if(sr.count<=raw && sr.count<=U(k)+sb.count){cost=sr.count;++nsum;sumwidth+=cost;}else if(raw<=U(k)+sb.count){xwidth+=raw;}else{cost=k+sb.count;++nsplit;xwidth+=k;sumwidth+=sb.count;}}}
 int k=cost<=100?0:cost<=10000?1:cost<=1000000?2:cost<=100000000?3:cost<=10000000000ULL?4:5;++bins[k];bwidth[k]+=cost;maxmin=std::max(maxmin,cost);}
 std::cout<<"STATS sumempty="<<zero<<" sumtasks="<<nsum<<" splittasks="<<nsplit<<" sumwidth="<<str(sumwidth)<<" xwidth="<<str(xwidth)<<" maxcost="<<str(maxmin)<<" bins=";for(int k=0;k<6;++k)std::cout<<bins[k]<<":"<<str(bwidth[k])<<",";std::cout<<std::endl;return 0;}
 std::atomic<L> done{0};U total=0,sumtotal=0,divtotal=0;L pairs=0,nsum=0,nzero=0,nfactor=0;std::string error;std::vector<std::string> hits;
 #pragma omp parallel
 {
 U localtotal=0,localsum=0;L localnsum=0,localzero=0;std::vector<std::string> localhits;
 #pragma omp for schedule(dynamic,8)
 for(L i=start;i<stop;++i){try{Result r=scan(tasks[i]);localtotal+=r.tested;localsum+=r.sumtested;localnsum+=r.usedsum;localzero+=r.sumempty;localhits.insert(localhits.end(),r.hits.begin(),r.hits.end());}catch(const std::exception&e){
  #pragma omp critical
  {if(error.empty())error="task "+std::to_string(i)+" "+e.what();}
 }
 L z=++done;if(z%100000==0){
  #pragma omp critical
  std::cout<<"PROGRESS c="<<c<<" p="<<p<<" done="<<z<<"/"<<(stop-start)<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
 }
 }
 #pragma omp critical
 {total+=localtotal;sumtotal+=localsum;nsum+=localnsum;nzero+=localzero;hits.insert(hits.end(),localhits.begin(),localhits.end());}
 }
 if(!error.empty())throw std::runtime_error(error);std::sort(hits.begin(),hits.end());for(const auto&s:hits){std::cout<<s<<"\n";++pairs;}
 std::cout<<"COMPLETE c="<<c<<" p="<<p<<" shard=["<<start<<","<<stop<<") tested="<<str(total)<<" sumtested="<<str(sumtotal)<<" divtested="<<str(divtotal)<<" factortasks="<<nfactor<<" sumtasks="<<nsum<<" sumempty="<<nzero<<" integral-pairs="<<pairs<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
 }catch(const std::exception&e){std::cerr<<"ABORT "<<e.what()<<std::endl;return 1;}}
