#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
#include <omp.h>
using namespace std;
using R = array<unsigned char,3>;
struct Graph { vector<R> g; int c; };
int pos(R a,int v){for(int k=0;k<3;k++)if(a[k]==v)return k;abort();}
vector<vector<pair<int,int>>> faces(const vector<R>&g){int n=g.size();vector<array<bool,3>> seen(n); vector<vector<pair<int,int>>> F;for(int u=0;u<n;u++)for(int k=0;k<3;k++)if(!seen[u][k]){int a=u,b=g[u][k]; vector<pair<int,int>> f;do{int j=pos(g[a],b);assert(!seen[a][j]);seen[a][j]=true;f.push_back({a,b});int c=g[b][(pos(g[b],a)+1)%3];a=b;b=c;}while(a!=u||b!=g[u][k]);F.push_back(move(f));}assert((int)F.size()==n/2+2);return F;}
// Rotation-system canonical form. Rooted dart, local first-neighbor
// discovery, global reflection. Equal codes explicitly relabel edges.
string canonical(const vector<R>&g){int n=g.size();assert(n<64);string best;array<int,64> labels,order,parent;char buf[192];for(int root=0;root<n;root++)for(int k=0;k<3;k++)for(int dir:{1,2}){
 labels.fill(-1); labels[root]=0; order[0]=root;parent[0]=g[root][k];int sz=1;bool worse=false;int relation=best.empty()?-1:0;int idx=0;
 for(int i=0;i<sz;i++){int u=order[i],p=pos(g[u],parent[i]);for(int j=0;j<3;j++){int v=g[u][(p+dir*j)%3];if(labels[v]<0){labels[v]=sz;order[sz]=v;parent[sz]=u;sz++;}char b=char(labels[v]);buf[idx]=b;if(relation==0){if(b>best[idx]){worse=true;break;}if(b<best[idx])relation=-1;}idx++;}if(worse)break;}if(!worse&&(best.empty()||relation<0)){assert(sz==n&&idx==3*n);best.assign(buf,3*n);}}
 return best;}
vector<R> decode(const string&s){vector<R> g(s.size()/3);for(int i=0;i<(int)g.size();i++)for(int k=0;k<3;k++)g[i][k]=(unsigned char)s[3*i+k];return g;}
void replace(R& r,int a,int b){r[pos(r,a)]=b;}
vector<R> expand(const vector<R>&g,pair<int,int>e,pair<int,int>f){auto h=g;int n=g.size(),a=e.first,b=e.second,s=f.first,t=f.second;assert(minmax(a,b)!=minmax(s,t));replace(h[a],b,n);replace(h[b],a,n);replace(h[s],t,n+1);replace(h[t],s,n+1);h.push_back(R{(unsigned char)a,(unsigned char)(n+1),(unsigned char)b});h.push_back(R{(unsigned char)s,(unsigned char)n,(unsigned char)t});return h;}
// Count simple paths between endpoint sets after deleting the two old
// edges. Empty path at a common endpoint is counted. Stop once cap fails.
inline void dfs(const uint64_t* adj,int u,uint64_t visited,uint64_t target,int &count,int cap){if((target>>u)&1){if(++count>cap)return;}uint64_t left=adj[u]&~visited;while(left&&count<=cap){int v=__builtin_ctzll(left);left&=left-1;dfs(adj,v,visited|(1ull<<v),target,count,cap);}}
int increment(const vector<R>&g,pair<int,int>e,pair<int,int>f,int cap){uint64_t adj[64]={0};for(int u=0;u<(int)g.size();u++)for(int v:g[u])adj[u]|=1ull<<v;int a=e.first,b=e.second,s=f.first,t=f.second;adj[a]&=~(1ull<<b);adj[b]&=~(1ull<<a);adj[s]&=~(1ull<<t);adj[t]&=~(1ull<<s);int cnt=0;uint64_t target=(1ull<<s)|(1ull<<t);dfs(adj,a,1ull<<a,target,cnt,cap);if(cnt<=cap)dfs(adj,b,1ull<<b,target,cnt,cap);return cnt;}
int full_count(const vector<R>&g){uint64_t adj[64]={0};for(int u=0;u<(int)g.size();u++)for(int v:g[u])adj[u]|=1ull<<v;int cnt=0; // count via smallest vertex, first and last neighbors ordering
 auto rec=[&](auto&&self,int s,int first,int u,uint64_t visited)->void{if(u!=first&&(adj[u]&(1ull<<s))&&first<u)cnt++;uint64_t left=adj[u]&~visited;while(left){int v=__builtin_ctzll(left);left&=left-1;self(self,s,first,v,visited|(1ull<<v));}};
 for(int s=0;s<(int)g.size();s++)for(int v:g[s])if(v>s)rec(rec,s,v,v,((1ull<<(s+1))-1)|(1ull<<v));return cnt;}
