// Independent finite-field translation Fourier certificate for square ice.
// No seam-polynomial propagation, half-cylinder coefficient DP, or height walk.
// g++ -O3 -march=native -std=c++17 -Wall -Wextra ice-fourier-agent7.cpp -o ice-fourier
// ./ice-fourier 12 12
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using U=uint32_t; using V=uint64_t;
using Big=boost::multiprecision::cpp_int;
using Mat=std::vector<U>;
U mul(U a,U b,U p){return V(a)*b%p;}
U pw(U a,V b,U p){U r=1;while(b){if(b&1)r=mul(r,a,p);a=mul(a,a,p);b>>=1;}return r;}
bool prime(U p){if(p<2)return false;if(p%2==0)return p==2;for(U d=3;V(d)*d<=p;d+=2)if(p%d==0)return false;return true;}
std::vector<U> factors(U x){std::vector<U> f;for(U d=2;V(d)*d<=x;++d)if(x%d==0){f.push_back(d);do{x/=d;}while(x%d==0);}if(x>1)f.push_back(x);return f;}
U root(U p,U order){assert((p-1)%order==0);auto f=factors(order);for(U g=2;g<p;++g){U r=pw(g,(p-1)/order,p);bool ok=pw(r,order,p)==1;for(U d:f)if(pw(r,order/d,p)==1)ok=false;if(ok)return r;}assert(false);return 0;}
U rot(U x,int w){return ((x<<1)&((U(1)<<w)-1))|(x>>(w-1));}
// -1: impossible; -2: equal masks, two constant horizontal words;
// otherwise total number of positive horizontal arrows, by circular alternation.
int length(U x,U y,int w){
 if(x==y)return -2;
 int loc[24],sgn[24],k=0;
 for(int i=0;i<w;++i)if(((x^y)>>i)&1){loc[k]=i;sgn[k]=((x>>i)&1)?1:-1;++k;}
 assert(k%2==0);
 int L=0;
 for(int i=0;i<k;++i){int j=(i+1)%k;if(sgn[i]==sgn[j])return -1;if(sgn[i]>0)L+=(loc[j]-loc[i]+w)%w;}
 assert(L>0&&L<w);return L;
}
Mat mult(const Mat&a,const Mat&b,int d,U p){
 Mat t(d*d),c(d*d);
 for(int i=0;i<d;++i)for(int j=0;j<d;++j)t[j*d+i]=b[i*d+j];
 for(int i=0;i<d;++i)for(int j=0;j<d;++j){
  V sum=0; const U*x=&a[i*d],*y=&t[j*d];
  // Every block of <=128 terms is bounded by 128*(2^28)^2=2^63.
  for(int off=0;off<d;off+=128){V block=0;int e=std::min(d,off+128);for(int k=off;k<e;++k)block+=V(x[k])*y[k];sum=(sum+block)%p;}
  c[i*d+j]=sum;
 }
 return c;
}
U trace_power_even(Mat b,int d,int h,U p){
 if(!d)return 0;
 assert(h>0&&h%2==0);
 int e=h/2;Mat a;
 while(e){if(e&1){if(a.empty())a=b;else a=mult(a,b,d,p);}e>>=1;if(e)b=mult(b,b,d,p);}
 V s=0;for(int i=0;i<d;++i)for(int j=0;j<d;++j)s=(s+V(a[i*d+j])*a[j*d+i])%p;
 return s;
}
int main(int argc,char**argv){
 int w=argc>1?std::stoi(argv[1]):12,h=argc>2?std::stoi(argv[2]):w;
 assert(w>=2&&w<=16&&w%2==0&&h>=2&&h<=64&&h%2==0);
 int r=h/2+1,K=w*r;
 std::vector<std::vector<U>> orbits;
 unsigned nmask=0;
 std::vector<bool> used(U(1)<<w);
 for(U x=0;x<(U(1)<<w);++x)if(__builtin_popcount(x)==w/2){
  ++nmask;if(used[x])continue;std::vector<U> a;U y=x;do{assert(!used[y]);used[y]=true;a.push_back(y);y=rot(y,w);}while(y!=x);assert(w%a.size()==0);orbits.push_back(a);
 }
 unsigned cover=0;for(auto&a:orbits)cover+=a.size();assert(cover==nmask);
 int no=orbits.size();
 // Precompute row-length data at one representative per initial orbit.
 std::vector<std::vector<std::vector<int>>> lens(no,std::vector<std::vector<int>>(no));
 unsigned deg=0;V edges=0;
 for(int a=0;a<no;++a){
  unsigned d=0;
  for(int b=0;b<no;++b)for(U y:orbits[b]){
   int L=length(orbits[a][0],y,w);lens[a][b].push_back(L);
   if(L==-2)d+=2;else if(L>=0)++d;
  }
  deg=std::max(deg,d);edges+=V(d)*orbits[a].size();
 }
 std::vector<std::vector<int>> active(w);unsigned totald=0,maxd=0;
 for(int k=0;k<w;++k){for(int a=0;a<no;++a)if((k*int(orbits[a].size()))%w==0)active[k].push_back(a);totald+=active[k].size();maxd=std::max(maxd,unsigned(active[k].size()));}
 assert(totald==nmask);
 Big bound=nmask;for(int i=0;i<h;++i)bound*=deg;
 std::cout<<"w "<<w<<" h "<<h<<" masks "<<nmask<<" orbits "<<no<<" max Fourier block "<<maxd<<" transitions "<<edges<<" max degree "<<deg<<"\n";
 std::cout<<"block_dims";for(auto&a:active)std::cout<<" "<<a.size();std::cout<<"\n";
 std::cout<<"integer_bound "<<bound<<"\n"<<std::flush;
 Big x=0,M=1;U p=U(1)<<28;p-=((p-1)%K); // p=1 mod K
 while(M<=bound){
  while(!prime(p)){assert(p>U(K+1));p-=K;}
  assert(p<(U(1)<<28)&&p>U(K));
  U g=root(p,K),omega=pw(g,r,p),zeta=pw(g,w,p);
  std::vector<U> wp(w,1);for(int j=1;j<w;++j)wp[j]=mul(wp[j-1],omega,p);
  U sum=0;
  std::cout<<"p "<<p<<" primitive_order_"<<K<<" "<<g<<" traces";
  for(int j=0;j<r;++j){
   U q=pw(g,j,p);std::vector<U> qp(w+1,1);for(int i=1;i<=w;++i)qp[i]=mul(qp[i-1],q,p);
   U tr=0;
   for(int k=0;k<w;++k){
    auto &ac=active[k];int d=ac.size();Mat b(d*d);
    for(int a=0;a<d;++a)for(int c=0;c<d;++c){
     const auto &ls=lens[ac[a]][ac[c]];V v=0;
     for(int t=0;t<int(ls.size());++t){
      int L=ls[t];if(L==-1)continue;U W=L==-2?(1+qp[w])%p:qp[L];
      v+=V(wp[(w-(k*t)%w)%w])*W;
     }
     b[a*d+c]=v%p;
    }
    tr=(tr+trace_power_even(std::move(b),d,h,p))%p;
   }
   std::cout<<" "<<tr;
   sum=(sum+mul(tr,pw(zeta,(r-((j*(h/2))%r))%r,p),p))%p;
  }
  U residue=mul(sum,pw(r,p-2,p),p);
  std::cout<<" residue "<<residue<<"\n"<<std::flush;
  U xm=(x%p).convert_to<U>(),mm=(M%p).convert_to<U>();
  U delta=(residue+p-xm)%p;
  x+=M*mul(delta,pw(mm,p-2,p),p);M*=p;
  p-=K;
 }
 assert(M>bound&&x<=bound);std::cout<<"CRT_modulus "<<M<<"\nzero_flux "<<x<<"\n";
}
