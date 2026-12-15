// Exact off-center cap certificate for A >= 49/100, all half-square orientations.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <stdexcept>
using namespace std;
using Z=int64_t;using W=__int128_t;
constexpr Z M=256,N=64,L=512;
static_assert(L%(2*M)==0&&L%(4*N)==0);
struct P{Z x,y;P operator-(P q)const{return{x-q.x,y-q.y};}};
Z cross(P a,P b){return a.x*b.y-a.y*b.x;}
P endpoint(int side,Z u){Z t=(2*u+1)*(L/(2*M));switch(side){case 0:return{t,0};case 1:return{L,t};case 2:return{L-t,L};default:return{0,L-t};}}
struct RP{Z x,y,d;};
// All polygon coordinates and chord endpoints are on integer grid [0,L]^2.
// A clipped vertex is an exact rational pair with positive common denominator.
// There are <=2 strict edge crossings, each denominator <=2L^2.
// Their product D <=4L^4=2^38. Numerators after clearing denominators <=LD.
// Shoelace accumulation and final rational comparisons fit signed __int128.
bool smallcap(const array<P,4>& H,P a,P b){P d=b-a;array<RP,8> v;int n=0,crossings=0;Z D=1;for(int j=0;j<4;j++){P x=H[j],y=H[(j+1)%4];Z c=cross(d,x-a),e=cross(d,y-a);if(c>=0)v[n++]={x.x,x.y,1};if((c<0&&e>0)||(c>0&&e<0)){Z den=c-e,X=c*y.x-e*x.x,Y=c*y.y-e*x.y;if(den<0){den=-den;X=-X;Y=-Y;}if(++crossings>2||den<=0||den>2*L*L||X<0||Y<0||X>L*den||Y>L*den)throw runtime_error("invalid crossing");D*=den;v[n++]={X,Y,den};}}
 W S=0;for(int j=0;j<n;j++){auto x=v[j],y=v[(j+1)%n];W dx=D/x.d,dy=D/y.d;S+=(W(x.x)*y.y-W(x.y)*y.x)*dx*dy;}W total=W(L)*L*D*D;if(S<0||S>total)throw runtime_error("invalid clipped area");W m=min(S,total-S);
 // area threshold = 1/100 + 1/(2M) + 1/(16N) = 331/25600.
 return m*25600<=W(662)*L*L*D*D;
}
int main(){try{Z maxcnt=0,worst=-1;for(Z z=0;z<N;z++){Z off=(2*z+1)*(L/(4*N));array<P,4> H={P{0,L/2-off},P{L,L/2+off},P{L,L},P{0,L}};Z cnt=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(Z u=0;u<M;u++)for(Z v=0;v<M;v++)cnt+=smallcap(H,endpoint(i,u),endpoint(j,v));if(cnt>maxcnt){maxcnt=cnt;worst=z;}}Z total=6*M*M;printf("exact off-center cap count: max %lld / %lld at slope midpoint (%lld+1/2)/%lld\n",(long long)maxcnt,(long long)total,(long long)worst,(long long)N);if(W(100000)*maxcnt>=W(34500)*total)throw runtime_error("cap bound not strict below 0.345");puts("PASS off-center miss probability < 69/200");return 0;}catch(exception&e){fprintf(stderr,"FAIL %s\n",e.what());return 1;}}
