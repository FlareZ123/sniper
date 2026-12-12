// Exact affine-interval comparison for two near-pure private sources, one carry each.
// Compile with assertions enabled. Use only signed integer arithmetic.
#include <algorithm>
#include <cassert>
#include <climits>
#include <iostream>
#include <numeric>
#include <vector>
#include <array>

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
};
struct H{int i,j,p;};
struct Grid{
 int K,L,A,B;F m,d;vector<F> S,T,Uhit,Vhit;
 Grid(int k,int l,int mod,int r):K(k),L(l),A(2*k-3),B(2*l-3),m(mod,r),d(2*mod,2*r){
  S.push_back(F());T.push_back(F());
  for(int i=1;i<=K;i++)S.emplace_back(mod*i/K,i*r/K-1);
  for(int i=1;i<=L;i++)T.emplace_back(mod*i/L,i*r/L-1);
  int gu=gcd(K,r),gv=gcd(L,r);
  for(int h=0;h<gu;h++)Uhit.emplace_back(mod-h*(mod/gu),r-2-h*(r/gu));
  for(int h=0;h<gv;h++)Vhit.emplace_back(mod-h*(mod/gv),r-2-h*(r/gv));
 }
 int g(F s,F t,int p,int i,int j,F x,F y,Interval&I)const{return i+j+p-I.ceilD(s+B*t-x+p*m)-I.ceilD(A*s+t-y+p*m);}
 int gs(F s, int j,int p,F x,F y,Interval&I)const{return g(s,T[j],p,I.floorD(2*K*s+4*K-1),j,x,y,I);}
 int gt(int i,F t,int p,F x,F y,Interval&I)const{return g(S[i],t,p,i,I.floorD(2*L*t+4*L-1),x,y,I);}
 int gc(int i,int j,int p,F x,F y,Interval&I)const{return g(S[i],T[j],p,i,j,x,y,I);}
 F rx(H h,Interval&I)const{return I.modD(d-1+S[h.i]+B*T[h.j]+h.p*m);}
 F ry(H h,Interval&I)const{return I.modD(d-1+A*S[h.i]+T[h.j]+h.p*m);}
 bool late(H hx,H hy,F x,F y,Interval&I)const{
  if(!I.ge(x-m+1)||!I.ge(d-2*(B+1)-x)||!I.ge(y-m+1)||!I.ge(d-2*(A+1)-y))return false;
  if(gc(hx.i,hx.j,hx.p,x,y,I)!=2||gc(hy.i,hy.j,hy.p,x,y,I)!=2)return false;
  if(gc(0,L,0,x,y,I)!=2||gc(K,0,0,x,y,I)!=2||gc(K,L,0,x,y,I)!=2||gs(m-2,L,1,x,y,I)!=2||gt(K,m-2,1,x,y,I)!=2||gc(K,L,1,x,y,I)!=3)return false;
  for(int i=0;i<=K;i++)for(int j=0;j<=L;j++)for(int p=0;p<2;p++){
   int bound=i==K&&j==L&&p==1?3:2;
   if(i==0&&!(j==L&&p==0))bound=1;
   if(j==0&&!(i==K&&p==0))bound=1;
   if(gc(i,j,p,x,y,I)>bound)return false;
  }
  for(size_t h=0;h<Uhit.size();h++)for(int j=0;j<=L;j++)for(int p=0;p<2;p++)if(gs(Uhit[h],j,p,x,y,I)>((h==0&&j==L&&p==1)?2:1))return false;
  for(size_t h=0;h<Vhit.size();h++)for(int i=0;i<=K;i++)for(int p=0;p<2;p++)if(gt(i,Vhit[h],p,x,y,I)>((h==0&&i==K&&p==1)?2:1))return false;
  return true;
 }
 F defect(F x,F y)const{return F(0,4*K+4*L-3)+x+y-d;}
};
// Constant-divisor floors on the chosen affine progression.
F fd(F x,ll d){assert(x.a%d==0);return F(x.a/d,fl(x.b,d));}
F cd(F x,ll d){return (-1)*fd((-1)*x,d);}
using V=array<F,6>;
F sum(V a){F s;for(F x:a)s=s+x;return s;}
V caps(F s,F t,const V&r,Interval&I){return {s-I.floorD(32*s+r[0]), F(0,I.ceilD(2*s-r[1])),t-I.floorD(10*t+r[2]),F(0,I.ceilD(2*t-r[3])),F(0,I.ceilD(s+7*t-r[4])),F(0,I.ceilD(29*s+t-r[5]))};}
void eq(F x){assert(x.a==0&&x.b==0);}
ll earlyRay(int r0){F m(2320,r0),d=2*m;ll start=-fl(r0-10000,2320);Interval I(d,start);
 F D=cd(29*fd(m,4)+fd(4*m,5)-8*m+30,29),s4=fd(m,4)+1-D,s1=fd(m,16)+1-D,t4=fd(4*m,5)-1;
 V r={32*D-1,2*s4-1,F(0,19),d-1,m+s1-8,m-2},q={2*m-D-32,F(0,2),m-6,F(),F(0,4),F(0,29)};
 F k=sum(q)+2,E=sum(r)-2*d+1;
 for(int i=0;i<6;i++){I.nonneg(r[i]);I.nonneg(d-1-r[i]);I.nonneg(q[i]);}I.nonneg(k-1);I.nonneg(4*m-6-k);
 array<pair<F,F>,6> W={{{2*m-D,m-1},{m+s4,t4},{F(),m-2},{m-D+1,F()},{s1,m-1},{F(),m-1}}};
 for(int i=0;i<6;i++){F s=W[i].first,t=W[i].second;I.nonneg(s);I.nonneg(t);V h={(-32)*s,2*s,(-10)*t,2*t,s+7*t,29*s+t};eq(I.modD(h[i]-r[i])-1);V c=caps(s,t,r,I);c[i]=c[i]-1;for(int z=0;z<6;z++)I.nonneg(q[z]-c[z]);I.nonneg(s+t-sum(c)-2);}
 vector<F>S={F(),s4},T={F()};for(int i=-1;i<=17;i++)S.push_back(cd(i*m+1,16)-D);for(int j=-1;j<=6;j++)T.push_back(cd(j*m-9,5));
 for(int h=0;h<2;h++)for(F s0:S){F s=s0+h*m;if(I.ge((-1)*s0-1)||I.ge(s0-m)||I.ge(s-2*m+D))continue;
  for(F t:T){if(I.ge((-1)*t-1)||I.ge(t-m))continue;V c=caps(s,t,r,I);bool fit=true;for(int z:{0,2,3,4,5})if(I.ge(c[z]-q[z]-1)){fit=false;break;}if(fit)I.nonneg(F(0,1)-s-t+sum(c));}
 }
 F x=I.modD(d-1+fd(15*m,16)-1+7*(fd(4*m,5)-1)+m),y=I.modD(d-1+29*(fd(14*m,16)-1)+fd(4*m,5)-1+m);
 I.nonneg(F(0,81)+x+y-d-E-1);assert(I.h==INF);return I.checks;
}
int main(){ll patterns=0,intervals=0,accepted=0,checks=0,lastFinite=0,earlyChecks=0;
 for(int r=0;r<80;r++){
  Grid Z(16,5,80,r);ll start=-fl(r-59,80);vector<H>hs;for(int i=1;i<=16;i++)for(int j=1;j<=5;j++)for(int p=0;p<2;p++)hs.push_back({i,j,p});
  for(H hx:hs)for(H hy:hs){patterns++;for(ll j=start;j<INF;){Interval I(Z.d,j);F x=Z.rx(hx,I),y=Z.ry(hy,I);bool ok=Z.late(hx,hy,x,y,I);intervals++;checks+=I.checks;
   if(ok){accepted++;assert(hx.i==15&&hx.j==4&&hx.p==1&&hy.i==14&&hy.j==4&&hy.p==1);F E=Z.defect(x,y);assert(E.a==57);cout<<"LATE "<<r<<" "<<j<<" "<<I.h<<" "<<E.a<<","<<E.b<<"\n";}
   if(I.h==INF)break;lastFinite=max(lastFinite,Z.m.at(I.h));j=I.h+1;
  }}
 }
 for(int r=0;r<2320;r++)earlyChecks+=earlyRay(r);
 cout<<"PASS patterns="<<patterns<<" intervals="<<intervals<<" accepted="<<accepted<<" quotient_checks="<<checks<<" last_finite_m="<<lastFinite<<" early_rays=2320 early_quotient_checks="<<earlyChecks<<"\n";
}