int main(int argc,char**argv){int cap=argc>1?atoi(argv[1]):1182;int threads=argc>2?atoi(argv[2]):4;omp_set_num_threads(threads);vector<R>K4={{1,2,3},{0,3,2},{0,1,3},{0,2,1}};assert(full_count(K4)==7);unordered_map<string,int>cur{{canonical(K4),7}};vector<int>seen(cap+1);vector<string>witness(cap+1);long long total=0;auto start=chrono::steady_clock::now();for(int n=4;!cur.empty();n+=2){if(n>=60){cerr<<"order bound reached, incomplete\n";return 2;}vector<Graph> parents;for(auto&[s,c]:cur){parents.push_back({decode(s),c});seen[c]++;if(witness[c].empty())witness[c]=s;}total+=cur.size();vector<unordered_map<string,int>> next(threads);long long attempts=0,within=0;int minC=cap,maxC=0;
#pragma omp parallel for schedule(dynamic,8) reduction(+:attempts,within) reduction(min:minC) reduction(max:maxC)
 for(size_t i=0;i<parents.size();i++){auto&[g,c]=parents[i];minC=min(minC,c);maxC=max(maxC,c);auto F=faces(g);auto&tab=next[omp_get_thread_num()];set<pair<pair<int,int>,pair<int,int>>> done;for(auto&f:F)for(int j=0;j<(int)f.size();j++)for(int k=j+1;k<(int)f.size();k++){auto e=f[j],ff=f[k];pair<int,int>e0=minmax(e.first,e.second),f0=minmax(ff.first,ff.second);if(!done.insert(minmax(e0,f0)).second)continue;attempts++;int inc=increment(g,e,ff,cap-c);if(c+inc>cap)continue;within++;auto h=expand(g,e,ff);if(n<=12){assert(full_count(h)==c+inc);faces(h);}auto code=canonical(h);auto [it,ok]=tab.emplace(move(code),c+inc);assert(ok||it->second==c+inc);}}
 size_t old=cur.size();cur.clear();for(auto&tab:next)for(auto&[s,c]:tab){auto [it,ok]=cur.emplace(s,c);assert(ok||it->second==c);}auto elapsed=chrono::duration<double>(chrono::steady_clock::now()-start).count();cerr<<"n="<<n<<" graphs="<<old<<" C="<<minC<<".."<<maxC<<" attempts="<<attempts<<" feasible="<<within<<" next="<<cur.size()<<" seconds="<<elapsed<<"\n";
 }
 ofstream out("counts-"+to_string(cap)+".txt");int missing=0,last=0;for(int c=1;c<=cap;c++){out<<c<<" "<<seen[c];if(seen[c]){out<<" ";for(unsigned char x:witness[c])out<<char('A'+x);}else{missing++;last=c;}out<<"\n";}cerr<<"TOTAL "<<total<<" missing="<<missing<<" last="<<last<<" cap="<<cap<<"\n";
}
