// Exhaustive graph generation for 21 vertices, 17 edges, max degree 3.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
struct Graph{int n=0;array<uint8_t,21> color{};array<array<uint8_t,21>,21> a{};int degree(int i)const{int d=0;for(int j=0;j<n;j++)d+=a[i][j]!=0;return d;}void edge(int i,int j,int c){assert(i!=j);a[i][j]=a[j][i]=c;}};
using Part=vector<vector<int>>;
string encode(const Graph&g,const vector<int>&order){string s;s+=char(g.n);for(int i:order)s+=char(g.color[i]);for(int i=0;i<g.n;i++)for(int j=i+1;j<g.n;j++)s+=char(g.a[order[i]][order[j]]);return s;}
Graph parse(const string&s){Graph g;g.n=(unsigned char)s[0];assert((int)s.size()==1+g.n+g.n*(g.n-1)/2);int p=1;for(int i=0;i<g.n;i++)g.color[i]=s[p++];for(int i=0;i<g.n;i++)for(int j=i+1;j<g.n;j++)g.edge(i,j,s[p++]);return g;}
Part refine(const Graph&g,Part p){while(true){Part q;for(auto&c:p){map<vector<int>,vector<int>> groups;for(int v:c){vector<int>s;for(auto&d:p){int c1=0,c2=0;for(int w:d){c1+=g.a[v][w]==1;c2+=g.a[v][w]==2;}s.push_back(c1);s.push_back(c2);}groups[s].push_back(v);}for(auto&[s,b]:groups)q.push_back(b);}if(q.size()==p.size())return q;p=move(q);}}
string canon_rec(const Graph&g,Part p){p=refine(g,move(p));int which=-1;for(int i=0;i<(int)p.size();i++)if(p[i].size()>1&&(which<0||p[i].size()<p[which].size()))which=i;
 if(which<0){vector<int>o;for(auto&c:p)o.push_back(c[0]);return encode(g,o);}string best;for(int v:p[which]){Part q=p;vector<int>rest;for(int w:q[which])if(w!=v)rest.push_back(w);q[which]={v};q.insert(q.begin()+which+1,rest);string s=canon_rec(g,move(q));if(best.empty()||s<best)best=move(s);}return best;}
