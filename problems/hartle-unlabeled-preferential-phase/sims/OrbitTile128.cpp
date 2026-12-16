// Exact downward-rounded interval certificate for the genuine-orbit
// invariant-stopping two-generation reproduction transform at s=1.
// C++17, GNU/Clang unsigned __int128; no floating-point arithmetic.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using U=std::uint64_t;
using W=unsigned __int128;
constexpr U Q=1000000000000ULL, D=100000ULL;
constexpr int L=128, N=L+2;
static_assert(Q < (U(1)<<50));
static_assert(D < (U(1)<<20));
std::vector<U> v, p0(N*N), p1(N*N), sep(N*N);
std::vector<std::size_t> ids(N*N);std::size_t P=0;
std::size_t ix(int u,int z){return std::size_t(u)*N+z;}
std::size_t idx(int u,int z,int x,int y){return ids[ix(u,z)]*P+ids[ix(x,y)];}
void init(){for(int u=0;u<=L;u++)for(int z=0;z<=std::min(u+1,L-u);z++)ids[ix(u,z)]=P++;v.resize(P*P);}
U floor_div(W num,U den){assert(den>0); W w=num/den; assert(w<=std::numeric_limits<U>::max());return U(w);}
U mul(U x,U y){return floor_div(W(x)*y,Q);}
U sqroot_lower(U yh){
 // floor(Q/sqrt((22/7)*(yh/D+4/15)))
 const W rhs=W(Q)*Q*105*D;const U fac=22*(15*yh+4*D);
 U lo=0,hi=Q+1;
 while(hi-lo>1){U m=lo+(hi-lo)/2;if(W(m)*m*fac<=rhs)lo=m;else hi=m;}
 return lo;
}
U bound(U al,U ah){
 assert(al>0&&al<=ah&&ah<=109*D/10);
 const U bl=al+D,bh=ah+D;
 const U A=floor_div(W(Q)*al,al+D), B=floor_div(W(Q)*bl,bl+D);
 for(int n=0;n<=L;n++){
  const U yl=bl+U(n)*D,yh=bh+U(n)*D;
  U z=sqroot_lower(yh),sum=0;sep[ix(n,0)]=0;
  for(int m=1;m<=L;m++){
   sum+=z;assert(sum<=Q);sep[ix(n,m)]=sum;
   z=floor_div(W(z)*(2*yl+U(m-1)*D),2*(yl+U(m)*D));
  }
 }
 for(int t=L;t>=0;t--)for(int u=0;u<=t;u++)for(int z=0;z<=std::min(u+1,t-u);z++)for(int x=0;x<=t-u-z;x++){
  int y=t-u-z-x;if(y>x+1)continue;
  const auto i=idx(u,z,x,y);const bool eq=(u==x&&z==y);
  if(eq&&y>0){v[i]=0;continue;}
  U stop=sep[ix(std::min(u,x),std::abs(u-x))];if(y==0)stop=mul(stop,A);
  U cont=0;
  if(t<L){
   U up1l=bl+U(u)*D,up1h=bh+U(u)*D,down1l=z<=u?al:0,down1h=z<=u?ah:0;
   U up2l=eq?0:bl+U(x)*D,up2h=eq?0:bh+U(x)*D,down2l=(!eq&&y<=x)?al:0,down2h=(!eq&&y<=x)?ah:0;
   U den=up1h+down1h+up2h+down2h+(y==0?D:0);
   W num=W(up1l)*v[idx(u+1,z,x,y)];
   if(down1l)num+=W(down1l)*v[idx(u,z+1,x,y)];
   if(up2l)num+=W(up2l)*v[idx(u,z,x+1,y)];
   if(down2l)num+=W(down2l)*v[idx(u,z,x,y+1)];
   cont=floor_div(num,den);
  }
  v[i]=std::max(stop,cont);assert(v[i]<=Q);
 }
 // Exponential sampling of the first child's autonomous DP state; discard
 // paths whose total jumps exceed L, so no finite-state approximation error
 // is subtracted. p1 = Exp(b+1) followed by Exp(b).
 for(int t=L;t>=0;t--)for(int u=0;u<=t;u++){
  int z=t-u;if(z>u+1)continue;
  U ul=bl+U(u)*D,uh=bh+U(u)*D,dl=z<=u?al:0,dh=z<=u?ah:0;
  W n0=W(bl)*v[idx(u,z,0,0)];
  if(t<L){n0+=W(ul)*p0[ix(u+1,z)];if(dl)n0+=W(dl)*p0[ix(u,z+1)];}
  p0[ix(u,z)]=floor_div(n0,bh+uh+dh);
  W n1=W(bl+D)*p0[ix(u,z)];
  if(t<L){n1+=W(ul)*p1[ix(u+1,z)];if(dl)n1+=W(dl)*p1[ix(u,z+1)];}
  p1[ix(u,z)]=floor_div(n1,bh+D+uh+dh);
  assert(p0[ix(u,z)]<=Q&&p1[ix(u,z)]<=Q);
 }
 U aa=mul(A,A),r=p0[0]+mul(B,p1[0]);return A+floor_div(W(aa)*r,2*Q);
}
struct Stat{U n=0,minmargin=std::numeric_limits<U>::max(),minwidth=std::numeric_limits<U>::max(),calls=0;};
bool cover(U l,U h,Stat& st){
 ++st.calls;const U z=bound(l,h);
 if(z>Q){++st.n;st.minmargin=std::min(st.minmargin,z-Q);st.minwidth=std::min(st.minwidth,h-l);return true;}
 if(h-l<=1){std::cerr<<"UNCERTIFIED interval ["<<l<<","<<h<<"] scaled lower="<<z<<"\n";return false;}
 U m=l+(h-l)/2;return cover(l,m,st)&&cover(m,h,st);
}
int main(){
 init();constexpr U lo=13*D/4,hi=109*D/10;
 std::cout<<"endpoint="<<bound(lo,lo)<<"\n"; Stat st;if(!cover(lo,hi,st))return 1;
 std::cout<<"CERTIFIED a in ["<<lo<<"/"<<D<<","<<hi<<"/"<<D<<"] horizon="<<L<<" scale="<<Q<<"\n"
          <<"accepted_intervals="<<st.n<<" evaluations="<<st.calls<<" minimum_margin_scaled="<<st.minmargin<<" minimum_interval_width="<<st.minwidth<<"/"<<D<<"\n";
}
