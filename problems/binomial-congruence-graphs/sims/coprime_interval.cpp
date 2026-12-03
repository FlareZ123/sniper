// Rigorous interval-box exclusion for coprime representable effective D.
#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cstdlib>
#include <limits>
using I=int64_t;
constexpr I Q=1LL<<24;
struct R{I l,h;};
R operator+(R a,R b){return {a.l+b.l,a.h+b.h};}
R operator-(R a,R b){return {a.l-b.h,a.h-b.l};}
R operator*(I n,R a){return n>=0?R{n*a.l,n*a.h}:R{n*a.h,n*a.l};}
R cn(I n){return {n*Q,n*Q};}
I fl(I x){return x>=0?x/Q:-((-x+Q-1)/Q);}
I ce(I x){return -fl(-x);}
R mul(R a,R b){I l=std::min({a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h}),h=std::max({a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h});return{fl(l),ce(h)};}
R mn(R a,R b){return{std::min(a.l,b.l),std::min(a.h,b.h)};}
R mx(R a,R b){return{std::max(a.l,b.l),std::max(a.h,b.h)};}
bool ge(R a,R b){return a.l>=b.h;}
bool gt(R a,R b){return a.l>b.h;}
bool le(R a,R b){return a.h<=b.l;}
bool lt(R a,R b){return a.h<b.l;}
using Box=std::array<R,5>; // a,b,r,u,d divided by t
I eps,cap;
uint64_t nodes=0, rejected=0, split=0;std::array<uint64_t,12> why{};int maxdepth=0;
// All intervals are guaranteed enclosures; tests only reject if all points violate a necessary condition.
int prune(const Box &box){
  auto [a,b,r,x,d]=box;R y=x+d, e{0,eps}; R w=mul(a,x)+mul(b,y);
  if(gt(a,b)||gt(y,a)||gt(r,a)||gt(x,r))return 1;
  if(lt(d+r,cn(2)))return 2;
  if(w.l>cap||gt(mul(a,cn(1)-e)+mul(b,r),w)|| (mul(a,cn(1)-e)+mul(b,r)).l>cap)return 3;
  if(ge(x,d)&&gt(x+2*d,a))return 4;
  if(d.l<=0)return 0;
  I P=r.l/d.h; // lower bound on floor(r/d)
  I Qmax=std::max<I>(0,(a.h-r.l)/d.l); // upper bound on floor((a-e-r)/d)
  if(lt(a-P*d,cn(1))||lt((Qmax+1)*d,cn(1)))return 5;
  // Ambient interval S subset [0,L-1] of length L, normalized.
  R L=mn(r,mn((Qmax+1)*d,a-P*d));
  // Only an upper enclosure of true L is used in star conditions, and L>=1.
  if(L.h<Q)return 5;
  L={Q,L.h};
  auto test2=[&](R U,R V){ // V>=U oriented; no need to assume it when forced inequalities imply d>0
    R z=V-U;
    if(ge(z,2*r-cn(2)+2*e)&&le(z,2*r-2*L+cn(2))&&le(V,2*r))return true;
    if(gt(z,cn(0))&&lt(z+L+mx(cn(0),U-r),cn(2)))return true;
    return false;
  };
  auto test3=[&](R U,R V){R z=U-V;
    return le(3*L,cn(5)-2*e)&&le(U,2*r+cn(1)-e)&&le(V,cn(3)+r-L-2*e)
        &&ge(z,L+r-cn(3)+2*e)&&le(z,r+cn(3)-2*L-e);
  };
  // h=(b-a)d belongs to M. For n edges plus jh, all shifted representations below are valid.
  for(int n=2;n<=3;n++)for(int j=0;j<=4;j++)for(int m=-3;m<=5;m++){
    R U=(n-1)*x-j*d+m*b,V=(n-1)*y+j*d-m*a;
    if(n==2){if(test2(U,V)||test2(V,U))return 6;}
    else if(test3(U,V)||test3(V,U))return 7;
  }
  return 0;
}
struct Node{Box b;int depth;};
int main(int argc,char **argv){
 int T=argc>1?atoi(argv[1]):100;eps=(Q+T-1)/T;
 cap=5*Q+9*eps+ce(3*eps*eps);
 // For t>=13: a>=2, b>=a, degree w>=a(1-e)+br, r>=1;
 // a,b,r,x,d are bounded by these constraints and w<=cap.
 if(T<13){std::cerr<<"T>=13 required\n";return 2;}
 Box init={R{2*Q,3*Q},R{2*Q,4*Q},R{Q,2*Q},R{0,2*Q},R{0,3*Q}};
 std::vector<Node> stk{{init,0}};
 while(!stk.empty()){
   Node nd=stk.back();stk.pop_back();nodes++;maxdepth=std::max(maxdepth,nd.depth);
   int f=prune(nd.b);if(f){why[f]++;rejected++;continue;}
   int idx=0;I width=-1;
   // Refine variable with largest width; exact interval decisions independent of choice.
   for(int i=0;i<5;i++){I w=nd.b[i].h-nd.b[i].l;if(w>width){idx=i;width=w;}}
   if(width<2||nd.depth>=110){std::cerr<<"UNRESOLVED T="<<T<<" depth="<<nd.depth<<" nodes="<<nodes<<"\n";for(auto a:nd.b)std::cerr<<double(a.l)/Q<<","<<double(a.h)/Q<<" ";std::cerr<<"\n";return 1;}
   I mid=(nd.b[idx].l+nd.b[idx].h)/2;Node l=nd,h=nd;l.depth++;h.depth++;l.b[idx].h=mid;h.b[idx].l=mid;stk.push_back(h);stk.push_back(l);split++;
   if(nodes%1000000==0)std::cerr<<"nodes="<<nodes<<" stack="<<stk.size()<<" maxdepth="<<maxdepth<<"\n";
 }
 std::cout<<"PASS T="<<T<<" nodes="<<nodes<<" rejected="<<rejected<<" splits="<<split<<" depth="<<maxdepth<<"\n";
 for(int i=1;i<=7;i++)std::cout<<i<<":"<<why[i]<<" ";std::cout<<"\n";
}
