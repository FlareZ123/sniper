// Exact column-layer enumeration for all-heavy (n,m)=(19,7).
// C++17; default E>=26. Optional lower/upper E and --emit.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
constexpr int m=7,a=12,CAP=347;
using A=array<int,m>; using Mat=array<A,m>;
int C(int x){return x*(x-1)/2;}
struct Pattern { A v; int e,cost,doubles; uint32_t any,two; uint64_t packed; };
vector<Pattern> pat[m];
vector<int> allowed[m][43][29];
int minE=26,maxE=28, bestE[8][43], pp[m][m];
uint64_t nodes[m+1]{}, labeled[29]{}, canonical[29]{};
Mat g{}; vector<A> perms,stab; int mult=1; bool emit=false;
constexpr uint64_t lane1=(1ull<<0)|(1ull<<5)|(1ull<<10)|(1ull<<15)|(1ull<<20)|(1ull<<25)|(1ull<<30);
void patterns(int z,int i,A&v){
 if(i==m){int x=0,y=0;uint64_t packed=0;uint32_t any=0,two=0;
  for(int b=0;b<m;b++)if(b!=z){x+=v[b]>0;y+=v[b]>1;packed|=uint64_t(v[b])<<(5*b);}
  int cost=C(x+1)+C(y+1);if(cost>42)return;
  for(int b=0;b<m;b++)for(int c=b+1;c<m;c++){
   int w=min(v[b],v[c]);if(w)any|=1u<<pp[b][c];if(w==2)two|=1u<<pp[b][c];}
  pat[z].push_back({v,x+y,cost,y,any,two,packed});return;
 }
 if(i==z){v[i]=3;patterns(z,i+1,v);return;}
 for(int k=0;k<=2;k++){v[i]=k;patterns(z,i+1,v);}
}
bool least(){
 for(auto const&p:stab){int comp=0;
  for(int b=0;b<m&&!comp;b++)for(int z=0;z<m;z++)if(g[p[b]][p[z]]!=g[b][z]){comp=g[p[b]][p[z]]<g[b][z]?-1:1;break;}
  if(comp<0)return false;
 }
 return true;
}
void dfs(int z,int E,int B,uint32_t used1,uint32_t used2,uint64_t es,int d){
 nodes[z]++;
 if(z==m){if(E<minE||E>maxE)return;int M=d;
  for(int b=0;b<m;b++){int e=(es>>(5*b))&31;assert(e<=9);g[b][b]=a-e;M+=C(a-e);}
  if(M>CAP)return;labeled[E]+=mult;if(!least())return;canonical[E]++;
  if(emit){cout<<E;for(auto&r:g)for(int c:r)cout<<' '<<c;cout<<'\n';}return;
 }
 for(int j:allowed[z][B][E]){auto const&p=pat[z][j];
  if((used2&p.any)||(used1&p.two))continue;
  uint64_t ne=es+p.packed;
  // Five-bit lanes contain at most 11 before this test, so adding 6
  // causes the lane's 16 bit to be set exactly when its sum exceeds 9.
  if((ne+6*lane1)&(16*lane1))continue;
  if(z==0){if(!is_sorted(p.v.begin()+1,p.v.end()))continue;stab.clear();
   for(auto const&q:perms){bool same=true;for(int b=1;b<m;b++)if(p.v[q[b]]!=p.v[b])same=false;if(same)stab.push_back(q);}
   assert(720%stab.size()==0);mult=720/stab.size();}
  for(int b=0;b<m;b++)if(b!=z)g[b][z]=p.v[b];
  dfs(z+1,E+p.e,B-p.cost,used1|p.any,used2|p.two|(used1&p.any),ne,d+p.doubles);
 }
}
int main(int argc,char**argv){
 if(argc>1)minE=stoi(argv[1]);if(argc>2)maxE=stoi(argv[2]);emit=argc>3&&string(argv[3])=="--emit";
 if(minE<0||maxE>28||minE>maxE)return 2;
 int k=0;for(int b=0;b<m;b++)for(int c=b+1;c<m;c++)pp[b][c]=k++;
 for(int z=0;z<m;z++){A v{};patterns(z,0,v);}
 for(int j=1;j<=m;j++)for(int B=0;B<=42;B++)for(auto const&p:pat[0])if(p.cost<=B)
  bestE[j][B]=max(bestE[j][B],p.e+bestE[j-1][B-p.cost]);
 for(int z=0;z<m;z++)for(int B=0;B<=42;B++)for(int E=0;E<=maxE;E++)for(int j=0;j<(int)pat[z].size();j++){
  auto const&p=pat[z][j];if(p.cost<=B&&E+p.e<=maxE&&E+p.e+bestE[m-z-1][B-p.cost]>=minE)allowed[z][B][E].push_back(j);}
 A q{};iota(q.begin(),q.end(),0);do{perms.push_back(q);}while(next_permutation(q.begin()+1,q.end()));
 dfs(0,0,42,0,0,0,0);
 cerr<<"nodes";for(auto x:nodes)cerr<<' '<<x;cerr<<'\n';
 for(int E=minE;E<=maxE;E++)cerr<<"E="<<E<<" labeled="<<labeled[E]<<" canonical="<<canonical[E]<<'\n';
}
