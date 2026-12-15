// Rigorous interval verifier. All interval endpoints are exact binary rationals.
// Arithmetic is nearest long double followed by nextafter toward the relevant infinity.
// The only exp() call is a subdivision heuristic; never used in proof decisions.
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <cfloat>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using namespace std;
constexpr int K=104,J=18,TILES=58;
using R=long double;
constexpr R INF=numeric_limits<R>::infinity();
R dn(R x){return nextafterl(x,-INF);} R up(R x){return nextafterl(x,INF);}
struct I {
 R l,h;
 I(R x=0):l(x),h(x){} I(R a,R b):l(a),h(b){assert(a<=b);}
 I operator-()const{return {-h,-l};}
 friend I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}
 friend I operator-(I a,I b){return {dn(a.l-b.h),up(a.h-b.l)};}
 friend I operator*(I a,I b){
  if(a.l>=0){if(b.l>=0)return {dn(a.l*b.l),up(a.h*b.h)};if(b.h<=0)return {dn(a.h*b.l),up(a.l*b.h)};return {dn(a.h*b.l),up(a.h*b.h)};}
  if(a.h<=0)return (-a)*(-b);
  if(b.l>=0||b.h<=0)return b*a;
  return {dn(min(a.l*b.h,a.h*b.l)),up(max(a.l*b.l,a.h*b.h))};
 }
 friend I operator/(I a,I b){assert(b.l>0||b.h<0);return a*I(dn(1/b.h),up(1/b.l));}
 I abs()const{return {0,max(fabsl(l),fabsl(h))};}
 I pow(int n)const{I r(1),a=*this;while(n){if(n&1)r=r*a;n>>=1;if(n)a=a*a;}return r;}
 I widen(I e)const{assert(e.h>=0);return {dn(l-e.h),up(h+e.h)};}
 bool pos()const{return l>0;} bool neg()const{return h<0;}
};
I fact(int n){I r(1);for(int j=2;j<=n;j++)r=r*I(j);return r;}
struct Out{I v,dt,dtt,dnu;};
struct Table{
 array<array<I,J+5>,2> norm;
 array<I,5> err;
 array<array<I,4>,2> extra; // v,dt,dtt,dnu uniform remainder
 vector<I> a;
 Table(){
  ifstream f("corner_coeffs.bin",ios::binary);assert(f);int hdr[4];f.read((char*)hdr,sizeof hdr);assert(hdr[0]==K&&hdr[1]==J&&hdr[2]==TILES&&hdr[3]==sizeof(R));
  auto get=[&](){R p[2];f.read((char*)p,sizeof p);assert(f&&isfinite(p[0])&&isfinite(p[1])&&p[0]<=p[1]);return I(p[0],p[1]);};
  for(auto&n:norm)for(auto&v:n)v=get();for(auto&e:err)e=get();a.resize((size_t)TILES*2*(K+1)*(J+1));for(auto&v:a)v=get();assert(f.peek()==EOF);
  // P is Cheb interpolant of h. Q is its normalized-beta integral with
  // Taylor series in w=2nu-1 truncated at K. For q(u)=u^j P^(j)(tu),
  // the complex |nu-1/2|<=1 bound is B_j=norm_j+3(j norm_j+30 norm_(j+1)).
  for(int z=0;z<2;z++){
   auto B=[&](int j){return norm[z][j]+I(3)*(I(j)*norm[z][j]+I(30)*norm[z][j+1]);};
   I twop=I(2).pow(K);
   for(int j=0;j<=2;j++){
    I interp=err[j];
    I order=B(j)/twop; // sum_{k>K} 2^-k=2^-K
    I local=I(2)*B(J+1)*I(.25L).pow(J+1-j)/fact(J+1-j);
    extra[z][j]=interp+order+local;
   }
   // nu derivative: 2 sum_{k>K} k 2^-k = 2(K+2)2^-K.
   I interpNu=I(60)*err[1];
   I orderNu=I(2*(K+2))*B(0)/twop;
   // derivative w.r.t. nu of truncated Q: 2 sum k 2^-k <= 4.
   I localNu=I(4)*B(J+1)*I(.25L).pow(J+1)/fact(J+1);
   extra[z][3]=interpNu+orderNu+localNu;
   cerr<<"uniform extras "<<z;for(auto&r:extra[z])cerr<<" "<<r.h;cerr<<"\n";
  }
 }
 I c(int tile,int z,int k,int j)const{return a[(((size_t)tile*2+z)*(K+1)+k)*(J+1)+j];}
 Out eval(int tile,int z,R tl,R th,R nl,R nh,bool deriv,bool order)const{
  assert(tile>=0&&tile<TILES);R center=1.25L+.5L*tile;assert(tl>=center-.25L&&th<=center+.25L);
  // All t/nu box endpoints are dyadic. Enclose transformed ranges explicitly.
  I t=I(tl,th)-I(center),w=I(2)*I(nl,nh)-I(1);
  array<I,J+1> cs,ds;
  for(int j=0;j<=J;j++){
   I v=c(tile,z,K,j),d;
   for(int k=K-1;k>=0;k--){if(order)d=d*w+v;v=v*w+c(tile,z,k,j);}cs[j]=v;if(order)ds[j]=I(2)*d;
  }
  I v=cs[J],p,pp,d=order?ds[J]:I(0);
  for(int j=J-1;j>=0;j--){if(deriv){pp=pp*t+I(2)*p;p=p*t+v;}if(order)d=d*t+ds[j];v=v*t+cs[j];}
  return {v.widen(extra[z][0]),p.widen(extra[z][1]),pp.widen(extra[z][2]),d.widen(extra[z][3])};
 }
 int tile(R t)const{return min(TILES-1,max(0,(int)floorl(2*(t-1))));}
 pair<Out,Out> at(R t,R nl,R nh,bool deriv=false,bool order=false)const{int i=tile(t);return {eval(i,0,t,t,nl,nh,deriv,order),eval(i,1,t,t,nl,nh,deriv,order)};}
 I value(R t,R nl,R nh)const{auto [f,g]=at(t,nl,nh);if(g.v.l<=0)return I(-INF,INF);return -f.v/g.v;}
};
struct Box {int tile;R tl,th,nl,nh;};
enum Mode{STAT,DOM,SLOPE,NEGDER};
struct Task{string name;Mode mode;R nl,nh;vector<pair<R,R>> ranges;vector<R> anchors;R sep=0;bool greater=false;};
// anchorLower can include zero because source proves global maximum positive
// on 0<nu<1. Using zero to exclude a region does not assert an attained anchor.
R anchorLower(const Table&A,const Task&x,R nl,R nh){R best=0;for(R t:x.anchors){I v=A.value(t,nl,nh);best=max(best,v.l);}return best;}
struct Verdict{bool ok;R measure;};
Verdict test(const Table&A,const Task&x,const Box&b){
 bool deriv=x.mode==STAT||x.mode==NEGDER,order=x.mode==SLOPE;
 auto F=A.eval(b.tile,0,b.tl,b.th,b.nl,b.nh,deriv,order),G=A.eval(b.tile,1,b.tl,b.th,b.nl,b.nh,deriv,order);
 if(x.mode==DOM){R a=anchorLower(A,x,b.nl,b.nh);I m=F.v+I(a)*G.v;return {m.pos(),m.l};}
 if(x.mode==SLOPE){I d=F.v*G.dnu-F.dnu*G.v-I(x.sep)*G.v*G.v;if(x.greater)return {d.pos(),d.l};return {d.neg(),-d.h};}
 I N=F.v*G.dt-F.dt*G.v;
 if(x.mode==NEGDER)return {N.neg(),-N.h};
 if(N.pos()||N.neg())return {true,max(N.l,-N.h)};
 I Nt=F.v*G.dtt-F.dtt*G.v;return {Nt.neg(),-Nt.h};
}
void run(const Table&A,const Task&x){
 vector<Box> todo;
 for(auto [lo,hi]:x.ranges){for(int i=0;i<TILES;i++){R l=max(lo,1.L+.5L*i),h=min(hi,1.5L+.5L*i);if(l<=h&&(l<h||lo==hi)&&((lo!=hi)||i==A.tile(lo)))todo.push_back({i,l,h,x.nl,x.nh});}}
 uint64_t passed=0,split=0;R mint=INF,minn=INF;uint64_t nodes=0;
 while(!todo.empty()){
  Box b=todo.back();todo.pop_back();nodes++;Verdict v=test(A,x,b);if(v.ok){passed++;mint=min(mint,b.th-b.tl);minn=min(minn,b.nh-b.nl);continue;}
  R tw=b.th-b.tl,nw=b.nh-b.nl;
  // Adaptive split. exp is solely a heuristic for the endpoint scale.
  R endpoint=min(b.nl+b.th*b.th*expl(-b.th),1-b.nh+powl(b.th,4)*expl(-b.th));
  endpoint=max(endpoint,1e-14L);
  R tn=tw,nn=nw/max(.001L,endpoint);
  if(x.mode==STAT||x.mode==NEGDER)nn=nw/endpoint;
  bool splitnu= nw>0&&(tw==0||nn>tn*.4L);
  if(splitnu){R m=b.nl+(b.nh-b.nl)/2;if(m==b.nl||m==b.nh){if(tw>0)splitnu=false;else{cerr<<"precision exhaustion nu\n";exit(2);}}else{todo.push_back({b.tile,b.tl,b.th,m,b.nh});todo.push_back({b.tile,b.tl,b.th,b.nl,m});}}
  if(!splitnu){R m=b.tl+(b.th-b.tl)/2;if(m==b.tl||m==b.th){cerr<<"precision exhaustion t\n";exit(2);}todo.push_back({b.tile,m,b.th,b.nl,b.nh});todo.push_back({b.tile,b.tl,m,b.nl,b.nh});}
  split++;
  if((tw<1e-7L&&nw<1e-12L)||nodes>5000000){cerr<<setprecision(21)<<"UNRESOLVED "<<x.name<<" t=["<<b.tl<<","<<b.th<<"] nu=["<<b.nl<<","<<b.nh<<"] measure="<<v.measure<<" nodes="<<nodes<<"\n";exit(2);}
  if(nodes%100000==0)cerr<<x.name<<" progress nodes "<<nodes<<" accepted "<<passed<<" stack "<<todo.size()<<"\n";
 }
 cout<<"PASS "<<x.name<<" boxes="<<passed<<" subdivisions="<<split<<" min widths "<<mint<<" "<<minn<<"\n";cout.flush();
}
int main(int argc,char**argv){
 static_assert(FLT_RADIX==2);assert(numeric_limits<R>::digits>=64);assert(fegetround()==FE_TONEAREST);
 Table A;
 constexpr R a=31.L/256,b=35.L/256,c=133.L/256,d=141.L/256;
 vector<Task> tasks;
 auto stat=[&](string n,R lo,R hi,R tl,R th){tasks.push_back({n,STAT,lo,hi,{{tl,th}}, {}});};
 auto dom=[&](string n,R lo,R hi,vector<pair<R,R>>range,vector<R> anchors){tasks.push_back({n,DOM,lo,hi,range,anchors});};
 auto slope=[&](string n,R lo,R hi,R tl,R th,R sep,bool g){tasks.push_back({n,SLOPE,lo,hi,{{tl,th}},{},sep,g});};
 tasks.push_back({"central tail derivative",NEGDER,a,d,{{30,30}}, {}});
 // Strict stationary curvature covers uniqueness on late [7,30] and joins cutoff-30 theorem.
 stat("late stationary curvature",0,1,7,30);
 stat("central early stationary curvature",a,d,2.875L,4.5L);
 dom("low order excludes early",0,a,{{1,7}}, {8.5L});
 dom("central early dominates outside",b,c,{{1,2.875L},{4.5L,30}}, {3.25L,3.5L,3.75L,4.L});
 dom("high order excludes early",d,1,{{1,7}}, {9.25L,12.L,16.L,24.L,30.L});
 dom("lower band outside windows",a,b,{{1,2.875L},{3.75L,7.5L},{9.5L,30}}, {3.25L,8.5L});
 dom("upper band outside windows",c,d,{{1,3.5L},{4.5L,8.L},{10.5L,30}}, {4.L,9.25L});
 slope("lower band early slope",a,b,2.875L,3.75L,-3.L/8,true);
 slope("lower band late slope",a,b,7.5L,9.5L,-3.L/8,false);
 slope("upper band early slope",c,d,3.5L,4.5L,-5.L/64,false);
 slope("upper band late slope",c,d,8.L,10.5L,-5.L/64,true);
 // Boundary winners: low/high order exclusions cover early t<=7 at a,d;
 // central dominance covers late t>=7 at b,c. Need no extra endpoint test.
 int index=argc>1?stoi(argv[1]):-1;
 if(index>=0){assert(index<(int)tasks.size());run(A,tasks[index]);}else for(const auto&x:tasks)run(A,x);
}
