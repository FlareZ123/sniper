// Exact off-center cap-budget cover. All certificate comparisons are integer.
// Compile: g++ -O3 -std=c++20 -Wall -Wextra OffCenterSplit16.cpp -o offsplit
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>
using Z=int64_t; using W=__int128_t;
#ifndef NGRID
#define NGRID 128
#endif
#ifndef MGRID
#define MGRID 512
#endif
constexpr Z N=NGRID,M=MGRID,L=std::max(4*N,2*M),F=65536;
static_assert(L<=1024 && L%(4*N)==0 && L%(2*M)==0 && F%(16*N)==0);
struct Pt{Z x,y;};
struct RP{Z x,y,d;};
struct Bounds{Z pos,neg;};
void check(bool b,const char*s){if(!b)throw std::runtime_error(s);}
Z cross(Pt a,Pt b,Pt p){return (b.x-a.x)*(p.y-a.y)-(b.y-a.y)*(p.x-a.x);}
Pt endpoint(int side,Z i){Z t=(2*i+1)*(L/(2*M));switch(side){case 0:return{t,0};case 1:return{L,t};case 2:return{L-t,L};default:return{0,L-t};}}
// Return lower fixed-point areas of the two oriented caps of a half-half-square.
Bounds clip(const std::array<Pt,4>& h,Pt a,Pt b,Z full){
  Z cs[4]; int pos=0,neg=0;
  for(int i=0;i<4;i++){cs[i]=cross(a,b,h[i]);pos+=cs[i]>0;neg+=cs[i]<0;}
  if(!neg)return{full,0};
  if(!pos)return{0,full};
  RP out[8];int n=0;Z D=1;int crossings=0;
  for(int i=0;i<4;i++){
    int j=(i+1)%4;Pt x=h[i],y=h[j];Z c=cs[i],e=cs[j];
    if(c>=0)out[n++]={x.x,x.y,1};
    if((c>0&&e<0)||(c<0&&e>0)){
      Z d=c-e,xx=c*y.x-e*x.x,yy=c*y.y-e*x.y;
      if(d<0){d=-d;xx=-xx;yy=-yy;}
      check(d>0 && d<=2*L*L && xx>=0&&xx<=L*d&&yy>=0&&yy<=L*d,"crossing bounds");
      out[n++]={xx,yy,d};D*=d;crossings++;
    }
  }
  check(crossings<=2 && n<=6 && D<=4*L*L*L*L,"convex clip size");
  W s=0;for(int i=0;i<n;i++){auto x=out[i],y=out[(i+1)%n];s+=W(x.x)*(D/x.d)*y.y*(D/y.d)-W(x.y)*(D/x.d)*y.x*(D/y.d);}
  if(s<0)s=-s;
  W den=2*W(L)*L*D*D,num=s*F;
  check(num>=0 && num<=W(full)*den,"clipped area");
  Z lo=Z(num/den),hi=lo+(num%den!=0);
  return{lo,full-hi};
}
Z ceildiv(Z a,Z b){return(a+b-1)/b;}
int main(){
  // Deficit e=1/2-area(K). Consecutive slabs have these upper endpoints in thousandths.
  const std::vector<Z> e={5,10,15,18,20,22,24,25,26,27,28,29,30};
  const Z delta=ceildiv(F,2*M)+ceildiv(F,16*N);
  std::vector<Z> E,maximum(e.size()),maxj(e.size()),maxs(e.size());
  for(Z v:e)E.push_back(ceildiv(F*v,1000));
  for(Z j=0;j<N;j++){
    Z y0=(2*N-2*j-1)*(L/(4*N)),y1=L-y0;
    std::array<Pt,4> h={Pt{0,y0},Pt{L/2,L/2},Pt{L/2,L},Pt{0,L}};
    std::array<Pt,4> h2={Pt{L/2,L/2},Pt{L,y1},Pt{L,L},Pt{L/2,L}};
    Z fullL=F/4+(2*j+1)*(F/(16*N)),fullR=F/2-fullL;
    std::vector<std::vector<Z>> dif;for(Z v:E)dif.emplace_back(v+2,0);
    for(int a=0;a<4;a++)for(int b=a+1;b<4;b++)for(Z u=0;u<M;u++)for(Z v=0;v<M;v++){
      Pt x=endpoint(a,u),y=endpoint(b,v);auto l=clip(h,x,y,fullL),r=clip(h2,x,y,fullR);
      auto charge=[&](Z c,Z d){
        Z need=c+d-delta;
        auto it=std::lower_bound(E.begin(),E.end(),need);
        for(size_t k=it-E.begin();k<E.size();k++){
          Z low=std::max<Z>(0,c-delta),hi=std::min(E[k],E[k]+delta-d);
          if(low<=hi){dif[k][low]++;dif[k][hi+1]--;}
        }
      };
      check(l.pos+r.pos>E.back()+delta || l.neg+r.neg>E.back()+delta,"disjoint orientations");
      if(l.pos+r.pos<=E.back()+delta)charge(l.pos,r.pos);
      if(l.neg+r.neg<=E.back()+delta)charge(l.neg,r.neg);
    }
    for(size_t k=0;k<E.size();k++){
      Z total=0;for(Z x=0;x<=E[k];x++){total+=dif[k][x];if(total>maximum[k]){maximum[k]=total;maxj[k]=x;maxs[k]=j;}}
      check(total+dif[k][E[k]+1]==0,"allocation sweep mismatch");
    }
  }
  const Z denom=6*M*M; Z prev=0;
  // Strict comparison with 345865/1000000 + (56/75)*e_low.
  // Inherited scalar certificate P_sym(1/2)/6>345865/1000000, lambda(1/2)>4.48.
  bool prefix=true;Z certified=0;
  for(size_t k=0;k<E.size();k++){
    bool ok=W(maximum[k])*3000000<W(denom)*(1037595+2240*prev);
    std::cout<<"e_upper="<<e[k]<<"/1000 cap_bound="<<maximum[k]<<"/"<<denom<<" slope_mid="<<2*maxs[k]+1<<"/"<<2*N<<" allocation_bin="<<maxj[k]<<"/"<<F<<" comparison="<<(ok?"PASS":"FAIL")<<"\n";
    prefix=prefix&&ok;if(prefix)certified=e[k];prev=e[k];
  }
  std::cout<<"N="<<N<<" M="<<M<<" delta_units="<<delta<<"/"<<F<<" certified_prefix="<<certified<<"/1000\n";
  check(certified==30,"expected 0.030 certified deficit");
}
