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
using namespace std; using U=__uint128_t; using V=uint64_t;
U N; vector<unsigned>P;vector<bool>isp;vector<unsigned>pi;
string str(U x){if(!x)return"0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
U parse(string s){U x=0;for(char c:s){assert(c>='0'&&c<='9');x=x*10+(c-'0');}return x;}
U powi(U q,int r){U a=1;while(r--){assert(!q||a<=~U(0)/q);a*=q;}return a;}
U gcd128(U a,U b){if(a<=UINT64_MAX&&b<=UINT64_MAX)return std::gcd(V(a),V(b));while(b){U t=a%b;a=b;b=t;}return a;}
bool power_leq(V q,int r,U n){if(q==0)return true;U a=1;while(r--){if(a>n/q)return false;a*=q;}return true;}
V root(U n,int r){if(r==2){V q=V(sqrt((double)n));while(U(q+1)*(q+1)<=n)++q;while(U(q)*q>n)--q;return q;}V q=V(powl((long double)n,1.L/r));while(power_leq(q+1,r,n))++q;while(!power_leq(q,r,n))--q;return q;}
size_t loweridx(V q){assert(q>=1);if(q-1<pi.size())return pi[q-1];return lower_bound(P.begin(),P.end(),q)-P.begin();}
size_t upperidx(V q){if(q<pi.size())return pi[q];return upper_bound(P.begin(),P.end(),q)-P.begin();}
struct Stats{array<V,25>states{};U term=0,ints=0,maxcap=0,xtries=0;V ranges=0,valid2=0,integral=0;void add(const Stats&s){for(int i=0;i<25;i++)states[i]+=s.states[i];term+=s.term;ints+=s.ints;maxcap=max(maxcap,s.maxcap);xtries+=s.xtries;ranges+=s.ranges;valid2+=s.valid2;integral+=s.integral;}};
thread_local Stats st;thread_local int k;thread_local vector<unsigned>ps;
struct Task{U A,B,L,H;int r,k;size_t lo;vector<unsigned>ps;};vector<Task>tasks;bool collecting=false;
bool compat(U A,U B,unsigned q){return B%q&&gcd128(A,2*U(q)-1)==1;}
void terminal(U A,U B,U c,unsigned prev){
 st.term++;U D=4*B-c*A;assert(D>0);U Q=N/A;
 U l=max<U>(prev+1,2*B/D+1),h=(4*B-1)/D;
 if(h&&h>Q/h)h=root(Q,2);
 if(l>h)return;V low=V(l),high=V(h);
 auto ordered=[&](V x){return D*x*x+B+1<4*B*x;};
 if(!ordered(low))return;
 if(!ordered(high)){--high;assert(high>=low&&ordered(high));}
 auto fit=[&](V x){return U(x)*(2*B*x-B-1)<=Q*(D*x-2*B);};
 if(!fit(high))return;
 if(!fit(low)){V a=low,b=high;while(a+1<b){V m=(a+b)/2;if(fit(m))b=m;else a=m;}low=b;}
 st.valid2++;assert(high<isp.size());size_t i=loweridx(low),end=upperidx(high);st.xtries+=end-i;
 auto found=[&](unsigned x,U y){assert(y>x&&A*x*y<=N);if(y%2==0||y%3==0||y%5==0||y%7==0||y%11==0)return;
  assert(B*(2*U(x)-1)*(2*y-1)+1==c*A*x*y);st.integral++;
  #pragma omp critical(output)
  {cout<<"CANDIDATE k="<<k<<" c="<<str(c)<<" n="<<str(A*x*y)<<" factors=";for(auto p:ps)cout<<p<<",";cout<<prev<<","<<x<<","<<str(y)<<endl;}
 };
 if(2*B*high-B-1<=UINT64_MAX&&D*high-2*B<=UINT64_MAX){V b2=V(2*B),b1=V(B+1),d=V(D);for(;i<end;i++){V x=P[i],num=b2*x-b1,den=d*x-b2;if(num%den==0)found(x,num/den);}}
 else{for(;i<end;i++){U x=P[i],num=2*B*x-B-1,den=D*x-2*B;if(num%den==0)found((unsigned)x,num/den);}}
}
void dfs(U A,U B,int r,size_t lo,U inL,U inH){
 if(collecting&&ps.size()==3){tasks.push_back({A,B,inL,inH,r,k,lo,ps});return;}
 st.states[r]++;if(lo>=P.size())return;V cap=root(N/A,r);if(P[lo]>cap)return;
 U Q=1,R=1;int got=0;size_t first=P.size();
 for(size_t i=lo;i<P.size()&&got<r;i++){unsigned q=P[i];if(!compat(A,B,q))continue;if(first==P.size())first=i;if(Q>N/A/q)return;Q*=q;R*=2*U(q)-1;got++;}assert(got==r);
 U minN=A*Q;V step=ps.empty()||ps[0]==2?2:8,res=step==2?0:2;
 U L=max(inL,B*R/minN+1),H=min(inH,(B*(U(1)<<r)-1)/A);
 V t=cap+(powi(cap,r)<N/A||N%A!=0);U num=B*powi(2*U(t)-1,r),den=A*powi(t,r),h=num/den,rem=num%den;if(minN<=den/(den-rem))h++;H=min(H,h);
 L+=(res+step-L%step)%step;if(H<res)return;H-=(H+step-res)%step;if(L>H)return;
 auto cok=[&](U c){return gcd128(c,B)==1&&(c%3!=0||ps.empty()||ps[0]==3);};
 while(L<=H&&!cok(L))L+=step;while(L<=H&&!cok(H))H-=step;if(L>H)return;
 V m=P[first];auto ok=[&](V q,U c){return B*powi(2*U(q)-1,r)<c*A*powi(q,r);};
 auto top=[&](V low,V high,U c){if(low>high||!ok(low,c))return V(0);if(ok(high,c))return high;while(low+1<high){V mid=(low+high)/2;if(ok(mid,c))low=mid;else high=mid;}return low;};
 if(r==3){for(U c=L;c<=H;c+=step){if(!cok(c))continue;U D=(U(1)<<r)*B-c*A;V low=max<U>(m,(U(1)<<(r-1))*B/D+1),high=min<U>(cap,(r*(U(1)<<(r-1))*B-1)/D);high=top(low,high,c);if(!high)continue;assert(high<isp.size());size_t a=loweridx(low),b=upperidx(high);st.ints+=high-low+1;st.ranges++;st.maxcap=max<U>(st.maxcap,high);for(size_t i=a;i<b;i++){unsigned q=P[i];if(!compat(A,B,q)||gcd128(c,2*U(q)-1)!=1)continue;U A1=A*q,B1=B*(2*U(q)-1);if(4*B1<=c*A1)continue;terminal(A1,B1,c,q);}}return;}
 U D=(U(1)<<r)*B-H*A,DL=(U(1)<<r)*B-L*A;cap=min<U>(cap,(r*(U(1)<<(r-1))*B-1)/D);V low=max<U>(m,(U(1)<<(r-1))*B/DL+1);cap=top(low,cap,H);if(!cap)return;assert(cap<isp.size());size_t a=loweridx(low),b=upperidx(cap);
 for(size_t i=a;i<b;i++){unsigned q=P[i];if(!compat(A,B,q))continue;if(L==H&&gcd128(L,2*U(q)-1)!=1)continue;if(ps.empty()&&L==H&&L%3==0&&q!=3)continue;ps.push_back(q);dfs(A*q,B*(2*U(q)-1),r-1,i+1,L,H);ps.pop_back();}
}
int main(int argc,char**argv){assert(argc==4);N=parse(argv[1]);int lo=atoi(argv[2]),hi=atoi(argv[3]);assert(N>=100000000000000000ULL&&N<=parse("8193613126657808805087106")&&lo>=7&&hi<=19&&lo<=hi);unsigned pp[]={2,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71};array<U,20> amin{};amin[0]=1;for(int j=1;j<=19;j++)amin[j]=amin[j-1]*pp[j-1];V cap=0;for(int kk=lo;kk<=hi;kk++)for(int r=2;r<=kk;r++)cap=max(cap,root(N/amin[kk-r],r));cap+=10000;cerr<<"sieve "<<cap<<endl;assert(cap<1000000000);isp.assign(cap+1,true);isp[0]=isp[1]=false;for(V i=2;i<=cap/i;i++)if(isp[i])for(V j=i*i;j<=cap;j+=i)isp[j]=false;for(unsigned i=2;i<=cap;i++)if(isp[i])P.push_back(i);pi.resize(min<V>(cap+1,10000001));for(size_t i=1;i<pi.size();i++)pi[i]=pi[i-1]+isp[i];array<Stats,25>totals;auto start=chrono::steady_clock::now();collecting=true;for(k=lo;k<=hi;k++){st={};ps.clear();dfs(1,1,k,0,0,(U(1)<<k)-1);totals[k].add(st);}collecting=false;cerr<<"tasks "<<tasks.size()<<endl;
 sort(tasks.begin(),tasks.end(),[](const Task&a,const Task&b){return a.k>b.k;});V done=0;
 #pragma omp parallel for schedule(dynamic,1)
 for(size_t i=0;i<tasks.size();i++){const Task&t=tasks[i];k=t.k;ps=t.ps;st={};dfs(t.A,t.B,t.r,t.lo,t.L,t.H);
  #pragma omp critical(aggregate)
  {totals[k].add(st);done++;if(done%1000==0)cerr<<"progress "<<done<<"/"<<tasks.size()<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
 }
 for(k=lo;k<=hi;k++){auto&s=totals[k];cout<<"k="<<k<<" states=";for(int r=k;r>=3;r--)cout<<s.states[r]<<",";cout<<" ranges="<<s.ranges<<" potential r2="<<str(s.term)<<" ints="<<str(s.ints)<<" valid2="<<s.valid2<<" xtries="<<str(s.xtries)<<" integral="<<s.integral<<" maxcap="<<str(s.maxcap)<<endl;}
 cout<<"DONE sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
