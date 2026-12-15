// Exhaustive face-connected pure tetrahedral complexes with at most T facets.
// A necessary vertex-link manifold filter is applied only at completed states.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint16_t;
using V=vector<Mask>;
int pc(Mask x){return __builtin_popcount((unsigned)x);}
int first(Mask x){return __builtin_ctz((unsigned)x);}
vector<Mask> subfaces(Mask f,int k){vector<Mask> r; for(Mask s=f;s;s=(s-1)&f)if(pc(s)==k)r.push_back(s);return r;}
V unpack(const string& key,int t){V F(t);int n=key.size()/2;for(int v=0;v<n;v++){Mask m=(unsigned char)key[2*v]|((Mask)(unsigned char)key[2*v+1]<<8);for(int i=0;i<t;i++)if(m&(1<<i))F[i]|=(1<<v);}return F;}
string pack(const V& F,int n,const vector<int>& order){V inc(n);for(int i=0;i<(int)F.size();i++)for(Mask s=F[order[i]];s;s&=s-1)inc[first(s)]|=1<<i;sort(inc.begin(),inc.end());string key;for(Mask m:inc){key+=(char)(m&255);key+=(char)(m>>8);}return key;}
// All facet permutations respecting an isomorphism invariant are enumerated.
// Use iterative color refinement of the complete graph of pairwise intersection sizes.
string canon(const V& F,int n){
 int t=F.size();int inter[10][10]{};vector<int> c(t,0),d(t);for(int i=0;i<t;i++)for(int j=0;j<t;j++)inter[i][j]=pc(F[i]&F[j]);
 for(int it=0;it<t;it++){
  vector<vector<int>> sig(t);map<vector<int>,int> ids;
  for(int i=0;i<t;i++){
   vector<pair<int,int>> adj;for(int j=0;j<t;j++)if(i!=j)adj.push_back({c[j],inter[i][j]});sort(adj.begin(),adj.end());
   sig[i].push_back(c[i]);for(auto [a,b]:adj){sig[i].push_back(a);sig[i].push_back(b);}ids[sig[i]]=0;
  }
  int cnt=0;for(auto& [a,b]:ids)b=cnt++;for(int i=0;i<t;i++)d[i]=ids[sig[i]];
  if(d==c)break;c=d;
 }
 map<int,vector<int>> blocks;for(int i=0;i<t;i++)blocks[c[i]].push_back(i);
 vector<vector<int>> G;for(auto& [_,v]:blocks)G.push_back(v);
 string best;bool has=false;vector<int> order;
 auto dfs=[&](auto&& self,int k)->void{if(k==(int)G.size()){string x=pack(F,n,order);if(!has||x<best){best=move(x);has=true;}return;}auto& b=G[k];do{order.insert(order.end(),b.begin(),b.end());self(self,k+1);order.resize(order.size()-b.size());}while(next_permutation(b.begin(),b.end()));};
 dfs(dfs,0);return best;
}
map<Mask,int> counts(const V& F,int k){map<Mask,int> out;for(Mask f:F)for(Mask s:subfaces(f,k))out[s]++;return out;}
// Partial link obstruction: an edge's link must be a subgraph of a path or cycle.
// Triangle incidence <=2 ensures max degree <=2; a closed component may not coexist with another component.
bool partialEdgeLinks(const V& F){
 auto E=counts(F,2);for(auto [e,_]:E){vector<Mask> L;Mask vertices=0;for(Mask f:F)if((f&e)==e){Mask x=f^e;L.push_back(x);vertices|=x;}
  Mask left=vertices;while(left){Mask reached=left&-left;bool ch=true;while(ch){Mask before=reached;for(Mask a:L)if(a&reached)reached|=a;ch=before!=reached;}left&=~reached;int nv=pc(reached),ne=0;for(Mask a:L)if((a&reached)==a)ne++;if(ne==nv&&reached!=vertices)return false;}
 }
 return true;
}
// Complete link test: necessary for a PL ball, suffices to be a compact 3-manifold with sphere boundary,
// but we do not assert it alone is sufficient for ball topology.
bool manifoldCandidate(const V& F,int n){
 auto E=counts(F,2), T=counts(F,3);int t=F.size();if(n-(int)E.size()+(int)T.size()-t!=1)return false;
 for(auto [e,_]:E){V L;Mask vertices=0;for(Mask f:F)if((f&e)==e){Mask x=f^e;L.push_back(x);vertices|=x;}Mask reached=vertices&-vertices;bool ch=true;while(ch){Mask before=reached;for(Mask a:L)if(a&reached)reached|=a;ch=before!=reached;}if(reached!=vertices)return false;int nv=pc(vertices),ne=L.size();if(ne!=nv&&ne!=nv-1)return false;}
 for(int v=0;v<n;v++){
  Mask b=1<<v,lv=0;V L;for(Mask f:F)if(f&b){Mask x=f^b;L.push_back(x);lv|=x;}
  if(L.empty())return false;auto LE=counts(L,2);int chi=pc(lv)-(int)LE.size()+(int)L.size();int bd=0;for(auto [e,c]:LE)if(c==1)bd++;
  if((bd==0&&chi!=2)||(bd>0&&chi!=1))return false;
  vector<bool> seen(L.size());seen[0]=true;bool ch=true;while(ch){ch=false;for(int i=0;i<(int)L.size();i++)if(seen[i])for(int j=0;j<(int)L.size();j++)if(!seen[j]&&pc(L[i]&L[j])==2){seen[j]=true;ch=true;}}if(find(seen.begin(),seen.end(),false)!=seen.end())return false;
 }
 V boundary;Mask bv=0;for(auto [a,c]:T)if(c==1){boundary.push_back(a);bv|=a;}if(boundary.empty())return false;auto BE=counts(boundary,2);if(pc(bv)-(int)BE.size()+(int)boundary.size()!=2)return false;for(auto [e,c]:BE)if(c!=2)return false;
 vector<bool> seen(boundary.size());seen[0]=true;bool ch=true;while(ch){ch=false;for(int i=0;i<(int)boundary.size();i++)if(seen[i])for(int j=0;j<(int)boundary.size();j++)if(!seen[j]&&pc(boundary[i]&boundary[j])==2){seen[j]=true;ch=true;}}return find(seen.begin(),seen.end(),false)==seen.end();
}
int main(int argc,char** argv){
 int TMAX=argc>1?stoi(argv[1]):8;int MINN=argc>2?stoi(argv[2]):8;string path=argc>3?argv[3]:"facet_candidates.tsv";if(TMAX>9||MINN<4)return 2;
 ofstream out(path);unordered_set<string> curr{canon({15},4)};
 for(int t=1;t<=TMAX;t++){
  unordered_set<string> next;size_t valid=0,expanded=0;map<int,size_t> byn;
  for(const string& key:curr){int n=key.size()/2;V F=unpack(key,t);if(n>=MINN&&manifoldCandidate(F,n)){valid++;byn[n]++;out<<n<<'\t'<<t;for(Mask f:F)out<<'\t'<<f;out<<'\n';}
   if(t==TMAX)continue;
   auto tri=counts(F,3);for(auto [face,c]:tri)if(c==1)for(int v=0;v<=n;v++)if(!(face&(1<<v))){int nn=n+(v==n);if(nn+(TMAX-t-1)<MINN)continue;Mask w=face|(1<<v);if(find(F.begin(),F.end(),w)!=F.end())continue;bool ok=true;for(Mask s:subfaces(w,3)){auto it=tri.find(s);if(it!=tri.end()&&it->second>=2){ok=false;break;}}if(!ok)continue;V G=F;G.push_back(w);if(!partialEdgeLinks(G))continue;expanded++;next.insert(canon(G,nn));}
  }
  cout<<"t="<<t<<" states="<<curr.size()<<" candidates="<<valid<<" byn=";for(auto [n,c]:byn)cout<<n<<":"<<c<<",";cout<<" expansions="<<expanded<<" next="<<next.size()<<endl;out.flush();curr.swap(next);
 }
}
