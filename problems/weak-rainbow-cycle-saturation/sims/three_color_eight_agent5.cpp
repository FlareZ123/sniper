// Self-contained C++17 certificate for s_3(8)=14.
// g++ -O3 -std=c++17 three_color_eight_agent5.cpp -o /tmp/eight && /tmp/eight
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
using U=uint32_t;
constexpr int N=8;
using Graph=array<U,N>;
using Col=array<array<U,3>,N>;
using Edge=pair<int,int>;
int pc(U x){return __builtin_popcount(x);}
void add(Graph &g,int x,int y){g[x]|=1u<<y;g[y]|=1u<<x;}
void del(Graph &g,int x,int y){g[x]^=1u<<y;g[y]^=1u<<x;}
int edge_count(const Graph &g){int z=0;for(U x:g)z+=pc(x);return z/2;}
// Optimistic (C=null) or exact local blocker rule.
bool legal(const Graph&I,const Graph&A,int x,int y,const Col*C){
 if(A[x]&A[y])return true;
 if(!C){int ii=pc(I[x]&I[y]),mi=pc((I[x]&A[y])|(A[x]&I[y]));return ii>=3||mi>=4||(ii>=1&&mi>=2);}
 int intersection=7,repeated=0;
 for(int a=0;a<3;++a){
  for(int b=a+1;b<3;++b)if(((*C)[x][a]&(*C)[y][b])|((*C)[x][b]&(*C)[y][a]))intersection&=(1<<a)|(1<<b);
  if(pc(((*C)[x][a]&A[y])|((*C)[y][a]&A[x]))>=2)repeated|=1<<a;
 }
 return !intersection||pc(repeated)>=2||(repeated&&!(intersection&repeated));
}
// Monotonicity: legal insertions never become illegal as more edges are added.
bool closes(const Graph&I,const Col*C=nullptr){
 Graph A{};int left=N*(N-1)/2-edge_count(I);bool progress=true;
 while(progress&&left){progress=false;for(int x=0;x<N;++x)for(int y=x+1;y<N;++y)
  if(!((I[x]|A[x])>>y&1)&&legal(I,A,x,y,C)){add(A,x,y);--left;progress=true;}}
 return !left;
}
// Exhaust every labelled graph with a fixed degree sequence.
Graph G{};array<int,N> deg{};uint64_t total=0,passed=0;bool second=false;
void inspect(){
 ++total;if(!closes(G))return;++passed;assert(second);
 assert(G[0]&2u);U X=G[0]&~3u,Y=G[1]&~3u;
 assert(pc(X)==3&&pc(Y)==3&&!(X&Y)&&(X|Y)==252u);
 // Each low vertex has exactly two neighbours across the low bipartition.
 for(int v=2;v<N;++v){if(X>>v&1)assert(pc(G[v]&Y)==2);else assert(pc(G[v]&X)==2);}
}
void gen(int u);
void pick(int u,int v,int k){
 if(!k){int sum=0,mx=0;for(int i=u+1;i<N;++i){sum+=deg[i];mx=max(mx,deg[i]);if(deg[i]>N-u-2)return;}if(sum%2||mx>sum-mx)return;gen(u+1);return;}
 int available=0;for(int i=v;i<N;++i)if(deg[i])++available;if(available<k)return;
 for(int j=v;j<N;++j)if(deg[j]){--deg[j];add(G,u,j);pick(u,j+1,k-1);del(G,u,j);++deg[j];}
}
void gen(int u){if(u==N){inspect();return;}if(deg[u]<=N-u-1)pick(u,u+1,deg[u]);}
// All set partitions into <=3 blocks, modulo permutations of color names.
vector<Edge> representative={{0,1},{0,2},{0,3},{0,4},{1,5},{1,6},{1,7},{2,5},{2,6},{3,5},{3,7},{4,6},{4,7}};
Graph I{};Col C{};uint64_t partitions=0;
void colors(int i,int used){
 if(i==(int)representative.size()){++partitions;assert(!closes(I,&C));return;}
 auto [x,y]=representative[i];for(int c=0;c<=min(used,2);++c){C[x][c]|=1u<<y;C[y][c]|=1u<<x;colors(i+1,max(used,c+1));C[x][c]^=1u<<y;C[y][c]^=1u<<x;}
}
int main(){
 deg={5,3,3,3,3,3,3,3};gen(0);assert(total==9660&&passed==0);cout<<"degree-5: "<<total<<", optimistic "<<passed<<"\n";
 second=true;total=passed=0;deg={4,4,3,3,3,3,3,3};gen(0);assert(total==15740&&passed==120);cout<<"two degree-4: "<<total<<", optimistic "<<passed<<" (one isomorphism type)\n";
 for(auto[x,y]:representative)add(I,x,y);colors(0,0);assert(partitions==265721);cout<<"color partitions excluded: "<<partitions<<"\n";
 // Exact 14-edge witness and fixed order.
 representative.push_back({2,7});add(I,2,7);
 vector<int> witness={1,1,2,3,1,3,2,3,2,2,3,2,1,1};
 for(int i=0;i<14;++i){auto[x,y]=representative[i];int c=witness[i]-1;C[x][c]|=1u<<y;C[y][c]|=1u<<x;}
 vector<Edge> order={{0,6},{0,7},{1,2},{1,4},{2,3},{2,4},{3,4},{5,7},{6,7},{0,5},{1,3},{3,6},{4,5},{5,6}};
 Graph A{};for(auto[x,y]:order){assert(!((I[x]|A[x])>>y&1)&&legal(I,A,x,y,&C));add(A,x,y);}assert(edge_count(I)+edge_count(A)==28);
 cout<<"14-edge witness: all "<<order.size()<<" additions universally valid\n";
}
