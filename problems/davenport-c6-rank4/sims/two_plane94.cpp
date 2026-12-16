#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <functional>
#include <map>
using namespace std;
using Vec=vector<int>;using Row=array<array<int,2>,4>;
int mod(int a){a%=5;return a<0?a+5:a;} int inv(int a){static int t[]={0,1,3,2,4};return t[a];}
struct Sys {
 int n; vector<Vec> p; bool ok=true;int rank=0;
 Sys(int n):n(n),p(n){}
 bool add(Vec a){if(!ok)return false;for(int j=0;j<n;j++)if(a[j]){if(p[j].empty()){int z=inv(a[j]);for(int k=j;k<=n;k++)a[k]=mod(a[k]*z);p[j]=move(a);rank++;return true;}int z=a[j];for(int k=j;k<=n;k++)a[k]=mod(a[k]-z*p[j][k]);}return ok=(a[n]==0);}
 void sols(function<void(const Vec&)> f)const {if(!ok)return;Vec x(n);function<void(int)>rec=[&](int j){if(j<0){f(x);return;}if(p[j].empty()){for(int z=0;z<5;z++){x[j]=z;rec(j-1);}}else{int v=p[j][n];for(int k=j+1;k<n;k++)v-=p[j][k]*x[k];x[j]=mod(v);rec(j-1);}};rec(n-1);}
};
int det(array<int,2>a,array<int,2>b){return mod(a[0]*b[1]-a[1]*b[0]);}
Vec cubic(const Row &r,int i,int j,int k){Vec a(5);a[4]=1;for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int z=0;z<2;z++)a[x+y+z]=mod(a[x+y+z]+r[i][x]*r[j][y]*r[k][z]);return a;}
vector<Row> rows(){vector<Row>out;for(int z=0;z<2;z++)for(int a=1;a<25;a++)for(int b=1;b<(z?2:25);b++){Row r;if(!z)r={{{1,0},{0,1},{a%5,a/5},{b%5,b/5}}};else r={{{1,0},{1,0},{0,1},{a%5,a/5}}};int eq=0;bool ok=1;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(!det(r[i],r[j])){if(r[i]!=r[j])ok=0;else eq++;}if(!ok||eq>1)continue;Sys s(4);for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)s.add(cubic(r,i,j,k));if(s.ok)out.push_back(r);}return out;}
void coeff(Vec&v,const Row&a,const Row&b,int i,int j,int k){for(int x=0;x<2;x++)for(int y=0;y<2;y++)v[4*k+2*x+y]=mod(v[4*k+2*x+y]+a[i][x]*b[j][y]);}
Sys cross(const Row&a,const Row&b){Sys s(16);for(int i=0;i<4;i++)for(int j=0;j<4;j++){Vec v(17);v[16]=1;coeff(v,a,b,i,j,i^j);if(!s.add(v))return s;}for(int j=0;j<4;j++)for(int k=0;k<4;k++){Vec v(17);v[16]=2;for(int h=0;h<4;h++)coeff(v,a,b,h,j^h,k^h);if(!s.add(v))return s;}return s;}
int rankcols(const Vec&x){Sys s(4);for(int k=0;k<4;k++){Vec v(5);for(int i=0;i<4;i++)v[i]=x[4*k+i];s.add(v);}return s.rank;}

// Normalize an ordered rank-two row in its greedy first independent frame.
Row normalize(Row r) {
  auto a=r[0]; array<int,2>b{};
  for(int j=1;j<4;j++) if(det(a,r[j])) {b=r[j];break;}
  int t=inv(det(a,b)); assert(t);
  for(auto &x:r) x={mod(t*det(x,b)),mod(t*det(a,x))};
  return r;
}
const Row target={{{1,0},{0,1},{2,4},{3,3}}};
bool orbit(const Row&A,const Row&B) {
  array<int,4>L{0,1,2,3};
  do {for(int a=0;a<4;a++)for(int b=0;b<4;b++) {
    Row x,y; for(int i=0;i<4;i++){x[i]=A[L[i]^a];y[i]=B[L[i]^b];}
    if(normalize(x)==target && normalize(y)==target)return true;
  }}while(next_permutation(L.begin()+1,L.end()));
  return false;
}
int main(){
  auto r=rows(); assert(r.size()==288);
  unsigned pairs=0,pass=0;
  for(int a=0;a<(int)r.size();a++)for(int b=a;b<(int)r.size();b++){
    ++pairs; auto s=cross(r[a],r[b]);if(!s.ok)continue;
    ++pass;assert(s.rank==16);assert(orbit(r[a],r[b]));
  }
  assert(pairs==41616 && pass==9);
  auto s=cross(target,target);assert(s.ok && s.rank==16);
  const Vec expected{1,1,1,1,2,1,1,3,1,1,1,1,3,4,4,2};
  s.sols([&](const Vec&x){assert(x==expected);});
  cout<<"local rows "<<r.size()<<"; unordered pairs "<<pairs
      <<"; consistent pairs "<<pass<<"; all in target orbit; unique canonical cross contractions\n";
  // In the canonical frame u=(4,2), v=(4,1), check the exact q and cross data.
  const array<int,2>u{4,2},v{4,1};const array<int,4>q{3,4,2,1};
  for(int i=0;i<4;i++)for(int j=0;j<2;j++)assert(mod(u[j]+q[i]*v[j])==target[i][j]);
  auto K=[&](int i,const array<int,2>&x,const array<int,2>&y){int z=0;for(int a=0;a<2;a++)for(int b=0;b<2;b++)z+=expected[4*i+2*a+b]*x[a]*y[b];return mod(z);};
  for(int i=0;i<4;i++){
    assert(K(i,u,u)==(i%2==0));assert(K(i,u,v)==0 && K(i,v,u)==0);
    assert((K(i,v,v)==array<int,4>{0,3,0,2}[i]));
  }
  cout<<"canonical affine coordinates and contractions checked\n";
}
