// Exact all-parameter endpoint comparison for the nine-variable near-pure family.
// Compile without -DNDEBUG. Every branch is constant on a certified affine interval.
#include <algorithm>
#include <cassert>
#include <climits>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using ll=long long;
struct F { ll a,b; constexpr F(ll a_=0,ll b_=0):a(a_),b(b_){} ll at(ll j)const{return a*j+b;} };
F operator+(F x,F y){return F(x.a+y.a,x.b+y.b);}F operator-(F x,F y){return F(x.a-y.a,x.b-y.b);}F operator*(ll k,F x){return F(k*x.a,k*x.b);}F operator+(F x,ll y){return x+F(0,y);}F operator-(F x,ll y){return x-F(0,y);}
ll fl(ll x,ll d){assert(d>0);ll q=x/d,r=x%d;return q-(r<0);}
constexpr ll INF=LLONG_MAX;
struct Interval {
 F d;ll l,h=INF,checks=0;
 Interval(F d_,ll l_):d(d_),l(l_){}
 void nonneg(F x){assert(x.at(l)>=0);if(x.a<0)h=min(h,fl(x.b,-x.a));assert(h>=l);}
 bool ge(F x){if(x.at(l)>=0){nonneg(x);return true;}nonneg(F(0,-1)-x);return false;}
 ll floorD(F x){checks++;ll q=fl(x.at(l),d.at(l));nonneg(x-q*d);nonneg((q+1)*d-x-1);return q;}
 ll ceilD(F x){return -floorD((-1)*x);}
 F modD(F x){return x-floorD(x)*d;}
 bool geAll(F x){return x.at(l)>=0&&(x.a>=0||(h!=INF&&x.at(h)>=0));}
};
struct H{F s,t;int p;};
struct Private {
 int K;F m,d;vector<int> chosen;vector<F> slots,free,lower,hits;F mass;
 Private(int k,int r,vector<int> c):K(k),m(12,r),d(24,2*r),chosen(c){
  assert(12%K==0);slots.emplace_back(0,0);mass=d+4*K-2;lower.emplace_back(0,0);
  for(int i=1;i<=K;i++){F x(12*i/K,i*r/K-1);slots.push_back(x);if(find(c.begin(),c.end(),i)==c.end()){free.push_back(x);lower.push_back(x);}else mass=mass+2*x-1;}
  int g=gcd(K,r);for(int h=0;h<g;h++)hits.emplace_back(12-h*(12/g),r-2-h*(r/g));
 }
 int gain(F s,Interval&I)const{int z=0;for(F x:free)z+=I.ge(s-x);return z;}
};
struct Grid{
 const Private&u;const Private&v;Interval&I;F b8,b9;
 int g(F s,F t,int p){return u.gain(s,I)+v.gain(t,I)-I.ceilD(s+3*t-b8+p*u.m)-I.ceilD(5*s+t-b9+p*u.m)+p;}
 int maxU(F s,int p){int z=-100;for(F t:v.lower)z=max(z,g(s,t,p));return z;}
 int maxV(F t,int p){int z=-100;for(F s:u.lower)z=max(z,g(s,t,p));return z;}
};
ll intervals=0,patterns=0,accepted=0,checks=0,lastFinite=0,earlyIntervals=0,earlyChecks=0;
// Exact necessary conditions from the imported endpoint theorem. Shared source phases
// are normalized by a gain-two hit; no need to assume any sufficiency for this filter.
bool late(Grid&Z,const H&h8,const H&h9){auto&u=Z.u;auto&v=Z.v;auto&I=Z.I;F m=u.m;
 if(!I.ge(Z.b8-m+1)||!I.ge(2*m-8-Z.b8)||!I.ge(Z.b9-m+1)||!I.ge(2*m-12-Z.b9))return false;
 if(Z.g(h8.s,h8.t,h8.p)!=2||Z.g(h9.s,h9.t,h9.p)!=2)return false;
 if(Z.g(F(),m-1,0)!=2||Z.g(m-1,F(),0)!=2||Z.g(m-1,m-1,0)!=2||Z.g(m-2,m-1,1)!=2||Z.g(m-1,m-2,1)!=2||Z.g(m-1,m-1,1)!=3)return false;
 for(size_t i=0;i<u.lower.size();i++)for(size_t j=0;j<v.lower.size();j++)for(int p=0;p<2;p++){
  bool ilast=i+1==u.lower.size(),jlast=j+1==v.lower.size();int bound=ilast&&jlast&&p==1?3:2;
  if(i==0&&!(jlast&&p==0))bound=1;
  if(j==0&&!(ilast&&p==0))bound=1;
  if(Z.g(u.lower[i],v.lower[j],p)>bound)return false;
 }
 for(size_t h=0;h<u.hits.size();h++)for(size_t j=0;j<v.lower.size();j++)for(int p=0;p<2;p++)if(Z.g(u.hits[h],v.lower[j],p)>((h==0&&j+1==v.lower.size()&&p==1)?2:1))return false;
 for(size_t h=0;h<v.hits.size();h++)for(size_t i=0;i<u.lower.size();i++)for(int p=0;p<2;p++)if(Z.g(u.lower[i],v.hits[h],p)>((h==0&&i+1==u.lower.size()&&p==1)?2:1))return false;
 for(int l:u.chosen)if(max(Z.maxU(u.slots[l],0),Z.maxU(u.slots[l],1))!=2)return false;
 for(int l:v.chosen)if(max(Z.maxV(v.slots[l],0),Z.maxV(v.slots[l],1))!=2)return false;
 return true;
}
ll firstj(int r,int threshold){return -fl(r-threshold,12);}
int oldConstant(int r){switch(r){case 1:return 12;case 5:return 30;case 7:return 40;case 11:return 58;default:assert(false);return 0;}}
int newConstant(int r){switch(r){case 1:return 16;case 5:return 31;case 7:return 38;case 11:return 53;default:assert(false);return 0;}}
void testLate(int r,const Private&u,const Private&v,const H&h8,const H&h9){patterns++;for(ll j=firstj(r,13);j<INF;){
 Interval I(u.d,j);F b8=I.modD(u.d-1+h8.s+3*h8.t+h8.p*u.m),b9=I.modD(u.d-1+5*h9.s+h9.t+h9.p*u.m);Grid Z{u,v,I,b8,b9};bool ok=late(Z,h8,h9);intervals++;checks+=I.checks;
 if(ok){accepted++;assert(gcd(r,6)==1);assert(u.m.at(j)>=49);assert(u.chosen==vector<int>({3,5})&&v.chosen==vector<int>({3}));
  F E=u.mass+v.mass+b8+b9-3*u.d+1;
  assert(E.a==54&&E.b==oldConstant(r));assert(I.geAll(E-F(45,newConstant(r))-1));
 }
 if(I.h==INF)break;
 lastFinite=max(lastFinite,12*I.h+r);j=I.h+1;
 }}
