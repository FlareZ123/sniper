#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Mask=uint64_t;using Graph=vector<Mask>;
void add(Graph&g,int x,int y){assert(x!=y&&!(g[x]>>y&1));g[x]|=1ull<<y;g[y]|=1ull<<x;}
// Search only for a matching saturating the marked neighbors.
bool saturate(const Graph&g,Mask marks,Mask available){if(!marks)return true;int x=-1,best=100;Mask choices=0;for(Mask m=marks;m;m&=m-1){int v=__builtin_ctzll(m);Mask c=g[v]&available;int d=__builtin_popcountll(c);if(d<best){best=d;x=v;choices=c;if(!d)return false;if(d==1)break;}}for(Mask m=choices;m;m&=m-1){int y=__builtin_ctzll(m);Mask gone=(1ull<<x)|(1ull<<y);if(saturate(g,marks&~gone,available&~gone))return true;}return false;}
// Returns mask of a simultaneously exposable pair, or zero if none.
Mask badpair(const Graph&g){int n=g.size();Mask all=(1ull<<n)-1;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(!(g[u]>>v&1)){Mask bad=(1ull<<u)|(1ull<<v);if(saturate(g,g[u]|g[v],all&~bad))return bad;}return 0;}
bool iso_search(const Graph&a,const Graph&b,const vector<int>&ord,vector<int>&mp,Mask used,int pos){int n=a.size();if(pos==n)return true;int x=ord[pos];for(int y=0;y<n;y++)if(!(used>>y&1)&&__builtin_popcountll(a[x])==__builtin_popcountll(b[y])){bool ok=true;for(int j=0;j<pos;j++){int z=ord[j];if((a[x]>>z&1)!=(b[y]>>mp[z]&1)){ok=false;break;}}if(ok){mp[x]=y;if(iso_search(a,b,ord,mp,used|(1ull<<y),pos+1))return true;}}return false;}
bool iso(const Graph&a,const Graph&b){if(a.size()!=b.size())return false;vector<int>ord(a.size()),mp(a.size(),-1);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int x,int y){return __builtin_popcountll(a[x])>__builtin_popcountll(a[y]);});return iso_search(a,b,ord,mp,0,0);}
using Edge=pair<int,int>;
vector<Edge> canon(vector<Edge>es,int B){vector<int>p(B);iota(p.begin(),p.end(),0);vector<Edge>best=es;sort(best.begin(),best.end());do{vector<Edge>h;for(auto [x,y]:es)h.emplace_back(min(p[x],p[y]),max(p[x],p[y]));sort(h.begin(),h.end());best=min(best,h);}while(next_permutation(p.begin(),p.end()));return best;}
set<vector<Edge>> kernels(int B){vector<Edge>types;for(int i=0;i<B;i++)for(int j=i;j<B;j++)types.emplace_back(i,j);set<vector<Edge>>out;vector<Edge>es;auto rec=[&](auto&&self,int lo)->void{if((int)es.size()==B+2){vector<int>d(B,0);Graph g(B,0);for(auto [x,y]:es){d[x]++;d[y]++;if(x!=y){g[x]|=1ull<<y;g[y]|=1ull<<x;}}if(*min_element(d.begin(),d.end())<3)return;Mask seen=1,old=0;while(seen!=old){old=seen;for(int i=0;i<B;i++)if(seen>>i&1)seen|=g[i];}if(seen!=(1ull<<B)-1)return;out.insert(canon(es,B));return;}for(int i=lo;i<(int)types.size();i++){es.push_back(types[i]);self(self,i);es.pop_back();}};rec(rec,0);return out;}
uint64_t tested=0,leaf_tests=0,passing=0;map<int,vector<Graph>> winners;
void record(const Graph&g){passing++;auto&L=winners[g.size()];for(auto&h:L)if(iso(g,h))return;L.push_back(g);}
void test(const Graph&g){tested++;Mask b=badpair(g);int n=g.size();if(n%2){if(!b)record(g);return;}Mask cand=b?b:(1ull<<n)-1;while(cand){int v=__builtin_ctzll(cand);cand&=cand-1;Graph h=g;h.push_back(0);add(h,v,n);leaf_tests++;if(!badpair(h))record(h);}}
void expand(int B,const vector<Edge>&es){vector<int>length;auto rec=[&](auto&&self,int pos)->void{if(pos==(int)es.size()){Graph g(B,0);for(int i=0;i<(int)es.size();i++){auto[x,y]=es[i];for(int j=0;j<length[i];j++){int z=g.size();g.push_back(0);add(g,x,z);x=z;}add(g,x,y);}test(g);return;}auto[x,y]=es[pos];int lo=x==y?2:0;if(pos&&es[pos-1]==es[pos]){lo=max(lo,length.back());if(lo==0)lo=1;}for(int k=lo;k<=5;k++){length.push_back(k);self(self,pos+1);length.pop_back();}};rec(rec,0);}
int main(){for(int B=1;B<=4;B++){auto K=kernels(B);uint64_t before=tested;for(auto&es:K)expand(B,es);cout<<"B="<<B<<" kernels="<<K.size()<<" cores="<<tested-before<<"\n";cout.flush();}cout<<"total cores="<<tested<<" leaf_tests="<<leaf_tests<<" passing_presentations="<<passing<<"\n";size_t total=0;for(auto&[n,L]:winners){cout<<"order="<<n<<" classes="<<L.size()<<"\n";total+=L.size();for(auto&g:L){cout<<"edges=";for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)if(g[x]>>y&1)cout<<x<<"-"<<y<<",";cout<<"\n";}}cout<<"TOTAL CLASSES="<<total<<"\n";}
