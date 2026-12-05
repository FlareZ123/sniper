// Exact bounded Pillai census with suffix-product progressions.
// Derived from the interval method in pillai_bounded_parallel_adaptive.cpp.
// Build: g++ -O3 -march=native -fopenmp -std=c++17 pillai_product_progression.cpp -o progression
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;
using U=__uint128_t; using I=__int128_t; using V=uint64_t;
U N; vector<unsigned>P;vector<bool>isp;vector<unsigned>pi;
int hybrid=1; V sieve_cap;
string str(U x){if(!x)return"0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
U parse(const string&s){U x=0;for(char c:s){assert(c>='0'&&c<='9');x=x*10+(c-'0');}return x;}
U powi(U q,int r){U a=1;while(r--){assert(!q||a<=~U(0)/q);a*=q;}return a;}
U gcd128(U a,U b){if(a<=UINT64_MAX&&b<=UINT64_MAX)return std::gcd(V(a),V(b));while(b){U t=a%b;a=b;b=t;}return a;}
bool power_leq(V q,int r,U n){if(q==0)return true;U a=1;while(r--){if(a>n/q)return false;a*=q;}return true;}
V root(U n,int r){long double f=r==2?sqrtl((long double)n):powl((long double)n,1.L/r);V q=f>=UINT64_MAX?UINT64_MAX:V(f);while(q<UINT64_MAX&&power_leq(q+1,r,n))++q;while(!power_leq(q,r,n))--q;return q;}
size_t loweridx(V q){assert(q>=1);if(q-1<pi.size())return pi[q-1];return lower_bound(P.begin(),P.end(),q)-P.begin();}
size_t upperidx(V q){if(q<pi.size())return pi[q];return upper_bound(P.begin(),P.end(),q)-P.begin();}
U ceildiv(U a,U b){return a/b+(a%b!=0);}
// Returns 0 for no inverse. B is odd and strictly larger than 1.
U inverse(U a,U b){a%=b;if(!a)return 0;if(b<=INT64_MAX){int64_t s=0,t=1;V m=V(b),n=V(a);while(n){V q=m/n,r=m%n;int64_t w=s-int64_t(q)*t;s=t;t=w;m=n;n=r;}if(m!=1)return 0;return s<0?U(I(s)+I(b)):U(s);}I s=0,t=1;U m=b,n=a;while(n){U q=m/n,r=m%n;I w=s-I(q)*t;s=t;t=w;m=n;n=r;}if(m!=1)return 0;return s<0?U(s+I(b)):U(s);}
U product_modulus(U A,U B){return (A&1)?2*B:4*B;}
U first_product(U A,U B,U c,U low){U v=inverse(c*A,B);if(!v)return 0;if(!(v&1))v+=B;U mod=product_modulus(A,B);
 // For an even prefix, cA-2B is 2 modulo 4, and the odd suffix transform
 // satisfies T = 2Q-1 modulo 8, hence Q is fixed modulo 4.
 if(!(A&1)){U t=((1+8-B%8)%8)/2,z=((c*A+8-2*(B%8))%8)/2;assert(z&1);U q4=(t*z)%4;if(v%4!=q4)v+=2*B;assert(v%4==q4);}
 return v>=low?v:v+ceildiv(low-v,mod)*mod;}
struct Stats{array<V,25>states{};U term=0,ints=0,maxcap=0,xtries=0,qtries=0,p2=0,p3=0,pR=0,pT=0,ttries=0,roots=0;V ranges=0,valid2=0,integral=0;void add(const Stats&s){for(int i=0;i<25;i++)states[i]+=s.states[i];term+=s.term;ints+=s.ints;maxcap=max(maxcap,s.maxcap);xtries+=s.xtries;qtries+=s.qtries;p2+=s.p2;p3+=s.p3;pR+=s.pR;pT+=s.pT;ttries+=s.ttries;roots+=s.roots;ranges+=s.ranges;valid2+=s.valid2;integral+=s.integral;}};
thread_local Stats st;thread_local int k;thread_local vector<unsigned>ps;
struct Task{U A,B,L,H;int r,k;size_t lo;vector<unsigned>ps;};vector<Task>tasks;bool collecting=false;
bool compat(U A,U B,unsigned q){return B%q&&gcd128(A,2*U(q)-1)==1;}
void found(U A,U B,U c,unsigned prev,V x,U y){assert(y>x&&A*x*y<=N);if(y%2==0||y%3==0||y%5==0||y%7==0||y%11==0)return;assert(B*(2*U(x)-1)*(2*y-1)+1==c*A*x*y);st.integral++;
 #pragma omp critical(output)
 {cout<<"CANDIDATE k="<<k<<" c="<<str(c)<<" n="<<str(A*x*y)<<" factors=";for(auto p:ps)cout<<p<<",";cout<<prev<<","<<x<<","<<str(y)<<endl;}
}
// Given product Q, recover the last two factors, with exact integer arithmetic.
void pair_product(U A,U B,U c,unsigned prev,U Q,V lo,V hi){
 if(Q%2==0||4*B<=c*A)return;U d=(4*B-c*A)/2,C=(B+1)/2;
 U n=d*Q+C;if(n%B)return;U S=n/B;if(S%2||S<2*U(lo)+1)return;
 // Product x*(S-x) increases for x<S/2. All evaluated products fit
 // since x<=sqrt(N/A), S<=Q+1 for any positive factorization. For large
 // S first reject using division, then binary search with division comparisons.
 if(S>Q+1)return;V h=V(min<U>(hi,(S-1)/2));if(h<lo)return;
 if(S<=UINT64_MAX){U disc=S*S;if(disc<4*Q)return;disc-=4*Q;st.roots++;V z=root(disc,2);if(U(z)*z!=disc)return;U x=(S-z)/2;if((S-z)%2||x<lo||x>h||x>UINT64_MAX)return;U y=S-x;if(x*y!=Q)return;if(x>=isp.size()||!isp[V(x)])return;found(A,B,c,prev,V(x),y);return;}
 // Avoid squaring a large sum. Compare with division exactly.
 V l=lo;auto le=[&](V x){return U(x)<=Q/(S-x);};if(!le(l))return;while(l<h){V m=l+(h-l+1)/2;if(le(m))l=m;else h=m-1;}if(Q%l||Q/l!=S-l||l>=isp.size()||!isp[l])return;found(A,B,c,prev,l,Q/l);
}
void terminal(U A,U B,U c,unsigned prev){
 st.term++;U D=4*B-c*A;assert(D>0);U Q=N/A;
 U l=max<U>(V(prev)+1,2*B/D+1),h=(4*B-1)/D;
 h=min<U>(h,root(Q,2));if(l>h)return;V low=V(l),high=V(h);
 auto ordered=[&](V x){return D*x*x+B+1<4*B*x;};if(!ordered(low))return;
 if(!ordered(high)){--high;assert(high>=low&&ordered(high));}
 auto fit=[&](V x){return U(x)*(2*B*x-B-1)<=Q*(D*x-2*B);};if(!fit(high))return;
 if(!fit(low)){V a=low,b=high;while(a+1<b){V m=(a+b)/2;if(fit(m))b=m;else a=m;}low=b;}
 st.valid2++;assert(high<isp.size());size_t i=loweridx(low),end=upperidx(high);if(i==end)return;
 if(hybrid){ // use cheap exact count estimate before modular inverse
  auto pn=[&](V x){return U(x)*(2*B*x-B-1);};auto pd=[&](V x){return D*x-2*B;};
  U qlo=ceildiv(pn(high),pd(high)),qhi=min(Q,pn(low)/pd(low));if(qlo>qhi)return;
  if((qhi-qlo)/product_modulus(A,B)+1 <= (end-i)/4+1 && (end-i>=8 || qhi-qlo<product_modulus(A,B))){
   st.p2++;U first=first_product(A,B,c,qlo);if(!first)return;
   for(U q=first;q<=qhi;q+=product_modulus(A,B)){st.qtries++;pair_product(A,B,c,prev,q,low,high);}return;
  }
 }
 st.xtries+=end-i;
 if(2*B*high-B-1<=UINT64_MAX&&D*high-2*B<=UINT64_MAX){V b2=V(2*B),b1=V(B+1),d=V(D);for(;i<end;i++){V x=P[i],num=b2*x-b1,den=d*x-b2;if(num%den==0)found(A,B,c,prev,x,num/den);}}
 else{for(;i<end;i++){U x=P[i],num=2*B*x-B-1,den=D*x-2*B;if(num%den==0)found(A,B,c,prev,(unsigned)x,num/den);}}
}
// Deterministic factorization using a finite complete trial-prime list.
// This mode is only used if the first suffix prime is in a short interval.
// It suffices to find the smallest possible divisor; after it is fixed the
// final pair is forced by the sum/product relation.
bool triple_progression(U A,U B,U c,V low,V high,size_t a,size_t b,U minQ,U maxQ){
 if(!hybrid||b<=a)return false;
 U count=(maxQ-minQ)/product_modulus(A,B)+1;
 // A short product progression can avoid *all* child terminal searches.
 if(count>8||count>U(b-a)/2+1)return false;
 st.p3++;U first=first_product(A,B,c,minQ);if(!first)return true;
 for(U Q=first;Q<=maxQ;Q+=product_modulus(A,B)){st.qtries++;if(gcd128(A,Q)!=1)continue;
  for(size_t i=a;i<b;i++){unsigned q=P[i];if(Q%q)continue;
   // The actual smallest suffix prime is the first divisor in this interval.
   if(compat(A,B,q)&&gcd128(c,2*U(q)-1)==1){U A1=A*q,B1=B*(2*U(q)-1);U Q1=Q/q;V h=root(Q1,2);if(h>=q+1)pair_product(A1,B1,c,q,Q1,V(q)+1,h);}
   break;
  }
 }
 return true;
}
V refine_low(U A,U B,U c,int r,V low,V high,U Qmin,U Qmax){
 // For every actual q>=low, the other r-1 primes have product <=Qmax/low.
 // Concavity bounds their ratio by the ratio at a ceiling geometric mean.
 // The extra +1/(A*Q) term is bounded using Qmin. Repeat safely.
 for(int it=0;it<3;it++){
  if(low>high)return 0;U z=Qmax/low;V t=root(z,r-1);if(powi(t,r-1)<z||Qmax%low)t++;
  U tp=powi(t,r-1),R=powi(2*U(t)-1,r-1),bR=B*R,upper=2*bR+ceildiv(tp,Qmin),target=c*A*tp;
  if(upper<=target)return 0;U n=ceildiv(bR,upper-target);if(n<=low)return low;if(n>high)return 0;low=V(n);
 }
 return low;
}
void known_product(U A,U B,U c,int r,unsigned prev,U Q){
 if(Q<=1||gcd128(A,Q)!=1)return;
 if(r==2){V h=min<V>(sieve_cap,root(Q,2));if(h>prev){assert(ps.back()==prev);ps.pop_back();pair_product(A,B,c,prev,Q,V(prev)+1,h);ps.push_back(prev);}return;}
 U D=(B<<r)-c*A;if((B<<r)<=c*A)return;
 U n=c*A*Q-1;if(n%B)return;U T=n/B;if(gcd128(Q,T)!=1)return;
 U l=max<U>(V(prev)+1,(B<<(r-1))/D+1),h=min<U>(root(Q,r),(r*(B<<(r-1))-1)/D);if(l>h)return;V low=V(l),high=V(h);if(hybrid>=4){low=refine_low(A,B,c,r,low,high,Q,Q);if(!low)return;}assert(high<isp.size());
 size_t a=loweridx(low),b=upperidx(high);
 for(size_t i=a;i<b;i++){unsigned q=P[i];if(Q%q)continue;
  if(compat(A,B,q)&&gcd128(c,2*U(q)-1)==1&&T%(2*U(q)-1)==0){ps.push_back(q);known_product(A*q,B*(2*U(q)-1),c,r-1,q,Q/q);ps.pop_back();}
  break;
 }
}
U transform_modulus(U A){return (A&1)?4*A:2*A;}
U first_transform(U A,U B,U lo){U v=inverse(B,A);assert(v);v=A-v;while(v%4!=1)v+=A;U mod=transform_modulus(A);return v>=lo?v:v+ceildiv(lo-v,mod)*mod;}
// Dual progression: T=product(2q-1) must satisfy B*T=-1 (mod A)
// and T=1 (mod 4). W=(BT+1)/A=c*Q. Enumerating its eligible
// small divisors c avoids even the original choice of c at this prefix.
bool transform_progression(U A,U B,int r,U L,U H,U step,U minQ,U minT,U maxT){
 if(hybrid<3||A<=1)return false;
 U tl=max(minT,ceildiv(L*A*minQ-1,B)),th=min(maxT,(H*N-1)/B);if(tl>th)return true;
 U count=(th-tl)/transform_modulus(A)+1;
 if(count>8 || (H-L)/step>256)return false;
 st.pT++;U qhi=N/A;U first=first_transform(A,B,tl);
 for(U T=first;T<=th;T+=transform_modulus(A)){st.ttries++;assert((B*T+1)%A==0);U W=(B*T+1)/A;
  U l=max(L,ceildiv(W,qhi)),h=min(H,W/minQ);l+=(L%step+step-l%step)%step;if(l>h)continue;
  for(U c=l;c<=h;c+=step){if(W%c)continue;U Q=W/c;if(!(Q&1)||gcd128(B,c)!=1||(c%3==0&&ps[0]!=3))continue;
   st.qtries++;known_product(A,B,c,r,ps.back(),Q);
  }
 }
 return true;
}
void dfs(U A,U B,int r,size_t lo,U inL,U inH){
 if(collecting&&ps.size()==3){tasks.push_back({A,B,inL,inH,r,k,lo,ps});return;}
 st.states[r]++;if(lo>=P.size())return;V cap=root(N/A,r);if(P[lo]>cap)return;
 U Q=1,R=1;int got=0;size_t first=P.size();for(size_t i=lo;i<P.size()&&got<r;i++){unsigned q=P[i];if(!compat(A,B,q))continue;if(first==P.size())first=i;if(Q>N/A/q)return;Q*=q;R*=2*U(q)-1;got++;}assert(got==r);
 U minN=A*Q;V step=ps.empty()||ps[0]==2?2:8,res=step==2?0:2;
 U L=max(inL,B*R/minN+1),H=min(inH,(B*(U(1)<<r)-1)/A);
 V t=cap+(powi(cap,r)<N/A||N%A!=0);U num=B*powi(2*U(t)-1,r),den=A*powi(t,r),h=num/den,rem=num%den;if(minN<=den/(den-rem))h++;H=min(H,h);
 L+=(res+step-L%step)%step;if(H<res)return;H-=(H+step-res)%step;if(L>H)return;
 auto cok=[&](U c){return gcd128(c,B)==1&&(c%3!=0||ps.empty()||ps[0]==3);};while(L<=H&&!cok(L))L+=step;while(L<=H&&!cok(H))H-=step;if(L>H)return;
 if(transform_progression(A,B,r,L,H,step,Q,R,powi(2*U(t)-1,r)))return;
 V m=P[first];auto ok=[&](V q,U c){return B*powi(2*U(q)-1,r)<c*A*powi(q,r);};
 auto top=[&](V low,V high,U c){if(low>high||!ok(low,c))return V(0);if(ok(high,c))return high;while(low+1<high){V mid=low+(high-low)/2;if(ok(mid,c))low=mid;else high=mid;}return low;};
 if(hybrid>=2&&r>=4&&B>1&&(H-L)/step<=3){
  bool all=true;vector<array<U,3>> plans;
  for(U c=L;c<=H;c+=step){if(!cok(c))continue;U D=(B<<r)-c*A;U l=max<U>(m,(B<<(r-1))/D+1),h=min<U>(cap,(r*(B<<(r-1))-1)/D);if(l>h)continue;V hh=top(V(l),V(h),c);if(!hh)continue;
   U qlo=max(Q,powi(hh,r)+1),qhi=N/A;if(qlo>qhi)continue;U count=(qhi-qlo)/product_modulus(A,B)+1;
   if(count>16){all=false;break;}plans.push_back({c,qlo,qhi});
  }
  if(all){st.pR++;for(auto p:plans){U c=p[0],first=first_product(A,B,c,p[1]);if(!first)continue;for(U qq=first;qq<=p[2];qq+=product_modulus(A,B)){st.qtries++;known_product(A,B,c,r,ps.back(),qq);}}return;}
 }
 if(r==3){for(U c=L;c<=H;c+=step){if(!cok(c))continue;U D=(U(1)<<r)*B-c*A;V low=max<U>(m,(U(1)<<(r-1))*B/D+1),high=min<U>(cap,(r*(U(1)<<(r-1))*B-1)/D);high=top(low,high,c);if(!high)continue;assert(high<isp.size());size_t a=loweridx(low),b=upperidx(high);st.ints+=high-low+1;st.ranges++;st.maxcap=max<U>(st.maxcap,high);
 U qlo=max(Q,powi(high,r)+1),qhi=N/A;if(qlo>qhi)continue;
 if(triple_progression(A,B,c,low,high,a,b,qlo,qhi))continue;
 if(hybrid>=4&&b-a>=4){low=refine_low(A,B,c,r,low,high,qlo,qhi);if(!low)continue;a=loweridx(low);}
 for(size_t i=a;i<b;i++){unsigned q=P[i];if(!compat(A,B,q)||gcd128(c,2*U(q)-1)!=1)continue;U A1=A*q,B1=B*(2*U(q)-1);if(4*B1<=c*A1)continue;terminal(A1,B1,c,q);}}return;}
 U D=(U(1)<<r)*B-H*A,DL=(U(1)<<r)*B-L*A;cap=min<U>(cap,(r*(U(1)<<(r-1))*B-1)/D);V low=max<U>(m,(U(1)<<(r-1))*B/DL+1);cap=top(low,cap,H);if(!cap)return;assert(cap<isp.size());size_t a=loweridx(low),b=upperidx(cap);if(hybrid>=4&&b-a>=8){low=refine_low(A,B,L,r,low,cap,Q,N/A);if(!low)return;a=loweridx(low);}
 for(size_t i=a;i<b;i++){unsigned q=P[i];if(!compat(A,B,q))continue;if(L==H&&gcd128(L,2*U(q)-1)!=1)continue;if(ps.empty()&&L==H&&L%3==0&&q!=3)continue;ps.push_back(q);dfs(A*q,B*(2*U(q)-1),r-1,i+1,L,H);ps.pop_back();}
}
int main(int argc,char**argv){assert(argc>=4&&argc<=6);N=parse(argv[1]);int lo=atoi(argv[2]),hi=atoi(argv[3]);if(argc>=5)hybrid=atoi(argv[4]);unsigned shard=argc>=6?atoi(argv[5]):0;assert(N>=100000000000000000ULL&&N<=parse("8193613126657808805087106")&&lo>=7&&hi<=16&&lo<=hi);
 const char* m[]={"1","2","10","70","1190","22610","700910","28737310","1622901770","95751204430","6798335514530","537068505647870","52095645047843390","5261660149832182390","668230839028687163530","66329305564170367801654","7495211528751251561586902"};array<U,17> amin{};for(int i=0;i<=16;i++)amin[i]=parse(m[i]);
 V cap=0;for(int kk=lo;kk<=hi;kk++)for(int r=2;r<=kk;r++)cap=max(cap,min(root(N/amin[kk-r],r),root(U(r)*(U(1)<<(kk-2))*N,r+1)));cap+=10000;sieve_cap=cap;cerr<<"sieve "<<cap<<endl;assert(cap<UINT32_MAX);
 isp.assign(cap+1,true);isp[0]=isp[1]=false;for(V i=2;i<=cap/i;i++)if(isp[i])for(V j=i*i;j<=cap;j+=i)isp[j]=false;for(V i=2;i<=cap;i++)if(isp[i])P.push_back(unsigned(i));pi.resize(min<V>(cap+1,10000001));for(size_t i=1;i<pi.size();i++)pi[i]=pi[i-1]+isp[i];array<Stats,25>totals;auto start=chrono::steady_clock::now();collecting=true;for(k=lo;k<=hi;k++){st={};ps.clear();const unsigned LB[]={0,0,0,0,0,0,0,0,160,310,598,1178,2336,4630,9200,18252,36202};dfs(1,1,k,0,LB[k],(U(1)<<k)-1);totals[k].add(st);}collecting=false;cerr<<"tasks "<<tasks.size()<<endl;
 sort(tasks.begin(),tasks.end(),[](const Task&a,const Task&b){if(a.k!=b.k)return a.k>b.k;return a.ps<b.ps;});V done=0;
 #pragma omp parallel for schedule(dynamic,1)
 for(size_t i=0;i<tasks.size();i++){if(shard&&i%100!=shard-1)continue;const Task&t=tasks[i];k=t.k;ps=t.ps;st={};dfs(t.A,t.B,t.r,t.lo,t.L,t.H);
  #pragma omp critical(aggregate)
  {totals[k].add(st);done++;if(done%1000==0)cerr<<"progress "<<done<<"/"<<tasks.size()<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
 }
 for(k=lo;k<=hi;k++){auto&s=totals[k];cout<<"k="<<k<<" states=";for(int r=k;r>=3;r--)cout<<s.states[r]<<",";cout<<" ranges="<<s.ranges<<" potential r2="<<str(s.term)<<" ints="<<str(s.ints)<<" valid2="<<s.valid2<<" xtries="<<str(s.xtries)<<" qtries="<<str(s.qtries)<<" product2="<<str(s.p2)<<" product3="<<str(s.p3)<<" productR="<<str(s.pR)<<" transform="<<str(s.pT)<<" ttries="<<str(s.ttries)<<" roots="<<str(s.roots)<<" integral="<<s.integral<<" maxcap="<<str(s.maxcap)<<endl;}
 cout<<"DONE tasks="<<done<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
