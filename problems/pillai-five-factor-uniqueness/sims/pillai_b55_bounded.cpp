// Independent bounded Pillai census, Agent 55, 2026-12-05.
// Compile: g++ -O3 -march=native -fopenmp -std=c++17 pillai_b55_bounded.cpp -o pillai_b55_bounded
// Run: OMP_NUM_THREADS=4 ./pillai_b55_bounded 6416126252574496763933 7 19
// Optional fourth argument "scalar" bypasses all floating/SIMD rejection.
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <cfenv>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
#include <omp.h>
#ifdef __AVX512DQ__
#include <immintrin.h>
#endif
using namespace std;
using U=__uint128_t; using V=uint64_t;
U N; vector<uint32_t> primes; vector<uint32_t> rank_small;
bool scalar=false;
string dec(U a){if(!a)return "0";string s;while(a){s.push_back('0'+a%10);a/=10;}reverse(s.begin(),s.end());return s;}
U readnum(const string&s){U a=0;for(char ch:s){if(ch<'0'||ch>'9')throw runtime_error("invalid N");a=a*10+ch-'0';}return a;}
U gcdU(U a,U b){if(a<=UINT64_MAX&&b<=UINT64_MAX)return std::gcd(V(a),V(b));while(b){U r=a%b;a=b;b=r;}return a;}
bool power_at_most(V a,int r,U x){if(a==0)return true;U b=1;for(int j=0;j<r;j++){if(b>x/a)return false;b*=a;}return true;}
V floorroot(U x,int r){V h=1;while(power_at_most(h,r,x)){if(h>UINT64_MAX/2)throw runtime_error("root too large");h*=2;}V l=h/2;while(h-l>1){V m=l+(h-l)/2;if(power_at_most(m,r,x))l=m;else h=m;}return l;}
V fastroot(U x,int r){V q=r==2?V(sqrt((long double)x)):V(powl((long double)x,1.L/r));while(power_at_most(q+1,r,x))++q;while(!power_at_most(q,r,x))--q;return q;}
U powU(U x,int r){U y=1;for(int j=0;j<r;j++)y*=x;return y;}
size_t lb(V x){if(x&&x-1<rank_small.size())return rank_small[x-1];return lower_bound(primes.begin(),primes.end(),x)-primes.begin();}
size_t ub(V x){if(x<rank_small.size())return rank_small[x];return upper_bound(primes.begin(),primes.end(),x)-primes.begin();}
struct Stat{U nodes=0,terminal=0,interval=0,trials=0,exact=0,hits=0;void add(const Stat&b){nodes+=b.nodes;terminal+=b.terminal;interval+=b.interval;trials+=b.trials;exact+=b.exact;hits+=b.hits;}};
struct State{U A,B,L,H;int r,k;size_t lo;array<uint32_t,19> ps;int len;};
vector<State> tasks; array<Stat,20> totals; thread_local Stat stat;
bool compatible(U A,U B,V q){return B%q!=0 && gcdU(A,2*U(q)-1)==1;}
bool cok(U A,U B,U c,uint32_t first){return gcdU(B,c)==1&&(c%3!=0||first==0||first==3);}
// Monotonicity in each remaining coordinate: consecutive integers are a
// componentwise lower bound for distinct increasing primes. Test the FULL
// ratio (including +1), and the actual product constraint.
bool lower_test(V q,int r,U A,U B,U Q,U c){U T=1,R=1;for(int i=0;i<r;i++){V z=q+i;if(T>Q/z)return false;T*=z;R*=2*U(z)-1;}return B*R+1<=c*A*T;}
V highest(V l,V h,int r,U A,U B,U Q,U c){if(l>h||!lower_test(l,r,A,B,Q,c))return 0;if(lower_test(h,r,A,B,Q,c))return h;while(h-l>1){V m=l+(h-l)/2;if(lower_test(m,r,A,B,Q,c))l=m;else h=m;}return l;}
void terminal(U A,U B,U c,V last,const State&s){
  ++stat.terminal; U D=4*B-c*A,Q=N/A;
  if(4*B<=c*A)return;
  U lower=max<U>(last+1,2*B/D+1),upper=min<U>((4*B-1)/D,fastroot(Q,2));
  if(lower>upper)return;V l=V(lower),h=V(upper);
  auto ordered=[&](V x){return D*x*x+B+1<4*B*x;};
  auto fit=[&](V x){return U(x)*(2*B*x-B-1)<=Q*(D*x-2*B);};
  if(!ordered(l))return;
  if(!ordered(h)){V a=l,b=h;while(b-a>1){V m=a+(b-a)/2;if(ordered(m))a=m;else b=m;}h=a;}
  if(!fit(h))return;
  if(!fit(l)){V a=l,b=h;while(b-a>1){V m=a+(b-a)/2;if(fit(m))b=m;else a=m;}l=b;}
  size_t i=lb(l),end=ub(h);++stat.interval;stat.trials+=end-i;
  auto exact=[&](V x){++stat.exact;U a=2*B*x-B-1,b=D*x-2*B;if(a%b)return;U y=a/b;
    if(y<=x||A*x*y>N||B*(2*U(x)-1)*(2*y-1)+1!=c*A*x*y)throw runtime_error("terminal arithmetic inconsistency");
    // x is at least the sixth distinct prime (>=13), y>x. For the proof
    // it suffices to report every candidate passing these necessary tests;
    // all reported y must subsequently undergo exact primality testing.
    if(y%2==0||y%3==0||y%5==0||y%7==0||y%11==0)return;
    ++stat.hits;
    #pragma omp critical(output)
    {cout<<"HIT k="<<s.k<<" c="<<dec(c)<<" n="<<dec(A*x*y)<<" factors=";for(int j=0;j<s.len;j++)cout<<s.ps[j]<<',';cout<<last<<','<<x<<','<<dec(y)<<endl;}
  };
#ifdef __AVX512DQ__
  // New independent rejection method. Evaluate the rational using rounded
  // COEFFICIENTS, then FMA, guarding ill-conditioned subtraction. On safe
  // lanes, every integral exact y equals the nearest integer to qhat.
  // Compare a and b*y modulo 2^64; nonzero residue proves rejection.
  // All remaining lanes are verified with exact 128-bit arithmetic.
  if(!scalar){
    const __m512d d=_mm512_set1_pd(double(D)),b2=_mm512_set1_pd(double(2*B)),b1=_mm512_set1_pd(double(B+1));
    const __m512d tol=_mm512_set1_pd(0x1p-10), ymax=_mm512_set1_pd(0x1p34), one=_mm512_set1_pd(1.0);
    const __m512i di=_mm512_set1_epi64(V(D)),bi2=_mm512_set1_epi64(V(2*B)),bi1=_mm512_set1_epi64(V(B+1));
    for(;i+8<=end;i+=8){
      __m512i xi=_mm512_cvtepu32_epi64(_mm256_loadu_si256((const __m256i*)(primes.data()+i)));
      __m512d xd=_mm512_cvtepu64_pd(xi);
      __m512d ah=_mm512_fmsub_pd(b2,xd,b1),bh=_mm512_fmsub_pd(d,xd,b2);
      __m512d qh=_mm512_div_pd(ah,bh);
      __mmask8 safe=_mm512_cmp_pd_mask(bh,_mm512_mul_pd(tol,_mm512_mul_pd(d,xd)),_CMP_GT_OQ)
         &_mm512_cmp_pd_mask(qh,one,_CMP_GE_OQ)&_mm512_cmp_pd_mask(qh,ymax,_CMP_LT_OQ);
      __m512i yi=_mm512_maskz_cvt_roundpd_epu64(safe,qh,_MM_FROUND_TO_NEAREST_INT|_MM_FROUND_NO_EXC);
      __m512i a=_mm512_sub_epi64(_mm512_mullo_epi64(bi2,xi),bi1),b=_mm512_sub_epi64(_mm512_mullo_epi64(di,xi),bi2);
      __mmask8 match=_mm512_cmpeq_epi64_mask(a,_mm512_mullo_epi64(b,yi));
      unsigned m=unsigned((__mmask8)(~safe|match));
      while(m){unsigned j=__builtin_ctz(m);m&=m-1;exact(primes[i+j]);}
    }
  }
#endif
  for(;i<end;i++)exact(primes[i]);
}
void search(State s,bool split){
  if(split&&s.len==3){tasks.push_back(s);return;}
  ++stat.nodes;U A=s.A,B=s.B,Q=N/A;int r=s.r;
  if(s.lo>=primes.size()||!power_at_most(primes[s.lo],r,Q))return;
  V cap=fastroot(Q,r);
  // First r compatible primes: necessary lower ratio and lower product.
  U T=1,R=1;V first=0;int got=0;
  for(size_t j=s.lo;j<primes.size()&&got<r;j++){
    V q=primes[j];if(!compatible(A,B,q))continue;if(!first)first=q;
    if(T>Q/q)return;T*=q;R*=2*U(q)-1;++got;
  }
  if(got<r)throw runtime_error("sieve lookahead insufficient");
  U L=max(s.L,B*R/(A*T)+1),H=min(s.H,((B<<r)-1)/A);
  // Concavity of log(2-exp(-z)) gives the geometric-mean upper bound.
  // t is an exact upper integer root of N/A, including rational remainder.
  V t=cap+(powU(cap,r)*A<N);
  U num=B*powU(2*U(t)-1,r),den=A*powU(t,r),hh=num/den,rem=num%den;
  // floor(num/den + 1/(A*T)); compare without cross-product overflow.
  if(A*T<=den/(den-rem))++hh;
  H=min(H,hh);
  uint32_t firstp=s.len?s.ps[0]:0;
  U step=(firstp>2?8:2),res=(firstp>2?2:0);
  L+=(res+step-L%step)%step;if(H<res)return;H-=(H-res)%step;if(L>H)return;
  while(L<=H&&!cok(A,B,L,firstp))L+=step;
  while(L<=H&&!cok(A,B,H,firstp)){if(H<step)return;H-=step;}
  if(L>H)return;
  // With smallest remaining q, the strict upper limit as the other primes
  // grow yields q > 2^(r-1)B/(2^r B - c A).
  // Bernoulli gives the independent initial upper bracket; tightened by the
  // exact consecutive-integer monotone comparison above.
  auto bounds=[&](U cl,U ch){U DL=(B<<r)-cl*A,DH=(B<<r)-ch*A;
    U low=max<U>(first,(B<<(r-1))/DL+1),high=min<U>(cap,(r*(B<<(r-1))-1)/DH);
    if(low>high)return pair<V,V>{1,0};V l=V(low),h=highest(V(low),V(high),r,A,B,Q,ch);return pair<V,V>{l,h};};
  if(r==3){
    for(U c=L;c<=H;c+=step){if(!cok(A,B,c,firstp))continue;auto [l,h]=bounds(c,c);if(l>h)continue;
      size_t a=lb(l),b=ub(h);for(size_t j=a;j<b;j++){V q=primes[j];if(!compatible(A,B,q)||gcdU(c,2*U(q)-1)!=1)continue;
        U AA=A*q,BB=B*(2*U(q)-1);if(c*AA>=4*BB)continue;terminal(AA,BB,c,q,s);}}
    return;
  }
  auto [l,h]=bounds(L,H);if(l>h)return;
  for(size_t j=lb(l),b=ub(h);j<b;j++){V q=primes[j];if(!compatible(A,B,q))continue;if(L==H&&(gcdU(L,2*U(q)-1)!=1||(!s.len&&L%3==0&&q!=3)))continue;
    State child=s;child.A=A*q;child.B=B*(2*U(q)-1);child.L=L;child.H=H;child.r=r-1;child.lo=j+1;child.ps[child.len++]=q;search(child,split);}
}
int main(int argc,char**argv){
  if(argc<4||argc>5)throw runtime_error("usage: N min_k max_k [scalar]");N=readnum(argv[1]);int mink=stoi(argv[2]),maxk=stoi(argv[3]);if(N>readnum("10000000000000000000000")||N<100000000000000ULL||mink<7||maxk>19||mink>maxk)throw runtime_error("bounds unsupported");scalar=argc==5;
  if(!numeric_limits<double>::is_iec559||numeric_limits<double>::digits!=53||fegetround()!=FE_TONEAREST)throw runtime_error("binary64 round-to-nearest required");
  // No compatible set contains both 2 and 3. For >=5 factors, the first
  // five have product >=22610, certified by exhaustive combinations <=29.
  const V small[]={2,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71};
  const V upto29[]={2,3,5,7,11,13,17,19,23,29};V m5=UINT64_MAX;
  for(int a=0;a<10;a++)for(int b=a+1;b<10;b++)for(int c=b+1;c<10;c++)for(int d=c+1;d<10;d++)for(int e=d+1;e<10;e++){
    V p[]={upto29[a],upto29[b],upto29[c],upto29[d],upto29[e]};bool ok=true;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)if((2*p[i]-1)%p[j]==0||(2*p[j]-1)%p[i]==0)ok=false;
    if(ok)m5=min(m5,p[0]*p[1]*p[2]*p[3]*p[4]);}
  if(m5!=22610||m5/(2*5*7*11)>29)throw runtime_error("five-prefix certificate failed");
  array<U,20> amin{};amin[0]=1;for(int j=1;j<=19;j++)amin[j]=j==5?m5:amin[j-1]*small[j-1];
  while(maxk>=mink&&amin[maxk]>N)--maxk;
  if(maxk<mink){cout<<"NO POSSIBLE FACTOR COUNT\n";return 0;}
  V cap=0;for(int k=mink;k<=maxk;k++)for(int r=2;r<=k;r++)cap=max(cap,floorroot(N/amin[k-r],r));
  // Any actual remaining smallest prime at any visited node is <=cap.
  // Extra space provides lookahead; if insufficient, the code aborts.
  cap+=10000;if(cap>=UINT32_MAX)throw runtime_error("sieve capacity unsupported");
  cerr<<"N="<<dec(N)<<" k="<<mink<<".."<<maxk<<" sieve="<<cap<<" scalar="<<scalar<<endl;
  vector<bool> isp(cap+1,true);isp[0]=isp[1]=false;
  for(V p=2;p<=cap/p;p++)if(isp[p])for(V q=p*p;q<=cap;q+=p)isp[q]=false;
  for(V p=2;p<=cap;p++)if(isp[p])primes.push_back(uint32_t(p));
  rank_small.resize(min<V>(cap+1,10000001));for(size_t j=1;j<rank_small.size();j++)rank_small[j]=rank_small[j-1]+isp[j];
  // Record the actual bound for every factor count; no arbitrary task cap.
  auto start=chrono::steady_clock::now();
  for(int k=mink;k<=maxk;k++){State s{1,1,2,(U(1)<<k)-1,k,k,0,{},0};stat={};search(s,true);totals[k].add(stat);}
  cerr<<"shards="<<tasks.size()<<endl;sort(tasks.begin(),tasks.end(),[](const State&a,const State&b){return a.k>b.k;});
  V done=0;
  #pragma omp parallel for schedule(dynamic,1)
  for(size_t j=0;j<tasks.size();j++){
    if(fegetround()!=FE_TONEAREST)abort();stat={};search(tasks[j],false);
    #pragma omp critical(aggregate)
    {totals[tasks[j].k].add(stat);++done;if(done%1000==0)cerr<<"progress "<<done<<'/'<<tasks.size()<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
  }
  if(done!=tasks.size())throw runtime_error("incomplete shard count");
  for(int k=mink;k<=maxk;k++){const auto&s=totals[k];cout<<"k="<<k<<" nodes="<<dec(s.nodes)<<" terminal="<<dec(s.terminal)<<" intervals="<<dec(s.interval)<<" prime_x="<<dec(s.trials)<<" exact="<<dec(s.exact)<<" hits="<<dec(s.hits)<<endl;}
  cout<<"DONE all "<<done<<" shards sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
