// Same-subset inclusion-exclusion for A times C8 or C4 x C2.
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
struct Basis{array<R,12>b{};int mask=0;};
struct Recipe{vector<pair<int,int>>edges;int port;};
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
int m,dim; vector<int> mods; int card;
using Key=tuple<int,int,int,int,int,int>; // residual rank,c,d,primary e,b,degree in a
map<Key,long long> out;
vector<R> rows;
int mod(long long x,int M){return (x%M+M)%M;}
void unit(long long g){g=abs(g);if(!g)return;while(g%2==0)g/=2;while(g%3==0)g/=3;assert(g==1);}
void norm(R &r){long long g=0;for(int i=0;i<dim;i++)g=gcd(g,r[i]);if(!g)return;unit(g);for(int i=0;i<dim;i++)if(r[i]){if(r[i]<0)g=-g;break;}for(int i=0;i<dim;i++)r[i]/=g;}
void addQ(Basis &B,R r){for(int k=0;k<dim;k++)if(r[k]){if(!(B.mask>>k&1)){norm(r);unit(r[k]);B.b[k]=r;B.mask|=1<<k;return;}auto &b=B.b[k];unit(b[k]);auto c=r[k];for(int j=k;j<dim;j++){assert(abs(b[k])<1000000&&abs(c)<1000000&&abs(r[j])<1000000&&abs(b[j])<1000000);r[j]=b[k]*r[j]-c*b[j];}norm(r);}}
void normalize(R &r,int k,int M){int p=gcd((int)r[k],M);int c=1;while(mod(c*r[k],M)!=p){c+=2;assert(c<M);}for(int j=k;j<dim;j++)r[j]=mod(c*r[j],M);}
// Triangular row module over Z/(2^k), closed under annihilator multiples.
void addP(Basis &B,R r,int M){for(int k=0;k<dim;k++)r[k]=mod(r[k],M);for(int k=0;k<dim;k++)if(r[k]){
 int p=gcd((int)r[k],M);
 if(!(B.mask>>k&1)){normalize(r,k,M);B.b[k]=r;B.mask|=1<<k;if(p>1){R ann{};for(int j=k+1;j<dim;j++)ann[j]=mod((M/p)*r[j],M);addP(B,ann,M);}return;}
 if(B.b[k][k]>p){R old=B.b[k];normalize(r,k,M);B.b[k]=r;R ann{};if(p>1){for(int j=k+1;j<dim;j++)ann[j]=mod((M/p)*r[j],M);addP(B,ann,M);}r=old;}
 p=B.b[k][k];assert(r[k]%p==0);int c=r[k]/p;for(int j=k;j<dim;j++)r[j]=mod(r[j]-c*B.b[k][j],M);
}}
bool equal(Basis const&A,Basis const&B){return A.mask==B.mask&&A.b==B.b;}
void visit(int i,Basis const& Q,vector<Basis>const& F,int sign){if(i==(int)rows.size()){
 int q=Q.mask>>m,rankq=__builtin_popcount(Q.mask&((1<<m)-1)),code=__builtin_popcount(q),c=0,d=0;
 if(code==1){int k=(q&1)?m:m+1;c=Q.b[k][m];d=Q.b[k][m+1];unit(d);unit(d-c);}
 long long ways=1; for(size_t s=0;s<mods.size();s++){int M=mods[s];auto &B=F[s];for(int k=0;k<m;k++)ways*= (B.mask>>k&1)? B.b[k][k]:M;}
 for(int E=0;E<card;E++)for(int C=0;C<card;C++){
 int e=E,b=C;bool ok=true;for(size_t s=0;s<mods.size();s++){int M=mods[s],x=e%M,y=b%M; e/=M;b/=M;auto &B=F[s];for(int k=m;k<dim;k++)if(B.mask>>k&1)if(mod(B.b[k][m]*x+B.b[k][m+1]*y,M))ok=false;}
 if(ok)out[{code,c,d,E,C,m-rankq}]+=sign*ways;}
 return;}
 Basis Q2=Q;vector<Basis>F2=F;addQ(Q2,rows[i]);bool same=Q2.mask==Q.mask;for(size_t s=0;s<mods.size();s++){addP(F2[s],rows[i],mods[s]);same= same&&equal(F2[s],F[s]);}if(same)return;
 visit(i+1,Q,F,sign);visit(i+1,Q2,F2,-sign);
}
void check_graph(Recipe const&r,vector<vector<int>> const&rot){
 int n=rot.size();set<pair<int,int>> edges(r.edges.begin(),r.edges.end());assert(edges.size()==r.edges.size());
 for(int v=0;v<n;v++){set<int> nbr;for(auto [a,b]:r.edges){assert(0<=a&&a<b&&b<n);if(a==v)nbr.insert(b);if(b==v)nbr.insert(a);}assert(nbr.size()==(v==r.port?2:3));assert(set<int>(rot[v].begin(),rot[v].end())==nbr&&rot[v].size()==nbr.size());}
 set<int> reached={r.port};for(int i=0;i<n;i++)for(auto[a,b]:r.edges)if(reached.count(a)||reached.count(b)){reached.insert(a);reached.insert(b);}assert((int)reached.size()==n);
 set<pair<int,int>> darts;for(int v=0;v<n;v++)for(int w:rot[v])darts.insert({v,w});int faces=0;
 while(!darts.empty()){auto start=*darts.begin(),cur=start;faces++;do{assert(darts.erase(cur)==1);auto[v,w]=cur;auto const&t=rot[w];int j=find(t.begin(),t.end(),v)-t.begin();assert(j<(int)t.size());cur={w,t[(j+1)%t.size()]};}while(cur!=start);}assert(n-(int)r.edges.size()+faces==2);
}
int main(int argc,char**argv){assert(argc>=2);card=1;for(int i=1;i<argc;i++){int M=atoi(argv[i]);assert(M>=2&&(M&(M-1))==0);mods.push_back(M);card*=M;}assert(card<=16);
 for(int id=0;id<(int)recipes.size();id++){auto r=recipes[id];check_graph(r,rotations[id]);m=r.edges.size();dim=m+2;int n=rotations[id].size();vector<R> W(n);for(int j=0;j<m;j++){auto[a,b]=r.edges[j];W[a][j]=W[b][j]=1;}W[r.port][m]=1;R fixed=W[r.port];fixed[m]=0;fixed[m+1]=-1;rows.clear();for(int j=0;j<m;j++){R x{};x[j]=1;rows.push_back(x);}for(auto[a,b]:r.edges){R x{};for(int j=0;j<dim;j++)x[j]=W[a][j]-W[b][j];rows.push_back(x);}Basis Q;vector<Basis> F(mods.size());out.clear();addQ(Q,fixed);for(size_t s=0;s<mods.size();s++)addP(F[s],fixed,mods[s]);visit(0,Q,F,1);cout<<"CAP "<<id<<"\n";for(auto [k,v]:out)if(v){auto [t,c,d,e,b,deg]=k;cout<<t<<' '<<c<<' '<<d<<' '<<e<<' '<<b<<' '<<deg<<' '<<v<<'\n';}}
}
