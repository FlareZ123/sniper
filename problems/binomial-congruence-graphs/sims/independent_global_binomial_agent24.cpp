// Independent exact integer interval and finite star filters for MO 518368.
// This implementation uses a finer grid and __int128 intermediate products.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t; using W=__int128_t;
const I Q=1LL<<30;
struct R{I lo,hi;};
R point(I n){return {n*Q,n*Q};}
R operator+(R x,R y){return{x.lo+y.lo,x.hi+y.hi};}
R operator-(R x,R y){return{x.lo-y.hi,x.hi-y.lo};}
R operator*(I n,R x){return n>=0?R{n*x.lo,n*x.hi}:R{n*x.hi,n*x.lo};}
I floorQ(W x){return I(x>=0?x/Q:-((-x+Q-1)/Q));}
I ceilQ(W x){return -floorQ(-x);}
R prod(R x,R y){array<W,4> p={W(x.lo)*y.lo,W(x.lo)*y.hi,W(x.hi)*y.lo,W(x.hi)*y.hi};return{floorQ(*min_element(p.begin(),p.end())),ceilQ(*max_element(p.begin(),p.end()))};}
R lowmin(R a,R b){return{min(a.lo,b.lo),min(a.hi,b.hi)};}
R highmax(R a,R b){return{max(a.lo,b.lo),max(a.hi,b.hi)};}
bool LE(R x,R y){return x.hi<=y.lo;} bool LT(R x,R y){return x.hi<y.lo;}
const R E={0,Q/16}; const R CAP=point(5)+9*R{Q/16,Q/16}+3*prod(R{Q/16,Q/16},R{Q/16,Q/16});
// One orientation; other orientation is tested by caller. Signed integer representations allowed.
bool two(R U,R V,R r,R L){R z=V-U;return (LE(2*r-point(2)+2*E,z)&&LE(z,2*r-2*L+point(2))&&LE(V,2*r)) || (LT(point(0),z)&&LT(z+L+highmax(point(0),U-r),point(2)));}
bool three(R U,R V,R r,R L){R z=U-V;return LE(3*L,point(5)-2*E)&&LE(U,2*r+point(1)-E)&&LE(V,point(3)+r-L-2*E)&&LE(L+r-point(3)+2*E,z)&&LE(z,r+point(3)-2*L-E);}
bool evenstar(R U,R V,R r,R L,I m){R z=U-V, width=point(4*m)-2*m*L-2*m*E;return LE(highmax(U,V),2*m*r+point(2*m)-2*m*E)&&LE(z,width)&&LE(point(0)-z,width);}
using Box=array<R,5>;
int reject(const Box& box,bool gap){auto[a,b,r,x,d]=box;R w=gap?prod(a,b)-prod(a,x)-prod(b,d):prod(a,x)+prod(b,x+d);R deg=prod(a,point(1)-E)+prod(b,r);
 if(LT(b,a)||LT(a,r)||LT(CAP,w)||LT(w,deg)||LT(CAP,deg))return 1;
 R L=r;
 if(gap){if(LT(b,x)||LT(a,d)||LT(a-d+x,point(2))||LT(b-x+d,point(2)))return 2;}
 else {if(LT(a,x+d)||LT(r,x)||LT(r+d,point(2)))return 2;
   if(LE(d,x)&&LT(a,x+2*d))return 3;
   if(d.lo<=0)return 0;
   I P=r.lo/d.hi, q=max<I>(0,(a.hi-r.lo)/d.lo);
   R upper=lowmin(r,lowmin((q+1)*d,a-P*d));
   if(upper.hi<Q)return 4;
   L={Q,upper.hi};
 }
 vector<int> ns=gap?vector<int>{2,3,4,8,12}:vector<int>{2,3};
 for(int n:ns)for(int j=0;j<=(gap?0:4);++j)for(int m=(gap?-2:-3);m<=(gap?n+2:5);++m){
   R U=gap?(-I(n-1))*x+m*b:(n-1)*x-j*d+m*b;
   R V=gap?(n-1)*(a-d)-m*a:(n-1)*(x+d)+j*d-m*a;
   if(n==2&&(two(U,V,r,L)||two(V,U,r,L)))return 5;
   if(n==3&&(three(U,V,r,L)||three(V,U,r,L)))return 6;
   if(n>=4&&evenstar(U,V,r,L,n/4))return 7;
 }
 return 0;
}
void continuum(bool gap){Box init=gap?Box{R{Q,3*Q},R{Q,5*Q},R{Q,3*Q/2},R{0,5*Q},R{0,3*Q}}:Box{R{2*Q,3*Q},R{2*Q,4*Q},R{Q,2*Q},R{0,2*Q},R{0,3*Q}};vector<pair<Box,int>> todo{{init,0}};I nodes=0;int depth=0;array<I,8> counts{};
 while(!todo.empty()){auto [box,d]=todo.back();todo.pop_back();nodes++;depth=max(depth,d);int k=reject(box,gap);if(k){counts[k]++;continue;}int ix=4;for(int j=3;j>=0;--j)if(box[j].hi-box[j].lo>box[ix].hi-box[ix].lo)ix=j; // reverse tie order, independent partition
 I mid=(box[ix].lo+box[ix].hi)/2;if(mid==box[ix].lo||mid==box[ix].hi||d>=140){cerr<<"UNRESOLVED continuum\n";exit(1);}Box right=box;box[ix].hi=mid;right[ix].lo=mid;todo.push_back({box,d+1});todo.push_back({right,d+1});}
 cout<<(gap?"GAP":"REP")<<" PASS nodes="<<nodes<<" depth="<<depth<<" counts=";for(int i=1;i<=7;i++)cout<<counts[i]<<",";cout<<"\n";
}
I mod(I a,I m){a%=m;return a<0?a+m:a;}
I invmod(I a,I m){for(I x=0;x<m;++x)if(mod(a*x,m)==1)return x;abort();}
bool exact2(I U,I V,I r,I t,I L){I z=V-U;return (2*r-2*t+2<=z&&z<=2*r-2*L+2*t&&V<=2*r)||(z>0&&z+L+max<I>(0,U-r)<2*t);}
bool exact3(I U,I V,I r,I t,I L){I z=U-V;return 3*L<=5*t-2&&U<=2*r+t-1&&V<=3*t+r-L-2&&L+r-3*t+2<=z&&z<=r+3*t-2*L-1;}
bool exacteven(I U,I V,I r,I t,I L,I m){return max(U,V)<=2*m*r+2*m*t-2*m&&abs(U-V)<=m*(4*t-2*L-2);}
bool rejectstar(I k,I D,I a,I b,I g,I A,I B,I inv,I r){I t=k-1,L=r,h=0,jmax=0;
 if(D%g==0){I v=mod(D/g*inv,A),u=(D/g-B*v)/A;if(u>=0){if(u>=v||u>=A)return true;I d=v-u;if(u+d*(v/d)>=A)return true;h=(b-a)*d;jmax=4;L=min({L,((A-1-r)/d+1)*d,A-(r/d)*d});if(L<t)return true;}}
 for(int n:{2,3,4,8,12})for(I j=0;j<=jmax;++j){I val=(n-1)*D+j*h;if(val%g)continue;I v=mod(val/g*inv,A),u=(val/g-B*v)/A;
   for(I m=-2;m<=n+3;++m){I U=u+m*B,V=v-m*A;if(n==2&&(exact2(U,V,r,t,L)||exact2(V,U,r,t,L)))return true;if(n==3&&(exact3(U,V,r,t,L)||exact3(V,U,r,t,L)))return true;if(n>=4&&exacteven(U,V,r,t,L,n/4))return true;}}
 return false;
}
void finite(){I triples=0,stars=0,survivors=0;for(I k=5;k<=20;++k){I t=k-1,upper=k%2?5*k*k-2*k-2:5*k*k-k-1;
 // Different loop order: endpoint a, then b, then D, then critical maximum r.
 for(I a=k; a*(2*t-1)+t<=upper;++a)for(I b=a+1;a*(t-1)+b*t<=upper;++b){I g=gcd(a,b),A=a/g,B=b/g;if(A<k)continue;I inv=invmod(B,A);
 for(I D=max(a*(t-1)+b*t,4*t*t-t);D<=upper;++D){if(D%g==0&&D/g<4*t*t-t)continue;++triples;bool out=false;
 for(I r=t;r<A&&a*(t-1)+b*r<=D;++r){++stars;if(!rejectstar(k,D,a,b,g,A,B,inv,r)){if(!out){cout<<k<<" "<<D<<" "<<a<<" "<<b;out=true;++survivors;}cout<<" "<<r;}}
 if(out)cout<<"\n";}}}cerr<<"FINITE FILTER "<<triples<<" triples "<<stars<<" stars "<<survivors<<" systems\n";}
int main(int argc,char**){if(argc>1){finite();return 0;}continuum(false);continuum(true);}
