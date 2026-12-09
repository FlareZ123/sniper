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
int negative_box(I q,I x,int N){
 vector<I> Q(N+1),t(N+1),z(N+1),q1(N+1),E(N+1),row(N+1),ratio(N+1);
 Q[0]=ONE;for(int j=1;j<=N;j++)Q[j]=Q[j-1]*q;
 for(int j=0;j<=N;j++){t[j]=x*Q[j];z[j]=t[j]/(ONE+t[j]);q1[j]=Q[j]*(ONE-Q[j]);}
 E[0]=ONE;row[0]=z[0];ratio[0]=ONE;
 for(int j=1;j<=N;j++){
  I e=Q[j]*(ONE-x+t[j]), orig=ONE, step=(ONE-Q[j])*(ONE+t[j])/q;
  for(int i=0;i<j;i++){
   I d=z[i]*t[i]*q1[j-i];row[i]=row[i]*q/(ONE+d);ratio[i]=ratio[i]*step;
   I c=j==i+1?q*(ONE/(ONE+t[i])+d)/(ONE+d):row[i]*d;
   I pe=ratio[i]*E[i];
   e=e+c*pe;
   orig=orig-row[i]*pe;
  }
  e={max(e.l,orig.l),min(e.h,orig.h)};
  if(e.h<0 || e.l>e.h)return j;
  E[j]={max<Z>(0,e.l),e.h};row[j]=z[j];ratio[j]=ONE;
 }
 return 0;
}
struct Box{I q,x;int d;};
void check_rect(I q,I x,int N){
 vector<Box> stk{{q,x,0}};long long count=0,visits=0;int depth=0,maxj=0;vector<long long> hist(N+1,0);
 while(!stk.empty()){
  Box b=stk.back();stk.pop_back();visits++;int j=0;
  try{j=negative_box(b.q,b.x,N);}catch(Over&){j=0;}
  if(j){count++;depth=max(depth,b.d);maxj=max(maxj,j);hist[j]++;if(count%10000==0)cerr<<"progress "<<count<<" depth "<<depth<<" stack "<<stk.size()<<endl;continue;}
  assert(b.d<75);Z qw=b.q.h-b.q.l,xw=b.x.h-b.x.l;
  if(mu(qw,max(S,b.x.l))>mu(xw,S-b.q.h)){Z m=b.q.l+qw/2;assert(b.q.l<m&&m<b.q.h);stk.push_back({{b.q.l,m},b.x,b.d+1});stk.push_back({{m,b.q.h},b.x,b.d+1});}
  else{Z m=b.x.l+xw/2;assert(b.x.l<m&&m<b.x.h);stk.push_back({b.q,{b.x.l,m},b.d+1});stk.push_back({b.q,{m,b.x.h},b.d+1});}
 }
 cout<<"PASS "<<count<<" leaves "<<visits<<" visits "<<depth<<" depth maxj="<<maxj<<endl;
 for(int j=1;j<=maxj;j++)if(hist[j])cout<<j<<":"<<hist[j]<<" ";cout<<endl;
}
int main(int argc,char**argv){
 assert(argc==10);int a=atoi(argv[1]),b=atoi(argv[2]),c=atoi(argv[3]),d=atoi(argv[4]),e=atoi(argv[5]),f=atoi(argv[6]),g=atoi(argv[7]),h=atoi(argv[8]),N=atoi(argv[9]);
 check_rect({R(a,b).l,R(c,d).h},{R(e,f).l,R(g,h).h},N);
}
