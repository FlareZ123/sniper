// Uniform finite affine proof for all maximal full-group leaders in the fixed-nine family.
#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;using ll=long long;
struct F { ll a,b; constexpr F(ll a_=0,ll b_=0):a(a_),b(b_){} ll at(ll j)const{return a*j+b;} };
F operator+(F x,F y){return F(x.a+y.a,x.b+y.b);}F operator-(F x,F y){return F(x.a-y.a,x.b-y.b);}F operator*(ll k,F x){return F(k*x.a,k*x.b);}F operator+(F x,ll y){return x+F(0,y);}F operator-(F x,ll y){return x-F(0,y);}
ll fl(ll x,ll d){assert(d>0);ll q=x/d,r=x%d;return q-(r<0);}
constexpr ll INF=LLONG_MAX;
F M(12,11),D(24,22),TARGET(82,77);
struct Interval {
 ll l,h; ll calls=0;
 Interval(ll l_):l(l_),h(INF){}
 void nonneg(F x){assert(x.at(l)>=0);if(x.a<0)h=min(h,fl(x.b,-x.a));assert(h>=l);}
 ll floorD(F x){calls++;ll k=fl(x.at(l),D.at(l));nonneg(x-k*D);nonneg((k+1)*D-x-1);return k;}
 F modD(F x){return x-floorD(x)*D;}
 bool geAll(F x){if(x.at(l)<0)return false;if(x.a<0){if(h==INF)return false;return x.at(h)>=0;}return true;}
};
// At underflow slots, source residual belongs to [0,2K-1].
vector<F> slots(int K,int b){vector<F> z;assert(24%(2*K)==0);for(int l=0;l<K;l++)z.emplace_back(24*l/(2*K),fl(b+22*l,2*K));return z;}
F sourceHit(int K,int b){for(int l=0;l<K;l++)if((b+1+22*l)%(2*K)==0){assert(24*l%(2*K)==0);return F(24*l/(2*K),(b+1+22*l)/(2*K));}assert(false);return F();}
struct Pattern {int ub,vb;vector<int> U,V,Ufree,Vfree;vector<F> s,t,sp,tp;F uhit,vhit;array<F,7> priv;};
Pattern make(int ub,int vb,int i,int j,int k){
 Pattern a;a.ub=ub;a.vb=vb;a.U={0,i,j};a.V={0,k};a.s=slots(6,ub);a.t=slots(4,vb);a.uhit=sourceHit(6,ub);a.vhit=sourceHit(4,vb);
 for(int l=0;l<6;l++)if(find(a.U.begin(),a.U.end(),l)==a.U.end()){a.Ufree.push_back(l);a.sp.push_back(a.s[l]);}
 for(int l=0;l<4;l++)if(find(a.V.begin(),a.V.end(),l)==a.V.end()){a.Vfree.push_back(l);a.tp.push_back(a.t[l]);}
 a.sp.push_back(M-1);a.tp.push_back(M-1);
 a.priv={F(0,ub),D-1-2*a.s[0],D-1-2*a.s[i],D-1-2*a.s[j],F(0,vb),D-1-2*a.t[0],D-1-2*a.t[k]};return a;
}
struct Solver {const Pattern&a;Interval &I;F b8,b9;ll evals=0;
 int qu(F s){ // Private signed floor sum, monotone nonincreasing, using exact comparisons.
  int z=0;for(int l:a.Ufree){F dif=s-a.s[l]-1;if(dif.at(I.l)>=0){I.nonneg(dif);z--;}else I.nonneg(F(0,-1)-dif);}return z;}
 int qv(F t){int z=0;for(int l:a.Vfree){F dif=t-a.t[l]-1;if(dif.at(I.l)>=0){I.nonneg(dif);z--;}else I.nonneg(F(0,-1)-dif);}return z;}
 int gain(F s,F t,int p){evals++;return qu(s)+qv(t)+I.floorD(b8+s+3*t+p*M)+I.floorD(b9+5*s+t+p*M)-p;}
 int maxall(){int z=-100;for(auto s:a.sp)for(auto t:a.tp)for(int p=0;p<2;p++)z=max(z,gain(s,t,p));return z;}
 int maxU(F s){int z=-100;for(auto t:a.tp)for(int p=0;p<2;p++)z=max(z,gain(s,t,p));return z;}
 int maxV(F t){int z=-100;for(auto s:a.sp)for(int p=0;p<2;p++)z=max(z,gain(s,t,p));return z;}
 F mass(int gain){F sum=b8+b9;for(auto f:a.priv)sum=sum+f;return sum-gain*D;}
};
struct H {F s,t;int p;};
ll intervals=0,valid=0,patterns=0,checks=0,maxfinite=0;bool sharp=false;
void verify(const Pattern&a,const H&h1,const H&h2){
 patterns++;
 for(ll j=5;j<INF;){
  Interval I(j);F b8=I.modD(D-1-h1.s-3*h1.t-h1.p*M),b9=I.modD(D-1-5*h2.s-h2.t-h2.p*M);
  Solver Z{a,I,b8,b9};int G=Z.maxall();bool ok=Z.gain(h1.s,h1.t,h1.p)==G && Z.gain(h2.s,h2.t,h2.p)==G;
  if(ok){ // all private labels must have a minimum-layer hit
   ok=Z.maxU(a.uhit)==G && Z.maxV(a.vhit)==G;
   if(ok)for(int l:a.U)if(Z.maxU(a.s[l])!=G){ok=false;break;}
   if(ok)for(int l:a.V)if(Z.maxV(a.t[l])!=G){ok=false;break;}
  }
  intervals++;checks+=I.calls;
  if(ok){valid++;F mass=Z.mass(G);if(!I.geAll(mass-TARGET)){cerr<<"LOWER FAIL interval "<<j<<" "<<I.h<<" mass "<<mass.a<<" "<<mass.b<<" pattern "<<a.ub<<" "<<a.vb<<"\n";exit(2);}if(I.h==INF&&mass.a==TARGET.a&&mass.b==TARGET.b)sharp=true;}
  if(I.h==INF)break;
  maxfinite=max(maxfinite,I.h);j=I.h+1;
 }
}
int main(){
 for(int ub=1;ub<=11;ub+=2)for(int vb=1;vb<=7;vb+=2)for(int i=1;i<6;i++)for(int j=i+1;j<6;j++)for(int k=1;k<4;k++){
  auto a=make(ub,vb,i,j,k);vector<H> hs;for(int l:a.Ufree)for(int h:a.Vfree)for(int p=0;p<2;p++)hs.push_back({a.s[l],a.t[h],p});assert(hs.size()==12);
  for(const auto&h1:hs)for(const auto&h2:hs)verify(a,h1,h2);
 }
 // Explicit upper construction: chosen slots U=(0,2,4), V=(0,1).
 auto a=make(3,1,2,4,1);
 for(ll j=5;j<INF;){
  Interval I(j);H h1{a.s[5],a.t[2],0},h2{a.s[1],a.t[2],1};
  F b8=I.modD(D-1-h1.s-3*h1.t-h1.p*M),b9=I.modD(D-1-5*h2.s-h2.t-h2.p*M);
  assert(b8.a==20&&b8.b==19&&b9.a==20&&b9.b==17);
  Solver Z{a,I,b8,b9};int G=Z.maxall();assert(G==2);
  assert(Z.gain(h1.s,h1.t,h1.p)==G&&Z.gain(h2.s,h2.t,h2.p)==G);
  assert(Z.maxU(a.uhit)==G&&Z.maxV(a.vhit)==G);
  for(int l:a.U)assert(Z.maxU(a.s[l])==G);
  for(int l:a.V)assert(Z.maxV(a.t[l])==G);
  F mass=Z.mass(G);assert(mass.a==TARGET.a&&mass.b==TARGET.b);
  if(I.h==INF)break;
  j=I.h+1;
 }
 assert(sharp);
 cout<<"PASS patterns="<<patterns<<" affine_intervals="<<intervals<<" feasible_maximal_intervals="<<valid<<" affine_floor_checks="<<checks<<" last_finite_endpoint="<<maxfinite<<" sharp_ray="<<sharp<<"\n";
}