// Explicit earlier actual socle. The source phases are the old fixed source phases;
// two ordinary units move to source slots 2,3 and 1, and shared phases are exchanged.
void early(int r){Private u(6,r,{2,3}),v(4,r,{1});F m=u.m,d=u.d;for(ll j=firstj(r,49);j<INF;){
 Interval I(d,j);F b8=I.modD(d-1+u.slots[5]+3*v.slots[4]),b9=I.modD(d-1+5*u.slots[6]+v.slots[3]);Grid Z{u,v,I,b8,b9};
 for(F s:u.lower)for(F t:v.lower)assert(Z.g(s,t,0)<=2);
 assert(Z.g(m-1,m-1,0)==2);assert(Z.g(u.slots[5],v.slots[4],0)==2);assert(Z.g(u.slots[6],v.slots[3],0)==2);
 assert(Z.maxU(F(),0)==2&&Z.maxV(F(),0)==2);assert(Z.maxU(m-2,0)==2&&Z.maxV(m-2,0)==2);
 for(int l:u.chosen)assert(Z.maxU(u.slots[l],0)==2);
 for(int l:v.chosen)assert(Z.maxV(v.slots[l],0)==2);
 // Both source exponents give a hard count bound m-1 even under augmentation.
 assert(I.ge(23-F(0,12))&&I.ge(d-2-23)&&I.ge(15-F(0,8))&&I.ge(d-2-15));
 assert(I.ceilD(4*(m-1)-b8)==2&&I.ceilD(6*(m-1)-b9)==3);
 F E=u.mass+v.mass+b8+b9-3*d+1;assert(E.a==45&&E.b==newConstant(r));
 earlyIntervals++;earlyChecks+=I.checks;if(I.h==INF)break;
 j=I.h+1;
 }}
int main(){for(int r=0;r<12;r++){
 for(int i=1;i<6;i++)for(int k=i+1;k<6;k++)for(int h=1;h<4;h++){
  Private u(6,r,{i,k}),v(4,r,{h});vector<H>hs;for(F s:u.free)for(F t:v.free)for(int p=0;p<2;p++)hs.push_back({s,t,p});assert(hs.size()==24);
  for(auto h8:hs)for(auto h9:hs)testLate(r,u,v,h8,h9);
 }
 if(gcd(r,6)==1)early(r);
 }
 cout<<"PASS patterns="<<patterns<<" intervals="<<intervals<<" accepted="<<accepted<<" quotient_checks="<<checks<<" last_finite_m="<<lastFinite<<" early_intervals="<<earlyIntervals<<" early_quotient_checks="<<earlyChecks<<"\n";
}
