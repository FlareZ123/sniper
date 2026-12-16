#include <iostream>
#include <vector>
#include <algorithm>
#include <cassert>
#include <string>
#include <cmath>
#include <cstdlib>
#include <iomanip>
using namespace std;
using Z=__int128_t;
const Z S=Z(1)<<56;
struct Over{};
Z ad(Z a,Z b){Z c;if(__builtin_add_overflow(a,b,&c))throw Over();return c;}
Z su(Z a,Z b){Z c;if(__builtin_sub_overflow(a,b,&c))throw Over();return c;}
Z mu(Z a,Z b){Z c;if(__builtin_mul_overflow(a,b,&c))throw Over();return c;}
Z fl(Z a,Z b){if(b<=0)throw Over();Z c=a/b;if(a%b<0)c=su(c,1);return c;}
Z ce(Z a,Z b){if(b<=0)throw Over();Z c=a/b;if(a%b>0)c=ad(c,1);return c;}
struct I{Z l,h;};
I C(long long n){return {mu(n,S),mu(n,S)};}
I R(long long n,long long d){return {fl(mu(n,S),d),ce(mu(n,S),d)};}
I operator+(I a,I b){return{ad(a.l,b.l),ad(a.h,b.h)};}
I operator-(I a,I b){return{su(a.l,b.h),su(a.h,b.l)};}
I operator*(I a,I b){Z p[]={mu(a.l,b.l),mu(a.l,b.h),mu(a.h,b.l),mu(a.h,b.h)};return{fl(*min_element(p,p+4),S),ce(*max_element(p,p+4),S)};}
I operator/(I a,I b){if(b.l<=0)throw Over();Z p[]={fl(mu(a.l,S),b.l),fl(mu(a.l,S),b.h),ce(mu(a.h,S),b.l),ce(mu(a.h,S),b.h)};return{*min_element(p,p+4),*max_element(p,p+4)};}
I absmax(I a){Z v=max(a.h,su(0,a.l));return{v,v};}
I lower(I a){return{a.l,a.l};} I upper(I a){return{a.h,a.h};}
const I ONE=C(1), ZERO=C(0);
string out(Z n){if(n==0)return"0";bool neg=n<0;if(neg)n=-n;string r;while(n){r.push_back('0'+n%10);n/=10;}if(neg)r.push_back('-');reverse(r.begin(),r.end());return r;}
I clampnonneg(I a){return {max<Z>(0,a.l),max<Z>(0,a.h)};}
// All interval decisions are integer. A modal index is only an efficiency choice.
Z box(I q,I x,int N,int K,bool weighted){
 vector<I> Q(max(K,N)+2),t(N+1),z(N+1),q1(N+1),sums(N+1,ZERO),bp(N+1),ratio(N+1);
 Q[0]=ONE;for(int j=1;j<(int)Q.size();j++)Q[j]=Q[j-1]*q;
 int m=0;
 for(int j=0;j<=N;j++){
  t[j]=x*Q[j];z[j]=t[j]/(ONE+t[j]);q1[j]=Q[j]*(ONE-Q[j]);
  if(j){ratio[j]=q/((ONE-Q[j])*(ONE+t[j]));if(ratio[j].l>=S)m=j;}
 }
 bp[m]=ONE;
 for(int j=m+1;j<=N;j++)bp[j]=bp[j-1]*ratio[j];
 for(int j=m;j>0;j--)bp[j-1]=bp[j]/ratio[j];
 I norm=ZERO;for(int j=0;j<=N;j++)norm=norm+bp[j];
 if(norm.l<=0)throw Over();
 I rho=q/(ONE-Q[N+1]);if(rho.h>=S)throw Over();
 I denom=ONE-q-t[N]*q;if(denom.l<=0)throw Over();
 I head=ZERO,tail=(ONE-q)*bp[N]/(ONE-rho);
 for(int i=0;i<N;i++){
  I E=(i==0?bp[0]:bp[i]*Q[i]*(ONE-x+t[i]))+sums[i];
  I a=absmax(E);head=head+(weighted?a/(ONE+t[i]):a);
  I row=z[i],zt=z[i]*t[i];
  for(int j=i+1;j<=N;j++){
   I d=zt*q1[j-i];row=row*q/(ONE+d);
   I coeff=j==i+1?q*(ONE/(ONE+t[i])+d)/(ONE+d):row*d;
   if(j<N)sums[j]=sums[j]+coeff*E;else tail=tail+row*a;
  }
 }
 I U=head+tail/denom;
 I qh=upper(q),xh=upper(x),qp=ONE,term=ONE,g=ONE;
 for(int j=1;j<=K;j++){
  term=term*qh*(ONE-(ONE-qp)/xh);g=g+term;qp=qp*qh;
 }
 g=g+term*qh/(ONE-qh);
 // Jacobi theta factor: P = S_plus/(S_plus+S_minus). Truncate positive sum
 // from above, negative sum from below. If positive sum is huge, P<=1 suffices.
 I P=ONE;
 try {
  I pos=ONE,neg=ZERO,p=ONE,n=ONE;
  int J=min(K,250);
  for(int j=1;j<=J;j++){
   p=p*x*Q[j];pos=pos+p;
   n=n*Q[j-1]/x;neg=neg+n;
   if(pos.h>mu(10000,S))throw Over();
  }
  I rr=x*Q[J+1];if(rr.h>=S)throw Over();
  I plus=upper(pos+p*rr/(ONE-rr));
  I minus=lower(neg);
  P=plus/(plus+minus);
 } catch(Over&) {P=ONE;}
 I ans=U*g*P/norm;
 if(!weighted)ans=ans/x;
 return ans.h;
}
struct Box{I q,x;int d;};
void check_rect(I q,I x,int N,int K,I target,bool weighted){
 vector<Box> stk{{q,x,0}};long long count=0,visits=0;int depth=0;Z worst=0;
 while(!stk.empty()){
  Box b=stk.back();stk.pop_back();visits++;Z v;bool ok=false;
  try{v=box(b.q,b.x,N,K,weighted);ok=v<target.l;}catch(Over&){ok=false;}
  if(ok){count++;depth=max(depth,b.d);worst=max(worst,v);if(count%10000==0)cerr<<"progress "<<count<<" depth "<<depth<<" stack "<<stk.size()<<endl;continue;}
  assert(b.d<75);
  Z qw=b.q.h-b.q.l,xw=b.x.h-b.x.l;
  // Match relative q-complement width against relative x width.
  if(mu(qw,max(S,b.x.l))>mu(xw,S-b.q.h)){Z m=b.q.l+qw/2;assert(b.q.l<m&&m<b.q.h);stk.push_back({{b.q.l,m},b.x,b.d+1});stk.push_back({{m,b.q.h},b.x,b.d+1});}
  else{Z m=b.x.l+xw/2;assert(b.x.l<m&&m<b.x.h);stk.push_back({b.q,{b.x.l,m},b.d+1});stk.push_back({b.q,{m,b.x.h},b.d+1});}
 }
 cout<<"PASS "<<count<<" leaves "<<visits<<" visits "<<depth<<" depth upper="<<out(worst)<<"/"<<out(S)<<endl;
}
int main(int argc,char**argv){
 assert(argc==8 || argc==9);int lo=atoi(argv[1]),hi=atoi(argv[2]),xl=atoi(argv[3]),xh=atoi(argv[4]),N=atoi(argv[5]),K=atoi(argv[6]),wn=atoi(argv[7]);bool weighted=argc==8||atoi(argv[8]);
 check_rect({R(lo,1000).l,R(hi,1000).h},{R(xl,1000).l,R(xh,1000).h},N,K,R(wn,1000),weighted);
}
