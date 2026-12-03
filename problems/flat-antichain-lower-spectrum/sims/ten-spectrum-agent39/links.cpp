#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Mask=uint64_t;
constexpr int N=9, M=N*(N-1)/2;
int pi[N][N];vector<pair<int,int>> pairs;
// Canonical form: iteratively refine the degree partition by sorted vectors
// of neighbor counts into its ordered cells, then minimize adjacency masks
// over all orderings within the final cells. Twin-only cells need one ordering.
Mask canon(Mask x){
 array<unsigned,N> adj{};
 for(int i=0;i<M;i++)if(x>>i&1){auto [u,v]=pairs[i];adj[u]|=1u<<v;adj[v]|=1u<<u;}
 vector<vector<int>> cells(1);for(int i=0;i<N;i++)cells[0].push_back(i);
 for(;;){vector<unsigned> masks;for(auto &cell:cells){unsigned z=0;for(int u:cell)z|=1u<<u;masks.push_back(z);}vector<vector<int>> next;
  for(auto &cell:cells){map<vector<int>,vector<int>> mp;for(int u:cell){vector<int> s;for(auto m:masks)s.push_back(__builtin_popcount(adj[u]&m));mp[s].push_back(u);}for(auto &e:mp)next.push_back(e.second);}
  if(next.size()==cells.size())break;cells=move(next);
 }
 vector<bool> twins;for(auto &cell:cells){bool yes=true;for(int v:cell)for(int w:cell)if(v!=w&&(adj[v]&~(1u<<w))!=(adj[w]&~(1u<<v)))yes=false;twins.push_back(yes);}
 array<int,N> perm{};Mask best=~Mask(0);
 auto visit=[&](auto&&self,int c,int pos)->void{if(c==(int)cells.size()){Mask z=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(adj[perm[i]]>>perm[j]&1)z|=Mask(1)<<pi[i][j];best=min(best,z);return;}
  auto cell=cells[c];sort(cell.begin(),cell.end());do{for(int j=0;j<(int)cell.size();j++)perm[pos+j]=cell[j];self(self,c+1,pos+cell.size());}while(!twins[c]&&next_permutation(cell.begin(),cell.end()));};
 visit(visit,0,0);return best;
}
int main(int argc,char **argv){int maxe=argc>1?atoi(argv[1]):11;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){pi[i][j]=pi[j][i]=pairs.size();pairs.push_back({i,j});}set<Mask> layer{0};cout<<0<<'\n';cerr<<0<<' '<<1<<'\n';for(int e=1;e<=maxe;e++){set<Mask> next;for(Mask m:layer)for(int i=0;i<M;i++)if(!(m>>i&1))next.insert(canon(m|(Mask(1)<<i)));layer=move(next);cerr<<e<<' '<<layer.size()<<'\n';for(Mask m:layer)cout<<m<<'\n';cout.flush();}}
