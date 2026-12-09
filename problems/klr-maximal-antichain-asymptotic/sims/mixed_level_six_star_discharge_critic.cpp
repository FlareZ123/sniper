#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=long long; using W=__int128_t;
constexpr I M=1000000000, CAP=3*M/50;
struct Pt {I x,y;};
// Floor and ceiling of M times the exact tariff at a=A/N.
I tariff(I A,I N,bool upper){
  if(3*A>=2*N)return 0;
  if(A<=0)return CAP;
  W num=(W)2*N*(2*N-3*A)*(2*N-3*A)*M;
  W den=(W)9*A*A*(2*N-A);
  return min(CAP,(I)((num+(upper?den-1:0))/den));
}
I rec(I A,I N){assert(A>0);return -(I)((W)2*N*M/(9*A));}
I plusceil(I a,I b,I N){return (I)(((W)a*b+N-1)/N);}
// All values are certified upper bounds. The x coordinate is the lower t endpoint.
I leaf(I P,I T,I N){
  I P1=P+1,T1=T+1;
  I A=min(N,N-P+T1); // a <= 1-p+t
  I y=-100*M;
  I bp=tariff(P,N,true), bpl=tariff(P1,N,false);
  if(50*T1>=3*N && 50*T<=11*N) { // far: t>=.06, D>=.78 => t<=.22
    I beta=max(bpl,tariff(A,N,false));
    y=max(y,rec(A,N)-(I)((W)T*beta/N));
  }
  if(50*T<=3*N) { // t<=.06, nonclose
    I beta=max(bp,tariff(A,N,true));
    y=max(y,rec(A,N)+plusceil(T1,beta,N));
  }
  I Af=min(A,39*N/50-P+2*T1); // D<=.78, nonclose
  if(Af>0 && Af>=T){I beta=max(bp,tariff(Af,N,true));y=max(y,rec(Af,N)+plusceil(T1,beta,N));}
  I Ac=min(A,11*N/25-P+2*T1); // D<=.44, close
  if(Ac>0 && Ac>=T)y=max(y,rec(Ac,N)+plusceil(T1,2*CAP,N));
  return y;
}
// Max upper-hull value for x <= P1/5; compare exactly to W'<=1.
bool check(I P,I N,I &where){
 vector<Pt> h; h.reserve(P+1);
 for(I T=0;T<=P;T++){
   I Y=leaf(P,T,N); assert(Y>-100*M);
   while(h.size()>=2){auto a=h[h.size()-2],b=h.back();if((W)(b.y-a.y)*(T-b.x)<=(W)(Y-b.y)*(b.x-a.x))h.pop_back();else break;}
   h.push_back({T,Y});
 }
 // Check all feasible vertices of the upper hull, plus its intersection with x=P1/5.
 // 5 - 10N/(9(P+1)) + 5*y/M <= 1.
 auto ok=[&](W yn,W yd){return ((W)4*M*yd+5*yn)*9*(P+1)<=(W)10*N*M*yd;};
 for(size_t i=0;i<h.size();i++){
   auto a=h[i]; if(5*a.x<=P+1){if(!ok(a.y,1)){where=a.x;return false;}}
   else {
     if(i>0){auto b=h[i-1];W den=(W)5*(a.x-b.x);W num=(W)b.y*den+(W)(a.y-b.y)*(P+1-5*b.x);if(!ok(num,den)){where=b.x;return false;}}
     break;
   }
 }
 return true;
}
int main(){
 constexpr I N=10000;
 I fails=0,first=-1,last=-1,where=0;
 for(I P=45*N/100;P<75*N/100;P++) if(!check(P,N,where)){if(first<0)first=P;last=P;fails++;}
 cout<<"grid "<<N<<" intervals "<<30*N/100<<" failures "<<fails<<" first "<<first<<" last "<<last<<"\n";
 return fails?1:0;
}
