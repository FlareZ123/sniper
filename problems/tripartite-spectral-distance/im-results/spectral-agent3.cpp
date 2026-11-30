// Independent degree-sorted finite spectral gap certificate.
// g++ -std=c++17 -O3 -Wall -Wextra spectral-agent3.cpp -o spectral-agent3
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <functional>
#include <numeric>
#include <limits>
#include <vector>
using Z=boost::multiprecision::cpp_int;
using Graph=std::vector<std::vector<int>>;
struct Inertia{int pos=0,neg=0,zero=0;};
// Exact inertia of den*A - num*I (weighted congruence when w supplied).
// Bareiss symmetric Schur elimination: current block = prev * actual Schur.
Inertia inertia(const Graph& A,int num=0,int den=1,const std::vector<int>& w={}){
 int n=A.size(); std::vector<std::vector<Z>> M(n,std::vector<Z>(n));
 for(int i=0;i<n;i++)for(int j=0;j<n;j++) M[i][j]=w.empty()?Z(den*A[i][j]-(i==j?num:0)):Z(den)*w[i]*w[j]*A[i][j]-(i==j?Z(num)*w[i]:Z(0));
 Inertia ans; Z prev=1;
 for(int k=0;k<n;k++){
  int t=k;while(t<n && M[t][t]==0)++t;
  if(t==n){
   int i=k,j=k+1;for(;i<n;i++){for(j=i+1;j<n;j++)if(M[i][j]!=0)break;if(j<n)break;}
   if(i==n){ans.zero+=n-k;break;}
   // Congruence on remaining coordinates: e_i -> e_i+e_j.
   M[i][i]+=2*M[i][j]+M[j][j];
   for(int l=k;l<n;l++)if(l!=i){M[i][l]+=M[j][l];M[l][i]=M[i][l];}
   t=i;
  }
  if(t!=k){std::swap(M[k],M[t]);for(int i=0;i<n;i++)std::swap(M[i][k],M[i][t]);}
  Z p=M[k][k];assert(p!=0);
  if((p>0)==(prev>0))++ans.pos;else ++ans.neg;
  for(int i=k+1;i<n;i++)for(int j=i;j<n;j++){
    Z val=p*M[i][j]-M[i][k]*M[k][j];
    assert(val%prev==0);M[i][j]=M[j][i]=val/prev;
  }
  prev=p;
 }
 assert(ans.pos+ans.neg+ans.zero==n);return ans;
}
constexpr int D=10000;
std::pair<int,int> bracket(const Graph&A,int k,const std::vector<int>& w={}){
 int N=w.empty()?int(A.size()):std::accumulate(w.begin(),w.end(),0);
 int l=-N*D,r=-l;
 while(r-l>1){int m=l+(r-l)/2;if(inertia(A,m,D,w).pos>=k)l=m;else r=m;}
 return {l,r};
}
std::vector<long long> retained(const Graph&A){
 std::vector<long long> a;
 for(int k=2;k<=int(A.size())-2;k++){
  auto [l,r]=bracket(A,k);a.push_back(std::max({0,l,-r}));
 }
 std::sort(a.rbegin(),a.rend());return a;
}
std::pair<long long,long long> energy(const Graph&A){
 long long sq=0,ab=0;for(long long a:retained(A)){sq+=a*a;ab+=a;}return {sq,ab};
}
long long top(const std::vector<long long>&a,int k){long long s=0;for(int i=0;i<k&&i<int(a.size());i++)s+=a[i];return s;}
Graph joinpath(){
 Graph A(5,std::vector<int>(5));auto e=[&](int i,int j){A[i][j]=A[j][i]=1;};
 for(int i=0;i<3;i++)e(i,i+1);
 for(int i=0;i<4;i++)e(i,4);
 return A;
}
Graph blowup(const Graph&A,const std::vector<int>&w){
 std::vector<int> g;for(int i=0;i<int(w.size());i++)for(int j=0;j<w[i];j++)g.push_back(i);
 Graph B(g.size(),std::vector<int>(g.size()));for(int i=0;i<int(g.size());i++)for(int j=0;j<int(g.size());j++)B[i][j]=A[g[i]][g[j]];return B;
}
void check_rank(){
 for(int n=5;n<=7;n++){
  long long minSq=std::numeric_limits<long long>::max(),minAbs=minSq;
  int sorted=0,ns=0,exceptional=0;unsigned m=n*(n-1)/2;
  for(unsigned mask=0;mask<(1u<<m);mask++){
   std::vector<int> deg(n);int b=0;
   for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)if((mask>>b)&1u){++deg[i];++deg[j];}
   if(!std::is_sorted(deg.begin(),deg.end()))continue;
   ++sorted;
   Graph A(n,std::vector<int>(n));b=0;
   for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)A[i][j]=A[j][i]=(mask>>b)&1u;
   auto I=inertia(A);if(I.zero)continue;++ns;assert(I.pos>=1&&I.neg>=2);
   auto r=retained(A);long long sq=0,ab=0;for(long long a:r){sq+=a*a;ab+=a;}
   minSq=std::min(minSq,sq);minAbs=std::min(minAbs,ab);
   assert(18*r[0]>11*D && 25*top(r,2)>27*D);
   if(n>=6)assert(9*top(r,3)>11*D);
   if(n==5 && deg!=std::vector<int>{2,2,3,3,4})assert(9*top(r,2)>11*D);
   if(n==5){
    if(deg==std::vector<int>{2,2,3,3,4}){++exceptional;assert(sq>=59000000);}
    else if(deg==std::vector<int>{2,2,2,2,2}){assert(I.pos==3&&I.neg==2);assert(sq>=76000000);assert(ab>=12300);}
    else assert(sq>=80000000);
    bool large=false;for(int k=2;k<=n-2;k++){auto [l,r]=bracket(A,k);if(18*std::max({0,l,-r})>11*D)large=true;}assert(large);
   }else{assert(sq>79000000);assert(ab>13000);}
  }
  std::cout<<n<<" degree-sorted="<<sorted<<" nonsingular="<<ns<<" exceptional="<<exceptional<<" minSq/1e8="<<minSq<<" minAbs/1e4="<<minAbs<<std::endl;
 }
 Graph A=joinpath();assert(inertia(A).zero==0);int extra=0,valid=0;
 for(int mask=0;mask<32;mask++){
  Graph B(6,std::vector<int>(6));for(int i=0;i<5;i++)for(int j=0;j<5;j++)B[i][j]=A[i][j];
  for(int i=0;i<5;i++)B[i][5]=B[5][i]=(mask>>i)&1;
  if(inertia(B).zero!=1)continue;
  ++valid;
  bool duplicate=mask==0;
  for(int j=0;j<5;j++){bool same=true;for(int i=0;i<5;i++)same&=(B[i][5]==A[i][j]);duplicate|=same;}
  if(duplicate)continue;
  ++extra;assert(energy(B).first>79000000);assert(9*top(retained(B),2)>11*D);
 }
 assert(valid==12&&extra==6);std::cout<<"rank-preserving extensions "<<valid<<", nonduplicate "<<extra<<std::endl;
 const std::vector<std::vector<int>> W={{2,1,1,1,1},{1,4,1,1,1},{1,2,2,1,1},{1,2,1,1,1},{1,3,1,1,1}};
 for(int i=0;i<5;i++){
  auto e=energy(blowup(A,W[i]));std::cout<<"blowup "<<i<<" minSq/1e8="<<e.first<<std::endl;
  if(i<3)assert(e.first>79000000);else assert(e.first>=72000000);
  if(i==0||i==2||i==4)assert(9*top(retained(blowup(A,W[i])),2)>11*D);
 }
}
Graph base(int j){
 int m=j==0?3:j==1?4:5;Graph A(m,std::vector<int>(m));
 auto e=[&](int i,int k){A[i][k]=A[k][i]=1;};
 e(0,1);e(0,2);e(1,2);if(j)e(0,3);if(j>=2)e(2,4);if(j==3)e(3,4);return A;
}
void check_bases(){
 auto P=base(1);int inv[4][4]={{0,0,0,1},{0,0,1,-1},{0,1,0,-1},{1,-1,-1,2}};
 auto bil=[&](int a,int b){int s=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)s+=((a>>i)&1)*inv[i][j]*((b>>j)&1);return s;};
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){int s=0;for(int k=0;k<4;k++)s+=P[i][k]*inv[k][j];assert(s==(i==j));}
 std::vector<int> extra;int allowed=0;
 for(int a=0;a<16;a++)if(bil(a,a)==0){
  ++allowed;bool duplicate=(a==0);for(int j=0;j<4;j++){int mask=0;for(int i=0;i<4;i++)mask|=P[i][j]<<i;duplicate|=(mask==a);}
  if(!duplicate)extra.push_back(a);
 }
 assert(allowed==9);assert((extra==std::vector<int>{2,4,10,12}));int compatible=0;
 for(int a:extra)for(int b:extra)if(a<b&&(bil(a,b)==0||bil(a,b)==1)){
  ++compatible;Graph B(6,std::vector<int>(6));
  for(int i=0;i<4;i++)for(int j=0;j<4;j++)B[i][j]=P[i][j];
  for(int i=0;i<4;i++){B[i][4]=B[4][i]=(a>>i)&1;B[i][5]=B[5][i]=(b>>i)&1;}B[4][5]=B[5][4]=bil(a,b);
  assert(inertia(B,77,100).pos>=2);
 }
 assert(compatible==4);
 assert(inertia(base(1),77,100,{5,5,5,2}).pos>=2);
 assert(inertia(base(2),77,100,{5,5,5,1,1}).pos>=2);
 assert(inertia(base(3),77,100,{5,5,5,1,1}).pos>=2);
 assert(inertia(base(1),2,5,{3,3,3,1}).pos>=2);
 std::cout<<"paw extensions: "<<allowed<<" valid types, "<<compatible<<" compatible extra pairs; weighted obstructions checked"<<std::endl;
}
void newton(int degree,const std::function<Z(int)>& f){
 std::vector<Z> a;for(int i=0;i<=degree;i++)a.push_back(f(13+i));
 assert(a[0]>0);for(int j=1;j<=degree;j++){for(int i=0;i<=degree-j;i++)a[i]=a[i+1]-a[i];assert(a[0]>=0);}
}
Z tri_eval(int n,int x,int y,int z,int u,int den){
 Z a=n+x,b=n+y,c=n+z,v=u,d=den;
 return v*v*v-(a*b+a*c+b*c)*v*d*d-2*a*b*c*d*d*d;
}
Z paw_eval(int n,int x,int y,int z,int u,int den){
 Z a=n+x,b=n+y,c=n+z,v=u,d=den;
 return v*v*v*v-(a*b+a*c+b*c+a)*v*v*d*d-2*a*b*c*v*d*d*d+a*b*c*d*d*d*d;
}
void check_large(){
 int tr=0,pa=0,is=0;
 for(int x=-10;x<=11;x++)for(int y=-10;y<=11;y++)for(int z=-10;z<=11;z++){
  int s=x+y+z;
  if(s==0&&(x||y||z))for(int h:{-11,11}){++tr;newton(1,[&](int n){return tri_eval(n,x,y,z,-20*n+h,20);});}
  if(s==-1&&(x!=-1||y||z)){
   ++pa;newton(2,[&](int n){return -paw_eval(n,x,y,z,-2*n-1,2);});
   ++pa;newton(2,[&](int n){return -paw_eval(n,x,y,z,-20*n+11,20);});
  }
  if(s<=-2){++is;newton(3,[&](int n){return paw_eval(n,x,y,z,6*n-2,3);});}
 }
 std::cout<<"Newton certificates: "<<tr<<" triangle, "<<pa<<" paw, "<<is<<" isolates"<<std::endl;
}
std::pair<std::vector<long long>,std::vector<long long>> deviations(const Graph&A,const std::vector<int>& w,int n){
 int m=w.size();std::vector<long long> lower,upper;
 std::vector<std::pair<int,int>> pairs={{1,2*n},{m-1,-n},{m,-n}};if(m>3)pairs.push_back({2,0});
 for(auto [k,t]:pairs){auto [l,r]=bracket(A,k,w);l-=D*t;r-=D*t;lower.push_back(std::max({0,l,-r}));upper.push_back(std::max(std::abs(l),std::abs(r)));}
 std::sort(lower.rbegin(),lower.rend());std::sort(upper.rbegin(),upper.rend());return {lower,upper};
}
void check_small(){
 for(int n=3;n<=12;n++){
  auto target=deviations(base(1),{n-1,n,n,1},n).second;
  assert(18*target[0]<11*D);assert(75*top(target,2)<77*D);assert(25*top(target,2)<27*D);assert(9*top(target,3)<11*D);
  std::array<int,4> count{},survive{};std::array<long long,3> mingap;mingap.fill(std::numeric_limits<long long>::max());
  for(int j=0;j<4;j++){
   auto A=base(j);int m=A.size();std::vector<int>w(m);
   std::function<void(int,int)> rec=[&](int i,int rem){
    if(i<m){for(int a=1;a<=rem-(m-i-1);a++){w[i]=a;rec(i+1,rem-a);}return;}
    if(j==0&&!(w[0]<=w[1]&&w[1]<=w[2]))return;
    if(j==1&&w[1]>w[2])return;
    if(j==0&&w==std::vector<int>{n,n,n})return;
    if(j==1&&w==std::vector<int>{n-1,n,n,1})return;
    ++count[j];
    if(2*w[0]*w[1]*w[2]<=2*n*n*n-6*n*n+2*n-1)return;
    if(inertia(A,200*n-77,100,w).pos<1||inertia(A,200*n+77,100,w).pos>0)return;
    if(inertia(A,-100*n-77,100,w).pos<m||inertia(A,-100*n+77,100,w).pos>m-2)return;
    if(j&&inertia(A,77,100,w).pos>=2)return;
    ++survive[j];auto lo=deviations(A,w,n).first;
    for(int k=1;k<=3;k++){long long gap=top(lo,k)-top(target,k);assert(gap>0);mingap[k-1]=std::min(mingap[k-1],gap);}
   };rec(0,3*n);
  }
  std::cout<<"n="<<n<<" tuples=";for(int v:count)std::cout<<v<<",";std::cout<<" surviving=";for(int v:survive)std::cout<<v<<",";
  std::cout<<" strict gaps/1e4=";for(auto v:mingap)std::cout<<v<<",";std::cout<<std::endl;
 }
}
int main(){check_rank();check_bases();check_large();check_small();}
