#include <iostream>
#include <vector>
#include <algorithm>
#include <stdexcept>
#include <cstdint>
#include <cassert>
#include <string>
#include <array>
using namespace std;
using Z=__int128_t;
const Z S=15LL*(1LL<<45);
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
I operator/(I a,I b){if(b.l<=0)throw Over();return a*I{fl(mu(S,S),b.h),ce(mu(S,S),b.l)};}
I absmax(I a){Z v=max(a.h,su(0,a.l));return{v,v};}
I lower(I a){return{a.l,a.l};} I upper(I a){return{a.h,a.h};}
const I ONE=C(1), ZERO=C(0);
string out(Z n){if(n==0)return"0";bool neg=n<0;if(neg)n=-n;string r;while(n){r.push_back('0'+n%10);n/=10;}if(neg)r.push_back('-');reverse(r.begin(),r.end());return r;}
Z box(I q,I x,int N,int K,long long D,bool modeU){
 vector<I> Q(max(K,N)+1),t(N+1),z(N+1),q1(N+1),sums(N+1,ZERO),bp(N+1),ip(N+1);
 Q[0]=ONE;for(int j=1;j<(int)Q.size();j++)Q[j]=Q[j-1]*q;
 for(int j=0;j<=N;j++){
  t[j]=x*Q[j];z[j]={fl(mu(t[j].l,S),ad(S,t[j].l)),ce(mu(t[j].h,S),ad(S,t[j].h))};q1[j]=Q[j]*(ONE-Q[j]);
 }
 ip[0]=bp[0]=ONE;for(int j=1;j<=N;j++){ip[j]=ip[j-1]/(ONE+t[j]);bp[j]=bp[j-1]*q/((ONE-Q[j])*(ONE+t[j]));}
 I denom=ONE-q-t[N]*q;if(denom.l<=0)throw Over();
 I head=ZERO,tail=C(D)*Q[N]*ip[N];
 for(int i=0;i<N;i++){
  I E=(i==0?ONE:bp[i]*Q[i]*(ONE-x+t[i]))+sums[i];
  I a=absmax(E);head=head+a;
  I row=z[i],zt=z[i]*t[i];
  for(int j=i+1;j<=N;j++){
   I d=zt*q1[j-i];row=row*q/(ONE+d);
   I coeff=j==i+1?q*(ONE/(ONE+t[i])+d)/(ONE+d):row*d;
   if(j<N)sums[j]=sums[j]+coeff*E;else tail=tail+row*a;
  }
 }
 I U=head+tail/denom;if(modeU)return U.h;
 I qh=upper(q),xh=upper(x),qp=ONE,term=ONE,g=ONE,ih=ONE/(ONE+lower(x));
 for(int j=1;j<=K;j++){
  term=term*qh*(ONE-(ONE-qp)/xh);g=g+term;qp=qp*qh;
  ih=ih/(ONE+lower(Q[j])/xh);
 }
 g=g+term*qh/(ONE-qh);
 return (U*g*ih).h;
}
struct Box{I q,x;int d;};
void check_rect(I q,long long M,int N,int K,long long D,bool modeU,I target,long long minx=1){
 vector<Box> stk{{q,{modeU?0:mu(minx,S),mu(M,S)},0}};long long count=0,visits=0;int depth=0;Z worst=0;
 while(!stk.empty()){
  Box b=stk.back();stk.pop_back();visits++;Z v;bool ok=false;
  try{v=box(b.q,b.x,N,K,D,modeU);ok=v<target.l;}catch(Over&){ok=false;}
  if(ok){count++;depth=max(depth,b.d);worst=max(worst,v);if(count%10000==0)cerr<<"progress "<<count<<" depth "<<depth<<" stack "<<stk.size()<<endl;continue;}
  assert(b.d<65);
  Z qw=b.q.h-b.q.l,xw=b.x.h-b.x.l;
  if(mu(mu(10,qw),S)>mu(xw,max(S,b.x.l))){Z m=b.q.l+qw/2;assert(b.q.l<m&&m<b.q.h);stk.push_back({{b.q.l,m},b.x,b.d+1});stk.push_back({{m,b.q.h},b.x,b.d+1});}
  else{Z m=b.x.l+xw/2;assert(b.x.l<m&&m<b.x.h);stk.push_back({b.q,{b.x.l,m},b.d+1});stk.push_back({b.q,{m,b.x.h},b.d+1});}
 }
 cout<<"PASS "<<(modeU?"U":"V")<<" "<<count<<" leaves "<<visits<<" visits "<<depth<<" depth upper="<<out(worst+1)<<"/"<<out(S)<<endl;
}
int main(int argc,char**argv){
 int i=argc>1?atoi(argv[1]):0;
 if(i==0){check_rect({R(4,5).l,R(17,20).h},8,55,80,4100,true,C(8200));check_rect({R(4,5).l,R(17,20).h},10,55,80,4100,false,R(99,100));}
 if(i==1){check_rect({R(17,20).l,R(9,10).h},16,85,110,800000,true,C(1600000));}
 if(i==2){assert(argc==6);int lo=atoi(argv[2]),hi=atoi(argv[3]),minx=atoi(argv[4]),maxx=atoi(argv[5]);check_rect({R(lo,1000).l,R(hi,1000).h},maxx,85,110,800000,false,R(99,100),minx);}
}
