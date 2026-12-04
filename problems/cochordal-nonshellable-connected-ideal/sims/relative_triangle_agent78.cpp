// Exact F2 CM, exact relative shelling and colored-edge criterion.
// g++ -O3 -std=c++20 relative_triangle_agent78.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using U=uint64_t;
int n,eid[10][10]; vector<int> base,extra;
U em(int f){U a=0;for(int i=0;i<n;i++)if(f>>i&1)for(int j=i+1;j<n;j++)if(f>>j&1)a|=U(1)<<eid[i][j];return a;}
int flood(int s,const array<int,10>& adj){int old=0;while(s!=old){old=s;for(int i=0;i<n;i++)if(old>>i&1)s|=adj[i];}return s;}
bool cm(const vector<int>& fs){
 array<int,10> g{};array<array<int,10>,10> links{};U edges=0;array<U,45> basis{};int rank=0,vs=0;
 for(int f:fs){vs|=f;U e=em(f);edges|=e;while(e){int k=63-__builtin_clzll(e);if(basis[k])e^=basis[k];else{basis[k]=e;++rank;break;}}
  for(int i=0;i<n;i++)if(f>>i&1){g[i]|=f^(1<<i);for(int j=0;j<n;j++)if(j!=i&&(f>>j&1))links[i][j]|=f^(1<<i)^(1<<j);}}
 if(flood(vs&-vs,g)!=vs)return false;for(int i=0;i<n;i++)if(vs>>i&1){int s=g[i]&-g[i];if(flood(s,links[i])!=g[i])return false;}
 return rank==__builtin_popcountll(edges)-__builtin_popcount((unsigned)vs)+1;
}
bool onefiber(const vector<int>& fs){for(int i=0;i<3;i++){int s=0;array<int,10> a{};for(int f:fs)if(f>>i&1){int out=f&~7;s|=out;if(__builtin_popcount((unsigned)out)==2)for(int j=3;j<n;j++)if(out>>j&1)a[j]|=out^(1<<j);}if(s&&flood(s&-s,a)==s)return true;}return false;}
bool criterion(const vector<int>& fs){
 for(int a=0;a<3;a++)for(int b=a+1;b<3;b++){
  array<int,30> adj{};vector<pair<int,int>> omitted;
  for(int f:fs){int p=f&7,out=f&~7;
   if(__builtin_popcount((unsigned)p)==1){int i=__builtin_ctz((unsigned)p),u=__builtin_ctz((unsigned)out),v=__builtin_ctz((unsigned)(out&(out-1)));u+=i*n;v+=i*n;adj[u]|=1<<v;adj[v]|=1<<u;}
   if(__builtin_popcount((unsigned)p)==2){int i=__builtin_ctz((unsigned)p),j=__builtin_ctz((unsigned)(p&(p-1))),u=__builtin_ctz((unsigned)out);int x=i*n+u,y=j*n+u;if(i==a&&j==b)omitted.push_back({x,y});else{adj[x]|=1<<y;adj[y]|=1<<x;}}
  }
  for(auto [x,y]:omitted){int s=1<<x,old=0;while(s!=old){old=s;for(int z=0;z<3*n;z++)if(old>>z&1)s|=adj[z];}if(s>>y&1)return true;}
 }return false;
}
// All outside faces are present. A facet is legal iff it shares an edge and every
// already present vertex belongs to a shared edge. Safe closure adds every legal
// facet introducing no new root, then branches on a new root (depth at most 3).
bool legal(int f,int v,U e){U common=em(f)&e;if(!common)return false;int covered=0;for(int i=0;i<n;i++)if(f>>i&1)for(int j=i+1;j<n;j++)if((f>>j&1)&&(common>>eid[i][j]&1))covered|=(1<<i)|(1<<j);return (f&v&~covered)==0;}
bool shell(const vector<int>& fs,U used,int v,U e,vector<int>& order){const int k=fs.size();U all=(U(1)<<k)-1;bool change=true;while(change){change=false;for(int j=0;j<k;j++)if(!(used>>j&1)){int f=fs[j];if((f&~v)==0&&legal(f,v,e)){used|=U(1)<<j;e|=em(f);order.push_back(f);change=true;}}}if(used==all)return true;for(int j=0;j<k;j++)if(!(used>>j&1)){int f=fs[j];if((f&~v)&&legal(f,v,e)){vector<int> trial=order;trial.push_back(f);if(shell(fs,used|(U(1)<<j),v|f,e|em(f),trial)){order=move(trial);return true;}}}return false;}
void setup(int N){n=N;base.clear();extra.clear();int k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)eid[i][j]=eid[j][i]=k++;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int l=j+1;l<n;l++){int f=(1<<i)|(1<<j)|(1<<l);if(f==7)continue;((f&7)?extra:base).push_back(f);}assert(extra.size()<64);}
void run(int N,int reps){setup(N);U be=0;int bv=0;for(int f:base){be|=em(f);bv|=f;}mt19937_64 rng(7803869+N);int64_t cmcount=0,onecount=0,fail=0;int64_t cases=reps?reps:(U(1)<<extra.size());for(int64_t t=0;t<cases;t++){U m=t;if(reps){m=0;int p=10+int(rng()%81);for(int j=0;j<(int)extra.size();j++)if(rng()%100<(unsigned)p)m|=U(1)<<j;}vector<int> fs=base,add;int pairs=0;for(int j=0;j<(int)extra.size();j++)if(m>>j&1){int f=extra[j];fs.push_back(f);add.push_back(f);if(__builtin_popcount((unsigned)(f&7))==2)pairs|=1<<(f&7);}if(pairs!=((1<<3)|(1<<5)|(1<<6)))continue;if(!cm(fs))continue;++cmcount;bool one=onefiber(fs);onecount+=one;vector<int> order;bool ok=shell(add,0,bv,be,order);assert(ok==criterion(fs));if(ok){int v=bv;U e=be;assert(order.size()==add.size());for(int f:order){assert(legal(f,v,e));v|=f;e|=em(f);}}else{++fail;assert(!one);if(fail<=2){cout<<"relative obstruction n="<<n<<" mask="<<m<<" facets:";for(int f:fs)cout<<" "<<f;cout<<"\n";}}}cout<<"n="<<n<<" cases="<<cases<<" CM(F2)="<<cmcount<<" one-fiber="<<onecount<<" exact relative failures="<<fail<<"\n";}
int main(){run(6,0);run(7,150000);run(8,150000);}
