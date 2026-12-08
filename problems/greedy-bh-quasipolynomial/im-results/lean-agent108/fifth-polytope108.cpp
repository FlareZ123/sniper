// Independent exact projective-polytope check of A25's fifth-term carry claims.
// A normalized point (t,x,y,z)=(1/n,a/n,b/n,c/n) is represented by five
// homogeneous integer coordinates (positive denominator). All cuts are exact.
#include <array>
#include <vector>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <tuple>
#include <utility>
using I=int64_t;
using Big=__int128_t;
using F=std::array<I,5>; // original affine form in n,a,b,c,1; require <=0
F operator+(F a,F b){for(int i=0;i<5;i++)a[i]+=b[i];return a;}
F operator-(F a,F b){for(int i=0;i<5;i++)a[i]-=b[i];return a;}
F operator*(I s,F a){for(auto &x:a)x*=s;return a;}
F K(I c){return {0,0,0,0,c};}
F N={1,0,0,0,0},A0={0,1,0,0,0},B0={0,0,1,0,0},C0={0,0,0,1,0};
F L(I a,I b){return a*N+K(b);}
F bad(F a){return K(1)-a;}
// Linear projective constraint in x=(t,x,y,z), homogeneous coordinate 1.
F project(F a){return {a[4],a[1],a[2],a[3],a[0]};}
I checked(Big x){if(x<std::numeric_limits<I>::min()||x>std::numeric_limits<I>::max())throw std::runtime_error("64-bit overflow");return I(x);}
I eval(F q,F v){Big s=0;for(int i=0;i<5;i++)s+=Big(q[i])*v[i];return checked(s);}
Big ab(Big a){return a<0?-a:a;}
Big gcdB(Big a,Big b){a=ab(a);b=ab(b);while(b){Big c=a%b;a=b;b=c;}return a;}
F intersection(F v,F w,I lv,I lw){assert(lv<0&&lw>0);std::array<Big,5> u{};Big g=0;for(int i=0;i<5;i++){u[i]=Big(lw)*v[i]-Big(lv)*w[i];g=gcdB(g,u[i]);}assert(g>0&&u[4]>0);F a{};for(int i=0;i<5;i++)a[i]=checked(u[i]/g);return a;}
struct Vertex{F v;uint64_t mask;};
struct Poly{std::vector<Vertex> vs;unsigned nc;};
uint64_t clips=0,visits=0;size_t maxverts=0;
bool live(const Poly&p){return std::any_of(p.vs.begin(),p.vs.end(),[](auto v){return v.v[0]>0;});}
Poly cube(){Poly p{{},8};for(unsigned b=0;b<16;b++){F v{I(b&1),I(12*((b>>1)&1)),I(12*((b>>2)&1)),I(12*((b>>3)&1)),1};uint64_t m=0;for(unsigned i=0;i<4;i++)m|=uint64_t(1)<<(2*i+((b>>i)&1));p.vs.push_back({v,m});}return p;}
// Every new vertex of P intersect a halfspace is either a retained vertex or
// the intersection of its boundary with an old edge. Endpoints of each edge
// share at least 3 active inequalities in ambient dimension 4 (also for
// lower-dimensional polytopes). Testing count >=3 is an overinclusive edge
// test: it may add interior feasible points, but never omits a true vertex.
// Extra feasible points do not change the represented convex hull.
Poly clip(const Poly&p,F q){++clips;std::vector<I> es;bool anypos=false;for(auto v:p.vs){I e=eval(q,v.v);es.push_back(e);anypos|=e>0;}if(!anypos)return p;
 if(p.nc>=64)throw std::runtime_error("too many cuts");
 uint64_t flag=uint64_t(1)<<p.nc;Poly out{{},p.nc+1};
 for(size_t i=0;i<p.vs.size();i++)if(es[i]<=0){auto v=p.vs[i];if(es[i]==0)v.mask|=flag;out.vs.push_back(v);}
 for(size_t i=0;i<p.vs.size();i++)if(es[i]<0)for(size_t j=0;j<p.vs.size();j++)if(es[j]>0){uint64_t shared=p.vs[i].mask&p.vs[j].mask;if(__builtin_popcountll(shared)>=3)out.vs.push_back({intersection(p.vs[i].v,p.vs[j].v,es[i],es[j]),shared|flag});}
 std::sort(out.vs.begin(),out.vs.end(),[](auto a,auto b){return a.v<b.v;});size_t k=0;for(auto v:out.vs){if(k&&out.vs[k-1].v==v.v)out.vs[k-1].mask|=v.mask;else out.vs[k++]=v;}out.vs.resize(k);maxverts=std::max(maxverts,k);return out;
}
Poly cut(Poly p,const std::vector<F>& fs){for(auto f:fs){p=clip(p,project(f));if(!live(p))return p;}return p;}
using Clause=std::vector<F>; using CNF=std::vector<Clause>;
// For each possible violated inequality per witness, branch exactly; select
// the clause having the fewest live child polyhedra. Branching is exhaustive.
bool refute(const Poly&p,const CNF&cs){++visits;if(!live(p))return true;if(cs.empty())return false;
 size_t best=0;std::vector<Poly> children;bool first=true;
 for(size_t i=0;i<cs.size();i++){std::vector<Poly> c;for(auto f:cs[i]){auto z=clip(p,project(f));if(live(z))c.push_back(std::move(z));if(!first&&c.size()>=children.size())break;}
  if(c.empty())return true;
  if(first||c.size()<children.size()){children=std::move(c);best=i;first=false;if(children.size()==1)break;}}
 CNF rest=cs;rest.erase(rest.begin()+best);for(const auto&z:children)if(!refute(z,rest))return false;return true;
}
std::vector<std::vector<F>> lexLess(const std::vector<F>&x,const std::vector<F>&y){assert(x.size()==y.size());std::vector<std::vector<F>> out;std::vector<F> eq;for(size_t i=0;i<x.size();i++){auto a=eq;a.push_back(x[i]-y[i]+K(1));out.push_back(a);eq.push_back(x[i]-y[i]);eq.push_back(y[i]-x[i]);}return out;}
struct Data{F h,A,B,C,Q,U,V,W;};
Data data(int r){static const I d[6][4][2]={{{4,0},{1,0},{1,0},{1,1}},{{4,0},{1,1},{1,0},{5,2}},{{4,1},{1,1},{1,0},{1,1}},{{4,2},{1,0},{1,1},{5,3}},{{4,3},{1,0},{1,1},{1,2}},{{4,3},{1,1},{1,1},{5,5}}};return{L(6,r),L(3,(r+3)/2),L(3,(r+1)/2),L(3,r/2),L(d[r][0][0],d[r][0][1]),L(d[r][1][0],d[r][1][1]),L(d[r][2][0],d[r][2][1]),L(d[r][3][0],d[r][3][1])};}
using Carry=std::array<I,3>;
const std::vector<Carry> W={{0,0,0},{0,0,1},{0,1,0},{0,1,1},{1,1,0},{1,1,1},{1,2,0},{2,1,-1},{2,1,0},{2,2,-1},{2,2,0}};
const std::vector<Carry> V={{0,0,0},{0,0,1},{0,1,0},{0,1,1},{1,1,0},{2,1,-1}};
std::vector<F> witness(Data d,I layer,Carry w,bool target=false){auto [s,u,v]=w;F a=target?d.U:A0,b=target?d.V:B0,c=target?d.W:C0;
 std::array<F,3> e={a-s*d.A+K(u),b+s*d.B-u*d.h+K(v),c-s*d.C-K(u)-v*(d.h+K(1))};std::vector<F> fs;
 for(unsigned mask=1;mask<8;mask++){F z{};for(unsigned i=0;i<3;i++)if(mask>>i&1)z=z+e[i];fs.push_back(z-d.h+d.Q+K(layer+s));fs.push_back(-1*z-d.h+K(1));}return fs;
}
void lower(int r,bool prefix){auto d=data(r);Poly p=cut(cube(),{C0-d.h}); // cube already gives n>=1 and nonnegative digits, <=12*n
 auto b=lexLess({B0,C0},{d.h,K(1)});auto a=lexLess({A0,B0,C0},{d.A-K(1),d.h-d.B,d.C+K(1)});auto z=prefix?lexLess({A0,B0,C0},{d.U,d.V,d.W}):std::vector<std::vector<F>>{{}};
 CNF cs;for(auto w:prefix?V:W){Clause c;for(auto f:witness(d,prefix?0:-1,w))c.push_back(bad(f));cs.push_back(c);}
 for(auto bb:b)for(auto aa:a)for(auto zz:z){auto p1=cut(cut(cut(p,bb),aa),zz);if(!refute(p1,cs))throw std::runtime_error("lower cover not proved");}
}
// At the target only n>=1 is variable; intersect intervals for the 14
// affine inequalities exactly, by comparing rational lower/upper endpoints.
struct Rat{I n,d;};bool le(Rat a,Rat b){return Big(a.n)*b.d<=Big(b.n)*a.d;}
bool targetFeasible(std::vector<F>fs){Rat lo{1,1},hi{0,1};bool haveHi=false;for(auto f:fs){assert(f[1]==0&&f[2]==0&&f[3]==0);I a=f[0],b=f[4];if(a==0){if(b>0)return false;}else if(a>0){Rat z{-b,a};if(!haveHi||le(z,hi))hi=z;haveHi=true;}else{Rat z{b,-a};if(le(lo,z))lo=z;}}return !haveHi||le(lo,hi);}
void upper(int r){auto d=data(r);for(I s=-5;s<=5;s++)for(I u=-5;u<=5;u++)for(I v=-4;v<=4;v++)if(targetFeasible(witness(d,0,{s,u,v},true)))throw std::runtime_error("upper exclusion not proved");}
int main(int argc,char**argv){for(int r=0;r<6;r++){if(argc>1&&r!=std::stoi(argv[1]))continue;for(bool prefix:{false,true}){clips=visits=0;maxverts=0;lower(r,prefix);std::cout<<r<<" "<<(prefix?"prefix":"previous")<<" PASS visits "<<visits<<" clips "<<clips<<" maxverts "<<maxverts<<std::endl;}upper(r);std::cout<<r<<" target PASS 1089 carry triples"<<std::endl;}}
