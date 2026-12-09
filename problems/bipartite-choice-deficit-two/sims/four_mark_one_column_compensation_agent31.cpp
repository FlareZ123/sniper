#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using I=int64_t; using W=__int128_t;
constexpr I B=I(1)<<40;
I flo(W n,W d){assert(d>0);W q=n>=0?n/d:-((-n+d-1)/d);assert(q>std::numeric_limits<I>::min() && q<=std::numeric_limits<I>::max());return I(q);} I cei(W n,W d){return -flo(-n,d);}
struct R{I l,h;};
R rat(I n,I d=1){return{flo(W(n)*B,d),cei(W(n)*B,d)};}
R operator+(R a,R b){return{a.l+b.l,a.h+b.h};} R operator-(R a,R b){return{a.l-b.h,a.h-b.l};}
R operator*(R a,R b){W x[4]={W(a.l)*b.l,W(a.l)*b.h,W(a.h)*b.l,W(a.h)*b.h};return{flo(*std::min_element(x,x+4),B),cei(*std::max_element(x,x+4),B)};}
R operator/(R a,R b){assert(b.l>0); W n[2]={W(a.l)*B,W(a.h)*B};return{std::min(flo(n[0],b.l),flo(n[0],b.h)),std::max(cei(n[1],b.l),cei(n[1],b.h))};}
R pos(R a){return{std::max(I(0),a.l),std::max(I(0),a.h)};} R cap(R a,I lo,I hi){return{std::max(a.l,lo),std::min(a.h,hi)};}
R one=rat(1), L=rat(1024,343);
// Lower bound for q(a)=1/(1-a)-1/2-lambda*a on a closed interval.
// q is convex with derivative 1/(1-a)^2-lambda. Use endpoint if
// monotone throughout, otherwise the global bound q >= -3/100.
I qlo(R a){
 R h=rat(1,2),z{a.l,a.l},v{a.h,a.h};
 R bz=one-z,bv=one-v;
 if((one/(bv*bv)).h<=L.l) return (one/bv-h-L*v).l;
 if((one/(bz*bz)).l>=L.h) return (one/bz-h-L*z).l;
 return rat(-3,100).l;
}
I prodlo(I a,I b){assert(a>=0&&b>=0);return flo(W(a)*b,B);}
I ratio_lo(I num,I den){assert(num>=0&&den>0);return I(std::min<W>(W(B)*1024, W(num)*B/den));}
struct Box {std::array<R,5>a;int dep;};
bool cert(Box box,int center){auto &a=box.a;
 for(int k=0;k<2;k++){
  I sum=0;for(int i=0;i<4;i++)sum+=a[i].l;
  if(sum>B)return true;
  for(int i=0;i<4;i++)a[i].h=std::min(a[i].h,B-sum+a[i].l);
  for(int i=0;i<3;i++)a[i+1].h=std::min(a[i+1].h,a[i].h);
  for(int i=2;i>=0;i--)a[i].l=std::max(a[i].l,a[i+1].l);
  for(int i=0;i<4;i++)if(a[i].l>a[i].h)return true;
 }
 I q[4];for(int i=0;i<4;i++)q[i]=qlo(a[i]);
 I d=-q[0]-q[1];if(d<=0)return true;
 if(center==-1){
  // Inactivity of all cross (high-low) reserves on the dangerous-pair domain.
  I tmax=0;for(int i=0;i<4;i++)tmax+=a[i].h;tmax=std::min(tmax,B);
  for(int i=0;i<2;i++)for(int l=2;l<4;l++){
   int j=1-i,m=5-l;
   I G=B+ratio_lo(a[i].l,B-a[i].l)+ratio_lo(a[l].l,B-a[l].l);
   I rhs=cei(W(L.h)*tmax,B);rhs=cei(W(rhs)*(B-a[j].l),B);rhs=cei(W(rhs)*(B-a[m].l),B);
   if(G<rhs)return false;
  }
  return true;
 }
 I tlo=a[4].l,thi=a[4].h;
 I r[2],f[2];
 for(int i=0;i<2;i++){
  int j=1-i;
  I lo=i?B-thi:tlo,hi=i?B-tlo:thi;
  assert(hi>0&&lo<B);
  I beta=(q[j]+q[2]+q[3]>=B/2)?1:0;
  I k=std::min(ratio_lo(a[i].l,B-a[i].l),q[i]+B/2);
  I rr=ratio_lo(lo,B-lo);
  r[i]=k;
  for(int l=2;l<4;l++){
   I extra=beta&&l!=center?prodlo(prodlo(a[j].l,ratio_lo(a[l].l,B-a[l].l)),rr)/2:0;
   r[i]=std::min(r[i],q[i]+q[l]+extra);
  }
  r[i]=std::max(I(0),r[i]);
  I maxu=cei(W(hi)*(B-a[center].l),B);
  f[i]=std::max(I(0),ratio_lo(B-a[i].h,maxu)-B);
 }
 return prodlo(r[0],f[0])+prodlo(r[1],f[1])>=d;
}
bool replay(int center){
 Box start{{R{rat(29,100).l,rat(53,100).h},R{rat(29,100).l,rat(53,100).h},R{0,rat(1,3).h},R{0,B/4},R{0,B}},0};
 assert((rat(4)*L-(L+rat(47,100))*(L+rat(47,100))).l>0);
 for(R a:{rat(29,100),rat(53,100)}) assert((one/(one-a)-rat(1,2)-L*a).l>rat(3,100).h);
 assert((one/((one-rat(29,100))*(one-rat(29,100)))).h<L.l);
 assert((one/((one-rat(53,100))*(one-rat(53,100)))).l>L.h);
 std::vector<Box>todo{start};uint64_t nodes=0,leaves=0;int depth=0;
 while(!todo.empty()){
  auto b=todo.back();todo.pop_back();nodes++;depth=std::max(depth,b.dep);
  if(cert(b,center)){leaves++;continue;}
  int k=0;for(int j=1;j<(center==-1?4:5);j++)if(b.a[j].h-b.a[j].l>b.a[k].h-b.a[k].l)k=j;
  auto r=b.a[k];if(r.h-r.l<=1||b.dep>100){std::cerr<<"FAIL center="<<center<<" depth="<<b.dep<<"\n";for(auto a:b.a)std::cerr<<double(a.l)/B<<","<<double(a.h)/B<<" ";std::cerr<<"\n";return false;}
  I m=(r.l+r.h)/2;Box t=b;t.dep=b.dep+1;b.dep=t.dep;t.a[k].h=m;b.a[k].l=m;
  todo.push_back(b);todo.push_back(t);
  if(nodes%10000000==0)std::cerr<<"progress "<<nodes<<" depth="<<depth<<"\n";
 }
 std::cout<<"one-column case "<<center<<" PASS nodes="<<nodes<<" leaves="<<leaves<<" depth="<<depth<<"\n";
 return true;
}
int main(){return !(replay(-1)&&replay(2)&&replay(3));}
