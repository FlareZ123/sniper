// Exact inclusion-exclusion profiles over A x C9, with |A| coprime to 6.
// Compile with g++ -O3 -std=c++17. Output integer polynomial terms.
#include <array>
#include <vector>
#include <map>
#include <set>
#include <tuple>
#include <iostream>
#include <numeric>
#include <algorithm>
#include <cstdlib>
#include <cassert>
using namespace std;
using R=array<long long,12>;
struct Basis{array<R,12>b{}; int mask=0;};
struct Recipe {vector<pair<int,int>>edges; int port;};
vector<Recipe> recipes={
 {{{0,2},{0,3},{0,4},{1,2},{1,3},{1,4},{2,4}},3},
 {{{0,3},{0,4},{1,2},{1,3},{1,4},{2,5},{2,6},{3,6},{4,5},{5,6}},0},
 {{{0,1},{0,5},{0,6},{1,2},{1,6},{2,3},{2,4},{3,4},{4,5},{5,6}},3},
 {{{0,1},{0,3},{0,5},{1,2},{1,5},{2,3},{2,6},{3,6},{4,5},{4,6}},4}};
vector<vector<vector<int>>> rotations={
 {{2,4,3},{2,3,4},{0,1,4},{1,0},{1,0,2}},
 {{3,4},{3,4,2},{5,6,1},{0,1,6},{1,0,5},{4,6,2},{2,5,3}},
 {{1,6,5},{0,2,6},{1,3,4},{2,4},{3,5,2},{4,0,6},{5,0,1}},
 {{1,5,3},{0,2,5},{1,3,6},{2,0,6},{6,5},{4,0,1},{3,4,2}}};
