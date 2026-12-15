#pragma once
// Exact outer polygon test for a switch-coordinate box. No floating arithmetic.
#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
namespace switchpoly16 {
using Z=int64_t;using W=__int128_t;
struct H{Z a,b,c;}; // a*x+b*y>=c
struct R{Z x,y,d;};
bool less(R a,R b){Z x=a.x*b.d-b.x*a.d;return x?x<0:a.y*b.d<b.y*a.d;}
bool equal(R a,R b){return a.x*b.d==b.x*a.d&&a.y*b.d==b.y*a.d;}
W cross(R a,R b,R c){return W(b.x*a.d-a.x*b.d)*(c.y*a.d-a.y*c.d)-W(b.y*a.d-a.y*b.d)*(c.x*a.d-a.x*c.d);}
// Returns true only if the containing polygon's area is strictly less than A/B.
bool prune(const std::array<int,8>&l,const std::array<int,8>&u,const std::array<int,8>&far,Z G,Z A,Z B){
 // The two support constraints from each side give an inexpensive rectangle.
 // Exact lower clearance on the bottom-style side, after appropriate rotation.
 struct Fr{Z n,d;};
 auto clear=[&](int i){int j=i+1;Z t=far[i]?u[i]:l[i],r=far[j]?u[j]:l[j];Z L=t+r;
  if(!far[i]&&!far[j])return L?Fr{t*r,G*L}:Fr{0,1};
  if(far[i]&&far[j])return L?Fr{G*L-t*r,G*L}:Fr{1,1};
  if(!far[i])std::swap(t,r); // now t is far
  if(L>=G)return Fr{r,L};
  return Fr{G-t,G};
 };
 Fr c[4];for(int i=0;i<4;i++)c[i]=clear(2*i);
 W nx=W(c[1].d)*c[3].d-W(c[1].n)*c[3].d-W(c[3].n)*c[1].d;
 W ny=W(c[0].d)*c[2].d-W(c[0].n)*c[2].d-W(c[2].n)*c[0].d;
 if(nx<=0||ny<=0)return true;
 W dx=W(c[1].d)*c[3].d,dy=W(c[0].d)*c[2].d;
 if(nx*ny*B<dx*dy*A)return true;
 // G<=2^12 in our checker; rectangle products fit signed 128-bit.
 std::array<H,12> h;Z t[8];for(int i=0;i<8;i++)t[i]=far[i]?u[i]:l[i];
 h[0]={ t[0], G,far[0]?G:t[0]};
 h[1]={-t[1], G,far[1]?G-t[1]:0};
 h[2]={-G,t[2],far[2]?0:t[2]-G};
 h[3]={-G,-t[3],far[3]?-t[3]:-G};
 h[4]={-t[4],-G,far[4]?-t[4]:-G};
 h[5]={t[5],-G,far[5]?0:t[5]-G};
 h[6]={G,-t[6],far[6]?G-t[6]:0};
 h[7]={G,t[7],far[7]?G:t[7]};
 h[8]={1,0,0};h[9]={-1,0,-1};h[10]={0,1,0};h[11]={0,-1,-1};
 std::array<R,66> verts;int n=0;
 for(int i=0;i<12;i++)for(int j=i+1;j<12;j++){
  H a=h[i],b=h[j];Z d=a.a*b.b-a.b*b.a;if(!d)continue;
  Z x=a.c*b.b-a.b*b.c,y=a.a*b.c-a.c*b.a;if(d<0){d=-d;x=-x;y=-y;}
  if(x<0||y<0||x>d||y>d)continue;
  bool ok=true;for(H z:h)if(z.a*x+z.b*y<z.c*d){ok=false;break;}
  if(ok)verts[n++]={x,y,d};
 }
 if(n<3)return true;
 std::sort(verts.begin(),verts.begin()+n,less);n=int(std::unique(verts.begin(),verts.begin()+n,equal)-verts.begin());if(n<3)return true;
 std::array<R,132> hull;int m=0;
 for(int i=0;i<n;i++){while(m>=2&&cross(hull[m-2],hull[m-1],verts[i])<=0)--m;hull[m++]=verts[i];}
 int lower=m;
 for(int i=n-2;i>=0;i--){while(m>lower&&cross(hull[m-2],hull[m-1],verts[i])<=0)--m;hull[m++]=verts[i];}
 --m;if(m<3)return true;
 constexpr Z F=Z(1)<<40;Z total=0;
 for(int i=0;i<m;i++){R a=hull[i],b=hull[(i+1)%m];Z d=a.d*b.d;W x=W(F)*(a.x*b.y-a.y*b.x);total+=Z(x>=0?(x+d-1)/d:x/d);}
 return W(total)*B<W(2)*A*F;
}
}
