// Exhaustive finite-state certificate for max U at Z<=2.
// C++20. Each symbol introduces exactly one vertex; no order cutoff in the proof.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <queue>
using namespace std; using U=uint32_t;
U trans[2][2][2][32],valid,permanent;int sw[32];
U apply(U b,int i,int e,int m){U r=0;while(b){int s=countr_zero(b);b&=b-1;r|=trans[i][e][m][s];}return r;}
U swapset(U b){U r=0;while(b){int s=countr_zero(b);b&=b-1;r|=1u<<sw[s];}return r;}
struct State{U base;vector<U> req;bool con;bool operator==(State const&o)const=default;};
struct H{size_t operator()(State const&s)const{uint64_t h=s.base*0x9e3779b97f4a7c15ull+s.con;for(auto u:s.req)h^=u+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2);return h;}};
// Keep inclusion-minimal requirement sets.
void insert(vector<U>&a,U b){for(U x:a)if((x&b)==x)return;for(size_t i=0;i<a.size();)if((a[i]&b)==b){a[i]=a.back();a.pop_back();}else i++;a.push_back(b);}
State canon(State s){sort(s.req.begin(),s.req.end());State t{swapset(s.base),{},s.con};for(U b:s.req)t.req.push_back(swapset(b));sort(t.req.begin(),t.req.end());if(t.base<s.base||(t.base==s.base&&t.req<s.req))return t;return s;}
bool accept(State const&s){if(!s.con||(s.base&valid&0xffff0000u))return false;for(U b:s.req)if(!(b&valid))return false;return true;}
U initset(int e,int w,int x){U b=0;for(int f=0;f<4;f++){if(x<0){if(f&~w)continue;}else if((f&(1<<x))==0||(f&~(w|(1<<x))))continue;int a=(f&1)?3:(e&&((f>>1)&1)),c=(f&2)?3:(e&&(f&1));b|=1u<<(a+4*c+16*(f!=0));}return b;}
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):10000000;
 for(int s=0;s<32;s++){int a=s%4,b=(s/4)%4,h=s/16;sw[s]=b+4*a+16*h;if(a!=1&&b!=1)valid|=1u<<s;if(h&&a!=1&&b!=1&&a!=3&&b!=3)permanent|=1u<<s;
  for(int i=0;i<2;i++)for(int e=0;e<2;e++)for(int m=0;m<2;m++){int f[2]={a,b};int x=i,y=1-i;int ns=m?3:(f[x]==3)+e*(f[y]==3);if(m){if(f[x]!=3)f[x]=min(2,f[x]+1);if(e&&f[y]!=3)f[y]=min(2,f[y]+1);}if(f[x]==1)continue;f[x]=ns;trans[i][e][m][s]=1u<<(f[0]+4*f[1]+16*(h||m));}}
 vector<State> st;unordered_map<State,int,H> ids;vector<array<int,8>> adj;vector<int> acc;vector<pair<int,int>> starts;vector<int> startcodes;
 auto get=[&](State s){s=canon(move(s));auto it=ids.find(s);if(it!=ids.end())return it->second;int id=st.size();ids.emplace(s,id);st.push_back(move(s));acc.push_back(accept(st.back()));return id;};
 for(int e=0;e<2;e++)for(int w=0;w<4;w++){State s{initset(e,w,-1),{},bool(e)};for(int x=0;x<2;x++)if(!(w>>x&1))insert(s.req,initset(e,w,x));if(s.base&permanent)continue;int id=get(s);starts.emplace_back(id,2-2*popcount(U(w)));startcodes.push_back(4*e+w);}
 size_t maxr=0;int maxbs=0;int ac=0;
 for(int at=0;at<(int)st.size()&&at<limit;at++){
  State s=st[at];maxr=max(maxr,s.req.size());maxbs=max(maxbs,popcount(s.base));ac+=acc[at];array<int,8> row;row.fill(-1);
  for(int i=0;i<2;i++)for(int e=0;e<2;e++)for(int w=0;w<2;w++){
   auto adv=[&](U b){U x=apply(b,i,e,0);if(w)x|=apply(b,i,e,1);return x;};State t{adv(s.base),{},bool(s.con||e)};if(t.base&permanent)continue;bool ok=true;for(U b:s.req){U z=adv(b);if(!z){ok=false;break;}insert(t.req,z);}if(!ok)continue;if(!w){U z=apply(s.base,i,e,1);if(!z)continue;insert(t.req,z);}int id=get(move(t));row[4*i+2*e+w]=id;
  }adj.push_back(row);if(at%10000==0)cerr<<"at "<<at<<" states "<<st.size()<<" maxreq "<<maxr<<" maxbase "<<maxbs<<" accept "<<ac<<"\n";
 }
 cerr<<"FINAL processed "<<adj.size()<<" states "<<st.size()<<" maxreq "<<maxr<<" maxbase "<<maxbs<<" accept "<<ac<<"\n";
 if(adj.size()!=st.size())return 2;int N=st.size();vector<vector<int>> rev(N);for(int u=0;u<N;u++)for(int v:adj[u])if(v>=0)rev[v].push_back(u);vector<char> good(N);queue<int> q;for(int u=0;u<N;u++)if(acc[u])good[u]=1,q.push(u);while(!q.empty()){int u=q.front();q.pop();for(int v:rev[u])if(!good[v])good[v]=1,q.push(v);}int ng=count(good.begin(),good.end(),1);cerr<<"coaccessible "<<ng<<"\n";
 const int INF=-1000000000;vector<int> d(N,INF),len(N),parent(N,-1),sym(N,-1);vector<char> inq(N);for(auto [u,w]:starts)if(good[u]&&w>d[u])d[u]=w;if(N){for(int u=0;u<N;u++)if(d[u]!=INF)q.push(u),inq[u]=1;}
 while(!q.empty()){int u=q.front();q.pop();inq[u]=0;for(int a=0;a<8;a++){int v=adj[u][a],w=(a&1)?-1:1;if(v<0||!good[v]||d[v]>=d[u]+w)continue;d[v]=d[u]+w;len[v]=len[u]+1;parent[v]=u;sym[v]=a;if(len[v]>=ng){cerr<<"POSITIVE CYCLE at "<<v<<"\n";return 3;}if(!inq[v])inq[v]=1,q.push(v);}}
 int best=INF,id=-1;for(int u=0;u<N;u++)if(acc[u]&&d[u]>best)best=d[u],id=u;cerr<<"max n-2j "<<best<<" accept state "<<id<<"\n";vector<int> path;for(int v=id;v>=0&&parent[v]>=0;v=parent[v])path.push_back(sym[v]);reverse(path.begin(),path.end());cerr<<"witness symbols";for(int a:path)cerr<<" "<<a;cerr<<"\n";
 // Check the all-order potential certificate independently of relaxation convergence.
 for(auto [u,w]:starts)if(good[u]&&d[u]<w)return 4;
 for(int u=0;u<N;u++)if(good[u]){if(d[u]==INF)return 5;for(int a=0;a<8;a++){int v=adj[u][a],w=(a&1)?-1:1;if(v>=0&&good[v]&&d[v]<d[u]+w)return 6;}}
 for(int u=0;u<N;u++)if(acc[u]&&d[u]>1)return 7;
 vector<char> r1(N),r2(N);for(auto [u,w]:starts)if(good[u]&&d[u]==w&&!r1[u])r1[u]=1,q.push(u);
 while(!q.empty()){int u=q.front();q.pop();for(int a=0;a<8;a++){int v=adj[u][a],w=(a&1)?-1:1;if(v>=0&&good[v]&&d[v]==d[u]+w&&!r1[v])r1[v]=1,q.push(v);}}
 for(int u=0;u<N;u++)if(acc[u]&&d[u]==1)r2[u]=1,q.push(u);
 while(!q.empty()){int v=q.front();q.pop();for(int u:rev[v])if(good[u]&&!r2[u]){bool t=false;for(int a=0;a<8;a++)if(adj[u][a]==v&&d[v]==d[u]+((a&1)?-1:1))t=true;if(t)r2[u]=1,q.push(u);}}
 vector<int> deg(N),longest(N,INF);int ct=0;for(int u=0;u<N;u++)if(r1[u]&&r2[u]){ct++;for(int a=0;a<8;a++){int v=adj[u][a];if(v>=0&&r1[v]&&r2[v]&&d[v]==d[u]+((a&1)?-1:1))deg[v]++;}}
 for(int u=0;u<N;u++)if(r1[u]&&r2[u]&&!deg[u])q.push(u);
 for(auto [u,w]:starts)if(r1[u]&&r2[u]&&d[u]==w)longest[u]=2;
 int top=0,mn=0;while(!q.empty()){int u=q.front();q.pop();top++;if(acc[u]&&d[u]==1)mn=max(mn,longest[u]);for(int a=0;a<8;a++){int v=adj[u][a];if(v>=0&&r1[v]&&r2[v]&&d[v]==d[u]+((a&1)?-1:1)){if(longest[u]!=INF)longest[v]=max(longest[v],longest[u]+1);if(!--deg[v])q.push(v);}}}
 cerr<<"tight weight1 states "<<ct<<" topological "<<top<<" max n "<<mn<<"\n";if(top!=ct||mn!=5)return 8;
 bool found5=false;for(size_t si=0;si<starts.size()&&!found5;si++){vector<int> word;auto dfs=[&](auto&&self,int u,int w,int depth)->void{if(found5||!good[u])return;if(depth==3){if(acc[u]&&w==1){found5=true;cerr<<"n5 seed "<<startcodes[si]<<" word";for(int a:word)cerr<<" "<<a;cerr<<"\n";}return;}for(int a=0;a<8;a++)if(adj[u][a]>=0){word.push_back(a);self(self,adj[u][a],w+((a&1)?-1:1),depth+1);word.pop_back();}};dfs(dfs,starts[si].first,starts[si].second,0);}if(!found5)return 9;
 // Optional short repeating witness loops for the sharp even and odd families.
 vector<array<int,2>> loop(N,array<int,2>{-1,-1});
 for(int u=0;u<N;u++)if(good[u])for(int a=0;a<8;a++){int v=adj[u][a];if(v<0)continue;for(int b=0;b<8;b++)if(adj[v][b]==u&&((a^b)&1)){loop[u]={a,b};break;}if(loop[u][0]>=0)break;}
 for(int target:{0,-1}){bool found=false;for(int nmax=2;nmax<=7&&!found;nmax++)for(size_t si=0;si<starts.size()&&!found;si++){
  vector<int> word;auto dfs=[&](auto&&self,int u,int w,int depth,int loopat,array<int,2> lp)->void{if(found||!good[u])return;if(loopat<0&&loop[u][0]>=0){loopat=depth;lp=loop[u];}if(depth==nmax-2){if(acc[u]&&w==target&&loopat>=0){found=true;cerr<<"family weight "<<target<<" n0 "<<nmax<<" seedcode "<<startcodes[si]<<" loopat "<<loopat<<" loop "<<lp[0]<<" "<<lp[1]<<" word";for(int a:word)cerr<<" "<<a;cerr<<"\n";}return;}for(int a=0;a<8;a++)if(adj[u][a]>=0){word.push_back(a);self(self,adj[u][a],w+((a&1)?-1:1),depth+1,loopat,lp);word.pop_back();}};dfs(dfs,starts[si].first,starts[si].second,0,-1,{-1,-1});}if(!found)return 10;}
}
