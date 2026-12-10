#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Graph=vector<Mask>;
void add(Graph &g,int x,int y){g[x]|=1u<<y;g[y]|=1u<<x;}
void del(Graph &g,int x,int y){g[x]^=1u<<y;g[y]^=1u<<x;}
string rootcode(const Graph& g,int x,int p){vector<string> a;for(Mask m=g[x];m;m&=m-1){int y=__builtin_ctz(m);if(y!=p)a.push_back(rootcode(g,y,x));}sort(a.begin(),a.end());string s="(";for(auto&c:a)s+=c;return s+")";}
string treecode(const Graph&g){string s=rootcode(g,0,-1);for(int i=1;i<(int)g.size();i++)s=min(s,rootcode(g,i,-1));return s;}
vector<Graph> trees(int n){vector<Graph>T={Graph(1,0)};for(int m=2;m<=n;m++){map<string,Graph>U;for(auto&g:T)for(int v=0;v<m-1;v++){Graph h=g;h.push_back(0);add(h,v,m-1);U.emplace(treecode(h),h);}T.clear();for(auto&[s,g]:U)T.push_back(g);}return T;}
using Counts=array<uint64_t,6>;
void rec(const Graph&g,Mask todo,Mask exposed,int s,Counts &C){if(!todo){C[s]++;return;}int x=__builtin_ctz(todo);todo^=1u<<x;if(!(g[x]&exposed))rec(g,todo,exposed|(1u<<x),s,C);for(Mask m=g[x]&todo;m;m&=m-1){int y=__builtin_ctz(m);rec(g,todo^(1u<<y),exposed,s+1,C);}}
Counts counts(const Graph&g){Counts c{};rec(g,(1u<<g.size())-1,0,0,c);return c;}
// Exact isomorphism by degree-filtered backtracking and adjacency consistency.
bool iso_search(const Graph&a,const Graph&b,const vector<int>&order,vector<int>&mapa,Mask used,int pos){int n=a.size();if(pos==n)return true;int x=order[pos];for(int y=0;y<n;y++)if(!(used>>y&1)&&__builtin_popcount(a[x])==__builtin_popcount(b[y])){bool ok=true;for(int j=0;j<pos;j++){int z=order[j];if((a[x]>>z&1)!=(b[y]>>mapa[z]&1)){ok=false;break;}}if(ok){mapa[x]=y;if(iso_search(a,b,order,mapa,used|(1u<<y),pos+1))return true;}}return false;}
bool iso(const Graph&a,const Graph&b){vector<int>ord(a.size()),mapa(a.size(),-1);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int x,int y){return __builtin_popcount(a[x])>__builtin_popcount(a[y]);});return iso_search(a,b,ord,mapa,0,0);}
int main(){for(int n:{4,6,8,10}){auto T=trees(n);uint64_t total=0,bestS=0,bestC=1,win=0;vector<Graph> reps;for(auto g:T){vector<pair<int,int>> absent;for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)if(!(g[x]>>y&1))absent.emplace_back(x,y);int m=absent.size();for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)for(int l=j+1;l<m;l++){for(int z:{i,j,l})add(g,absent[z].first,absent[z].second);auto C=counts(g);uint64_t c=0,s=0;for(int h=0;h<=n/2;h++){c+=C[h];s+=h*C[h];}assert(c);total++;if(s*bestC>bestS*c){bestS=s;bestC=c;reps.clear();win=0;}if(s*bestC==bestS*c){win++;bool known=false;for(auto &h:reps)if(iso(g,h)){known=true;break;}if(!known)reps.push_back(g);}for(int z:{i,j,l})del(g,absent[z].first,absent[z].second);}}auto d=gcd(bestS,bestC);cout<<"n="<<n<<" trees="<<T.size()<<" tested="<<total<<" max="<<bestS/d<<"/"<<bestC/d<<" labeled_winners="<<win<<" isoclasses="<<reps.size()<<"\n";for(auto&g:reps){cout<<"edges=";for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)if(g[x]>>y&1)cout<<x<<"-"<<y<<",";cout<<" counts=";auto C=counts(g);for(int i=0;i<=n/2;i++)cout<<C[i]<<",";cout<<"\n";}cout.flush();}}
