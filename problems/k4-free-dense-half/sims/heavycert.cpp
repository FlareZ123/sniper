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
int cover(B b){X p=b[0],d=b[1],r=b[2];if(r.l>d.u)return 0;d.l=max(d.l,r.l);r.u=min(r.u,d.u);
 // simple uniform split of the core and hub; baseline decreases for p >= 1/2
 X base=pt(p.l)*(one-pt(p.l))*quarter, p2=sq(pt(p.u));
 if((base+p2*pt(r.u)*eighth).u<=C.l)return 1;
 // Put all hub in A; if there is enough independent neighborhood mass,
 // A has no core edges. Otherwise fill the remainder uniformly from its complement.
 X y=pt(p.u)*(one-pt(d.l))-half;
 if(y.u<=0)return 2;
 L q=clamp(3*Q/4,p.l,p.u);X hub=(pt(q)-half)*(one-pt(q));
 X z=pt(y.u), den=two*sq(one-pt(d.u));
 X H=hub+(pt(r.u)*sq(z)+sq(pt(d.u))*z)/den;
 if(H.u<=C.l)return 2;
 // A sparse half and its complement, with degree imbalance bounded by (D-rho)/2.
 X delta=(pt(d.u)-pt(r.l))*half;
 if((base+p2*(h+delta)).u<=C.l)return 3;
 // Equalize the two side costs by moving the same fraction of each vertex of the sparser half.
 X xlo=one-half/pt(p.l),xhi=one-half/pt(p.u);
 X a=xlo-pt(r.u)*half;
 if(a.l<=0)return -1;
 X t=delta/(pt(a.l)+delta); // safe upper bound because delta is a point here
 if(t.u>(one-two*pt(xhi.u)).l)return -1;
 X lin=pt(xhi.u)*half-two*h,quad=quarter-h;
 X maxg=h;
 if(lin.u>0){X tstar=pt(lin.u)/(two*quad);X zt=pt(t.u);if(t.u<=tstar.l)maxg=h+pt(lin.u)*zt-quad*sq(zt);else maxg=h+sq(pt(lin.u))/(pt(4*Q)*quad);}
 if((base+p2*maxg).u<=C.l)return 4;
 return -1;
}
void walk(B b,int depth){nodes++;maxdepth=max(maxdepth,depth);int c=cover(b);if(c>=0){leaves[c]++;return;}
 if(depth>=100){cerr<<"failed at ";for(X x:b)cerr<<double(x.l)/Q<<","<<double(x.u)/Q<<" ";cerr<<"\n";fail++;return;}
 int i=0;for(int j=1;j<3;j++)if(b[j].u-b[j].l>b[i].u-b[i].l)i=j;
 L m=(b[i].l+b[i].u)/2;if(m==b[i].l){cerr<<"grid exhausted\n";fail++;return;}
 B a=b;a[i].u=m;b[i].l=m;walk(a,depth+1);walk(b,depth+1);
}
int main(){walk({X{Q/2,Q},X{0,rat(1,3).u},X{0,rat(1,3).u}},0);cout<<"nodes="<<nodes<<" maxdepth="<<maxdepth<<" fails="<<fail;for(int i=0;i<5;i++)cout<<" leaf"<<i<<"="<<leaves[i];cout<<"\n";return fail?1:0;}
