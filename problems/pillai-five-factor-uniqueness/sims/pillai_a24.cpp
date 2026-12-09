// Independent exact bounded census of squarefree composite Pillai exceptions.
// Agent 24, 2026-12-05. No author/reviewer search code reused.
// Fixed-quotient suffix-product congruence + terminal sum/product progressions.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <vector>
#include <omp.h>
using U=__uint128_t; using I=__int128_t; using W=uint64_t;
const U MAXU=~U(0); const U NMAX=U(6416126252574496763ULL)*1000+933;
U N; unsigned CAP; std::vector<unsigned> primes; std::vector<bool> composite;
std::string str(U x){ if(!x)return "0"; std::string s;while(x){s.push_back('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s; }
U parse(const char*s){U v=0;for(;*s;s++){assert(*s>='0'&&*s<='9');assert(v<=(MAXU-(*s-'0'))/10);v=v*10+(*s-'0');}return v;}
inline U mul(U a,U b){assert(!b||a<=MAXU/b);return a*b;}
inline U add(U a,U b){assert(a<=MAXU-b);return a+b;}
inline U cd(U a,U b){assert(b);return a/b+(a%b!=0);}
U gcd(U a,U b){while(b){U t=a%b;a=b;b=t;}return a;}
inline W gcdsmall(U a,W b){assert(b);return std::gcd(W(a%b),b);}
U powi(U a,int k){U t=1;for(int i=0;i<k;i++)t=mul(t,a);return t;}
bool powerle(U a,int k,U x){if(!a)return true;U t=1;for(int i=0;i<k;i++){if(t>x/a)return false;t*=a;}return true;}
U root(U x,int k){assert(k>=2);if(x<=1)return x;long double v=(k==2?sqrtl((long double)x):powl((long double)x,1.L/k));U y=(U)v;while(!powerle(y,k,x))--y;while(powerle(y+1,k,x))++y;return y;}
U ceilroot(U x,int k){U y=root(x,k);return y+(powi(y,k)<x);}
U invmod(U a,U m){assert(m>0&&m<(U(1)<<126));if(m==1)return 0; a%=m;I s=0,t=1;U r=m,u=a;while(u){U q=r/u,z=r%u;I w=s-I(q)*t;s=t;t=w;r=u;u=z;}assert(r==1);I v=s%I(m);if(v<0)v+=I(m);return U(v);}
U mulmod(U a,U b,U m){assert(m);a%=m;b%=m;if(!b||a<=MAXU/b)return a*b%m;U s=0;while(b){if(b&1)s=s>=m-a?s-(m-a):s+a;b>>=1;if(b)a=a>=m-a?a-(m-a):a+a;}return s;}
struct Prog{U first=0, step=1, count=0;};
Prog progression(U lo,U hi,U res,U mod){assert(mod&&res<mod);if(lo>hi)return{};U a=lo%mod, off=res>=a?res-a:mod-(a-res);if(off>hi-lo)return{};return{lo+off,mod,(hi-lo-off)/mod+1};}
struct Stats{W nodes=0,term=0,feasible=0,direct=0,sum=0,prod=0,crt=0,crt_skip=0,crt_recover=0,factor_trials=0,cand=0;void merge(const Stats&s){nodes+=s.nodes;term+=s.term;feasible+=s.feasible;direct+=s.direct;sum+=s.sum;prod+=s.prod;crt+=s.crt;crt_skip+=s.crt_skip;crt_recover+=s.crt_recover;factor_trials+=s.factor_trials;cand+=s.cand;}};
struct Task{U A,B;int r;unsigned L,H;std::vector<unsigned> ps;};
std::vector<Task> tasks;
using PI=std::vector<unsigned>::const_iterator;
PI after(unsigned p){return std::upper_bound(primes.begin(),primes.end(),p);}
PI at_least(unsigned p){return std::lower_bound(primes.begin(),primes.end(),p);}
bool isprime_small(U x){return x>=2&&x<=CAP&&!composite[unsigned(x)];}
bool compatible(U A,U B,unsigned p){return gcdsmall(B,p)==1&&gcdsmall(A,2*W(p)-1)==1;}
bool allowed_c(unsigned c,U B,unsigned f){return c>=2&&!(c&1)&&(!(f&1)||c%8==2)&&(!f||f==3||c%3!=0)&&gcdsmall(B,c)==1;}
bool tighten_c(unsigned& L,unsigned&H,U B,unsigned f){while(L<=H&&!allowed_c(L,B,f))++L;while(L<=H&&!allowed_c(H,B,f))--H;return L<=H;}

// We output integer survivors with the last factor allowed to be composite.
// The sole final survivor is trial-certified independently; no probabilistic primality test.
void candidate(U A,U B,unsigned c,const std::vector<unsigned>&ps,U x,U y,Stats&st){
  if(x<=ps.back()||y<=x||!isprime_small(x))return;
  if(y%2==0||y%3==0||y%5==0||y%7==0||y%11==0){if(y!=2&&y!=3&&y!=5&&y!=7&&y!=11)return;}
  if(x>N/A||y>N/A/x)return;
  if(!compatible(A,B,unsigned(x)))return;
  U Q=x*y,T=mul(2*x-1,2*y-1);
  if(add(mul(B,T),1)!=mul(c,mul(A,Q)))return;
  ++st.cand;
  #pragma omp critical
  {std::cout<<"CANDIDATE k="<<ps.size()+2<<" c="<<c<<" n="<<str(A*Q)<<" p=";for(auto p:ps)std::cout<<p<<",";std::cout<<str(x)<<","<<str(y)<<"\n"<<std::flush;}
}
void from_half_sum(U A,U B,unsigned c,const std::vector<unsigned>&ps,U t,U Q,Stats&st){
  if(Q<1||Q>N/A||t>Q)return;
  U v=mul(t,t);if(v<=Q)return;U z=root(v-Q,2);if(z*z!=v-Q||z>=t)return;
  candidate(A,B,c,ps,t-z,t+z,st);
}

// If suffix product Q and transform T are known, strip smallest prime factors.
// Only the smallest possible prime divisor of a genuine suffix is considered.
void recover(U A,U B,unsigned c,std::vector<unsigned>&ps,int r,U Q,U T,Stats&st){
  if(Q>N/A||!Q||!T||!(Q&1)||(T%4)!=1||gcd(Q,A)!=1)return;
  if(r==2){U m=add(mul(4,Q),1);if(T>=m)return;U v=m-T;if(v%4)return;from_half_sum(A,B,c,ps,v/4,Q,st);return;}
  U lim=root(Q,r);if(lim<=ps.back())return;lim=std::min<U>(lim,CAP);
  for(auto it=after(ps.back());it!=primes.end()&&U(*it)<=lim;++it){unsigned p=*it;++st.factor_trials;if(Q%p)continue;
    if(!compatible(A,B,p)||gcdsmall(c,2*W(p)-1)!=1||T%(2*W(p)-1))return;
    ps.push_back(p);recover(mul(A,p),mul(B,2*W(p)-1),c,ps,r-1,Q/p,T/(2*W(p)-1),st);ps.pop_back();return;
  }
}

// r=2: exact ordering and product constraints, then the shortest of
// prime-x, product-Q, and half-sum-t progressions. All interval endpoints
// use integer cross-products; floating point merely proposes integer roots.
void terminal(U A,U B,unsigned L,unsigned H,const std::vector<unsigned>&ps,Stats&st){
  assert(ps.size()>=1);U M=N/A;U xbound=std::min<U>(root(M,2),CAP), fourB=4*B,twoB=2*B,H0=(B+1)/2;
  for(unsigned c=L;c<=H;++c){if(!allowed_c(c,B,ps[0]))continue;++st.term;U D=fourB-mul(c,A);assert(D>0&&D%2==0);U d=D/2;
    if((H0+d)%2)continue;
    U lo=std::max<U>(ps.back()+1,twoB/D+1),hi=std::min<U>(xbound,(fourB-1)/D);if(lo>hi)continue;
    auto ordered=[&](U x){return add(mul(mul(D,x),x),B+1)<mul(fourB,x);};
    if(!ordered(lo))continue;
    if(!ordered(hi)){U l=lo,h=hi;while(l<h){U m=l+(h-l+1)/2;if(ordered(m))l=m;else h=m-1;}hi=l;}
    auto num=[&](U x){return mul(twoB,x)-B-1;};auto den=[&](U x){return mul(D,x)-twoB;};
    auto fit=[&](U x){return mul(x,num(x))<=mul(M,den(x));};
    if(!fit(hi))continue;
    if(!fit(lo)){U l=lo,h=hi;while(l<h){U m=l+(h-l)/2;if(fit(m))h=m;else l=m+1;}lo=l;}
    auto ib=at_least(unsigned(lo)),ie=after(unsigned(hi));if(ib==ie)continue;
    lo=*ib;hi=*(ie-1);++st.feasible;
    U qlo=cd(mul(hi,num(hi)),den(hi)),qhi=mul(lo,num(lo))/den(lo);qhi=std::min(qhi,M);if(qlo>qhi)continue;
    U tlo=cd(add(mul(hi,den(hi)),num(hi)),2*den(hi)),thi=add(mul(lo,den(lo)),num(lo))/(2*den(lo));if(tlo>thi)continue;
    U qres=invmod(mul(c,A)%B,B);if(!(qres&1))qres+=B;
    Prog pq=progression(qlo,qhi,qres,2*B);if(!pq.count)continue;
    U tres=d==1?0:mulmod((H0+d)/2,invmod(B%d,d),d);
    Prog pt=progression(tlo,thi,tres,d);if(!pt.count)continue;
    U px=ie-ib;
    if(pq.count<=pt.count&&pq.count<=px){
      U Q=pq.first;for(U j=0;j<pq.count;++j,Q+=pq.step){++st.prod;U z=add(mul(d,Q),H0);if(z%twoB)continue;from_half_sum(A,B,c,ps,z/twoB,Q,st);}
    }else if(pt.count<=px){
      U t=pt.first;for(U j=0;j<pt.count;++j,t+=pt.step){++st.sum;U z=mul(twoB,t);if(z<H0)continue;z-=H0;if(z%d)continue;from_half_sum(A,B,c,ps,t,z/d,st);}
    }else{
      for(auto it=ib;it!=ie;++it){++st.direct;U x=*it,a=num(x),b=den(x);if(a%b)continue;candidate(A,B,c,ps,x,a/b,st);}
    }
  }
}

// First r individually compatible primes yield a componentwise lower bound.
// If the finite sieve ends, consecutive integers past its endpoint remain
// valid lower bounds for the later positions. We never assume these are prime.
bool minima(U A,U B,int r,unsigned last,U M,U& Q,U& T){
  Q=T=1;unsigned found=0;W prev=last;
  for(auto it=after(last);it!=primes.end()&&found<unsigned(r);++it){unsigned p=*it;if(!compatible(A,B,p))continue;if(Q>M/p)return false;Q*=p;T=mul(T,2*W(p)-1);prev=p;++found;}
  if(!found)return false; // every actual smallest prime is <= CAP
  prev=std::max<W>(prev,CAP);while(found<unsigned(r)){++prev;if(Q>M/prev)return false;Q*=prev;T=mul(T,2*prev-1);++found;}return true;
}

// Upper ratio from Jensen at ceil(root(M,r)), with exact fractional correction.
bool bounds(U A,U B,int r,unsigned&L,unsigned&H,const std::vector<unsigned>&ps,U&Qmin,U&Tmin,U&Tmax){
  U M=N/A;unsigned last=ps.empty()?1:ps.back(),f=ps.empty()?0:ps.front();
  if(!minima(A,B,r,last,M,Qmin,Tmin))return false;
  U lo=cd(add(mul(B,Tmin),1),mul(A,Qmin));if(lo>H)return false;L=std::max<unsigned>(L,unsigned(lo));
  U X=mul(U(1)<<r,B);U h=(X-1)/A;if(h<L)return false;H=std::min<unsigned>(H,unsigned(h));
  U t=ceilroot(M,r);Tmax=powi(2*t-1,r);U num=mul(B,Tmax),den=mul(A,powi(t,r)),hh=num/den,rem=num%den;
  if(mul(A,Qmin)<=den/(den-rem))++hh;
  if(hh<L)return false;H=std::min<unsigned>(H,unsigned(hh));return tighten_c(L,H,B,f);
}

void dfs(U A,U B,int r,unsigned L,unsigned H,std::vector<unsigned>&ps,Stats&st,bool generating);
void branch(U A,U B,int r,unsigned L,unsigned H,std::vector<unsigned>&ps,Stats&st,bool generating){
  unsigned last=ps.empty()?1:ps.back();U M=N/A,scale=mul(U(1)<<(r-1),B),X=2*scale;
  assert(X>mul(H,A));
  U lo=std::max<U>(last+1,cd(scale,X-mul(L,A)));
  U hi=std::min<U>({root(M,r),(mul(r,scale)-1)/(X-mul(H,A)),CAP});
  if(lo>hi)return;
  // Monotone lower ratio at x,x+1,...,x+r-1 (distinctness) and product cap.
  auto possible=[&](U x){U Q=1,T=1;for(int j=0;j<r;j++){U p=x+j;if(Q>M/p)return false;Q*=p;T=mul(T,2*p-1);}return add(mul(B,T),1)<=mul(H,mul(A,Q));};
  if(!possible(lo))return;if(!possible(hi)){U l=lo,h=hi;while(l<h){U m=l+(h-l+1)/2;if(possible(m))l=m;else h=m-1;}hi=l;}
  for(auto it=at_least(unsigned(lo));it!=primes.end()&&U(*it)<=hi;++it){unsigned p=*it;if(!compatible(A,B,p))continue;if(L==H&&gcdsmall(L,2*W(p)-1)!=1)continue;
    ps.push_back(p);dfs(mul(A,p),mul(B,2*W(p)-1),r-1,L,H,ps,st,generating);ps.pop_back();
  }
}
void dfs(U A,U B,int r,unsigned L,unsigned H,std::vector<unsigned>&ps,Stats&st,bool generating){
  ++st.nodes;U Qmin,Tmin,Tmax;if(!bounds(A,B,r,L,H,ps,Qmin,Tmin,Tmax))return;
  if(generating&&ps.size()==3){tasks.push_back({A,B,r,L,H,ps});return;}
  if(r==2){terminal(A,B,L,H,ps,st);return;}
  // NEW route: fixed c, Q=(B*T+1)/(c*A), hence c*A*Q = 1 mod B.
  // Enumerate all permitted suffix products in this residue if cheap, or
  // reject an empty progression. For large progressions retain exact DFS.
  if(!generating&&ps.size()>=3&&H-L<=48){
    std::vector<unsigned> pending;bool removed=false;U M=N/A;
    for(unsigned c=L;c<=H;++c){if(!allowed_c(c,B,ps[0]))continue;++st.crt;U a=mul(c,A);
      U qlo=std::max(Qmin,cd(add(mul(B,Tmin),1),a)),qhi=std::min(M,add(mul(B,Tmax),1)/a);
      U res=invmod(a%B,B);if(!(res&1))res+=B;Prog q=progression(qlo,qhi,res,2*B);
      if(!q.count){++st.crt_skip;removed=true;continue;}
      // Threshold only determines method; no search branch is discarded.
      if(q.count<=8){removed=true;++st.crt_recover;U Q=q.first;for(U j=0;j<q.count;++j,Q+=q.step){U z=mul(a,Q)-1;assert(z%B==0);recover(A,B,c,ps,r,Q,z/B,st);}continue;}
      pending.push_back(c);
    }
    if(removed){for(unsigned c:pending)branch(A,B,r,c,c,ps,st,false);return;}
  }
  branch(A,B,r,L,H,ps,st,generating);
}

int main(int argc,char**argv){
  assert(argc==4);N=parse(argv[1]);int klo=atoi(argv[2]),khi=atoi(argv[3]);assert(N<=NMAX&&N>=2&&3<=klo&&klo<=khi&&khi<=16);
  unsigned small[]={2,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61};U amin[18];amin[0]=1;for(int j=1;j<=17;j++)amin[j]=mul(amin[j-1],small[j-1]);
  assert(amin[17]>N);U cap=0;for(int k=klo;k<=khi;k++)for(int r=2;r<=k;r++)cap=std::max(cap,std::min(root(N/amin[k-r],r),root(mul(mul(r,U(1)<<(k-2)),N),r+1)));
  cap+=100;assert(cap<200000000);CAP=unsigned(cap);composite.assign(CAP+1,false);composite[0]=composite[1]=true;
  for(W i=2;i*i<=CAP;++i)if(!composite[i])for(W j=i*i;j<=CAP;j+=i)composite[j]=true;
  for(unsigned i=2;i<=CAP;++i)if(!composite[i])primes.push_back(i);
  std::cout<<"N="<<str(N)<<" k="<<klo<<".."<<khi<<" sieve="<<CAP<<" primes="<<primes.size()<<" workers="<<omp_get_max_threads()<<"\n"<<std::flush;
  auto start=std::chrono::steady_clock::now();Stats total;W total_tasks=0,total_done=0;
  for(int k=klo;k<=khi;++k){
    tasks.clear();Stats agg;std::vector<unsigned> ps;
    dfs(1,1,k,2,(1U<<k)-1,ps,agg,true);
    W nt=tasks.size(),done=0;total_tasks+=nt;
    std::cout<<"START k="<<k<<" tasks="<<nt<<"\n"<<std::flush;
    #pragma omp parallel
    {Stats local;W ld=0;
      #pragma omp for schedule(dynamic,1)
      for(W i=0;i<nt;i++){auto t=tasks[i];dfs(t.A,t.B,t.r,t.L,t.H,t.ps,local,false);++ld;}
      #pragma omp critical
      {agg.merge(local);done+=ld;}
    }
    assert(done==nt);total_done+=done;total.merge(agg);
    std::cout<<"DONE k="<<k<<" tasks="<<done<<"/"<<nt<<" nodes="<<agg.nodes<<" term="<<agg.term<<" feasible="<<agg.feasible<<" x="<<agg.direct<<" t="<<agg.sum<<" Q="<<agg.prod<<" crt="<<agg.crt<<" empty="<<agg.crt_skip<<" recover="<<agg.crt_recover<<" factor_trials="<<agg.factor_trials<<" candidates="<<agg.cand<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"\n"<<std::flush;
  }
  assert(total_done==total_tasks);std::cout<<"ALL DONE tasks="<<total_done<<"/"<<total_tasks<<" candidates="<<total.cand<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"\n";
}
