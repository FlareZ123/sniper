// Exact order-nine census. No third-party C++ library.
// Input: one decimal edge mask per 7-vertex graph atlas representative.
// The input's completeness is independently verified by canonical orbits.
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <set>
#include <map>
#include <unordered_set>
#include <algorithm>
#include <cassert>
#include <cstdint>
using namespace std;
using Mask=uint64_t;
int ids[10][10];
void init(int n){int k=0;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)ids[a][b]=ids[b][a]=k++;}
int fact(int n){int z=1;for(int i=1;i<=n;i++)z*=i;return z;}
pair<Mask,int> canonical(Mask m,int n){
 int deg[10]={}; vector<pair<int,int>> edges;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(m>>ids[a][b]&1){deg[a]++;deg[b]++;edges.emplace_back(a,b);}
 vector<vector<int>> D(n);for(int a=0;a<n;a++)D[deg[a]].push_back(a);vector<vector<int>> groups;for(auto &g:D)if(g.size())groups.push_back(g);
 Mask best=~Mask(0);int count=0;int pos[10];auto go=[&](auto&&self,int g,int j)->void{if(g==(int)groups.size()){Mask code=0;for(auto [a,b]:edges)code|=Mask(1)<<ids[pos[a]][pos[b]];if(code<best){best=code;count=1;}else if(code==best)count++;return;}auto &v=groups[g];do{for(int i=0;i<(int)v.size();i++)pos[v[i]]=j+i;self(self,g+1,j+v.size());}while(next_permutation(v.begin(),v.end()));};go(go,0,0);return {best,count};
}
struct Part{Mask forbidden;int k;array<int,10> blocks;};
vector<Part> partitions(int n){vector<Part> out;array<int,10> b={};auto go=[&](auto&&self,int v,int k,Mask m)->void{if(v==n){out.push_back({m,k,b});return;}for(int i=0;i<k;i++){Mask mm=m;for(int j=0;j<v;j++)if(b[i]>>j&1)mm|=Mask(1)<<ids[j][v];b[i]|=1<<v;self(self,v+1,k,mm);b[i]^=1<<v;}b[k]=1<<v;self(self,v+1,k+1,m);b[k]=0;};go(go,0,0,0);return out;}
using Vec=array<int,10>;
struct Hash {size_t operator()(const Vec&a)const{size_t h=0;for(int x:a)h=h*1000003+x;return h;}};
pair<int64_t,int64_t> rem(const Vec&a,int n,int64_t b,int64_t c){int64_t x=1,y=0,u=0,v=0;for(int k=1;k<=n;k++){int64_t xx=-(k-1)*x-c*y,yy=x+(b-k+1)*y;x=xx;y=yy;u+=a[k]*x;v+=a[k]*y;}return {u,v};}
int main(int argc,char**argv){
 assert(argc==3);
 vector<Mask> seed7;ifstream in(argv[1]);Mask m;while(in>>m){assert(m<(1ULL<<21));seed7.push_back(m);}assert(seed7.size()==1044);
 init(7);uint64_t orbit=0;set<Mask> codes;for(auto x:seed7){auto [c,a]=canonical(x,7);assert(codes.insert(c).second);assert(fact(7)%a==0);orbit+=fact(7)/a;}assert(orbit==(1ULL<<21));cout<<"n7 orbit sum "<<orbit<<endl;
 int old[10][10];for(int i=0;i<7;i++)for(int j=0;j<7;j++)old[i][j]=ids[i][j];init(8);map<Mask,int> atlas;
 for(auto x:seed7){Mask base=0;for(int a=0;a<7;a++)for(int b=a+1;b<7;b++)if(x>>old[a][b]&1)base|=Mask(1)<<ids[a][b];for(int s=0;s<128;s++){Mask y=base;for(int i=0;i<7;i++)if(s>>i&1)y|=Mask(1)<<ids[i][7];auto [c,a]=canonical(y,8);auto [it,neww]=atlas.emplace(c,a);assert(it->second==a);}}
 orbit=0;for(auto [c,a]:atlas){assert(fact(8)%a==0);orbit+=fact(8)/a;}assert(orbit==(1ULL<<28));cout<<"n8 atlas "<<atlas.size()<<" orbit sum "<<orbit<<endl;
 vector<Part> ps=partitions(8);assert(ps.size()==4140);unordered_set<Vec,Hash> seen;int64_t count=0;map<pair<int,int>,pair<int64_t,Vec>> hit;
 vector<pair<int,int>> tests={{0,1},{1,2},{-1,1},{-1,2},{-1,3},{-1,4},{-2,2},{-2,3}};
 for(auto [mask,a]:atlas){int A[9]={};int D[9][256]={};for(auto p:ps)if(!(mask&p.forbidden)){A[p.k]++;for(int i=0;i<p.k;i++)D[p.k][p.blocks[i]]++;}
  for(int k=1;k<=8;k++)for(int bit=0;bit<8;bit++)for(int s=0;s<256;s++)if(s>>bit&1)D[k][s]+=D[k][s^(1<<bit)];
  for(int s=0;s<256;s++){Vec v={};for(int k=1;k<=9;k++)v[k]=A[k-1]+(k<=8?D[k][s]:0);assert(v[9]==1);count++;if(seen.insert(v).second){for(auto [b,c]:tests)if(rem(v,9,b,c)==make_pair<int64_t,int64_t>(0,0)){auto& h=hit[{b,c}];h.first++;h.second=v;cout<<"hit b,c "<<b<<' '<<c<<" mask8 "<<mask<<" nonneighbors "<<s<<endl;}}}
 }
 cout<<"extensions9 "<<count<<" distinct "<<seen.size()<<endl;assert(count==3160576&&seen.size()==23075&&hit.empty());
 ofstream out(argv[2]);for(auto v:seen){for(int i=1;i<=9;i++)out<<v[i]<<(i==9?'\n':' ');}
}
