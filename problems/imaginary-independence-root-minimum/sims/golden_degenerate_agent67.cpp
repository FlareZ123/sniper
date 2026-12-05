// Exact directional exclusion of a bounded-degenerate maximum-clique exterior.
// Input: n r b t w0 w1 w2 w3; output: integer minimum and minimizing residue.
// b<=3, t<=4. All arithmetic in Z[x]/(x^4+3x^2+1).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t; using V=array<I,4>; using Z=__int128_t;
V add(V a,const V&b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
V X(V a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
Z dot(const V&a,const V&b){Z s=0;for(int i=0;i<4;i++)s+=Z(a[i])*b[i];return s;}
void print(Z a){if(a<0){cout<<'-';a=-a;}if(a>=10)print(a/10);cout<<char('0'+a%10);}
V B[6][32];
int pop(int s){return __builtin_popcount((unsigned)s);}
// All unlabeled simple graphs on k vertices, represented by lists of nonempty cliques.
vector<vector<int>> shapes(int k){
 vector<pair<int,int>> es;for(int u=0;u<k;u++)for(int v=u+1;v<k;v++)es.push_back({u,v});
 vector<vector<int>> fs;
 for(int e=0;e<(1<<(int)es.size());e++){
  vector<int>a(k);for(int i=0;i<(int)es.size();i++)if(e>>i&1){auto[u,v]=es[i];a[u]|=1<<v;a[v]|=1<<u;}
  vector<int>p(k);iota(p.begin(),p.end(),0);bool canonical=true;
  do{int ee=0;for(int i=0;i<(int)es.size();i++){auto[u,v]=es[i];if(a[p[u]]>>p[v]&1)ee|=1<<i;}if(ee<e){canonical=false;break;}}while(next_permutation(p.begin(),p.end()));
  if(!canonical)continue;
  vector<int>f;for(int s=1;s<(1<<k);s++){bool ok=true;for(int u=0;u<k;u++)if((s>>u&1)&&((s^(1<<u))&~a[u]))ok=false;if(ok)f.push_back(s);}fs.push_back(f);
 }
 return fs;
}
struct Minimum{bool have=false;V v{};Z z=0;void take(V u,const V&w){Z s=dot(u,w);if(!have||s<z){have=true;v=u;z=s;}}};
// Enumerate core atom populations for k labeled neighbor sets, with total <= cap
// (or exactly cap for a terminal induced subgraph). p[s] counts common members.
template<class F> void atoms(int k,int cap,bool exact,F visit){
 int N=1<<k;array<int,16>p{};
 auto rec=[&](auto&&self,int a,int d)->void{
  if(a==N){if(!exact||d==cap)visit(d,p);return;}
  if(exact&&a==N-1){int x=cap-d;for(int s=a;s;s=(s-1)&a)p[s]+=x;visit(cap,p);for(int s=a;s;s=(s-1)&a)p[s]-=x;return;}
  for(int x=0;x<=cap-d;x++){self(self,a+1,d+x);for(int s=a;s;s=(s-1)&a)p[s]++;}
  for(int s=a;s;s=(s-1)&a)p[s]-=cap-d+1;
 };rec(rec,0,0);
}
V bound(int n,int r,int b,int tail,const V&w){
 assert(4<=r&&r<n&&n<=31&&0<=b&&b<=3&&0<=tail&&tail<=4);
 int m=n-r; b=min(b,m-1);tail=min(tail,m);
 vector<Minimum>opt(b+1);
 for(int k=0;k<=b;k++){
  auto fs=shapes(k);atoms(k,r-1,false,[&](int d,const auto&p){
   for(const auto&f:fs){V v=B[1][d];bool ok=true;for(int s:f){int j=1+pop(s);if(p[s]>r-j){ok=false;break;}v=add(v,B[j][p[s]]);}if(ok)opt[k].take(v,w);}
  });
  if(k)opt[k].take(opt[k-1].v,w);assert(opt[k].have);
 }
 V z=B[0][r];
 if(tail){auto fs=shapes(tail);Minimum best;atoms(tail,r,true,[&](int,const auto&p){
  for(const auto&f:fs){V v{};bool ok=true;for(int s:f){int j=pop(s);if(p[s]>r-j){ok=false;break;}v=add(v,B[j][p[s]]);}if(ok)best.take(v,w);}
 });assert(best.have);z=add(z,best.v);}
 for(int k=tail;k<m;k++)z=add(z,opt[min(k,b)].v);
 return z;
}
int main(){B[0][0]={1,0,0,0};for(int d=1;d<32;d++)B[0][d]=add(B[0][d-1],X(B[0][d-1]));for(int j=1;j<6;j++)for(int d=0;d<32;d++)B[j][d]=X(B[j-1][d]);int n,r,b,t;V w;while(cin>>n>>r>>b>>t>>w[0]>>w[1]>>w[2]>>w[3]){V z=bound(n,r,b,t,w);cout<<n<<' '<<r<<' ';print(dot(z,w));for(I a:z)cout<<' '<<a;cout<<'\n'<<flush;}}
