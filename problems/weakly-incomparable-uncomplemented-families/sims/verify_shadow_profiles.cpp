// Exact rank-profile certificate for weakly incomparable uncomplemented families.
// g++ -O3 -std=c++17 -Wall -Wextra verify_shadow_profiles.cpp -o verify && ./verify
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using A = array<int, 11>;
int bin(int n,int k){if(k<0||k>n)return 0;int b=1;for(int i=1;i<=k;i++)b=b*(n-i+1)/i;return b;}
// Kruskal--Katona minimum immediate lower shadow, in binomial representation.
int sh(int m,int r){int s=0;for(int i=r;i>=1&&m;i--){int a=i;while(bin(a+1,i)<=m)a++;m-=bin(a,i);s+=bin(a,i-1);}assert(m==0);return s;}
struct P{A t{};int s=0,l=0,next=0;};
struct Cube{
 int n,h,B,R; A C{};vector<vector<int>> up;vector<P> p;
 explicit Cube(int n):n(n),h(n/2),B(bin(n,h+1)),R(1<<(n-1)),up(n){
  for(int j=0;j<=n;j++)C[j]=bin(n,j);
  for(int j=0;j<n;j++)for(int x=0;x<=C[j];x++)up[j].push_back(sh(x,n-j));
  gen(2,P{});sort(p.begin(),p.end(),[](const P&a,const P&b){return a.s>b.s;});
 }
 void gen(int j,P a){
  int end=h+(n%2);
  if(j==end){a.next=up[j-1][a.l];p.push_back(a);return;}
  int b=up[j-1][a.l];
  for(int x=0;x+b<=C[j];x++){P q=a;q.t[j]=x;q.s+=x;q.l=b+x;gen(j+1,q);}
 }
 // A valid common antichain has at least l[j] members in its up-closure and
 // d[j] in its down-closure at rank j; their intersection is exactly T_j.
 // Complement pairs also exclude t[j]+t[n-j] distinct sets at rank j.
 bool footprint(const A&t,A&u)const{
  A l{},d{};l[0]=t[0];d[n]=t[n];
  for(int j=1;j<=n;j++){l[j]=t[j]+up[j-1][l[j-1]];if(l[j]>C[j])return false;}
  for(int j=n-1;j>=0;j--){d[j]=t[j]+up[n-1-j][d[j+1]];if(l[j]+d[j]-t[j]>C[j])return false;}
  for(int j=0;j<=n;j++){
   if(t[j]+t[n-j]>C[j])return false;
   u[j]=min(C[j]-l[j]-d[j]+t[j],C[j]-t[j]-t[n-j]);
  }return true;
 }
 A join(const P&a,const P&b,int z=0)const{
  A t{};for(int j=2;j<h+(n%2);j++){t[j]=a.t[j];t[n-j]=b.t[j];}
  if(n%2==0)t[h]=z;
  return t;
 }
 int sum(const A&u)const{int s=0;for(int j=0;j<=n;j++)s+=u[j];return s;}
};
// Split a 5-family on 10 points at any coordinate. The sizes of the two
// projected layers in the 9-cube are a and b. Its two-sided shadow is the
// closed neighborhood of their union, with the four rank contributions below.
int q10(int m){int q=1000;for(int a=0;a<=m;a++){int b=m-a;
 q=min(q,sh(a,4)+max(a,sh(b,5))+max(b,sh(a,5))+sh(b,4));}return q;}
void even(int n){
 Cube c(n);int threshold=3*c.B-c.R;long long checked=0,refined=0;int maxv=0;
 for(const auto&a:c.p)for(const auto&b:c.p){
  if(a.s<b.s)continue;
  int s0=a.s+b.s;
  if(s0+c.C[c.h]/2<=threshold)break; // p is sorted in descending s
  int z0=max(0,threshold+1-s0),z1=min({c.C[c.h]/2,c.B-s0,c.C[c.h]-a.next-b.next});
  for(int z=z0;z<=z1;z++){
   A t=c.join(a,b,z),u{};if(!c.footprint(t,u))continue;++checked;
   int v=c.sum(u)+3*(s0+z);
   if(v>3*c.B&&n==10){++refined;int cap=c.C[4]+c.C[6]-q10(z)-t[4]-t[6];v-=max(0,u[4]+u[6]-cap);}
   assert(v<=3*c.B);maxv=max(maxv,v);
  }
 }
 cout<<"n="<<n<<" half_profiles="<<c.p.size()<<" t3_profiles="<<checked<<" split_refinements="<<refined<<" max_footprint_bound="<<maxv<<" PASS\n";
}
int defect9(int m){return min({m/3,max(0,m-15),m*(m+84)/630});}
void odd9(){
 Cube c(9);long long checked3=0,checked2=0,exceptions=0;int max2=c.R,max3=0,lo=127,hi=0;
 for(const auto&a:c.p)for(const auto&b:c.p){
  if(a.s<b.s)continue;
  int s=a.s+b.s;if(s>c.B)continue;if(s<16)break;
  if(a.l+b.next>c.B||b.l+a.next>c.B)continue;
  int d=defect9(a.t[4])+defect9(b.t[4]);
  bool need3=c.R+s+a.t[4]/3+b.t[4]/3>3*c.B;
  if(!need3&&!d)continue;
  A t=c.join(a,b),u{};if(!c.footprint(t,u))continue;int f=c.sum(u);
  if(need3){++checked3;int v=f+3*s;assert(v<=3*c.B);max3=max(max3,v);}
  if(d){++checked2;int v=min(c.R+d,f+2*s);max2=max(max2,v);
   if(v>c.R){++exceptions;lo=min(lo,s);hi=max(hi,s);}}
 }
 assert(max2==273&&exceptions==7085&&lo==16&&hi==91);
 cout<<"n=9 half_profiles="<<c.p.size()<<" t3_profiles="<<checked3<<" max_footprint_bound="<<max3<<" PASS\n";
 cout<<"n=9 t2_positive_defect_profiles="<<checked2<<" unresolved_profiles="<<exceptions<<" s_range="<<lo<<".."<<hi<<" upper="<<max2<<"\n";
}
int main(){even(8);odd9();even(10);}
