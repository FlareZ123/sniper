// Exact downward-rounded third-child tile transform for genuine orbit UPA.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;using W=unsigned __int128;
constexpr U Q=1000000000000ULL,D=100000ULL;
constexpr int H=128,N=H+2;
U divlo(W n,U d){assert(d>0);return U(n/d);}U mul(U a,U b){return divlo(W(a)*b,Q);}
std::size_t ix(int u,int x){return std::size_t(u)*N+x;}
std::size_t ix3(int u,int x,int z){return (std::size_t(u)*N+x)*N+z;}
U rootlo(U yh){U l=0,h=Q+1;const W rhs=W(Q)*Q*105*D;const U fac=22*(15*yh+4*D);while(h-l>1){U m=l+(h-l)/2;if(W(m)*m*fac<=rhs)l=m;else h=m;}return l;}
std::vector<U> sep(N*N),v3((size_t)N*N*N),v2((size_t)N*N*N),v1(N*N),v0(N);
U third(U al,U ah){assert(al>=2*D&&al<=ah&&ah<=4*D);const U bl=al+D,bh=ah+D;const U A=divlo(W(Q)*al,al+D);
 for(int x=0;x<=H;x++){const U yl=bl+U(x)*D,yh=bh+U(x)*D;U z=rootlo(yh),sum=0;sep[ix(x,0)]=0;for(int g=1;g<=H;g++){sum+=z;assert(sum<=Q);sep[ix(x,g)]=sum;z=divlo(W(z)*(2*yl+U(g-1)*D),2*(yl+U(g)*D));}}
 // Independent autonomous three-color birth processes in strict order.
 // At a stopping state, union-bound the two adjacent ever-collision events.
 // Otherwise inspect one further birth, aborting on equality.
 for(int t=H;t>=0;t--)for(int z=0;3*z+3<=t;z++)for(int x=z+1;2*x+z+1<=t;x++){int u=t-x-z;assert(u>x);U s1=sep[ix(x,u-x)],s2=sep[ix(z,x-z)];U stop=s1+s2>Q?s1+s2-Q:0,cont=0;
  if(t<H){W num=W(bl+U(u)*D)*v3[ix3(u+1,x,z)];if(x+1<u)num+=W(bl+U(x)*D)*v3[ix3(u,x+1,z)];if(z+1<x)num+=W(bl+U(z)*D)*v3[ix3(u,x,z+1)];cont=divlo(num,3*bh+U(t)*D);}
  v3[ix3(u,x,z)]=std::max(stop,cont);assert(v3[ix3(u,x,z)]<=Q);
 }
 // Two children already born. Parent up count p, their up counts u>x.
 // Until third birth maintain strict order, with independent up clocks.
 // At third birth x>0 needed; third's first child discount factor A.
 for(int t=H;t>=0;t--)for(int p=0;p<=t;p++)for(int x=0;2*x+1<=t-p;x++){int u=t-p-x;assert(u>x);U dl=p>=2?al:0,dh=p>=2?ah:0;
  W num=(dl&&x>0)?W(dl)*mul(A,v3[ix3(u,x,0)]):0;
  if(t<H){num+=W(bl+U(p)*D)*v2[ix3(p+1,u,x)];num+=W(bl+U(u)*D)*v2[ix3(p,u+1,x)];if(x+1<u)num+=W(bl+U(x)*D)*v2[ix3(p,u,x+1)];}
  v2[ix3(p,u,x)]=divlo(num,3*bh+U(t)*D+dh+D);assert(v2[ix3(p,u,x)]<=Q);
 }
 // One child already born. A second birth at u=0 fails the certificate.
 for(int t=H;t>=0;t--)for(int p=0;p<=t;p++){int u=t-p;U dl=p>0?al:0,dh=p>0?ah:0;W num=(dl&&u>0)?W(dl)*v2[ix3(p,u,0)]:0;
  if(t<H){num+=W(bl+U(p)*D)*v1[ix(p+1,u)];num+=W(bl+U(u)*D)*v1[ix(p,u+1)];}v1[ix(p,u)]=divlo(num,2*bh+U(t)*D+dh+D);assert(v1[ix(p,u)]<=Q);
 }
 // Fresh parent, one direct leaf. First birth always allowed.
 for(int p=H;p>=0;p--){W num=W(al)*v1[ix(p,0)];if(p<H)num+=W(bl+U(p)*D)*v0[p+1];v0[p]=divlo(num,bh+U(p)*D+ah+D);assert(v0[p]<=Q);}
 return v0[0];
}
#ifndef COMBINED
int main(){for(U a=250000;a<=325000;a+=5000)std::cout<<a<<" "<<third(a,a)<<"\n";}
#endif
