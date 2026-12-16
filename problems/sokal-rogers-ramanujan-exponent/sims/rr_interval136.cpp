// Uniform negative-parameter RR root certificates, exact dyadic interval arithmetic.
// Compile: g++ -O3 -std=c++17 rr_interval.cpp -o rr_interval
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <string>
#include <vector>
using namespace std;
using Z=__int128_t; using N=int64_t;
constexpr N S=N(1)<<36;
N checked(Z x){assert(x>=numeric_limits<N>::min()&&x<=numeric_limits<N>::max());return N(x);}
N fl(Z n,Z d){assert(d>0);Z q=n/d; if(n%d<0)--q;return checked(q);}
N ce(Z n,Z d){assert(d>0);Z q=n/d; if(n%d>0)++q;return checked(q);}
struct I{
 N l,h;
 I():l(0),h(0){}
 I(N a,N b):l(a),h(b){assert(a<=b);}
 static I rat(N n,N d=1){return I(fl(Z(n)*S,d),ce(Z(n)*S,d));}
 bool pos()const{return l>0;} bool neg()const{return h<0;}
 bool zero()const{return l<=0&&0<=h;}
 N w()const{return h-l;}
};
I operator+(I a,I b){return I(checked(Z(a.l)+b.l),checked(Z(a.h)+b.h));}
I operator-(I a){return I(checked(-Z(a.h)),checked(-Z(a.l)));}
I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){array<Z,4> v={Z(a.l)*b.l,Z(a.l)*b.h,Z(a.h)*b.l,Z(a.h)*b.h};Z l=v[0],h=v[0];for(Z x:v){if(x<l)l=x;if(x>h)h=x;}return I(fl(l,S),ce(h,S));}
I operator/(I a,I b){assert(b.l>0||b.h<0);if(b.h<0)return -a/-b;return a*I(fl(Z(S)*S,b.h),ce(Z(S)*S,b.l));}
I sq(I a){Z x=Z(a.l)*a.l,y=Z(a.h)*a.h;return I(a.zero()?0:fl(min(x,y),S),ce(max(x,y),S));}
I powi(I a,int n){I v=I::rat(1);while(n){if(n&1)v=v*a;a=sq(a);n>>=1;}return v;}
struct C{I x,y;C():x(),y(){} C(I a,I b=I()):x(a),y(b){} }; 
C operator+(C a,C b){return C(a.x+b.x,a.y+b.y);}
C operator-(C a){return C(-a.x,-a.y);}
C operator-(C a,C b){return a+-b;}
C operator*(C a,C b){return C(a.x*b.x-a.y*b.y,a.x*b.y+a.y*b.x);}
C operator*(I a,C b){return C(a*b.x,a*b.y);}
C operator*(C a,I b){return b*a;}
I norm2(C z){return sq(z.x)+sq(z.y);}
bool avoid(C z,I e){return z.x.l>e.h||z.x.h<-e.h||z.y.l>e.h||z.y.h<-e.h;}
C arc(I s,int q,I r){ // s in [0,1], (1-s^2+2is)/(1+s^2), rotated
 I ss=sq(s),d=I::rat(1)+ss;
 C z(r*(I::rat(1)-ss)/d,r*(I::rat(2)*s)/d);
 for(int k=0;k<q;k++)z=C(-z.y,z.x);
 z.x=I(max(z.x.l,-r.h),min(z.x.h,r.h));z.y=I(max(z.y.l,-r.h),min(z.y.h,r.h));
 return z;
}
constexpr int J=7;
array<I,J+1> atpoint(N a){
 array<I,J+1> c;c[2]=I::rat(1);I A(a,a),t=I::rat(1)-A;
 for(int j=3;j<=J;j++){
  if(j%2){c[j]=c[j-1]*powi(t,j-1)*(I::rat(1)+A)/(I::rat(1)+powi(A,j));}
  else{I den=I::rat(1);for(int k=2;k<j;k+=2)den=den+powi(A,k);c[j]=c[j-1]*powi(t,j-2)/den;}
 }
 return c;
}
map<pair<N,N>,array<I,J+1>> cache;
const array<I,J+1>& coeff(I a){
 auto key=make_pair(a.l,a.h);auto it=cache.find(key);if(it!=cache.end())return it->second;
 auto l=atpoint(a.l),h=atpoint(a.h);array<I,J+1> v;
 for(int j=2;j<=J;j++)v[j]=I(h[j].l,l[j].h); // monotonic proved analytically
 return cache.emplace(key,v).first->second;
}
// All omitted terms and first derivatives have modulus <1/100000
// for |z|<=21/50, |u|<=9/5; separately verified rational majorants.
const I eps=I::rat(1,100000);
pair<C,C> eval(C z,C u,I a){
 auto &c=coeff(a);array<C,J+1> p;
 p[0]=z;p[1]=C(I::rat(-1));p[2]=C(I::rat(1));
 C ze(I::rat(1)),zp(I::rat(1));
 for(int j=3;j<=J;j++){zp=zp*z;ze=ze*zp;p[j]=((j%2)?-c[j]:c[j])*ze;}
 C v=p[J],d;for(int j=J-1;j>=0;j--){d=d*u+v;v=v*u+p[j];}
 return {v,d};
}
struct Box {array<I,4> b; int d=0;};
pair<Box,Box> split(Box b,int k){N m=b.b[k].l+b.b[k].w()/2;assert(m>b.b[k].l&&m<b.b[k].h);Box c=b;c.b[k].l=m;b.b[k].h=m;b.d++;c.d++;return {b,c};}
struct Stats{uint64_t nodes=0,leaves=0;int depth=0;};
template<class Test> Stats certify(vector<Box> q,array<int,4> weights,Test test,const char* label){
 Stats st;while(!q.empty()){
  Box b=q.back();q.pop_back();st.nodes++;st.depth=max(st.depth,b.d);
  bool small=true;for(int j=0;j<4;j++)if(weights[j]&&b.b[j].w()>S/2)small=false;
  if(small&&test(b)){st.leaves++;continue;}
  if(b.d>=100){cerr<<"UNRESOLVED "<<label<<" depth "<<b.d<<"\n";for(auto x:b.b)cerr<<double(x.l)/S<<","<<double(x.h)/S<<" ";cerr<<endl;abort();}
  int k=0;for(int j=1;j<4;j++)if(Z(b.b[j].w())*weights[j]>Z(b.b[k].w())*weights[k])k=j;
  assert(b.b[k].w()>1);auto [a,c]=split(b,k);q.push_back(a);q.push_back(c);
 }
 cout<<label<<": nodes="<<st.nodes<<" leaves="<<st.leaves<<" depth="<<st.depth<<endl;return st;
}
I unit(0,S),param(0,S/2),disk(-I::rat(9,5).h,I::rat(9,5).h),zeroiv(0,0);
const I urad=I::rat(9,5);
void separation(){
 I R=I::rat(21,50),r=urad;uint64_t nodes=0;
 for(int q=0;q<2;q++)for(int k=0;k<4;k++){
  vector<Box> bs={Box{{param,unit,unit,zeroiv}}};
  auto st=certify(bs,{4,3,7,0},[&](Box b){auto [a,s,t,w]=b.b;return avoid(eval(arc(s,q,R),arc(t,k,r),a).first,eps);},"separation quadrant");nodes+=st.nodes;
 }
 cout<<"separation total "<<nodes<<endl;
}
void collision(bool fixed){
 I R=fixed?I::rat(63,200):I::rat(21,50);uint64_t nodes=0;
 for(int q=0;q<(fixed?1:2);q++){
  vector<Box> bs={Box{{param,fixed?zeroiv:unit,disk,disk}}};
  auto st=certify(bs,{3,fixed?0:3,2,2},[&](Box b){auto [a,s,x,y]=b.b;C u(x,y);if(norm2(u).l>sq(urad).h)return true;C z=fixed?C(R):arc(s,q,R);auto [f,d]=eval(z,u,a);return avoid(f,eps)||avoid(d,eps);},fixed?"collision at .315":"collision boundary");nodes+=st.nodes;
 }
 cout<<"collision total "<<nodes<<endl;
}
void ray(){
 I sqrt3(I::rat(173205080756LL,100000000000LL).l,I::rat(173205080757LL,100000000000LL).h);
 assert(sq(I(sqrt3.l,sqrt3.l)).h<3*S&&sq(I(sqrt3.h,sqrt3.h)).l>3*S);
 // At very small v, divide Im F by v: -sqrt(3)/2 + O(v), nonzero.
 // For v<=1/4, |Im sum_{j>=2}|/v <= v/(1-.42*v) < .3 < sqrt(3)/2.
 I R=I::rat(21,50); vector<Box> bs={Box{{param,I(0,R.h),I(S/4,urad.h),zeroiv}}};
 certify(bs,{3,4,2,0},[&](Box b){auto [a,s,v,w]=b.b;return avoid(eval(C(s),C(v/I::rat(2),v*sqrt3/I::rat(2)),a).first,eps);},"ray pi/3");
}
void cut_bounds(){
 // On s in [.315,.325], every upper-half-plane inner root lies in
 // x in [1/2,4/5], y in [9/100,3/10]. Verify complement by interval cover.
 I l=I::rat(63,200),h=I::rat(13,40),xmin=I::rat(1,2),xmax=I::rat(4,5),ymin=I::rat(9,100),ymax=I::rat(3,10);
 vector<Box> bs={Box{{param,I(l.l,h.h),disk,I(0,urad.h)}}};
 certify(bs,{3,4,2,2},[&](Box b){auto [a,s,x,y]=b.b;C u(x,y);if(norm2(u).l>sq(urad).h)return true;if(x.l>=xmin.h&&x.h<=xmax.l&&y.l>=ymin.h&&y.h<=ymax.l)return true;return avoid(eval(C(s),u,a).first,eps);},"cut rectangle");
}
int main(int argc,char**argv){string a=argc>1?argv[1]:"all";if(a!="all"&&a!="sep"&&a!="coll"&&a!="ray"&&a!="cut"){cerr<<"unknown mode\n";return 2;}if(a=="sep"||a=="all")separation();if(a=="coll"||a=="all"){collision(false);collision(true);}if(a=="ray"||a=="all")ray();if(a=="cut"||a=="all")cut_bounds();}
