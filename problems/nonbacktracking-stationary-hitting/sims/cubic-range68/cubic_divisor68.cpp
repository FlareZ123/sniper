// Exact bounded-opposite-degree enumeration by two divisor loops and shorter CRT progression.
// Output six-column residuals after A120 raw opposite-spoke prime-support sieve.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t; using W=__int128_t;
I ceildiv(I a,I b){assert(a>=0&&b>0);return a/b+(a%b!=0);}
I mod(I a,I m){assert(m>0);I r=a%m;return r<0?r+m:r;}
I inv(I a,I m){if(m==1)return 0; I r=m,s=mod(a,m),x=0,y=1;while(s){I q=r/s,t=r-q*s;r=s;s=t;t=x-q*y;x=y;y=t;}if(r!=1)return -1;return mod(x,m);}
I gcdW(I a,W b){ W t=b%a; if(t<0)t=-t;return gcd(a,(I)t);}
vector<vector<int>> divs;
// A120 prime support; all raw factors fit signed 128-bit for G<=50000.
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
// All-g sectors already proved by A120 and Director; A71 balanced; A63 lower-full-degree.
bool covered(I X,I b,I a,I Y,I v0){
 if(3*Y<X||X==Y||X+a-3<v0+b+1)return true;
 if(3*Y>=X&&Y<=6*X&&5*b<=2*X)return true;
 // A120 ten boxes, inclusive upper bounds.
 if(Y>6*X&&Y<=10*X&&3*b<=X)return true;
 if(Y>10*X&&Y<=20*X&&4*b<=X)return true;
 if(Y>20*X&&Y<=30*X&&5*b<=X)return true;
 if(Y>30*X&&Y<=50*X&&7*b<=X)return true;
 if(Y>50*X&&Y<=90*X&&12*b<=X)return true;
 if(Y>90*X&&Y<=120*X&&16*b<=X)return true;
 if(Y>120*X&&Y<=150*X&&20*b<=X)return true;
 if(Y>150*X&&Y<=160*X&&21000*b<=1021*X)return true;
 if(2*Y>=X&&Y<=4*X&&25*b<=11*X)return true;
 if(3*Y>=2*X&&Y<=3*X&&20*b<=9*X)return true;
 return false;
}
I Glo,Ghi;
struct Cnt{I dh=0,qsteps=0,jsteps=0,integral=0,feasible=0,known=0,support=0,survive=0;};
Cnt cnt;
void profile(I X,I d,I h,I q,I j){
 I u=X-4,x=X/d,b=d*q,a=q*j,Y=x*j;
 assert(gcd(X,b)==d&&gcd(u,b+1)==h&&((W)(a+1)*(b+1))%u==0);
 I v0=(I)((W)(a+1)*(b+1)/u),g=Y-1-v0;
 if(g<Glo||g>Ghi||Y*(X>=80000?3:10)<X)return;
 ++cnt.integral;
 if(v0<1||a<1||a>=Y||u+a==v0+b||((W)Y*v0)%2)return;
 assert(a*X==b*Y&&b>=13&&21*b>X&&4*b<3*X);
 ++cnt.feasible;
 if(covered(X,b,a,Y,v0)){++cnt.known;return;}
 if(!support(X,b,a,Y,v0)){++cnt.support;return;}
 ++cnt.survive;cout<<X<<' '<<b<<' '<<a<<' '<<Y<<' '<<g<<' '<<v0<<'\n';
}
// exact CRT for q = rh mod h, q = rm mod m; return residue and lcm
pair<I,I> crt(I rh,I h,I rm,I m){
 I g=gcd(h,m);if((rm-rh)%g)return {-1,1};
 I md=m/g,k=inv(h/g,md);assert(k>=0);
 I t=mod((rm-rh)/g,md)*k%md;
 return {rh+h*t,h*md};
}
void scanX(I X){
 I u=X-4,bl=max((I)13,X/21+1),bh=(3*X-1)/4,rf=X>=80000?3:10;
 if(bl>bh)return;
 I Dmax=X*u-bl*(bl+1),Dmin=X*u-bh*(bh+1);assert(Dmin>0);
 if(Dmin>rf*((Ghi+1)*u+bh+1))return;
 for(I d:divs[X]){
  I x=X/d,qlo=ceildiv(bl,d),qhi=bh/d;
  if(qlo>qhi)continue;
  // j(b,g)=d*((g+1)*u+b+1)/(Xu-b(b+1)), increasing in b and g.
  I jlo=max(ceildiv(d,rf),ceildiv(d*((Glo+1)*u+bl+1),Dmax));
  I jhi=d*((Ghi+1)*u+bh+1)/Dmin;
  if(jlo>jhi)continue;
  for(I h:divs[u]){
   if(gcd(d,h)!=1)continue;
   I m=u/h;
   if(m>qhi*jhi+1)continue;
   I rh=mod(-inv(d,h),h),qstart=qlo+mod(rh-qlo,h);
   if(qstart>qhi)continue;
   ++cnt.dh;
   I nq=(qhi-qstart)/h+1,nj=jhi-jlo+1;
   if(nq<=nj){
    for(I q=qstart;q<=qhi;q+=h){++cnt.qsteps;
     I b=d*q;if(gcd(q,x)!=1||gcd(u,b+1)!=h)continue;
     I jinv=inv(q,m);if(jinv<0)continue; I jr=mod(-jinv,m);
     I D=X*u-b*(b+1);assert(D>0);
     I lo=max(jlo,ceildiv(d*((Glo+1)*u+b+1),D));
     I hi=min(jhi,d*((Ghi+1)*u+b+1)/D);
     for(I j=lo+mod(jr-lo,m);j<=hi;j+=m)profile(X,d,h,q,j);
    }
   }else{
    for(I j=jlo;j<=jhi;++j){++cnt.jsteps;
     I qinv=inv(j,m);if(qinv<0)continue;I rm=mod(-qinv,m);
     auto [qr,period]=crt(rh,h,rm,m);if(qr<0)continue;
     for(I q=qlo+mod(qr-qlo,period);q<=qhi;q+=period){
      if(gcd(q,x)!=1||gcd(u,d*q+1)!=h)continue;
      profile(X,d,h,q,j);
     }
    }
   }
  }
 }
}
int main(int argc,char**argv){
 assert(argc>=3);Glo=atoll(argv[1]);Ghi=atoll(argv[2]);assert(Glo>=2&&Ghi>=Glo&&Ghi<=50000);
 I xmax=min(16*(10*(Ghi+2)+5)/7,max((I)79999,16*(3*(Ghi+2)+5)/7));
 I lo=argc>3?max((I)16,(I)atoll(argv[3])):16,hi=argc>4?min(xmax,(I)atoll(argv[4])):xmax;
 divs.resize(hi+1);for(int d=1;d<=hi;++d)for(int j=d;j<=hi;j+=d)divs[j].push_back(d);
 for(I X=lo+(lo%2);X<=hi;X+=2)scanX(X);
 cerr<<"Glo="<<Glo<<" Ghi="<<Ghi<<" X="<<lo<<".."<<hi<<" dh="<<cnt.dh<<" qsteps="<<cnt.qsteps<<" jsteps="<<cnt.jsteps<<" integral="<<cnt.integral<<" feasible="<<cnt.feasible<<" known="<<cnt.known<<" support="<<cnt.support<<" survive="<<cnt.survive<<"\n";
}