string canon(const Graph&g){Part p;for(int c=0;c<3;c++){vector<int>b;for(int i=0;i<g.n;i++)if(g.color[i]==c)b.push_back(i);if(!b.empty())p.push_back(b);}return canon_rec(g,move(p));}
vector<string> split(const string&s){vector<string>v;for(int i=0;i<(int)s.size();){int n=(unsigned char)s[i],l=1+n+n*(n-1)/2;v.push_back(s.substr(i,l));i+=l;}return v;}
string join(vector<string>v){sort(v.begin(),v.end());string s;for(auto&t:v)s+=t;return s;}
unordered_map<string,vector<string>> inside_cache,merge_cache;
const vector<string>& inside(const string&s){auto it=inside_cache.find(s);if(it!=inside_cache.end())return it->second;Graph g=parse(s);set<string>out;for(int i=0;i<g.n;i++)if(!g.color[i]&&g.degree(i)<3)for(int j=i+1;j<g.n;j++)if(!g.color[j]&&g.degree(j)<3&&!g.a[i][j]){g.edge(i,j,2);out.insert(canon(g));g.edge(i,j,0);}return inside_cache.emplace(s,vector<string>(out.begin(),out.end())).first->second;}
const vector<string>& merge_components(const string&s,const string&t){string key=s+t;auto it=merge_cache.find(key);if(it!=merge_cache.end())return it->second;Graph a=parse(s),b=parse(t),g;g.n=a.n+b.n;for(int i=0;i<a.n;i++){g.color[i]=a.color[i];for(int j=0;j<a.n;j++)g.a[i][j]=a.a[i][j];}for(int i=0;i<b.n;i++){g.color[a.n+i]=b.color[i];for(int j=0;j<b.n;j++)g.a[a.n+i][a.n+j]=b.a[i][j];}set<string>out;for(int i=0;i<a.n;i++)if(!g.color[i]&&a.degree(i)<3)for(int j=0;j<b.n;j++)if(!g.color[a.n+j]&&b.degree(j)<3){g.edge(i,a.n+j,2);out.insert(canon(g));g.edge(i,a.n+j,0);}return merge_cache.emplace(key,vector<string>(out.begin(),out.end())).first->second;}
vector<string> nexts(const string&s){auto v=split(s);vector<string>out;for(int i=0;i<(int)v.size();i++){if(i&&v[i]==v[i-1])continue;for(auto&t:inside(v[i])){auto w=v;w[i]=t;out.push_back(join(move(w)));}for(int j=i+1;j<(int)v.size();j++){if(j>i+1&&v[j]==v[j-1])continue;for(auto&t:merge_components(v[i],v[j])){auto w=v;w[i]=t;w.erase(w.begin()+j);out.push_back(join(move(w)));}}}return out;}
void parts(int n,int k,int cap,vector<int>&p,vector<vector<int>>&out){if(!k){if(!n)out.push_back(p);return;}for(int a=min(cap,n);a>=(n+k-1)/k;a--){p.push_back(a);parts(n-a,k-1,a,p,out);p.pop_back();}}
Graph state_graph(const string&s){Graph g;for(auto&c:split(s)){Graph h=parse(c);for(int i=0;i<h.n;i++)for(int j=0;j<h.n;j++)g.a[g.n+i][g.n+j]=bool(h.a[i][j]);g.n+=h.n;}return g;}
string uncolored(const string&s){vector<string>v;for(auto&c:split(s)){Graph g=parse(c);for(int i=0;i<g.n;i++){g.color[i]=0;for(int j=0;j<g.n;j++)g.a[i][j]=bool(g.a[i][j]);}v.push_back(canon(g));}return join(move(v));}
int cover_rec(uint32_t s,const array<uint32_t,21>&nb,unordered_map<uint32_t,int>&memo){if(!s)return 0;auto it=memo.find(s);if(it!=memo.end())return it->second;int v=countr_zero(s);uint32_t r=s^(1u<<v),ne=nb[v]&r;int best=1+cover_rec(r,nb,memo);for(uint32_t t=ne;t;t=(t-1)&ne){bool ok=true;for(uint32_t x=t;x;x&=x-1){int w=countr_zero(x);if((t^(1u<<w))&~nb[w]){ok=false;break;}}if(ok)best=min(best,1+cover_rec(r^t,nb,memo));}return memo.emplace(s,best).first->second;}
struct Labeled{uint32_t high,low;int upper;};
bool feasible(const Graph&g){vector<pair<int,int>>es;array<uint32_t,21>nb{};int idx[21][21]{};for(int i=0;i<g.n;i++)for(int j=i+1;j<g.n;j++)if(g.a[i][j]){idx[i][j]=idx[j][i]=es.size();es.push_back({i,j});nb[i]|=1u<<j;nb[j]|=1u<<i;}assert(es.size()==17);uint32_t eligible=0;array<uint32_t,17>low{};unordered_map<uint32_t,int>memo;uint32_t full=(1u<<g.n)-1;
 for(int i=0;i<17;i++){auto[u,v]=es[i];uint32_t non=full&~((1u<<u)|(1u<<v)|nb[u]|nb[v]);if(cover_rec(non,nb,memo)>8)continue;eligible|=1u<<i;for(auto[a,b]:{pair{u,v},pair{v,u}}){uint32_t z=nb[a]&~(nb[b]|(1u<<b));for(;z;z&=z-1){int w=countr_zero(z);low[i]|=1u<<idx[a][w];}}}
 if(popcount(eligible)<3)return false;vector<uint32_t>tris;for(int a=0;a<g.n;a++)for(int b=a+1;b<g.n;b++)if(g.a[a][b])for(int c=b+1;c<g.n;c++)if(g.a[a][c]&&g.a[b][c])tris.push_back((1u<<idx[a][b])|(1u<<idx[a][c])|(1u<<idx[b][c]));
 for(uint32_t h=eligible;h;h=(h-1)&eligible){int hn=popcount(h);if(hn<3)continue;uint32_t l=0;for(uint32_t x=h;x;x&=x-1)l|=low[countr_zero(x)];if(h&l)continue;int up=51+4*hn-2*popcount(l);if(up<60)continue;int tri=0;bool ok=true;for(uint32_t t:tris)if(popcount(t&h)>=2){if(t&l){ok=false;break;}tri+=3;}if(!ok)continue;up-=(3*tri+3)/4;if(up>=60)return true;}return false;}
int main(int argc,char**argv){int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):1000;int sid=0;uint64_t total=0,surv=0;unordered_set<string> seen;
 for(int a=0;a<3;a++)for(int b=0;b<=a;b++)for(int c=0;c<3-max(a,b);c++){int t=a+b+c;Graph root;root.n=2+t;root.color[0]=1;root.color[1]=2;root.edge(0,1,1);for(int i=2;i<2+a+c;i++)root.edge(0,i,1);for(int i=2+a;i<2+t;i++)root.edge(1,i,1);string r=canon(root);vector<vector<int>>ps;vector<int>p;parts(19-t,8,4,p,ps);for(auto&sz:ps){int m=1+a+b+2*c;vector<string>v{r};for(int k:sz){m+=k*(k-1)/2;if(k){Graph g;g.n=k;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)g.edge(i,j,1);v.push_back(canon(g));}}if(m>17)continue;int id=sid++;if(id<first||id>=last)continue;unordered_set<string>states{join(v)};cerr<<"profile "<<id<<" "<<a<<b<<c<<" bins ";for(int k:sz)cerr<<k;cerr<<" extras "<<17-m;for(int i=m;i<17;i++){unordered_set<string>next;for(auto&s:states)for(auto&x:nexts(s))next.insert(move(x));states=move(next);cerr<<" "<<states.size();}cerr<<" final "<<states.size()<<"\n";for(auto&s:states){string g=uncolored(s);if(!seen.insert(g).second)continue;total++;Graph h=state_graph(g);if(!feasible(h))continue;surv++;cout<<"G "<<id<<" ";for(int i=0;i<21;i++)for(int j=i+1;j<21;j++)if(h.a[i][j])cout<<i<<","<<j<<";";cout<<"\n";}cerr<<"cumulative unique "<<total<<" survivors "<<surv<<" caches "<<inside_cache.size()<<","<<merge_cache.size()<<"\n";}}
 cerr<<"done profiles "<<sid<<" unique "<<total<<" survivors "<<surv<<"\n";
}
