// Exact finite checks for the arbitrary-offset cubic palette theorem.
// g++ -O3 -std=c++17 CubicOffsets112.cpp -o cubic && ./cubic
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using E=pair<int,int>;
struct T{int p,t,s;};
T type(int x){return{x&1,(x>>1)&1,(x>>2)&1};}
int count(T x,int q,bool f){return (x.p^f)+2*(x.t^q^(f?(1^x.s):0));}
int qbit(T x,int r){return (r>>1)^x.t^(((r&1)^x.p)?(1^x.s):0);}
// Center is in its low phase when q=0 in this routine; r gives the
// three neighbor counts in that phase (not a vertex type).
int star(int p,array<int,3> r,bool split){
 int out=0;
 for(int q=0;q<2;q++)for(int x=0;x<8;x++){
  if(__builtin_popcount((unsigned)x)!=1-p+2*q)continue;
  array<int,3> k{};bool ok=true;
  for(int i=0;i<3;i++){k[i]=(r[i]^(2*q))-(x>>i&1);if(k[i]<0||k[i]>2)ok=false;}
  if(!ok)continue;
  if(!split||find(k.begin(),k.end(),1)!=k.end())return 3;
  out|=1<<(int(std::count(k.begin(),k.end(),2))%2);
 }
 return out;
}
void star_checks(){
 int total=0,bad=0,splitbad=0;
 for(int p=0;p<2;p++)for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++){
  array<int,3> r{a,b,c};sort(r.begin(),r.end());total++;
  bool rigid=(p==0?r==array<int,3>{2,3,3}:r==array<int,3>{2,2,3});
  assert((star(p,r,false)==0)==rigid);bad+=rigid;
  int expected=3;
  if(rigid)expected=0;
  if(p==0){if(r==array<int,3>{0,2,3}||r==array<int,3>{3,3,3})expected=1;
   if(r==array<int,3>{1,3,3}||r==array<int,3>{2,2,3})expected=2;}
  else {if(r==array<int,3>{0,2,2}||r==array<int,3>{2,3,3})expected=1;
   if(r==array<int,3>{1,2,3}||r==array<int,3>{2,2,2})expected=2;}
  assert(star(p,r,true)==expected);splitbad+=(expected!=3);
 }
 assert(total==128&&bad==6);
 cout<<"star profiles "<<total<<", connected failures "<<bad<<", split incomplete "<<splitbad<<'\n';
}
using R=array<int,6>;
// One-defect response at a vertex of a triangle: four internal edges,
// three boundary-degree capacities (1,1,2).
bool tri_star(const R &a,int i){int j=(i+1)%3,k=(i+2)%3,l=i+3;
 for(int q=0;q<2;q++)for(int x=0;x<16;x++){
  int v0=(x&1)+((x>>1)&1)+((x>>2)&1),v1=(x&1)+((x>>3)&1),v2=((x>>1)&1)+((x>>3)&1),v3=(x>>2)&1;
  if(v0!=count(type(a[i]),q,1))continue;
  int y1=count(type(a[j]),q,0)-v1,y2=count(type(a[k]),q,0)-v2,y3=count(type(a[l]),q,0)-v3;
  if(0<=y1&&y1<=1&&0<=y2&&y2<=1&&0<=y3&&y3<=2)return true;
 }
 return false;
}
// Flip the entire triangle. The outside vertices are its distinct three
// neighbors. mask records any edges among the outside neighbors. For mask
// zero, bits of the return value record possible parity at one of two
// separated exterior components; otherwise nonzero means a local response.
int tri_shore(const R&a,int mask){
 vector<E>e={{0,1},{0,2},{1,2},{0,3},{1,4},{2,5}};
 const array<E,3> ee={{{3,4},{3,5},{4,5}}};
 for(int i=0;i<3;i++)if(mask>>i&1)e.push_back(ee[i]);
 R d{};for(auto[u,v]:e){d[u]++;d[v]++;}
 int out=0;
 for(int q=0;q<8;q++){
  R tgt{};for(int i=0;i<6;i++)tgt[i]=count(type(a[i]),q>>(i%3)&1,i<3);
  for(int x=0;x<(1<<(int)e.size());x++){
   R r{},k{};for(int j=0;j<(int)e.size();j++)if(x>>j&1){auto[u,v]=e[j];r[u]++;r[v]++;}
   bool ok=true;for(int i=0;i<6;i++){k[i]=tgt[i]-r[i];if(k[i]<0||k[i]>3-d[i])ok=false;}
   if(!ok)continue;
   if(mask||k[3]==1||k[4]==1||k[5]==1)return 3;
   out|=1<<((k[3]/2+k[4]/2+k[5]/2)%2);
   if(out==3)return out;
  }
 }
 return out;
}
void triangle_checks(){
 int total=0,bad=0,prism=0;
 for(int z=0;z<(1<<18);z++){
  R a{};int p=0;for(int i=0;i<6;i++){a[i]=z>>(3*i)&7;p^=type(a[i]).p;}
  if(type(a[0]).t)continue;total++;
  if(tri_star(a,0)||tri_star(a,1)||tri_star(a,2))continue;bad++;
  assert(tri_shore(a,0)==3);
  for(int m:{1,2,4})assert(tri_shore(a,m)!=0);
  if(p){prism++;assert(tri_shore(a,7)!=0);}
 }
 assert(total==131072&&bad==288);
 cout<<"triangle profiles "<<total<<", all three stars fail "<<bad<<", all repairable; odd-parity prism residual "<<prism<<'\n';
}
void small_graph(int n,const vector<E>&e){
 vector<R>rs;
 for(int x=0;x<(1<<(int)e.size());x++){R r{};for(int j=0;j<(int)e.size();j++)if(x>>j&1){auto[u,v]=e[j];r[u]++;r[v]++;}rs.push_back(r);}
 int total=0;
 for(int z=0;z<(1<<(3*n));z++){
  R a{};int p=0;for(int i=0;i<n;i++){a[i]=z>>(3*i)&7;p^=type(a[i]).p;}
  if(type(a[0]).t||!p)continue;total++;bool solved=false;
  for(auto&r:rs){R f{},q{};for(int i=0;i<n;i++){f[i]=(r[i]&1)^type(a[i]).p;q[i]=qbit(type(a[i]),r[i]);}
   bool ok=true;for(auto[u,v]:e)if(f[u]!=f[v]&&q[u]!=q[v]){ok=false;break;}
   if(ok){solved=true;break;}
  }
  assert(solved);
 }
 assert(total==(1<<(3*n-2)));
 cout<<"small graph n="<<n<<" odd-parity profiles "<<total<<", all feasible\n";
}
int main(){star_checks();triangle_checks();small_graph(4,{{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}});vector<E>e;for(int i=0;i<3;i++)for(int j=3;j<6;j++)e.emplace_back(i,j);small_graph(6,e);}