set<long long> units;
int m,dim;
using Key=tuple<int,int,int,int,int,int>; // residual rank,c,d,e_C3,b_C3,degree a
map<Key,long long> out;
vector<R> rows;
long long p3[21];
vector<pair<int,int>> types;
int type9(int e,int b){int k=100;for(int u:{1,2,4,5,7,8})k=min(k,9*(e*u%9)+(b*u%9));return k;}
void unit(long long g){g=abs(g); if(g){units.insert(g);while(g%2==0)g/=2;while(g%3==0)g/=3;assert(g==1);}}
void norm(R &r){long long g=0; for(int i=0;i<dim;i++)g=gcd(g,r[i]);if(g==0)return;unit(g);for(int i=0;i<dim;i++)if(r[i]){if(r[i]<0)g=-g;break;}for(int i=0;i<dim;i++)r[i]/=g;}
void addQ(Basis &B,R r){for(int k=0;k<dim;k++)if(r[k]){if(!(B.mask>>k&1)){norm(r);unit(r[k]);B.b[k]=r;B.mask|=1<<k;return;}auto &b=B.b[k];unit(b[k]);auto c=r[k];for(int j=k;j<dim;j++){assert(abs(b[k])<1000000&&abs(c)<1000000&&abs(r[j])<1000000&&abs(b[j])<1000000);r[j]=b[k]*r[j]-c*b[j];}norm(r);}}
int mod(long long n){return (n%9+9)%9;}
int inv(int n){for(int i=1;i<9;i++)if(n*i%9==1)return i;assert(false);return 0;}
// Howell-style triangular row module, including the annihilator of every 3-pivot.
void add9(Basis &B,R r){for(int k=0;k<dim;k++)r[k]=mod(r[k]);for(int k=0;k<dim;k++)if(r[k]){
  if(!(B.mask>>k&1)){
    int c=r[k]%3?inv(r[k]):(r[k]==3?1:2);for(int j=k;j<dim;j++)r[j]=mod(c*r[j]);B.b[k]=r;B.mask|=1<<k;
    if(r[k]==3){R ann{};for(int j=k+1;j<dim;j++)ann[j]=mod(3*r[j]);add9(B,ann);}return;
  }
  if(B.b[k][k]==3&&r[k]%3){R old=B.b[k];int c=inv(r[k]);for(int j=k;j<dim;j++)r[j]=mod(c*r[j]);B.b[k]=r;r=old;}
  int p=B.b[k][k];assert(p==1||p==3);assert(r[k]%p==0);int c=r[k]/p;for(int j=k;j<dim;j++)r[j]=mod(r[j]-c*B.b[k][j]);
}}
void visit(int i,Basis const& Q,Basis const& F,int sign){if(i==(int)rows.size()){
 int q=Q.mask>>m;int rankq=__builtin_popcount(Q.mask&((1<<m)-1));int code=__builtin_popcount(q),c=0,d=0;
 if(code==1){int k=(q&1)?m:m+1;c=Q.b[k][m];d=Q.b[k][m+1];unit(d);unit(d-c);}
 int freeexp=0;for(int k=0;k<m;k++)if(!(F.mask>>k&1))freeexp+=2;else if(F.b[k][k]==3)freeexp++;
 for(int ty=0;ty<(int)types.size();ty++){auto [e,b]=types[ty];bool ok=true;for(int k=m;k<dim;k++)if(F.mask>>k&1)if(mod(F.b[k][m]*e+F.b[k][m+1]*b))ok=false;
 if(ok)out[{code,c,d,ty,0,m-rankq}]+=sign*p3[freeexp];}
 return;}
 Basis Q2=Q,F2=F;addQ(Q2,rows[i]);add9(F2,rows[i]);if(Q2.mask==Q.mask&&F2.mask==F.mask&&F2.b==F.b)return;
 visit(i+1,Q,F,sign);visit(i+1,Q2,F2,-sign);
}
void check_graph(Recipe const&r,vector<vector<int>> const&rot){
 int n=rot.size();set<pair<int,int>> edges(r.edges.begin(),r.edges.end());assert(edges.size()==r.edges.size());
 for(int v=0;v<n;v++){set<int> nbr;for(auto [a,b]:r.edges){assert(0<=a&&a<b&&b<n);if(a==v)nbr.insert(b);if(b==v)nbr.insert(a);}assert(nbr.size()==(v==r.port?2:3));assert(set<int>(rot[v].begin(),rot[v].end())==nbr&&rot[v].size()==nbr.size());}
 set<int> reached={r.port};for(int i=0;i<n;i++)for(auto[a,b]:r.edges)if(reached.count(a)||reached.count(b)){reached.insert(a);reached.insert(b);}assert((int)reached.size()==n);
 set<pair<int,int>> darts;for(int v=0;v<n;v++)for(int w:rot[v])darts.insert({v,w});int faces=0;
 while(!darts.empty()){auto start=*darts.begin(),cur=start;faces++;do{assert(darts.erase(cur)==1);auto[v,w]=cur;auto const&t=rot[w];int j=find(t.begin(),t.end(),v)-t.begin();assert(j<(int)t.size());cur={w,t[(j+1)%t.size()]};}while(cur!=start);}
 assert(n-(int)r.edges.size()+faces==2);
}
int main(){p3[0]=1;for(int i=1;i<=20;i++)p3[i]=3*p3[i-1];for(int e=0;e<9;e++)for(int b=0;b<9;b++)if(type9(e,b)==9*e+b)types.push_back({e,b});cerr<<"TYPES "<<types.size()<<"\n";
 for(int id=0;id<(int)recipes.size();id++){auto r=recipes[id];check_graph(r,rotations[id]);m=r.edges.size();dim=m+2;int n=rotations[id].size();vector<R> W(n);for(int j=0;j<m;j++){auto[a,b]=r.edges[j];W[a][j]=W[b][j]=1;}W[r.port][m]=1;R fixed=W[r.port];fixed[m]=0;fixed[m+1]=-1;rows.clear();for(int j=0;j<m;j++){R x{};x[j]=1;rows.push_back(x);}for(auto[a,b]:r.edges){R x{};for(int j=0;j<dim;j++)x[j]=W[a][j]-W[b][j];rows.push_back(x);}Basis Q,F;units.clear();out.clear();addQ(Q,fixed);add9(F,fixed);visit(0,Q,F,1);cout<<"CAP "<<id<<"\n";for(auto [k,v]:out)if(v){auto [t,c,d,e,b,deg]=k;cout<<t<<' '<<c<<' '<<d<<' '<<e<<' '<<b<<' '<<deg<<' '<<v<<'\n';}cerr<<"CAP "<<id<<" units:";for(auto u:units)cerr<<' '<<u;cerr<<"\n";}
}
