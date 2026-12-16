// Independent direct 2H rival enumeration: no connected-residual blocking lemma.
// C++17; all graph equalities are exact adjacency-mask permutation orbits.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Bits=uint16_t;
struct Atlas {
 int n; vector<pair<int,int>> edges; vector<Mask> canon,reps;
 Atlas(int n_):n(n_){
  int ix[7][7]{}; for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){ix[i][j]=ix[j][i]=edges.size();edges.push_back({i,j});}
  vector<vector<pair<int,int>>> swaps(n-1);
  for(int i=0;i+1<n;++i)for(int k=0;k<n;++k)if(k!=i&&k!=i+1)swaps[i].push_back({ix[i][k],ix[i+1][k]});
  canon.assign(Mask(1)<<edges.size(),UINT32_MAX);
  vector<Mask> queue;
  for(Mask g=0;g<canon.size();++g)if(canon[g]==UINT32_MAX){
   reps.push_back(g);canon[g]=g;queue={g};
   for(size_t h=0;h<queue.size();++h)for(auto &s:swaps){Mask v=queue[h];for(auto [i,j]:s)if(((v>>i)^(v>>j))&1u)v^=(1u<<i)|(1u<<j);
    if(canon[v]==UINT32_MAX){canon[v]=g;queue.push_back(v);}else assert(canon[v]==g);
   }
  }
 }
 void put(Mask g,Bits *adj,int off) const {
  for(int k=0;k<(int)edges.size();++k)if((g>>k)&1u){auto [i,j]=edges[k];adj[i+off]|=Bits(1u<<(j+off));adj[j+off]|=Bits(1u<<(i+off));}
 }
 Mask induced(const Bits *adj,Bits V) const {
  int list[7],m=0;while(V){int v=__builtin_ctz(V);V&=V-1;assert(m<n);list[m++]=v;}assert(m==n);
  Mask g=0;for(int k=0;k<(int)edges.size();++k){auto [i,j]=edges[k];if((adj[list[i]]>>list[j])&1u)g|=1u<<k;}return canon[g];
 }
};
Bits component(const Bits *adj,Bits allowed,Bits seed){
 Bits reached=seed,front=seed;while(front){int v=__builtin_ctz(front);front&=front-1;Bits more=adj[v]&allowed&~reached;reached|=more;front|=more;}return reached;
}
int count(Bits s){return __builtin_popcount(s);}
bool connected(const Atlas &a,Mask g){Bits adj[14]{};a.put(g,adj,0);Bits all=(1u<<a.n)-1;return component(adj,all,1)==all;}
// Returns index of the residual graph after removing v from Y if the card
// has one intact H component and its remaining vertices form a target residual.
int common_card(const Atlas &a,const Atlas &b,const Bits *adj,int v,Mask H,const vector<Mask>& types){
 Bits all=(1u<<(2*a.n))-1;all^=1u<<v;Bits rest=all,whole=0;
 while(rest){Bits part=component(adj,rest,rest&-rest);int size=count(part);if(size>a.n)return -1;
  if(size==a.n){if(a.induced(adj,part)!=H)return -1;whole=part;}rest^=part;
 }
 if(!whole)return -1;
 Mask R=b.induced(adj,all^whole);auto it=lower_bound(types.begin(),types.end(),R);return it==types.end()||*it!=R?-1:int(it-types.begin());
}
struct Triple {int a,b,c;bool blocked=false;};
int main(int argc,char**argv){
 int n=argc>1?stoi(argv[1]):5;assert(n>=3&&n<=7);Atlas a(n),b(n-1);int conn=0,solved=0;uint64_t totalExtensions=0,totalCommonTriples=0;
 for(Mask H:a.reps){if(!connected(a,H))continue;++conn;if(H==a.canon.size()-1)continue;
  Bits hadj[14]{};a.put(H,hadj,0);map<Mask,int> d;Bits hverts=(1u<<n)-1;
  for(int v=0;v<n;++v)++d[b.induced(hadj,hverts^(1u<<v))];
  vector<Mask> types;vector<int> mult;for(auto [g,m]:d){types.push_back(g);mult.push_back(m);}
  bool found=false; Triple witness{-1,-1,-1};
  for(int t=0;t<(int)types.size()&&!found;++t){if(!connected(b,types[t]))continue;
   vector<Triple> triples;
   int m=types.size();for(int i=0;i<m;++i)for(int j=i;j<m;++j)for(int k=j;k<m;++k){
    if(i!=t&&j!=t&&k!=t)continue;
    int needed[7]{};++needed[i];++needed[j];++needed[k];bool ok=true;
    for(int u=0;u<m;++u)if(needed[u]>2*mult[u])ok=false;
    if(ok)triples.push_back({i,j,k});
   }
   Bits adj[14]{};a.put(H,adj,0);b.put(types[t],adj,n);
   int x=2*n-1;
   for(unsigned S=0;S<(1u<<x);++S){++totalExtensions;adj[x]=S;for(int v=0;v<x;++v){adj[v]&=~(1u<<x);if((S>>v)&1u)adj[v]|=1u<<x;}
    // Y=2H exactly when the newly attached vertex has no edge to H,
    // and the graph on the other n vertices is H.
    if(!(S&hverts)&&a.induced(adj,((1u<<(2*n))-1)^hverts)==H)continue;
    int seen[7]{};int total=0;
    for(int v=0;v<2*n;++v){int u=common_card(a,b,adj,v,H,types);if(u>=0){++seen[u];++total;}}
    if(total<3)continue;
    ++totalCommonTriples;
    for(auto &tr:triples){if(tr.blocked)continue;int req[7]{};++req[tr.a];++req[tr.b];++req[tr.c];bool yes=true;for(int u=0;u<m;++u)if(req[u]>seen[u])yes=false;if(yes)tr.blocked=true;}
   }
   for(auto tr:triples)if(!tr.blocked){found=true;witness=tr;break;}
  }
  if(!found){cerr<<"NO WITNESS n="<<n<<" H="<<H<<"\n";return 1;}++solved;
  cout<<"H "<<H<<" triple "<<types[witness.a]<<" "<<types[witness.b]<<" "<<types[witness.c]<<"\n";
 }
 assert(conn==solved+1);cout<<"SUMMARY n="<<n<<" atlas="<<a.reps.size()<<" connected="<<conn<<" solved_noncomplete="<<solved<<" extensions="<<totalExtensions<<" rivals_with_at_least_three="<<totalCommonTriples<<"\n";
}
