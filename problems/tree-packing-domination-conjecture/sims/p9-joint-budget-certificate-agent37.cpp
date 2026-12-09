#include <array>
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using I=int64_t; using J=__int128_t;
constexpr I G=I(1)<<30;
struct X{I l,h;};
I fl(J a,I b){if(b<=0)std::abort(); J q=a/b,r=a%b;return I(q-(r<0));}
I ce(J a,I b){return -fl(-a,b);}
X add(X a,X b){return {a.l+b.l,a.h+b.h};}
X sub(X a,X b){return {a.l-b.h,a.h-b.l};}
X mul(X a,X b){std::array<J,4> v{J(a.l)*b.l,J(a.l)*b.h,J(a.h)*b.l,J(a.h)*b.h};return {fl(*std::min_element(v.begin(),v.end()),G),ce(*std::max_element(v.begin(),v.end()),G)};}
X scl(X a,I p,I q=1){if(p<0||q<=0)std::abort();return {fl(J(a.l)*p,q),ce(J(a.h)*p,q)};}
X mn(X a,X b){return {std::min(a.l,b.l),std::min(a.h,b.h)};}
X mx(X a,X b){return {std::max(a.l,b.l),std::max(a.h,b.h)};}
X exact(I x){return{x*G,x*G};}
X sqrtpos(X x){if(x.l<0)std::abort(); auto sq=[](I z){J a=J(z)*G; I n=I(std::sqrt((long double)a));while(J(n)*n>a)--n;while(J(n+1)*(n+1)<=a)++n;return n;}; I lo=sq(x.l),hi=sq(x.h);return{lo,hi+(J(hi)*hi!=J(x.h)*G)};}
X cube(X x){return mul(mul(x,x),x);}
using Box=std::array<X,6>; // a0,a1,c,R,M,b
struct Lin {std::array<int,6> k;I rhs;};
// Right sides rational rounded outward, so the tested domain contains the true domain.
std::vector<Lin> cons(int sp,int sq){return{
 {{-1,1,0,0,0,0},0}, // a1<=a0
 {{1,1,0,0,0,0},ce(J(2*sq-sp)*G,sq)}, // t>=sigma
 {{0,0,1,1,0,0},G}, // R+c<=1
 {{0,0,-1,0,-1,0},-G}, // M+c>=1
 {{0,0,1,-1,1,0},G}, // M+c<=1+R
 {{-1,-1,0,0,1,0},0}, // M<=A
 {{0,0,-1,0,0,1},0}, // b<=c
 {{-1,-1,0,0,1,2},0}, // 2b<=A-M
 {{0,-1,1,0,1,1},G}, // D+b<=a1
 };}
bool tighten(Box& x,const std::vector<Lin>& cs){
 for(int it=0;it<10;++it){bool changed=false;
  for(const auto& con:cs){I minsum=0;for(int j=0;j<6;++j)minsum+=I(con.k[j])*(con.k[j]>=0?x[j].l:x[j].h);
   if(minsum>con.rhs)return false;
   for(int j=0;j<6;++j){int k=con.k[j];if(!k)continue; I m=minsum-I(k)*(k>=0?x[j].l:x[j].h);
    // Variables are continuous reals: tighten OUTWARD, not to the integer grid.
    if(k>0){I h=ce(con.rhs-m,k);if(h<x[j].h){x[j].h=h;changed=true;}}
    else{I l=fl(m-con.rhs,-k);if(l>x[j].l){x[j].l=l;changed=true;}}
    if(x[j].l>x[j].h)return false;
   }
  }if(!changed)break;
 }return true;
}
int prove(int sp,int sq){
 auto cs=cons(sp,sq);Box init{{{0,G},{0,G},{0,G},{0,G},{0,2*G},{0,G}}};std::vector<Box> todo{init};uint64_t nodes=0,lin=0,par=0,alg=0,old=0;I smallest=G;
 while(!todo.empty()){
  Box x=todo.back();todo.pop_back();++nodes;
  if(!tighten(x,cs)){++lin;continue;}
  X a0=x[0],a1=x[1],c=x[2],R=x[3],M=x[4],b=x[5];X A=add(a0,a1),one=exact(1),zero=exact(0);
  X L=cube(scl(add(exact(4),A),sq,6*sq-sp));
  if(L.l>=G){++old;continue;}
  X a0h{a0.h,a0.h},a1h{a1.h,a1.h};X P=scl(add(add(cube(a0h),cube(a1h)),scl(cube(sqrtpos(mul(a0h,a1h))),2)),3,8);
  if(P.h<=L.l){++par;continue;}
  X C0=mx(zero,add(sub(sub(M,R),a1),b));
  X U=sub(add(add(mul(a0,sub(one,R)),mul(R,b)),mul(c,mn(a1,sub(one,R)))),mul(mx(zero,sub(a0,a1)),C0));
  X V=add(mul(a0,mx(zero,sub(A,M))),mul(b,sub(add(M,a1),a0)));
  if(mul(M,mn(U,V)).h<=L.l){++alg;continue;}
  // M=Z+D and R>=D imply B<=2-Z-R<=2-M.
  // Exact maximum of M*(2-M) on the box is attained closest to 1.
  I near=std::max(M.l,std::min(M.h,G));X nm{near,near};X O=mul(nm,sub(exact(2),nm));
  if(O.h<=L.l){++old;continue;}
  int k=-1;I wide=0;for(int j=0;j<6;++j){I w=x[j].h-x[j].l;if(w>wide){wide=w;k=j;}}
  if(k<0||wide<=1){std::cerr<<"UNRESOLVED tiny box\n";for(auto v:x)std::cerr<<double(v.l)/G<<","<<double(v.h)/G<<" ";std::cerr<<"\n";return 1;}
  smallest=std::min(smallest,wide);I mid=x[k].l+wide/2;Box y=x;y[k].l=mid;x[k].h=mid;todo.push_back(y);todo.push_back(x);
  if(nodes%1000000==0)std::cerr<<"nodes "<<nodes<<" pending "<<todo.size()<<"\n";
 }
 std::cout<<"PASS sigma="<<sp<<"/"<<sq<<" nodes="<<nodes<<" linear="<<lin<<" parity="<<par<<" algebra="<<alg<<" old="<<old<<" min split width="<<smallest<<"/"<<G<<"\n";return 0;
}
int main(int argc,char**argv){int p=argc>1?std::atoi(argv[1]):3,q=argc>2?std::atoi(argv[2]):20;if(p<=0||q<=p||q>10000)return 2;return prove(p,q);}
