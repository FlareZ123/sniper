#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
using ll=long long;
using i128=__int128_t;
ll invmod(ll a,ll m){if(m==1)return 0;ll r0=a%m,r1=m,t0=1,t1=0;while(r1){ll q=r0/r1;ll r=r0-q*r1;r0=r1;r1=r;ll t=t0-q*t1;t0=t1;t1=t;}if(r0!=1){std::cerr<<"bad inverse\n";std::abort();}t0%=m;if(t0<0)t0+=m;return t0;}
int main(int argc,char**argv){
 ll G=argc>1?std::atoll(argv[1]):100,lo=argc>2?std::atoll(argv[2]):2;
 if(G<2||G>50000||lo<2||lo>G)return 2;
 ll xmax=9*(5*(G+2)+4)/5,pairs=0,modpass=0,arith=0,degree=0,output=0;
 ll xlo=argc>3?std::atoll(argv[3]):71,xhi=argc>4?std::atoll(argv[4]):xmax;
 xlo=std::max(71LL,xlo);xhi=std::min(xhi,xmax);
 for(ll X=xlo;X<=xhi;++X){
  ll u=X-3,rf=5,blo=std::max(12LL,10*X/61+1),bhi=std::min((2*X-1)/3,(51*X-1)/61);
  ll l=blo,r=bhi+1;
  while(l<r){ll b=(l+r)/2,D=X*u-b*(b+1);if(D<=rf*((G+1)*u+b+1))r=b;else l=b+1;}
  for(ll b=l;b<=bhi;b++){
   ll q=b+1,D=X*u-b*q;if(D<=0)break;++pairs;
   ll d=std::gcd(X,b),M=D/d,h=std::gcd(u,M);if(q%h)continue;
   ll P=M/h,g1=(ll)((i128)(P-(q/h)%P)*invmod(u/h,P)%P);
   ll zmin=std::max(lo+1,(D-rf*q+rf*u-1)/(rf*u)),z=g1;
   if(z<zmin)z+=((zmin-z+P-1)/P)*P;
   if(z>G+1)continue;++modpass;
   for(;z<=G+1;z+=P){
    ll g=z-1,N=z*u+q;if(N%M)std::abort();
    ll Y=(X/d)*(N/M),a=(b/d)*(N/M);if(rf*Y<X)std::abort();++arith;
    ll v=Y-1-g;
    if(v<1||g<2||a<1||a>=Y||(i128)X*a!=(i128)Y*b||(i128)u*v!=(i128)(a+1)*q||(i128)Y*v%2||u+a==v+b)continue;
    ++degree;++output;std::cout<<X<<' '<<b<<' '<<a<<' '<<Y<<' '<<g<<' '<<v<<'\n';
   }
  }
 }
 std::cerr<<"G="<<G<<" lo="<<lo<<" xmax="<<xmax<<" xlo="<<xlo<<" xhi="<<xhi<<" pairs="<<pairs<<" modpass="<<modpass<<" arith="<<arith<<" degree="<<degree<<" output="<<output<<"\n";
}
