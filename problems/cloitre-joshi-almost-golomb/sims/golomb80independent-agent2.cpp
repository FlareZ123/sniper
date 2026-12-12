// Independent exact endpoint-index checker for A80 global slope enclosures.
// Builds only the smaller input run-endpoint prefix, not compressed output runs.
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <algorithm>
using Z=int64_t;using I=__int128_t;
struct Q { I p,q; };
bool less(Q a,Q b){return a.p*b.q<b.p*a.q;}
struct Prefix{
 Z r; std::vector<Z> e; // e[m] = start of value m; e[0] sentinel.
 Z i=1,j=1;
 Prefix(Z p):r(p),e(p==2?std::vector<Z>{0,1,2,4,5,7}:std::vector<Z>{0,1,2,5}){}
 Z known(Z n,Z &k){if(n<=0)return 0;assert(n<e.back());while(e[k+1]<=n)++k;assert(e[k]<=n&&n<e[k+1]);return k;}
 void extend(Z n){
  while(e.back()<=n){Z m=e.size()-1;assert(m+1<e.back());
   Z d=known(m+1,i)-known(m+1-r,j);assert(d>=1);e.push_back(e.back()+d);
  }
 }
 std::pair<Z,Z> lookup(Z n,Z &k){if(n<=0)return {0,1};extend(n);Z a=known(n,k);return {a,e[a+1]};}
};
struct Result{Q lo,hi;Z nlo,nhi;};
Result bounds(Z r,Z N){
 Z B=r*N;Prefix a(r);Z p=1,m=1,i=1,j=1;
 Z k=1;Z M=r>=5?a.lookup(r,k).first:r;Z d=r-1,el=(r+1)*M,eu=M*(M+1);
 Result R{{0,1},{0,1},0,0};
 auto test=[&](Z n,Z v){assert(N<=n&&n<=B);Q l{I(d)*v-el,I(d)*n},h{I(d)*v+eu,I(d)*n};if(less(R.lo,l)){R.lo=l;R.nlo=n;}if(less(R.hi,h)){R.hi=h;R.nhi=n;}};
 // Independently use S(m) directly at m>=3 (m>=5 for order 2); initial runs do not intersect N.
 m=r==2?5:3;p=r==2?7:5;assert(p<N);
 while(p<=B){
  auto [x,nx]=a.lookup(m+1,i);auto [y,ny]=a.lookup(m+1-r,j);
  Z l=x-y,c=std::min(nx-m-1,ny-m-1+r);assert(l>0&&c>0);
  Z end=p+l*c;
  if(end>N){
   Z x0=std::max(N,p),y0=std::min(B,end-1);assert(x0<=y0);
   test(x0,m+(x0-p)/l);
   Z first=(x0-p+l-1)/l,last=(y0-p)/l;
   if(first<=last){test(p+l*first,m+first);if(last>first)test(p+l*last,m+last);}
  }
  p=end;m+=c;
 }
 assert(R.nlo&&R.nhi);return R;
}
void print(I x){if(x<0){std::cout<<'-';x=-x;}if(x>=10)print(x/10);std::cout<<char('0'+x%10);}
int main(int argc,char**argv){Z maxr=argc>1?std::atoll(argv[1]):1000,minr=argc>2?std::atoll(argv[2]):2;assert(2<=minr&&minr<=maxr&&maxr<=1000);Result prev{};for(Z r=minr;r<=maxr;r++){
 Z N=(r<=20?64:2)*r*r;auto a=bounds(r,N);if(r>minr)assert(less(a.hi,prev.lo));
 std::cout<<r<<','<<a.nlo<<','<<a.nhi<<',';print(a.lo.p);std::cout<<',';print(a.lo.q);std::cout<<',';print(a.hi.p);std::cout<<',';print(a.hi.q);std::cout<<'\n';prev=a;
 }std::cout<<"PASS "<<maxr-minr<<" consecutive comparisons, "<<minr<<"<=r<="<<maxr<<"\n";}
