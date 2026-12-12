// Exact compressed run-generation and asymmetric global profile enclosures.
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <algorithm>
using Z=int64_t; using I=__int128_t;
struct Q { I p,q; };
bool less(Q a,Q b){return a.p*b.q<b.p*a.q;}
struct Block { Z pos,end,m,len; }; // [pos,end), successive values m,m+1,..., each repeated len times
struct Answer {Q lo,hi; Z blocks, values, nlo,nhi;};
Answer compute(Z r, Z N){
  Z B=r*N;
  std::vector<Block> v;
  auto add=[&](Z p,Z m,Z l,Z cnt){assert(cnt>=1 && l>=1); Z e=p+l*cnt;
    if(!v.empty() && v.back().len==l){auto &z=v.back();assert(z.end==p && z.m+(z.end-z.pos)/l==m);z.end=e;}
    else v.push_back({p,e,m,l});};
  add(1,1,1,1);add(2,2,r==2?2:3,1);
  Z m=r==2?5:3,p=r==2?7:5;
  if(r==2){add(4,3,1,1);add(5,4,2,1);}
  size_t i=0,j=0;
  auto get=[&](Z x,size_t &k)->std::pair<Z,Z>{
    if(x<=0)return {0,1};
    assert(x<v.back().end);
    while(x>=v[k].end)++k;
    assert(x>=v[k].pos);auto &z=v[k]; Z w=x-z.pos;
    return {z.m+w/z.len,x+z.len-w%z.len};};
  while(p<=B){
    assert(m+1<p);
    auto [x,nx]=get(m+1,i);auto [y,ny]=get(m+1-r,j);
    Z l=x-y,c=std::min(nx-(m+1),ny-(m+1-r));assert(l>0&&c>0);
    assert(m+c<p);
    add(p,m,l,c);p+=l*c;m+=c;
  }
  size_t k=0;
  Z M=r>=5?get(r,k).first:r;
  Z d=r-1, eL=(r+1)*M,eU=M*(M+1);
  Q lo{0,1},hi{0,1};Z nl=0,nh=0;
  auto at=[&](Z n,Z a){assert(n>=N&&n<=B); Q l{I(d)*a-eL,I(d)*n},h{I(d)*a+eU,I(d)*n};
    if(less(lo,l)){lo=l;nl=n;}if(less(hi,h)){hi=h;nh=n;}};
  // Upper: within each constant run the positive numerator is fixed, hence
  // max at its clipped left endpoint. Across equal-length runs, a ratio
  // of affine functions of the run number is monotone. Lower: every test
  // is individually valid, so no complete maximization is needed.
  for(const Block &z:v){
    if(z.end<=N)continue;
    if(z.pos>B)break;
    Z x=std::max(N,z.pos),y=std::min(B,z.end-1);
    assert(x<=y);
    at(x,z.m+(x-z.pos)/z.len);
    Z first=(x-z.pos+z.len-1)/z.len,last=(y-z.pos)/z.len;
    if(first<=last){at(z.pos+first*z.len,z.m+first);if(last>first)at(z.pos+last*z.len,z.m+last);}
  }
  assert(nl&&nh);
  return {lo,hi,(Z)v.size(),m-1,nl,nh};
}
void print(I x){if(x<0){std::cout<<'-';x=-x;}if(x>=10)print(x/10);std::cout<<char('0'+x%10);}
int main(int argc,char**argv){
 Z maxr=argc>1?std::atoll(argv[1]):1000,minr=argc>2?std::atoll(argv[2]):2;
 assert(2<=minr && minr<=maxr && maxr<=1000);
 Answer prev{};Z cnt=0;
 for(Z r=minr;r<=maxr;r++){
   Z N=(r<=20?64:2)*r*r;Answer a=compute(r,N);
   if(r>minr && !less(a.hi,prev.lo)){
     std::cerr<<"overlap at "<<r<<"; retrying with larger N\n";
     for(Z k=4;k<=64;k*=2){a=compute(r,k*r*r);prev=compute(r-1,k*(r-1)*(r-1));if(less(a.hi,prev.lo))break;}
     if(!less(a.hi,prev.lo)){std::cerr<<"FAILED "<<r<<"\n";return 1;}
   }
   if(r>minr)++cnt;
   std::cout<<r<<','<<a.blocks<<','<<a.values<<','<<a.nlo<<','<<a.nhi<<',';print(a.lo.p);std::cout<<',';print(a.lo.q);std::cout<<',';print(a.hi.p);std::cout<<',';print(a.hi.q);std::cout<<'\n';
   prev=a;
 }
 std::cout<<"PASS "<<cnt<<" consecutive comparisons, "<<minr<<"<=r<="<<maxr<<"\n";
}
