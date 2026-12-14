// Exact disjoint cycle search with cubic Fourier size bound and factor-free pole gate.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
using ll=long long;
using i128=__int128_t;
ll invmod(ll a,ll m){
 if(m==1)return 0;
 ll r0=a%m,r1=m,t0=1,t1=0;
 while(r1){ll q=r0/r1,r=r0-q*r1;r0=r1;r1=r;ll t=t0-q*t1;t0=t1;t1=t;}
 if(r0!=1)std::abort();t0%=m;if(t0<0)t0+=m;return t0;
}
ll mulmod(ll a,ll b,ll m){return (ll)((i128)(a%m)*(b%m)%m);}
// All arguments positive, d,e are full degrees, s=X+Y.
// A prime of the unstripped J is generic, so the sparse-pole gate excludes.
bool generic_pole(ll X,ll Y,ll d,ll e){
 ll s=X+Y,H=(ll)((i128)X*d+(i128)Y*e+s);
 ll J=(ll)((i128)s*e-s-e);if(J<=1)return false;
 ll bad=1;
 for(ll x:{s,d,e,H,s-1,(ll)((i128)s*d-s-d),(ll)((i128)d*e-d-e),e-2,d-2})bad=mulmod(bad,x,J);
 ll Wn=(mulmod(mulmod(s-2,H-s,J),mulmod(e,e,J),J)+mulmod(mulmod(s-e,s-e,J),H,J))%J;
 bad=mulmod(bad,Wn,J);
 ll n=J;
 while(n>1){ll z=std::gcd(n,bad);if(z==1)return true;n/=z;}
 return false;
}
int main(int argc,char**argv){
 ll G=argc>1?std::atoll(argv[1]):1000000,lo=argc>2?std::atoll(argv[2]):5001;
 if(G>100000000||lo<5001||G<lo)return 2;
 ll xmax=0;while((i128)(xmax+1)*(xmax+1)*(xmax+1)<(i128)80*(G+2))++xmax;
 ll xlo=argc>3?std::max(71LL,std::atoll(argv[3])):71,xhi=argc>4?std::min(xmax,std::atoll(argv[4])):xmax;
 ll pairs=0,modpass=0,arith=0,degree=0,pole=0,residual=0;
 for(ll X=xlo;X<=xhi;++X){
  ll u=X-3,X3=X*X*X,blo=std::max(12LL,10*X/61+1),bhi=(2*X-1)/3;
  for(ll b=blo;b<=bhi;++b){
   ll q=b+1,D=X*u-b*q;if(D<=0)std::abort();++pairs;
   ll d0=std::gcd(X,b),M=D/d0,h=std::gcd(u,M);if(q%h)continue;
   ll P=M/h,z=(ll)((i128)(P-(q/h)%P)*invmod(u/h,P)%P);
   i128 rhs=(i128)(X3+12*b)*D-(i128)60*b*q;
   if(rhs<0)std::abort();
   ll zmin=std::max(lo+1,(ll)(rhs/((i128)60*b*u)+1));
   if(z<zmin)z+=((zmin-z+P-1)/P)*P;
   if(z>G+1)continue;++modpass;
   for(;z<=G+1;z+=P){
    ll g=z-1,N=z*u+q;if(N%M)std::abort();
    ll Y=(X/d0)*(N/M),a=(b/d0)*(N/M),v0=Y-1-g;
    if((i128)60*a<=X3+12*b)std::abort();++arith;
    if(v0<1||a<1||a>=Y||(i128)X*a!=(i128)Y*b||(i128)u*v0!=(i128)(a+1)*q||(i128)Y*v0%2||u+a==v0+b)continue;
    ++degree;
    ll d=u+a+1,e=v0+b+1;
    if(d>=X+Y||e>=X+Y||d<4||e<4)std::abort();
    if(generic_pole(X,Y,d,e)){++pole;continue;}
    ++residual;std::cout<<X<<' '<<b<<' '<<a<<' '<<Y<<' '<<g<<' '<<v0<<'\n';
   }
  }
 }
 std::cerr<<"G="<<G<<" lo="<<lo<<" xmax="<<xmax<<" xlo="<<xlo<<" xhi="<<xhi<<" pairs="<<pairs<<" modpass="<<modpass<<" arith="<<arith<<" degree="<<degree<<" generic_pole="<<pole<<" residual="<<residual<<'\n';
}
