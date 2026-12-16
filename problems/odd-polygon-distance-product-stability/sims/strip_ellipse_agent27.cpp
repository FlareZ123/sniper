#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
using I = long long;
using W = __int128_t;
struct P{I x,y; bool operator<(P q) const{return x<q.x || (x==q.x&&y<q.y);} bool operator==(P q)const{return x==q.x&&y==q.y;}};
I rnd(I a,I b){ if(a<0)return -rnd(-a,b); return (2*a+b)/(2*b); }
I cross(P a,P b){return a.x*b.y-a.y*b.x;}
I dot(P a,P b){return a.x*b.x+a.y*b.y;}
P sub(P a,P b){return{a.x-b.x,a.y-b.y};}
int main(){
 constexpr I M=200,K=10000,E=51; // coordinate error <= 1/M + 1/(2K) = 50.5/K < E/K
 std::vector<P> p;
 for(I j=-M;j<=M;j++){
   I den=M*M+j*j;P a{rnd(K*(M*M-j*j),den),rnd(2*K*M*j,den)};p.push_back(a);p.push_back({-a.x,-a.y});
 }
 std::sort(p.begin(),p.end());p.erase(std::unique(p.begin(),p.end()),p.end());
 size_t n=p.size();std::vector<std::vector<unsigned char>> ok(n,std::vector<unsigned char>(n));
 I edges=0,tri=0,contains=0,near=0;
 for(size_t i=0;i<n;i++)for(size_t j=i;j<n;j++){
   P d=sub(p[i],p[j]);I dx=6*d.x,dy=4*d.y;
   // distance <= 2+3E/K; vertical width <= 1+2E/K (original ellipse scaled by 6/5,4/5)
   if(dx*dx+dy*dy>(10*K+15*E)*(10*K+15*E) || 4*std::abs(d.y)>5*K+10*E)continue;
   ok[i][j]=ok[j][i]=1;edges++;
   // Approx hull of true points containing 0 is within sqrt(2)*E/K of origin; test segment distance <=2E/K.
   I a=dot(p[i],p[i]),b=dot(p[j],p[j]),dd=dot(d,d),cc=cross(p[i],p[j]);
   bool hit=(a<=4*E*E || b<=4*E*E);
   if(dd && dot(p[i],d)>=0 && dot(p[j],d)<=0 && W(cc)*cc<=W(4)*E*E*dd)hit=true;
   if(hit){near++;printf("near pair %zu %zu\n",i,j);}
 }
 for(size_t i=0;i<n;i++)for(size_t j=i+1;j<n;j++)if(ok[i][j])for(size_t k=j+1;k<n;k++)if(ok[i][k]&&ok[j][k]){
   tri++;I a=cross(p[i],p[j]),b=cross(p[j],p[k]),c=cross(p[k],p[i]);
   if((a>=0&&b>=0&&c>=0)||(a<=0&&b<=0&&c<=0)){
     // If all crosses vanish, the triangle is collinear on a line through origin and any contact is on a segment.
     if(a||b||c){contains++;printf("contains triple %zu %zu %zu\n",i,j,k);}
   }
 }
 printf("points=%zu compatible_pairs=%lld triangles=%lld near_segments=%lld origin_triangles=%lld\n",n,edges,tri,near,contains);
 assert(near==0&&contains==0);
}
