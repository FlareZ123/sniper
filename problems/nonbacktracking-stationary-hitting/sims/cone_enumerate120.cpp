#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I=int64_t; using W=__int128_t;
struct Counts{ I pairs=0,integral=0,feasible=0,support=0,survivors=0;};
I ceildiv(I a,I b){return (a+b-1)/b;}
I inv(I a,I m){if(m==1)return 0; I r=m,s=a%m,x=0,y=1;while(s){I q=r/s,t=r-q*s;r=s;s=t;t=x-q*y;x=y;y=t;}if(r!=1)return -1;return (x%m+m)%m;}
vector<I> divisors(I n){vector<I> v; for(I i=1;i*i<=n;++i)if(n%i==0){v.push_back(i);if(i*i!=n)v.push_back(n/i);}return v;}
I gcdW(I a,W b){ W t=b%a; if(t<0)t=-t;return gcd(a,(I)t);}
// Raw opposite-spoke denominator and conservative allowed prime factors.
// A remaining prime has go pole, ci,co,c,Lambda,D,U,Q,W integral,
// ci,co,c,Lambda,W units; lifted W gate contradicts W unit.
bool support(I X,I b,I a,I Y,I v0){
 W d=X+a-3,e=v0+b+1,N=X+Y,M=X*d+Y*e,E=M+N;
 W Ji=N*d-N-d,J=N*e-N-e,cd=d*e-d-e;
 W wn=(N-2)*M*e*e+(N-e)*(N-e)*E;
 W ln=N*d*(d-2)*cd+(X-3)*d*Ji*cd+a*d*e*Ji*(d-2);
 assert(J>0&&J<INT64_MAX&&wn>0&&ln>0);
 W fac[]={2,N,d,e,d-2,e-2,cd,E,N-1,Ji,wn,ln};
 I rem=(I)J;
 for(W f:fac){assert(f>0);while(rem>1){I g=gcdW(rem,f);if(g==1)break;rem/=g;}if(rem==1)return true;}
 return false;
}
void profile(int id, I X,I b,I a,I Y,Counts& c){
 ++c.integral; I u=X-4; W pq=(W)(a+1)*(b+1); assert(pq%u==0); I v0=(I)(pq/u),g=Y-1-v0;
 if(a>Y||b>X||v0<1||g<=5000||((W)Y*v0)%2||u+a+1==v0+b+1)return;
 assert((W)X*a==(W)Y*b);++c.feasible;
 if(!support(X,b,a,Y,v0)){++c.support;return;}
 ++c.survivors;cout<<id<<' '<<X<<' '<<b<<' '<<a<<' '<<Y<<' '<<g<<' '<<v0<<'\n';
}
// All k in [1/10,1/3), X<80000. Iterate exact gcds d0=gcd(X,b)
// and g0=gcd(X-4,b+1), then one CRT progression for b and one for j.
void low(I X,Counts& c){
 I u=X-4,bl=max((I)13,X/21+1),bh=(3*X-1)/4;
 auto ds=divisors(X), gs=divisors(u);
 for(I d:ds){ if(d<4)continue; I x=X/d,lo=max(ceildiv(d,10),ceildiv(5003,x)),hi=(d-1)/3;
 if(lo>hi)continue; I qlo=ceildiv(bl,d),qhi=bh/d; if(qlo>qhi)continue;
 for(I g:gs){I m=u/g;if(m>qhi*hi+1||gcd(d,g)!=1)continue;
 I z=inv(d,g);assert(z>=0); I r=(g-z)%g, start=qlo+(r-qlo%g+g)%g;
 for(I q=start;q<=qhi;q+=g){if(gcd(x,q)!=1||gcd(u,d*q+1)!=g)continue;++c.pairs;
 I jinv=inv(q,m);if(jinv<0)continue;I jr=(m-jinv)%m,jstart=lo+(jr-lo%m+m)%m;
 for(I j=jstart;j<=hi;j+=m)profile(0,X,d*q,q*j,x*j,c);
 }
 }
 }
}
struct Rect{I kl,klD,kh,khD,bl,blD,bh,bhD;bool kStrict,bStrict;};
// Disjoint new boxes. Lower density 1/21 is strict throughout.
const vector<Rect> rects={
 {6,1,10,1,1,21,1,3,true,true},
 {10,1,20,1,1,21,1,4,true,true},
 {20,1,30,1,1,21,1,5,true,true},
 {30,1,50,1,1,21,1,7,true,true},
 {50,1,90,1,1,21,1,12,true,true},
 {90,1,120,1,1,21,1,16,true,true},
 {120,1,150,1,1,21,1,20,true,true},
 {150,1,160,1,1,21,1021,21000,true,true},
 {1,2,4,1,2,5,11,25,false,true},
 {2,3,3,1,11,25,9,20,false,true},
 // original Director sector for disjoint independent replay; not new.
 {1,3,6,1,1,21,2,5,false,true}
};
void box(int id,I X,Counts& c){
 Rect r=rects.at(id-1); I u=X-4;
 I blo=max((I)13,r.bStrict?X*r.bl/r.blD+1:ceildiv(X*r.bl,r.blD)),bhi=X*r.bh/r.bhD;
 for(I b=blo;b<=bhi;++b){++c.pairs; I d=gcd(X,b),x=X/d,q=b/d,m=u/gcd(u,b+1);
 I lo=r.kStrict?d*r.kl/r.klD+1:ceildiv(d*r.kl,r.klD),hi=d*r.kh/r.khD;
 lo=max(lo,ceildiv(5003,x)); if(lo>hi)continue;
 I z=inv(q,m);if(z<0)continue;I jr=(m-z)%m,jstart=lo+(jr-lo%m+m)%m;
 for(I j=jstart;j<=hi;j+=m)profile(id,X,b,q*j,x*j,c);
 }
}
int main(int argc,char**argv){
 int id=stoi(argv[1]); I lo=argc>2?stoll(argv[2]):(id==0?15006:16),hi=argc>3?stoll(argv[3]):(id==0?79999:7510);
 Counts c; for(I X=lo+(lo%2);X<=hi;X+=2){if(id==0)low(X,c);else box(id,X,c);}
 cerr<<id<<' '<<lo<<' '<<hi<<" pairs "<<c.pairs<<" integral "<<c.integral<<" feasible "<<c.feasible<<" support "<<c.support<<" survivors "<<c.survivors<<'\n';
}
