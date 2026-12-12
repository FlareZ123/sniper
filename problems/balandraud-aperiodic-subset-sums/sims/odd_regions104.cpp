// Independent exact affine-region enumeration of symmetric cyclic run envelopes.
// g++ -O3 -std=c++17 -Wall -Wextra -Werror odd_regions.cpp -o odd_regions
// ./odd_regions k [min_l max_l] [--pack] ; default all profiles, no rectification.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using I=int64_t;
struct F {I a,b,c;};
F operator+(F x,F y){return{x.a+y.a,x.b+y.b,x.c+y.c};}
F operator-(F x,F y){return{x.a-y.a,x.b-y.b,x.c-y.c};}
F C(I c){return{0,0,c};}
F A(I c=0){return{1,0,c};}
F B(I c=0){return{0,1,c};}
struct P {I x,y,d;};
I v(F f,P p){return f.a*p.x+f.b*p.y+f.c*p.d;}
I val(F f,I a,I b){return f.a*a+f.b*b+f.c;}
P normal(I x,I y,I d){assert(d!=0);if(d<0)x=-x,y=-y,d=-d;I g=std::gcd(std::gcd(x,y),d);return{x/g,y/g,d/g};}
bool same(P p,P q){return p.x==q.x&&p.y==q.y&&p.d==q.d;}
P meet(P p,P q,I s,I t){assert((s<0&&t>0)||(s>0&&t<0));return normal(s*q.x-t*p.x,s*q.y-t*p.y,s*q.d-t*p.d);}
using Poly=std::vector<P>;
void push(Poly& p,P x){if(p.empty()||!same(p.back(),x))p.push_back(x);}
Poly clip(const Poly &p,F f){
 if(p.empty())return{};
 bool in=false,out=false;
 for(P x:p){if(v(f,x)<=0)in=true;else out=true;}
 if(!in)return{};
 if(!out)return p;
 Poly z;z.reserve(p.size()+2);
 for(size_t i=0;i<p.size();i++){P a=p[i],b=p[(i+1)%p.size()];I s=v(f,a),t=v(f,b);if(s<=0)push(z,a);if((s<0&&t>0)||(s>0&&t<0))push(z,meet(a,b,s,t));}
 if(z.size()>1&&same(z.front(),z.back()))z.pop_back();
 return z;
}
I floorq(I a,I d){assert(d>0);return a>=0?a/d:-((-a+d-1)/d);}
I ceilq(I a,I d){return -floorq(-a,d);}
struct R{F lo,hi;};
struct Solver{
 I k,M,N,limit,r,l,j,t;bool pack;I profiles=0,packed=0,leaves=0,hits=0,shapes=0,mincnt;std::vector<F> constraints;std::vector<R> raw;
 Solver(I K,bool pk):k(K),M(K*K+K+1),N((M-1)/2),limit(2*K+2),pack(pk),mincnt(M){}
 // Every branch is disjoint and exhaustive on integer locations: f<=0 or f>=1.
 template<class L,class U> void branch(const Poly& p,F f,L yes,U no){
  bool low=false,high=false;for(P x:p){I z=v(f,x);low|=z<=0;high|=z>=x.d;}
  if(low){Poly q=clip(p,f);if(!q.empty()){constraints.push_back(f);yes(q);constraints.pop_back();}}
  if(high){F g=C(1)-f;Poly q=clip(p,g);if(!q.empty()){constraints.push_back(g);no(q);constraints.pop_back();}}
 }
 bool above(const Poly&p,F f){for(P x:p)if(v(f,x)<=0)return false;return true;}
 void accept(I a,I b){
  std::vector<I> w;for(I x=1;x<=r;x++)w.push_back(x);for(I x=a;x<a+l;x++)w.push_back(x);for(I x=b;x<b+j;x++)w.push_back(x);for(I x=N-t+1;x<=N;x++)w.push_back(x);
  assert((I)w.size()==k&&std::is_sorted(w.begin(),w.end())&&std::adjacent_find(w.begin(),w.end())==w.end());
  std::vector<I> s{0};for(I x:w){assert(0<x&&x<=N);s.push_back(x);s.push_back(M-x);}
  std::vector<unsigned char> d(M);for(I x:s)for(I y:s)d[(x+y)%M]=1;I dc=std::accumulate(d.begin(),d.end(),I(0));assert(dc==4*k+3);
  std::fill(d.begin(),d.end(),0);d[0]=1;for(I x:w){auto z=d;for(I y=0;y<M;y++)if(d[y])z[(y+x)%M]=1;d.swap(z);}I cnt=std::accumulate(d.begin(),d.end(),I(0));mincnt=std::min(mincnt,cnt);++hits;
  std::printf("hit k=%lld r=%lld l=%lld j=%lld t=%lld a=%lld b=%lld sums=%lld\n",(long long)k,(long long)r,(long long)l,(long long)j,(long long)t,(long long)a,(long long)b,(long long)cnt);std::fflush(stdout);assert(cnt>=k*(k+1)/2+1);
 }
 void enumerate(const Poly&p,F f){
  F g=f-C(limit);Poly q=clip(clip(p,g),C(0)-g);if(q.empty())return;++leaves;
  I lo=M,hi=-1;for(P x:q){lo=std::min(lo,ceilq(x.x,x.d));hi=std::max(hi,floorq(x.x,x.d));}
  constraints.push_back(g);constraints.push_back(C(0)-g);
  for(I a=lo;a<=hi;a++){I bl=0,bh=N;bool ok=true;for(F h:constraints){I v=h.a*a+h.c;if(h.b>0)bh=std::min(bh,floorq(-v,h.b));else if(h.b<0)bl=std::max(bl,ceilq(v,-h.b));else if(v>0){ok=false;break;}}
   if(ok)for(I b=bl;b<=bh;b++){for(F h:constraints)assert(val(h,a,b)<=0);accept(a,b);}
  }constraints.pop_back();constraints.pop_back();
 }
 // Interleave insertion and merging. Sorted starts are found by exact branching.
 void merge(const Poly&p,const std::vector<R>&rs,size_t i,F acc,R cur){
  if(above(p,acc+cur.hi-cur.lo+C(1-limit)))return;
  if(i==rs.size()){enumerate(p,acc+cur.hi-cur.lo+C(1));return;}
  R z=rs[i];branch(p,z.lo-cur.hi-C(1),[&](const Poly&q){
   branch(q,z.hi-cur.hi,[&](const Poly&u){merge(u,rs,i+1,acc,cur);},[&](const Poly&u){merge(u,rs,i+1,acc,{cur.lo,z.hi});});
  },[&](const Poly&q){merge(q,rs,i+1,acc+cur.hi-cur.lo+C(1),z);});
 }
 void sort_step(const Poly&p,const std::vector<R>&rs,std::vector<R> sorted,size_t i,size_t pos){
  if(i==rs.size()){merge(p,sorted,1,C(0),sorted[0]);return;}
  R z=rs[i];if(pos==sorted.size()){sorted.push_back(z);sort_step(p,rs,sorted,i+1,0);return;}
  branch(p,z.lo-sorted[pos].lo,[&](const Poly&q){auto w=sorted;w.insert(w.begin()+pos,z);sort_step(q,rs,w,i+1,0);},[&](const Poly&q){sort_step(q,rs,sorted,i,pos+1);});
 }
 void fold(const Poly&p,std::vector<R> rs,size_t i){
  if(i==raw.size()){sort_step(p,rs,{},0,0);return;}
  R z=raw[i];auto go=[&](const Poly&q,R u){auto w=rs;w.push_back(u);fold(q,w,i+1);};
  // The raw integer interval lies within [0,M-1], so its absolute image is contiguous.
  branch(p,z.hi-C(N),[&](const Poly&q){go(q,z);},[&](const Poly&q){
   branch(q,C(N+1)-z.lo,[&](const Poly&u){go(u,{C(M)-z.hi,C(M)-z.lo});},[&](const Poly&u){
    branch(u,z.lo+z.hi-C(M),[&](const Poly&w){go(w,{z.lo,C(N)});},[&](const Poly&w){go(w,{C(M)-z.hi,C(N)});});
   });
  });
 }
 // Sufficient torus rectangle packing criterion, integer exact. Not used in default replay.
 bool packed_two(){for(I q=1;q<=k;q++){if(std::gcd(q,M)!=1)break;I x=M-2*q*(l-1),y=M-2*q*(j-1);if(x>0&&y>0&&4*q*r<M&&(__int128)(q+1)*x*y>(__int128)16*M*M)return true;}return false;}
 bool packed_one(){for(I q=1;q<=k;q++){if(std::gcd(2*q,M)!=1)break;if(8*q*std::max(r,t)<M&&4*q*(q+1)*(l-1)<(q-3)*M)return true;}return false;}
 void run1(I R0,I L,I T){r=R0;l=L;t=T;j=0;++profiles;
  if(pack&&packed_one()){++packed;return;}I al=l?r+2:0,ah=l?N-t-l:0;if(al>ah)return;
  constraints={C(al)-A(),A()-C(ah),B(),C(0)-B()};Poly p={{al,0,1},{ah,0,1}};if(al==ah)p.pop_back();
  I D=std::max({2*r,l-1,t?2*t-1:0});raw={{C(0),C(D)}};
  if(l){raw.push_back({A(-r),A(l-1+r)});raw.push_back({A()+A(),A(l-1)+A(l-1)});}
  if(t){raw.push_back({C(N-t+1-r),C(N+t+r)});if(l)raw.push_back({A(N-t+1),A(N+t+l-1)});}
  fold(p,{},0);
 }
 void run2(I R0,I L,I J){r=R0;l=L;j=J;t=0;++profiles;if(pack&&packed_two()){++packed;return;}
  I al=r+2,bh=N-j,ah=bh-l-1;if(al>ah)return;
  constraints={C(al)-A(),A()+C(l+1)-B(),B()-C(bh)};Poly p={{al,al+l+1,1},{ah,bh,1},{al,bh,1}};if(al==ah)p={{al,bh,1}};
  raw={{C(0),C(std::max({2*r,l-1,j-1}))},{A(-r),A(l-1+r)},{A()+A(),A(l-1)+A(l-1)},{B(-r),B(j-1+r)},{B()+B(),B(j-1)+B(j-1)},{A()+B(),A(l-1)+B(j-1)},{B()-A(l-1),B(j-1)-A()}};
  fold(p,{},0);
 }
 void run(I minl,I maxl){if(minl==1)for(I rr=0;rr<=k;rr++)for(I ll=0;ll<=k-rr;ll++)run1(rr,ll,k-rr-ll);for(I rr=0;rr<=k-2;rr++)for(I ll=std::max(I(1),minl);ll<=std::min(maxl,k-rr-1);ll++)run2(rr,ll,k-rr-ll);std::printf("PASS k=%lld l=%lld..%lld profiles=%lld packed=%lld feasible-leaves=%lld hits=%lld min-support=%lld target=%lld\n",(long long)k,(long long)minl,(long long)maxl,(long long)profiles,(long long)packed,(long long)leaves,(long long)hits,(long long)mincnt,(long long)(k*(k+1)/2+1));}
};
int main(int argc,char**argv){assert(argc>=2);I k=atoll(argv[1]);assert(k>=5&&k<=2000);I lo=1,hi=k;bool pack=false;if(argc>=4){lo=atoll(argv[2]);hi=atoll(argv[3]);}if(argc>=5)pack=true;assert(1<=lo&&lo<=hi&&hi<=k);Solver(k,pack).run(lo,hi);}
