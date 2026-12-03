// Rigorous interval-box exclusion for coprime nonrepresentable effective D.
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
using Box=std::array<R,5>; // a,b,r,i,j divided by t
I eps,cap;
uint64_t nodes=0, rejected=0, split=0;std::array<uint64_t,12> why{};int maxdepth=0;
// All intervals are guaranteed enclosures; tests only reject if all points violate a necessary condition.
int prune(const Box &box){
  auto [a,b,r,i,j]=box;R e{0,eps}; R w=mul(a,b)-mul(a,i)-mul(b,j);
  if(gt(a,b)||gt(r,a)||gt(i,b)||gt(j,a))return 1;
  if(w.l>cap||gt(mul(a,cn(1)-e)+mul(b,r),w)|| (mul(a,cn(1)-e)+mul(b,r)).l>cap)return 3;
  // For T>=16 the critical degree and Frobenius inequalities imply r<=3t/2,
  // hence each gap representation has difference >2t (otherwise a two-star loop).
  if(lt(a-j+i,cn(2))||lt(b-i+j,cn(2)))return 2;
  R L=r;
  auto test2=[&](R U,R V){
    R z=V-U;
    if(ge(z,2*r-cn(2)+2*e)&&le(z,cn(2))&&le(V,2*r))return true;
    if(gt(z,cn(0))&&lt(z+L+mx(cn(0),U-r),cn(2)))return true;
    return false;
  };
  auto test3=[&](R U,R V){R z=U-V;
    return le(3*L,cn(5)-2*e)&&le(U,2*r+cn(1)-e)&&le(V,cn(3)-2*e)
        &&ge(z,2*r-cn(3)+2*e)&&le(z,cn(3)-r-e);
  };
  auto test4m=[&](R U,R V,int m){R z=U-V;
    return le(mx(U,V),2*m*r+cn(2*m)-2*m*e)&&le(z,cn(4*m)-2*m*L-2*m*e)&&ge(z,2*m*L+2*m*e-cn(4*m));
  };
  for(int n: {2,3,4,8,12})for(int m=-2;m<=n+2;m++){
    R U=-(n-1)*i+m*b,V=(n-1)*(a-j)-m*a;
    if(n==2){if(test2(U,V)||test2(V,U))return 6;}
    else if(n==3){if(test3(U,V)||test3(V,U))return 7;}
    else if(test4m(U,V,n/4))return 8;
  }
  return 0;
}
struct Node{Box b;int depth;};
int main(int argc,char **argv){
 int T=argc>1?atoi(argv[1]):100;eps=(Q+T-1)/T;
 cap=5*Q+9*eps+ce(3*eps*eps);
 // For t>=16: a>=1, b>=a, degree w>=a(1-e)+br, r>=1;
 // a,b,r,x,d are bounded by these constraints and w<=cap.
 if(T<16){std::cerr<<"T>=16 required\n";return 2;}
 Box init={R{Q,3*Q},R{Q,5*Q},R{Q,3*Q/2},R{0,5*Q},R{0,3*Q}};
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
 for(int i=1;i<=8;i++)std::cout<<i<<":"<<why[i]<<" ";std::cout<<"\n";
}
