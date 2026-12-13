// Rigorous fixed-point enclosure for the scalar C5 formula (Agent 36).
// Every arithmetic operation in the certificate uses integer outward rounding.
// The only floating operations are diagnostic decimal printing.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <iomanip>
#include <limits>
#include <map>
#include <vector>
using Z=std::int64_t;
using W=__int128_t;
constexpr Z S=Z(1)<<52;
constexpr int H=8, N=9, T=24;
struct I { Z lo,hi; };
Z narrow(W x){assert(x>=std::numeric_limits<Z>::min()&&x<=std::numeric_limits<Z>::max());return Z(x);}
Z fl(W x,W q){assert(q>0);return narrow(x/q-(x<0&&x%q!=0));}
Z ce(W x,W q){assert(q>0);return narrow(x/q+(x>0&&x%q!=0));}
I pt(Z x){return{x,x};}
I add(I a,I b){return{narrow(W(a.lo)+b.lo),narrow(W(a.hi)+b.hi)};}
I neg(I a){return{narrow(-W(a.hi)),narrow(-W(a.lo))};}
I sub(I a,I b){return add(a,neg(b));}
I mul(I a,I b){W p[4]={W(a.lo)*b.lo,W(a.lo)*b.hi,W(a.hi)*b.lo,W(a.hi)*b.hi};auto [l,h]=std::minmax_element(p,p+4);return{fl(*l,S),ce(*h,S)};}
I di(I a,Z q){return{fl(a.lo,q),ce(a.hi,q)};}
I divpos(I a,I b){assert(a.lo>=0&&b.lo>0);return{fl(W(a.lo)*S,b.hi),ce(W(a.hi)*S,b.lo)};}
using X=std::array<I,5>; // u, -c, r, v, J; J'=u*v.
using P=std::array<I,N+2>;
using Coeff=std::array<P,5>;
I conv(const P& a,const P& b,int n){I z=pt(0);for(int j=0;j<=n;++j)z=add(z,mul(a[j],b[n-j]));return z;}
Coeff coeff(X x,int n){Coeff p{};P uy{};for(int j=0;j<5;++j)p[j][0]=x[j];
 for(int j=0;j<n;++j){uy[j]=conv(p[0],p[1],j);p[0][j+1]=di(uy[j],j+1);p[1][j+1]=di(neg(conv(uy,p[2],j)),j+1);p[2][j+1]=di(sub(conv(p[2],p[2],j),p[2][j]),j+1);p[3][j+1]=di(neg(p[3][j]),j+1);p[4][j+1]=di(conv(p[0],p[3],j),j+1);}
 return p;
}
X point_step(const std::array<Z,5>& z){X x{},box{};for(int i=0;i<5;++i)x[i]=pt(z[i]);
 for(int i:{0,2,3})box[i]={fl(W(z[i])*(H-1),H),z[i]};
 box[1]={z[1],ce(W(z[1])*(H-1),H)};
 box[4]={z[4],add(x[4],di(mul(x[0],x[3]),H)).hi};
 auto p=coeff(x,N), q=coeff(box,N+1);X result{};
 Z hpow=1;for(int j=0;j<N+1;++j)hpow*=H;
 for(int i=0;i<5;++i){I w=p[i][N];for(int j=N-1;j>=0;--j)w=add(p[i][j],di(w,H));result[i]=add(w,di(q[i][N+1],hpow));}
 return result;
}
struct Result{I L,c;};
Result evaluate(Z k){assert(0<=k&&k<=S);if(k==S)return{pt(0),pt(S)};
 std::array<Z,5> low={S-k,-S,S-k,S-k,0},high=low;
 for(int step=0;step<T*H;++step){auto a=point_step(low),b=point_step(high);for(int i=0;i<5;++i){low[i]=a[i].lo;high[i]=b[i].hi;}
  for(int i:{0,2,3,4}){low[i]=std::max<Z>(0,low[i]);high[i]=std::min<Z>(S,high[i]);}
  low[1]=std::max<Z>(-S,low[1]);high[1]=std::min<Z>(0,high[1]);
  for(int i=0;i<5;++i)assert(low[i]<=high[i]);
 }
 I u{low[0],high[0]},c{-high[1],-low[1]},r{low[2],high[2]},v{low[3],high[3]},J{low[4],high[4]};
 I L=sub(mul(pt(S-k),pt(S-k)),{J.lo,add(J,mul(u,v)).hi});L.lo=std::max<Z>(0,L.lo);
 I cinf{0,c.hi};if(k==0)cinf=pt(0);else if(r.hi<S){I tail=divpos(mul(mul(c,u),r),sub(pt(S),r));cinf.lo=std::max<Z>(0,sub(c,tail).lo);}
 assert(L.lo<=L.hi&&cinf.lo<=cinf.hi);return{L,cinf};
}
std::map<Z,Result> cache;
const Result& ev(Z k){auto it=cache.find(k);if(it!=cache.end())return it->second;auto r=evaluate(k);return cache.emplace(k,r).first->second;}
I rateR(Z k){const auto& a=ev(k);return add(a.L,di(mul(pt(k),a.c),2));}
bool greater_rational(Z x,Z p,Z q){return W(x)*q>W(p)*S;}
bool less_rational(Z x,Z p,Z q){return W(x)*q<W(p)*S;}
int main(){
 Z sample=fl(W(3781)*S,10000);I r=rateR(sample);
 std::cout<<std::setprecision(16)<<"sample k "<<double(sample)/S<<" R in ["<<double(r.lo)/S<<", "<<double(r.hi)/S<<"]\n"<<std::flush;
 assert(less_rational(r.hi,325752,1000000));
 struct Range{Z a,b;int dep;};std::vector<Range> todo{{0,S,0}};long pruned=0;int maxdepth=0;Z minlower=S;
 while(!todo.empty()){auto [a,b,dep]=todo.back();todo.pop_back();maxdepth=std::max(maxdepth,dep);
  Z lower=add(ev(b).L,di(mul(pt(a),ev(a).c),2)).lo;
  if(greater_rational(lower,325750,1000000)){++pruned;minlower=std::min(minlower,lower);continue;}
  assert(dep<35&&b-a>=2);Z m=(a+b)/2;todo.push_back({m,b,dep+1});todo.push_back({a,m,dep+1});
  if(cache.size()%1000==0)std::cerr<<"cache "<<cache.size()<<" pending "<<todo.size()<<" depth "<<maxdepth<<"\n";
 }
 std::cout<<"certified cells "<<pruned<<", parameter evaluations "<<cache.size()<<", maxdepth "<<maxdepth<<"\n";
 std::cout<<"all R > 325750/1000000; sample R < 325752/1000000\n";
 std::cout<<"least leaf lower "<<double(minlower)/S<<"; C5 in ("<<1000000.0/325752<<", "<<1000000.0/325750<<")\n";
}
