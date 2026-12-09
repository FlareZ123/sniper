// Exact dyadic certificates for repaired matched-pair ordering.
// g++ -O3 -std=c++17 paired_chain_safe_agent32.cpp -o check && ./check
#include <array>
#include <cmath>
#include <string>
#include <cstdlib>
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
using I64=int64_t; using I128=__int128_t;
constexpr I64 S=I64(1)<<44;
I64 cast(I128 x){if(x<std::numeric_limits<I64>::min() || x>std::numeric_limits<I64>::max()) throw std::runtime_error("overflow"); return (I64)x;}
I64 fl(I128 x){ I128 q=x/S,r=x%S; return cast(q-(r<0)); }
I64 ce(I128 x){ I128 q=x/S,r=x%S; return cast(q+(r>0)); }
struct I { I64 l,h; I(I64 l_=0,I64 h_=0):l(l_),h(h_){if(l>h)throw std::runtime_error("bad interval");} };
I operator+(I a,I b){return {cast((I128)a.l+b.l),cast((I128)a.h+b.h)};}
I operator-(I a,I b){return {cast((I128)a.l-b.h),cast((I128)a.h-b.l)};}
I operator*(I a,I b){std::array<I128,4> t={(I128)a.l*b.l,(I128)a.l*b.h,(I128)a.h*b.l,(I128)a.h*b.h};auto p=std::minmax_element(t.begin(),t.end());return {fl(*p.first),ce(*p.second)};}
I64 mag(I a){return std::max(cast(-(I128)a.l),a.h);}
using Box=std::array<I,5>;
struct AD { I v; std::array<I,5> d{}; AD(I val=I()):v(val){} };
AD operator+(AD a,AD b){AD r(a.v+b.v);for(int i=0;i<5;++i)r.d[i]=a.d[i]+b.d[i];return r;}
AD operator-(AD a,AD b){AD r(a.v-b.v);for(int i=0;i<5;++i)r.d[i]=a.d[i]-b.d[i];return r;}
AD operator*(AD a,AD b){AD r(a.v*b.v);for(int i=0;i<5;++i)r.d[i]=a.d[i]*b.v+a.v*b.d[i];return r;}
I inv(I a){if(a.l<=0)throw std::runtime_error("bad reciprocal");I128 ss=(I128)S*S;return {cast(ss/a.h),cast((ss+a.l-1)/a.l)};}
AD operator/(AD a,AD b){I i=inv(b.v);AD r(a.v*i);for(int j=0;j<5;++j)r.d[j]=(a.d[j]-r.v*b.d[j])*i;return r;}
AD mx(AD a,AD b){if(a.v.l>=b.v.h)return a;if(b.v.l>=a.v.h)return b;AD r(I(std::max(a.v.l,b.v.l),std::max(a.v.h,b.v.h)));for(int j=0;j<5;++j)r.d[j]=I(std::min(a.d[j].l,b.d[j].l),std::max(a.d[j].h,b.d[j].h));return r;}
// a,e at one endpoint, b,f at the other; cross flag 1 for a--b,
// 2 for e--f. All inputs in the closed half-cube, even infeasible rows.
AD R(const Box &box,int mask,int cross){
 std::array<AD,5> v;for(int i=0;i<5;++i)if(i==0||(mask&(1<<(i-1)))){v[i]=AD(box[i]);v[i].d[i]=I(S,S);}
 const AD one(I(S,S)),third(I(S/3,(S+2)/3));auto [x,a,e,b,f]=v;
 AD A=a+e,B=b+f,P=(one-a)*(one-e),Q=(one-b)*(one-f);
 AD qa=one-(x+A)*P,qb=one-(x+B)*Q;
 AD r=(one-A*P)*(one-B*Q)+x*P*Q*(A+B-one+x);
 int flags=((cross&1)&&((mask&5)==5)?1:0)|((cross&2)&&((mask&10)==10)?2:0);
 if(flags){
  AD u=flags&1?a*b*third:AD(),v=flags&2?e*f*third:AD();
  AD delta=u*(one-e)*(one-f)+v*(one-a)*(one-b)+u*v;
  r=r-x*delta;
  // H <= W_partial/W_old gives the second valid lower factor.
  r=mx(r,x+(one-x)*qa*qb);
 }
 // qa,qb>=91/216 by AM-GM; 0<=H<=1 follows from the joint distribution
 // with marginals a,b and joint r1=(1 or 4/3)*a*b, similarly e,f.
 // r<=1: r1<=original R<=1, and r2<=1.
 r.v.l=std::max(r.v.l,cast((I128)91*91*S/(216*216)));r.v.h=std::min(r.v.h,S);
 if(r.v.l>r.v.h)throw std::runtime_error("factor range");return r;
}
struct Case {std::string name;int cross,target,L;std::vector<std::pair<int,int>> terms;};
std::vector<Case> cases={
{"singleton",0,638000,60,{{0,12},{8,3},{4,3},{12,2},{2,3},{10,2},{6,2},{14,3},{1,3},{9,2},{5,2},{13,3},{3,2},{11,3},{7,3},{15,12}}},
{"singleton-Esame",0,650000,12,{{0,3},{8,1},{4,1},{12,1},{3,1},{11,1},{7,1},{15,3}}},
{"singleton-Ecross",0,634000,12,{{0,3},{8,1},{2,1},{10,1},{5,1},{13,1},{7,1},{15,3}}},
{"singleton-Csame",0,631000,96,{{0,17},{8,3},{4,3},{12,1},{2,7},{10,5},{6,5},{14,7},{1,7},{9,5},{5,5},{13,7},{3,1},{11,3},{7,3},{15,17}}},
{"singleton-Ccross",0,640000,96,{{0,17},{8,3},{4,7},{12,5},{2,3},{10,1},{6,5},{14,7},{1,7},{9,5},{5,1},{13,3},{3,5},{11,7},{7,3},{15,17}}},
{"singleton-EEsame",0,662000,6,{{0,2},{12,1},{3,1},{15,2}}},
{"singleton-EEcross",0,630500,6,{{0,2},{10,1},{5,1},{15,2}}},
{"singleton-ECsame",0,644000,24,{{0,5},{8,3},{4,3},{12,1},{3,1},{11,3},{7,3},{15,5}}},
{"singleton-ECcross",0,636000,24,{{0,5},{8,3},{2,3},{10,1},{5,1},{13,3},{7,3},{15,5}}},
{"singleton-CCsame",0,623000,24,{{0,4},{8,1},{4,1},{2,1},{10,2},{6,2},{14,1},{1,1},{9,2},{5,2},{13,1},{11,1},{7,1},{15,4}}},
{"singleton-CCcross",0,642000,24,{{0,4},{8,1},{4,1},{12,2},{2,1},{6,2},{14,1},{1,1},{9,2},{13,1},{3,2},{11,1},{7,1},{15,4}}},
{"endpoint-E",1,632000,8,{{0,3},{10,1},{5,1},{15,3}}},
{"endpoint-C",1,636000,8,{{0,2},{8,1},{2,1},{13,1},{7,1},{15,2}}},
{"endpoint-S",1,635000,24,{{0,7},{8,2},{2,2},{10,1},{5,1},{13,2},{7,2},{15,7}}},
{"closure-even",1,640000,8,{{0,3},{8,1},{7,1},{15,3}}},
{"closure-odd",1,628700,16,{{0,3},{8,1},{2,3},{10,1},{5,1},{13,3},{7,1},{15,3}}},
{"interior",3,642000,2,{{0,1},{15,1}}},
{"odd-cycle-special",3,625000,6,{{0,2},{10,1},{5,1},{15,2}}},
{"endpoint-mixed",1,632200,192,{{0,51},{2,16},{5,13},{7,16},{8,16},{10,13},{13,16},{15,51}}},
};
using boost::multiprecision::cpp_int;
cpp_int ipow(cpp_int a,int e){cpp_int r=1;while(e){if(e&1)r*=a;e>>=1;if(e)a*=a;}return r;}
struct Eval {std::vector<I64> lowers; std::array<I,5> ld{};double loglower=0;};
struct Cert {Case c;cpp_int threshold;uint64_t nodes=0,direct=0,monotone=0,taylor=0;int depth=0;
 Cert(Case ca):c(ca){int count=0;for(auto [m,k]:c.terms)count+=k;if(count!=c.L)throw std::runtime_error("bad power total");threshold=ipow(cpp_int(c.target)*S,c.L);}
 Eval eval(const Box& b,bool deriv){Eval out;for(auto [mask,power]:c.terms){AD r=R(b,mask,c.cross);out.lowers.push_back(r.v.l);out.loglower+=(double)power/c.L*std::log((double)r.v.l/S);
  if(deriv){I w(cast((I128)power*S/c.L),cast(((I128)power*S+c.L-1)/c.L));I z=w*inv(r.v);for(int j=0;j<5;++j)out.ld[j]=out.ld[j]+z*r.d[j];}}
  return out;}
 bool compare(const Eval& e,I64 factor){if(factor<=0)return false;
  // Floating-point is a skip heuristic ONLY; every acceptance uses exact integers.
  if(e.loglower+std::log((double)factor/S)<std::log((double)c.target/1000000)-1e-10)return false;
  cpp_int left=ipow(cpp_int(1000000),c.L);for(size_t i=0;i<c.terms.size();++i)left*=ipow(cpp_int(e.lowers[i]),c.terms[i].second);
  if(factor==S)return left>=threshold;
  left*=ipow(cpp_int(factor),c.L);return left>=threshold*ipow(cpp_int(S),c.L);}
 void solve(Box b,int dep=0){++nodes;depth=std::max(depth,dep);if(dep>250||nodes>100000000)throw std::runtime_error("unresolved");Eval r=eval(b,true);if(compare(r,S)){++direct;return;}
  for(int i=0;i<5;++i)if(b[i].l<b[i].h&&(r.ld[i].l>=0||r.ld[i].h<=0)){I64 end=r.ld[i].l>=0?b[i].l:b[i].h;b[i]=I(end,end);++monotone;solve(b,dep+1);return;}
  Box mid=b;I128 err=0;int split=-1;I64 width=0;for(int i=0;i<5;++i){I64 m=b[i].l+(b[i].h-b[i].l)/2;mid[i]=I(m,m);I64 radius=std::max(m-b[i].l,b[i].h-m);err+=ce((I128)mag(r.ld[i])*radius);if(b[i].h-b[i].l>width){width=b[i].h-b[i].l;split=i;}}
  if(err<S){Eval vm=eval(mid,false);if(compare(vm,S-(I64)err)){++taylor;return;}}
  if(split<0||width<2)throw std::runtime_error("point unresolved");I64 m=mid[split].l;Box d=b;d[split].h=m;b[split].l=m;solve(d,dep+1);solve(b,dep+1);
 }
};
int main(int argc,char**argv){Box b;for(auto&i:b)i=I(0,S/2);for(auto c:cases){if(argc>1&&c.name!=argv[1])continue;Cert cert(c);cert.solve(b);std::cout<<c.name<<" target "<<c.target<<" exponent "<<c.L<<" nodes "<<cert.nodes<<" direct "<<cert.direct<<" monotone "<<cert.monotone<<" taylor "<<cert.taylor<<" depth "<<cert.depth<<" PASS"<<std::endl;}}
