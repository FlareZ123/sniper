// Independent exact negative-q geometry certificate, Agent 139.
// g++ -O3 -std=c++17 geometry139.cpp -o geometry139
// All decisions are checked integer interval inequalities; assertions required.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <vector>
using N=int64_t; using W=__int128_t;
constexpr N S=N(1)<<36;
N narrow(W x){assert(x>=INT64_MIN && x<=INT64_MAX);return N(x);}
N lower(W a,W b){assert(b>0);return narrow(a/b-(a%b<0));}
N upper(W a,W b){assert(b>0);return narrow(a/b+(a%b>0));}
struct I {N l=0,h=0; I()=default; I(N a,N b):l(a),h(b){assert(a<=b);}
 static I Q(N a,N b=1){return {lower(W(a)*S,b),upper(W(a)*S,b)};}
 N width() const{return narrow(W(h)-l);} N mid() const{return l+width()/2;}
 bool excludes(I e)const{return l>e.h||h<-e.h;}};
I operator+(I a,I b){return {narrow(W(a.l)+b.l),narrow(W(a.h)+b.h)};}
I operator-(I a){return {narrow(-W(a.h)),narrow(-W(a.l))};}
I operator-(I a,I b){return a+(-b);}
I operator*(I a,I b){std::array<W,4> v{W(a.l)*b.l,W(a.l)*b.h,W(a.h)*b.l,W(a.h)*b.h};return {lower(*std::min_element(v.begin(),v.end()),S),upper(*std::max_element(v.begin(),v.end()),S)};}
I inv(I a){assert(a.l>0);return {lower(W(S)*S,a.h),upper(W(S)*S,a.l)};}
I sq(I a){W l=W(a.l)*a.l,h=W(a.h)*a.h;return {a.l<=0&&a.h>=0?0:lower(std::min(l,h),S),upper(std::max(l,h),S)};}
I pow(I a,int n){I v=I::Q(1);for(int k=0;k<n;k++)v=v*a;return v;}
I center(I a){return {a.mid(),a.mid()};}
struct C{I x,y; C(I x_=I(),I y_=I()):x(x_),y(y_){} };
C operator+(C a,C b){return {a.x+b.x,a.y+b.y};}
C operator-(C a){return {-a.x,-a.y};}
C operator-(C a,C b){return a+(-b);}
C operator*(C a,C b){return {a.x*b.x-a.y*b.y,a.x*b.y+a.y*b.x};}
C operator*(I a,C b){return {a*b.x,a*b.y};}
C operator*(C a,I b){return b*a;}
I norm2(C a){return sq(a.x)+sq(a.y);}
C center(C a){return {center(a.x),center(a.y)};}
const I eps=I::Q(1,100000),r=I::Q(9,5),r2=I::Q(81,25);
bool excludes(C a){return a.x.excludes(eps)||a.y.excludes(eps);}
// Monotonicity of the first-quadrant rational arc lets us bound each component
// by its exact rational endpoint values, not by interval dependency estimates.
I arcComponent(I t,N rn,N rd,bool sine){
 auto v=[&](N p,bool ceil){W s2=W(S)*S,p2=W(p)*p;W num=W(rn)*S*(sine?2*W(p)*S:s2-p2),den=W(rd)*(s2+p2);return ceil?upper(num,den):lower(num,den);};
 return sine?I(v(t.l,false),v(t.h,true)):I(v(t.h,false),v(t.l,true));}
C arc(I t,int quadrant,N rn,N rd){C u(arcComponent(t,rn,rd,false),arcComponent(t,rn,rd,true));while(quadrant--)u=C(-u.y,u.x);return u;}
// Parameter x=a/(1-a), 0<=x<=1. D_j is a positive polynomial, so
// interval evaluation on x>=0 encloses endpoints and all intermediate values.
constexpr int J=7;
using Coeff=std::array<I,J+1>;
Coeff coef(I x){Coeff c{};c[2]=I::Q(1);I A=I::Q(1)+x,den=I::Q(1);for(int j=3;j<=J;j++){
 I d;for(int k=0;k<j/2;k++)d=d+pow(x,2*k)*pow(A,j-2-2*k);
 if(j%2)d=d+pow(x,j-1);den=den*d;c[j]=inv(den);}
 return c;}
