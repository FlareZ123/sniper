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
struct Result{L tested=0;std::vector<std::string> hits;};
// For selected first-prime branches, x>13, but for generality only add a prime
// modulus to the wheel if x and y are certainly strictly greater than it.
Result scan(const Task&t){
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
    // These are all integral odd terminal pairs passing the local wheel.
    // Report x's least prime factor and y's least prime factor when needed;
    // a large unresolved prime candidate is explicitly marked, never dropped.
    L dx=divisor(x);std::string dy="not-needed";if(dx==x){if(y<=LM)dy=std::to_string(divisor(L(y)));else dy="UNRESOLVED-u64";}
    std::string s="PAIR";for(L p:t.ps)s+=" "+std::to_string(p);s+=" "+std::to_string(x)+" "+str(y)+" dx="+std::to_string(dx)+" dy="+dy;ans.hits.push_back(s);
   }
   if(width-1-j<M)break;j+=M;w+=step;
  }
 }
 return ans;
}
int main(int argc,char**argv){try{
 if(argc<3||argc>5)throw std::runtime_error("usage C P [start [stop]]");c=std::stoull(argv[1]);L p=std::stoull(argv[2]);if(c%8!=2||p<3||!(p&1))throw std::runtime_error("requires odd first prime and c=2 mod8");init();if(!prime(p))throw std::runtime_error("first p not prime");
 auto begin=std::chrono::steady_clock::now();path[0]=p;dfs(p,narrow(2*U(p)-1),6,p);
 L start=argc>3?std::stoull(argv[3]):0,stop=argc>4?std::stoull(argv[4]):tasks.size();if(start>stop||stop>tasks.size())throw std::runtime_error("invalid shard");
 U widths=0;L maxx=0;for(L i=start;i<stop;++i){widths+=((tasks[i].hi-tasks[i].lo)/2+1);maxx=std::max(maxx,tasks[i].hi);}std::cout<<"BRANCH c="<<c<<" p="<<p<<" tasks="<<tasks.size()<<" shard=["<<start<<","<<stop<<") odd-width="<<str(widths)<<" maxx="<<maxx<<" nodes=";for(int r=6;r>=2;--r)std::cout<<counts[r]<<",";std::cout<<std::endl;
 std::vector<Result> results(stop-start);std::vector<std::string> errors(stop-start);
 #pragma omp parallel for schedule(dynamic,32)
 for(L i=start;i<stop;++i)try{results[i-start]=scan(tasks[i]);}catch(const std::exception&e){errors[i-start]=e.what();}
 U total=0;L pairs=0;for(L i=start;i<stop;++i){if(!errors[i-start].empty())throw std::runtime_error("task "+std::to_string(i)+" "+errors[i-start]);total+=results[i-start].tested;for(const auto&s:results[i-start].hits){std::cout<<s<<"\n";++pairs;}}
 std::cout<<"COMPLETE c="<<c<<" p="<<p<<" shard=["<<start<<","<<stop<<") tested="<<str(total)<<" integral-pairs="<<pairs<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
 }catch(const std::exception&e){std::cerr<<"ABORT "<<e.what()<<std::endl;return 1;}}
