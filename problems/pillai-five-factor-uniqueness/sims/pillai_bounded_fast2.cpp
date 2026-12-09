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
using namespace std; using U=__uint128_t; using V=uint64_t;
U N; vector<unsigned> P; vector<bool> isp;
string str(U x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
U parse(string s){U x=0;for(char c:s)x=x*10+(c-'0');return x;}
U powi(U q,int r){U a=1;while(r--)a*=q;return a;}
U gcd128(U a,U b){if(a<=UINT64_MAX&&b<=UINT64_MAX)return std::gcd(V(a),V(b));while(b){U t=a%b;a=b;b=t;}return a;}
V root(U n,int r){V q=(V)powl((long double)n,1.L/r);while(powi(q+1,r)<=n)++q;while(powi(q,r)>n)--q;return q;}
struct Stats{array<V,25> states{};U term=0,ints=0,maxcap=0,xtries=0;V ranges=0,pruned=0,valid2=0,integral=0;};Stats st;
int k; vector<unsigned> ps;
bool compat(U A,U B,unsigned q){return B%q&&gcd128(A,2*U(q)-1)==1;}
void terminal(U A,U B,U c,unsigned prev){
 st.term++;
 if(gcd128(c,B)!=1)return;
 U D=4*B-c*A;
 assert(D>0);
 U l=max<U>(prev+1,2*B/D+1), h=min<U>(root(N/A,2),(4*B-1)/D);
 if(l>h)return;
 V low=(V)l,high=(V)h;
 // x<y iff D*x^2+B+1 < 4*B*x, increasing polynomial on x>2B/D.
 auto ordered=[&](V x){return D*x*x+B+1<4*B*x;};
 if(!ordered(low))return;
 if(!ordered(high)){V a=low,b=high;while(a+1<b){V m=(a+b)/2;if(ordered(m))a=m;else b=m;}high=a;}
 // The product x*(2Bx-B-1)/(Dx-2B) decreases while x<y.
 auto fit=[&](V x){return U(x)*(2*B*x-B-1)<=(N/A)*(D*x-2*B);};
 if(!fit(high))return;
 if(!fit(low)){V a=low,b=high;while(a+1<b){V m=(a+b)/2;if(fit(m))b=m;else a=m;}low=b;}
 st.valid2++;
 assert(high<isp.size());
 size_t i=lower_bound(P.begin(),P.end(),low)-P.begin();
 size_t end=upper_bound(P.begin()+i,P.end(),high)-P.begin();
 st.xtries+=end-i;
 auto found=[&](unsigned x,U y){
  assert(y>x&&A*x*y<=N);
  if(y%2==0||y%3==0||y%5==0||y%7==0||y%11==0) return; // y>11 since k>=7
  assert(B*(2*U(x)-1)*(2*y-1)+1==c*A*x*y);
  st.integral++;
  cout<<"CANDIDATE k="<<k<<" c="<<str(c)<<" n="<<str(A*x*y)<<" factors=";
  for(auto p:ps)cout<<p<<",";cout<<prev<<","<<x<<","<<str(y)<<endl;
 };
 // Exact equality itself enforces all coprimality restrictions for prime x,y.
 if(2*B*high-B-1<=UINT64_MAX && D*high-2*B<=UINT64_MAX){
  V b2=V(2*B),b1=V(B+1),d=V(D);
  // Intermediate unsigned modular wrap is harmless: final num,den are <=2^64-1.
  for(;i<end;i++){V x=P[i],num=b2*x-b1,den=d*x-b2;if(num%den==0)found(x,num/den);}
 }else{
  for(;i<end;i++){U x=P[i],num=2*B*x-B-1,den=D*x-2*B;if(num%den==0)found((unsigned)x,num/den);}
 }
}
void dfs(U A,U B,int r,size_t lo){
 st.states[r]++;
 if(lo>=P.size())return;
 V cap=root(N/A,r);
 if(P[lo]>cap)return;
 // Minimal compatible future primes, without imposing mutual compatibility.
 U Q=1,R=1; int got=0;size_t first=P.size();
 for(size_t i=lo;i<P.size()&&got<r;i++){
  unsigned q=P[i];if(!compat(A,B,q))continue;
  if(first==P.size())first=i;
  if(Q>N/A/q)return;
  Q*=q;R*=2*U(q)-1;got++;
 }
 assert(got==r);
 U minN=A*Q;
 V step=ps.empty()||ps[0]==2?2:8,res=step==2?0:2;
 U L=B*R/minN+1;
 L+=(res+step-L%step)%step;
 U H=(B*(U(1)<<r)-1)/A;
 // Exact AM-GM product upper bound using t=ceil((N/A)^(1/r)).
 V t=cap+(powi(cap,r)<N/A || N%A!=0);
 U num=B*powi(2*U(t)-1,r),den=A*powi(t,r);
 U h=num/den,rem=num%den;
 if(minN<=den/(den-rem))h++;
 H=min(H,h);
 H-=(H+step-res)%step;
 if(L>H)return;
 V m=P[first];
 auto ok=[&](V q,U c){return B*powi(2*U(q)-1,r)<c*A*powi(q,r);};
 auto top=[&](V low,V high,U c){if(low>high||!ok(low,c))return V(0);if(ok(high,c))return high;while(low+1<high){V mid=(low+high)/2;if(ok(mid,c))low=mid;else high=mid;}return low;};
 if(r==3){
  for(U c=L;c<=H;c+=step){
   if(gcd128(c,B)!=1)continue;
   if(c%3==0&&(!ps.empty()&&ps[0]!=3))continue;
   U D=(U(1)<<r)*B-c*A;
   V low=max<U>(m,(U(1)<<(r-1))*B/D+1);
   V high=min<U>(cap,(r*(U(1)<<(r-1))*B-1)/D);
   high=top(low,high,c);if(!high)continue;
   assert(high<isp.size());
   size_t a=lower_bound(P.begin()+first,P.end(),low)-P.begin(),b=upper_bound(P.begin()+a,P.end(),high)-P.begin();
   st.ints+=high-low+1;st.ranges++;st.maxcap=max<U>(st.maxcap,high);
   for(size_t i=a;i<b;i++) {unsigned q=P[i];if(!compat(A,B,q)||gcd128(c,2*U(q)-1)!=1)continue;
    U A1=A*q,B1=B*(2*U(q)-1);if(4*B1<=c*A1)continue;
    terminal(A1,B1,c,q);
   }
  }
  return;
 }
 U D=(U(1)<<r)*B-H*A;
 cap=min<U>(cap,(r*(U(1)<<(r-1))*B-1)/D);
 cap=top(m,cap,H);if(!cap)return;
 assert(cap<isp.size());
 for(size_t i=first;i<P.size()&&P[i]<=cap;i++){
  unsigned q=P[i];if(!compat(A,B,q))continue;
  ps.push_back(q);dfs(A*q,B*(2*U(q)-1),r-1,i+1);ps.pop_back();
 }
}
int main(int argc,char**argv){N=parse(argv[1]);int lo=atoi(argv[2]),hi=atoi(argv[3]);V cap=max(root(N/210,3)+100,root(N/10010,2)+100);cerr<<"sieve "<<cap<<endl;assert(cap<1000000000);isp.assign(cap+1,true);isp[0]=isp[1]=false;for(V i=2;i<=cap/i;i++)if(isp[i])for(V j=i*i;j<=cap;j+=i)isp[j]=false;for(unsigned i=2;i<=cap;i++)if(isp[i])P.push_back(i);for(k=lo;k<=hi;k++){st={};auto t=chrono::steady_clock::now();dfs(1,1,k,0);cout<<"k="<<k<<" states=";for(int r=k;r>=3;r--)cout<<st.states[r]<<",";cout<<" ranges="<<st.ranges<<" potential r2="<<str(st.term)<<" ints="<<str(st.ints)<<" valid2="<<st.valid2<<" xtries="<<str(st.xtries)<<" integral="<<st.integral<<" maxcap="<<str(st.maxcap)<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;}}