std::map<std::pair<N,N>,Coeff> cache;
const Coeff& cached(I x){auto key=std::make_pair(x.l,x.h);auto it=cache.find(key);if(it!=cache.end())return it->second;return cache.emplace(key,coef(x)).first->second;}
// Exact polynomial and first u derivative, using explicit powers rather
// than the author's Horner recurrence. Only j=0..7 are used.
struct Eval{C f,du,dz,duu,duz;};
Eval eval(C z,C u,const Coeff& c,bool derivatives){
 std::array<C,16> zp;std::array<C,J+1> up;zp[0]=up[0]=C(I::Q(1));for(int i=1;i<=15;i++)zp[i]=zp[i-1]*z;for(int i=1;i<=J;i++)up[i]=up[i-1]*u;
 Eval e{z-u+up[2],C(I::Q(-1))+I::Q(2)*u,C(I::Q(1)),C(I::Q(2)),C()};
 for(int j=3;j<=J;j++) {int k=(j-1)*(j-2)/2;I a=(j%2)?-c[j]:c[j];C b=a*zp[k];
  e.f=e.f+b*up[j];e.du=e.du+(I::Q(j)*b)*up[j-1];
  if(derivatives){C d=(a*I::Q(k))*zp[k-1];e.dz=e.dz+d*up[j];e.duu=e.duu+(I::Q(j*(j-1))*b)*up[j-2];e.duz=e.duz+(I::Q(j)*d)*up[j-1];}
 }
 return e;}
bool reject(C z,C u,I a,bool collision){const auto& c=cached(a);auto e=eval(z,u,c,true);
 if(excludes(e.f)||(collision&&excludes(e.du)))return true;
 // Centered mean-value evaluation on the convex rectangles. Coefficients
 // range over the full parameter interval even in the center evaluation.
 C z0=center(z),u0=center(u);auto m=eval(z0,u0,c,false);
 C dz=z-z0,du=u-u0;
 if(excludes(m.f+e.dz*dz+e.du*du))return true;
 return collision&&excludes(m.du+e.duz*dz+e.duu*du);}
struct Box {std::array<I,4> v;int depth=0;};
using A=std::array<int,4>;
template<class P> void cover(Box b,A w,P p,const char* label){std::vector<Box> todo{b};uint64_t nodes=0,leaves=0;int depth=0;while(!todo.empty()){
 b=todo.back();todo.pop_back();nodes++;depth=std::max(depth,b.depth);
 // Avoid overly broad arithmetic before subdivision.
 bool small=true;for(int k=0;k<4;k++)if(w[k]&&b.v[k].width()>S/2)small=false;
 if(small&&p(b)){leaves++;continue;}
 if(b.depth>=100){std::cerr<<"UNRESOLVED "<<label<<"\n";for(auto t:b.v)std::cerr<<t.l<<","<<t.h<<" ";std::cerr<<"\n";std::abort();}
 int k=0;for(int j=1;j<4;j++)if(W(w[j])*b.v[j].width()>W(w[k])*b.v[k].width())k=j;
 N m=b.v[k].mid();assert(b.v[k].l<m&&m<b.v[k].h);Box c=b;c.depth++;b.depth++;c.v[k].l=m;b.v[k].h=m;todo.push_back(c);todo.push_back(b);
 }std::cout<<label<<" nodes="<<nodes<<" leaves="<<leaves<<" depth="<<depth<<std::endl;}
const I unit(0,S),disk(-r.h,r.h),upperdisk(0,r.h),zero;
int main(){
 for(int q=0;q<2;q++)for(int k=0;k<4;k++)cover({{unit,unit,unit,zero}},{2,3,7,0},[&](Box b){return reject(arc(b.v[1],q,21,50),arc(b.v[2],k,9,5),b.v[0],false);},"torus");
 for(int q=0;q<2;q++)cover({{unit,unit,disk,disk}},{2,3,2,2},[&](Box b){C u(b.v[2],b.v[3]);if(norm2(u).l>r2.h)return true;return reject(arc(b.v[1],q,21,50),u,b.v[0],true);},"boundary collision");
 cover({{unit,zero,disk,upperdisk}},{2,0,2,2},[&](Box b){C u(b.v[2],b.v[3]);if(norm2(u).l>r2.h)return true;return reject(C(I::Q(63,200)),u,b.v[0],true);},"fixed collision");
 I s3(I::Q(173205080756LL,100000000000LL).l,I::Q(173205080757LL,100000000000LL).h);assert(sq(I(s3.l,s3.l)).h<3*S&&sq(I(s3.h,s3.h)).l>3*S);
 cover({{unit,I(0,I::Q(21,50).h),I(S/4,r.h),zero}},{2,4,2,0},[&](Box b){return reject(C(b.v[1]),C(I::Q(1,2)*b.v[2],I::Q(1,2)*s3*b.v[2]),b.v[0],false);},"ray");
 cover({{unit,I(I::Q(63,200).l,I::Q(13,40).h),disk,upperdisk}},{2,4,2,2},[&](Box b){I x=b.v[2],y=b.v[3];C u(x,y);if(norm2(u).l>r2.h)return true;if(x.l>=I::Q(1,2).h&&x.h<=I::Q(4,5).l&&y.l>=I::Q(9,100).h&&y.h<=I::Q(3,10).l)return true;return reject(C(b.v[1]),u,b.v[0],false);},"cut rectangle");
 std::cout<<"PASS independent geometry\n";
}
