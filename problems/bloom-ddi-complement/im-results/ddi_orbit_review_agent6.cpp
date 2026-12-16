// Independent enumeration: quotient the induced graph on unanchored vertices,
// not the list of their attachment types. All 9^k assignments are retained.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <functional>
#include <numeric>
#include <vector>
using namespace std;
using U=uint32_t;
using LL=uint64_t;
int pc(U x){return __builtin_popcount(x);}
struct Census{LL internal=0,assignments=0,degreepass=0,solutions=0;};
// All labeled masks partition into permutation orbits; take first unmarked mask.
vector<U> representatives(int k,vector<pair<int,int>>& edges){
  int ix[6][6]{};
  for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){ix[i][j]=ix[j][i]=edges.size();edges.push_back({i,j});}
  vector<bool> seen(1u<<edges.size()); vector<U> reps;
  vector<int> p(k); iota(p.begin(),p.end(),0);
  for(U mask=0;mask<seen.size();mask++)if(!seen[mask]){
    reps.push_back(mask);
    do {U image=0;for(unsigned e=0;e<edges.size();e++)if(mask>>e&1){auto [a,b]=edges[e];image|=1u<<ix[p[a]][p[b]];} seen[image]=true;}while(next_permutation(p.begin(),p.end()));
  }
  assert(all_of(seen.begin(),seen.end(),[](bool x){return x;}));return reps;
}
void run(int n){
 int k=n-4; vector<pair<int,int>> edges; auto reps=representatives(k,edges);Census c;c.internal=reps.size();
 array<U,11> g{}; const U full=(1u<<n)-1;
 // 0,1 are a fixed distance-three pair; 2,3 a fixed complement-distance-three pair.
 // Cross edges are 02,13 and there is edge 23.
 const int ty[9]={4,8,12,5,9,13,6,10,14};
 auto inspect=[&](){
  c.assignments++;
  int mult[10]{},d[10]{};
  for(int i=0;i<n;i++){d[i]=pc(g[i]);if(++mult[d[i]]>2)return;}
  c.degreepass++;
  // Direct radius-two balls, no low/high-pair predicate shared with author.
  int a[10]{},b[10]{};
  for(int i=0;i<n;i++)if(mult[d[i]]>1){
    U g1=g[i],h1=full^(g[i]|(1u<<i));
    U g2=g1|(1u<<i),h2=h1|(1u<<i);
    for(int j=0;j<n;j++){
      if(g1>>j&1)g2|=g[j];
      if(h1>>j&1)h2|=full^(g[j]|(1u<<j));
    }
    a[i]=n-pc(g2);b[i]=n-pc(h2);
    for(int j=0;j<i;j++)if(d[i]==d[j]&&(a[i]==a[j]||b[i]==b[j]))return;
  }
  c.solutions++;
 };
 // Start each representative with its internal graph. Enumerate every coloring,
 // undoing exactly the four possible attachment edges after each recursive step.
 function<void(int)> dfs=[&](int pos){
  if(pos>=n){inspect();return;}
  U bit=1u<<pos;
  for(int t:ty){
    for(int j=0;j<4;j++)if(t>>j&1){g[j]|=bit;g[pos]|=1u<<j;}
    dfs(pos+1);
    for(int j=0;j<4;j++)if(t>>j&1){g[j]^=bit;g[pos]^=1u<<j;}
  }
 };
 for(U m:reps){
  g.fill(0);g[0]=4;g[1]=8;g[2]=9;g[3]=6;
  for(unsigned e=0;e<edges.size();e++)if(m>>e&1){auto [a,b]=edges[e];a+=4;b+=4;g[a]|=1u<<b;g[b]|=1u<<a;}
  dfs(4);
 }
 LL colors=1;for(int i=0;i<k;i++)colors*=9;
 assert(c.assignments==c.internal*colors);
 cout<<n<<" "<<c.internal<<" "<<c.assignments<<" "<<c.degreepass<<" "<<c.solutions<<endl;
}
int main(){for(int n=4;n<=10;n++)run(n);}
