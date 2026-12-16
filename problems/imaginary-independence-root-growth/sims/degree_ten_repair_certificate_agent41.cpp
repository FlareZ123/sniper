#include <boost/multiprecision/cpp_int.hpp>
#include <array>
#include <vector>
#include <iostream>
#include <iomanip>
#include <cmath>
#include <cassert>
#include <limits>
#include <algorithm>
#include <cfenv>
#include <cstdint>
using namespace std;
// Exact fixed-grid intervals. Endpoints are integers divided by 2^160.
// All rounding is computed by integer division, not by floating point.
using Z=boost::multiprecision::cpp_int;
const Z scale=Z(1)<<160;
struct I {
 Z l,h;
 I(int x=0):l(x*scale),h(x*scale){}
 I(Z x,Z y):l(std::move(x)),h(std::move(y)){assert(l<=h);}
};
Z down(Z n,Z d){assert(d!=0);if(d<0){n=-n;d=-d;}Z q=n/d;if(n<0&&n%d!=0)--q;return q;}
Z up(Z n,Z d){return -down(-n,d);}
I operator+(I a,I b){return {a.l+b.l,a.h+b.h};}
I operator-(I a,I b){return {a.l-b.h,a.h-b.l};}
I operator-(I a){return {-a.h,-a.l};}
I operator*(I a,I b){Z x[]={a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h};return {down(*min_element(x,x+4),scale),up(*max_element(x,x+4),scale)};}
I operator/(I a,I b){assert(b.l>0||b.h<0);if(a.l>=0&&b.l>0)return {down(a.l*scale,b.h),up(a.h*scale,b.l)};Z n[]={a.l*scale,a.h*scale};Z d[]={b.l,b.h};Z low=down(n[0],d[0]),high=up(n[0],d[0]);for(auto& x:n)for(auto& y:d){low=min(low,down(x,y));high=max(high,up(x,y));}return {low,high};}
Z ipow(Z a,int n){Z r=1;while(n--)r*=a;return r;}
I pw(I a,int n){I r(1);while(n--)r=r*a;return r;}
I rat(int x,int y){return I(x)/I(y);}
bool pos(I a){return a.l>0;}
bool neg(I a){return a.h<0;}
struct Box {array<I,4> v; int depth=0;};
// s,a,b,w, with u=1. The target ratio is sqrt(b)/s^2.
int classify(const Box& box){
 auto [s,a,b,w]=box.v;
 I E=1+a,T=s*a+w,W=b+a,Y=s*b+w*a,v=b,h=w*b;
 if(neg(b-pw(rat(75,1000000),2)*pw(s,4)))return 1;
 if(neg(s*(1-2*a)-3*w))return 1;
 I S[]={1,s,E,T,W,Y,v,h};int C[]={1,7,21,35,35,21,7,1};
 for(int j=1;j<=6;j++){
  if(neg(s*S[j]-(j+1)*S[j+1]))return 1;
  for(int k=j+1;k<=7;k++){
   I U=S[j]/C[j],V=S[k]/C[k];
   // Only compare nonnegative endpoints; a negative outward lower bound is not useful.
   if(U.h>=0&&V.l>0&&ipow(U.h,k)<(ipow(V.l,j)<<(160*(k-j))))return 1;
  }
 }
 // Two low-rank coefficient relations are repaired as s increases.
 I R=1-a,D=b,q=w,den=s-w;
 if(!pos(den)||!pos(b))return 0;
 I ts=(q*R+s*D)/den,es=(R+D)/den;
 I tw=s*(1-q*(a-b)/(b*den))+q*q/(b*den);
 I ew=1+q*(1-a+b)/(b*den);
 I c=s/4-2*E/s; // at mass equality, a max weight >= c (alpha<=4)
 if(!pos(c)||!pos(ts)||!pos(es)||!pos(w)||!pos(h))return 0;
 // A: attach to common neighborhood of a five-clique (cap two), then to max vertex.
 // N_2/N_1 >= 7w/2; N_2 >= 49w^2. Edge deficit remains positive.
 I edge3=es-rat(2,7)*ts/w;
 if(pos(edge3)&&neg(ts/(49*w*w)+es/c-1))return 2;
 // B: use weighted aggregate over five-clique links (triangle-only).
 I m3=Y*ts/(21*h)+edge3/c;
 if(pos(edge3)&&neg(m3-1))return 3;
 // C: aggregate over four-clique links (up to rank four); vary W accordingly.
 I d4=15*b-35*h*tw;
 if(pos(d4)){
  I t4=ts/d4,e4=es+(35*h*ew-5*Y)*t4;
  if(pos(e4)&&neg(W*t4+e4/c-1))return 4;
 }
 // D: choose one four-clique link by averaging N/N_1. This avoids mass
 // charged to four-cliques not lying in any higher clique.
 if(neg(tw)&&pos(d4)&&pos(Y)){
  I d=d4/(5*Y); // max link N/S1 >= d, N=S2-tw*S3
  if(pos(d)&&pos(es-ts/d)){
   I rem=1-(es+ts*ew/(-tw))/c;
   if(pos(rem)){
    I X=ts/(d*rem);
    // N/S1<=S1/3+(-tw)*S1^2/27 by cap-three inequalities.
    if(neg(X/3+(-tw)*X*X/27-d))return 5;
   }
  }
 }
 return 0;
}
int main(int argc,char**argv){
 
 vector<Box> todo;todo.push_back({{I(rat(3,2).l,I(22).h),I(Z(0),rat(1,10).h),I(rat(1,100000000).l,rat(1,900).h),I(Z(0),rat(1,25).h)},0});
 uint64_t count=0,done[6]={};int maxdepth=0;uint64_t cap=argc>1?stoull(argv[1]):100000000;
 while(!todo.empty()){
  Box B=todo.back();todo.pop_back();++count;maxdepth=max(maxdepth,B.depth);
  int t=classify(B);if(t){done[t]++;continue;}
  if(B.depth>=100 || count>=cap){cerr<<"UNRESOLVED count "<<count<<" depth "<<B.depth<<" boxes pending "<<todo.size()<<"\n";for(auto x:B.v)cerr<<setprecision(17)<<x.l<<","<<x.h<<"\n";return 1;}
  // Width relative to each positive parameter; floors avoid wasting splits near zero.
  const Z floor[]={rat(3,2).l,rat(8,1000).l,rat(1,1000000).l,rat(5,10000).l};
  int k=0;Z best_n=-1,best_d=1;
  for(int j=0;j<4;j++){Z n=B.v[j].h-B.v[j].l;Z center=(B.v[j].h+B.v[j].l)/2;Z d=max(floor[j],center);if(n*best_d>best_n*d){best_n=n;best_d=d;k=j;}}
  Z mid=(B.v[k].l+B.v[k].h)/2;
  assert(B.v[k].l<mid&&mid<B.v[k].h);
  Box B2=B;B.depth++;B2.depth++;B.v[k].h=mid;B2.v[k].l=mid;todo.push_back(B2);todo.push_back(B);
  if(count%1000000==0)cerr<<"nodes "<<count<<" pending "<<todo.size()<<" depth "<<maxdepth<<"\n";
 }
 cout<<"PASS nodes="<<count<<" depth="<<maxdepth;for(int j=1;j<=5;j++)cout<<" leaf"<<j<<"="<<done[j];cout<<"\n";
}
