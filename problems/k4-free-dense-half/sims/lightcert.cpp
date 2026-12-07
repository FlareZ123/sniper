#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
using namespace std;
using I=__int128_t;using L=int64_t;
const L Q=1LL<<40;
struct X{L l,u;};
L fl(I a,I b){if(b<=0){cerr<<"division by nonpositive";exit(2);}I z=a/b;if(a<0&&a%b)z--;if(z<INT64_MIN||z>INT64_MAX)exit(2);return L(z);}
L ce(I a,I b){if(b<=0){cerr<<"division by nonpositive";exit(2);}I z=a/b;if(a>0&&a%b)z++;if(z<INT64_MIN||z>INT64_MAX)exit(2);return L(z);}
X pt(L a){return {a,a};} X rat(L a,L b){return {fl(I(a)*Q,b),ce(I(a)*Q,b)};}
X operator+(X a,X b){return {a.l+b.l,a.u+b.u};} X operator-(X a,X b){return {a.l-b.u,a.u-b.l};}
X operator*(X a,X b){I a0=I(a.l)*b.l,a1=I(a.l)*b.u,a2=I(a.u)*b.l,a3=I(a.u)*b.u;return {fl(min({a0,a1,a2,a3}),Q),ce(max({a0,a1,a2,a3}),Q)};}
X operator/(X a,X b){if(b.l<=0){cerr<<"bad interval divisor\n";exit(2);}I z0=I(a.l)*Q,z1=I(a.u)*Q;return {min(fl(z0,b.l),fl(z0,b.u)),max(ce(z1,b.l),ce(z1,b.u))};}
X sq(X a){if(a.l>=0)return a*a;if(a.u<=0)return X{-a.u,-a.l}*X{-a.u,-a.l};return {0,max(ce(I(a.l)*a.l,Q),ce(I(a.u)*a.u,Q))};}
const X zero=pt(0),one=pt(Q),half=pt(Q/2),quarter=pt(Q/4),eighth=pt(Q/8),two=pt(2*Q),h=rat(27,1024),C=rat(425,6498);
using B=array<X,3>;uint64_t nodes=0,leaves[5]{},fail=0;int maxdepth=0;
// Exact upper bound for max b*t - a*t*t, t in [lo,hi], a>0.
X qmax(L b,L a,L lo,L hi){if(a<=0||lo<0||lo>hi)exit(2);X bb=pt(b),aa=pt(a),zl=pt(lo),zh=pt(hi);if(b<=0)return bb*zl-aa*sq(zl);X ts=bb/(two*aa);if(ts.u<=lo)return bb*zl-aa*sq(zl);if(ts.l>=hi)return bb*zh-aa*sq(zh);return sq(bb)/(pt(4*Q)*aa);}
int cover(B b){X p=b[0],d=b[1],r=b[2];if(r.l>d.u)return 0;d.l=max(d.l,r.l);r.u=min(r.u,d.u);
 X base=pt(p.u)*(one-pt(p.u))*quarter,p2=sq(pt(p.u));
 if((base+p2*pt(r.u)*eighth).u<=C.l)return 1;
 // Concentrate all core in one side; bound the concave polynomial in p.
 X c=one-pt(r.u)*half;X g=qmax(Q/2,c.l,p.l,p.u);if(g.u<=C.l)return 2;
 X L0=one/p-two;L0.l=max<L>(0,L0.l);
 // Maximum-degree neighborhood N: cross mass M satisfies
 // max(0,rho-D(1-D),rho/2-(1-D)^2/4) <= M <= min(D^2,rho/2).
 L dstar=clamp(Q/2,d.l,d.u);X dprod=pt(dstar)*(one-pt(dstar));
 X lower1=pt(r.l)-dprod,lower2=pt(r.l)*half-sq(one-pt(d.l))*quarter;
 L ml=max({0LL,(long long)lower1.l,(long long)lower2.l});L mu=min(sq(pt(d.u)).u,(pt(r.u)*half).u);
 if(ml>mu)return 0;
 X M{ml,mu};X A=(r+L0)*half;X N=r*half-M+L0*(half-d);
 if(N.u<=0)return 3; // independent N can supply all augmented half mass
 if(A.l>0){X nu=pt(N.u),nl=pt(max<L>(0,N.l));X tU=nu/(nu+pt(A.l)),tL=nl/(nl+pt(A.u));L tl=max<L>(0,tL.l),tu=min<L>(Q/2,tU.u);
  if(tl<=tu){X constterm=dprod+L0*d*half;
   X lin=r*half+(one-d)*(one-two*d)+L0*(one-rat(3,2)*d);
   X quad=r*half+sq(one-d)+L0*(one-d);
   if(quad.l>0&& (p2*(constterm+qmax(lin.u,quad.l,tl,tu))).u<=C.l)return 3;
  }
 }
 // sparse core half, then move the same fraction of each vertex of the denser half
 X hh=(d.l>=Q/2?zero:h);
 X de=(pt(d.u)-pt(r.l))*half;
 de.u=min(de.u,(pt(r.u)*half).u);de.l=0;
 if(A.l>0){X du=pt(de.u),tm=du/(du+pt(A.l));
  X lin=r*half+L0*quarter-two*hh,quad=(r+L0)*half+quarter-hh;
  if(quad.l>0&&(base+p2*(hh+qmax(lin.u,quad.l,0,tm.u))).u<=C.l)return 4;
 }
 return -1;
}
void walk(B b,int depth){nodes++;maxdepth=max(maxdepth,depth);int c=cover(b);if(c>=0){leaves[c]++;return;}
 if(depth>=100){cerr<<"failed at ";for(X x:b)cerr<<double(x.l)/Q<<","<<double(x.u)/Q<<" ";cerr<<"\n";fail++;return;}
 int i=0;for(int j=1;j<3;j++)if(b[j].u-b[j].l>b[i].u-b[i].l)i=j;
 L m=(b[i].l+b[i].u)/2;if(m==b[i].l){cerr<<"grid exhausted\n";fail++;return;}
 B a=b;a[i].u=m;b[i].l=m;walk(a,depth+1);walk(b,depth+1);
}
int main(int argc,char**argv){if(argc!=2)return 2;int type=stoi(argv[1]);X p{rat(3,10).l,Q/2};if(type==1)walk({p,X{0,Q},X{0,rat(8,25).u}},0);else if(type==2)walk({p,X{0,rat(10,29).u},X{0,rat(10,29).u}},0);else if(type==3)walk({p,X{rat(11,20).l,Q},X{0,Q/2}},0);else if(type==4)walk({X{rat(3,10).l,rat(2,5).u},X{0,Q},X{0,Q/2}},0);else if(type==5)walk({X{rat(19,40).l,Q/2},X{0,Q},X{0,Q/2}},0);else if(type==6)walk({p,X{0,Q},X{rat(47,100).l,Q/2}},0);else return 2;cout<<"type="<<type<<" nodes="<<nodes<<" maxdepth="<<maxdepth<<" fails="<<fail;for(int i=0;i<5;i++)cout<<" leaf"<<i<<"="<<leaves[i];cout<<"\n";return fail?1:0;}
