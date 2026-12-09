#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=__uint128_t;
struct Hash { size_t operator()(U x)const {return uint64_t(x) ^ (uint64_t(x>>64)*0x9e3779b97f4a7c15ULL);} };
using S=unordered_set<U,Hash>;
using Graph=vector<vector<int>>;using Edge=pair<int,int>;
U sub[128],covered[128];map<int,vector<vector<int>>> splits;
int bit(U r){return (uint64_t)r?__builtin_ctzll((uint64_t)r):64+__builtin_ctzll((uint64_t)(r>>64));}
void add(Graph&g,int a,int b){g[a].push_back(b);g[b].push_back(a);}
void del(Graph&g,int a,int b){g[a].erase(find(g[a].begin(),g[a].end(),b));g[b].erase(find(g[b].begin(),g[b].end(),a));}
string rootcode(const Graph&g,int a,int p){vector<string>s;for(int b:g[a])if(b!=p)s.push_back(rootcode(g,b,a));sort(s.begin(),s.end());string z="(";for(auto&x:s)z+=x;return z+")";}
string code(const Graph&g){string z=rootcode(g,0,-1);for(int a=1;a<(int)g.size();a++)z=min(z,rootcode(g,a,-1));return z;}
int side(const Graph&g,const vector<int>&idx,int a,int p){int m=idx[a]<0?0:1<<idx[a];for(int b:g[a])if(b!=p)m|=side(g,idx,b,a);return m;}
void trees(){Graph star(4);for(int i=0;i<3;i++)add(star,i,3);vector<Graph> ts{star};for(int n=3;n<=11;n++){for(const auto&g:ts){vector<int> idx(g.size(),-1);int j=0;for(int a=0;a<(int)g.size();a++)if(g[a].size()==1)idx[a]=j++;assert(j==n);vector<int>cuts;for(int a=0;a<(int)g.size();a++)for(int b:g[a])if(a<b&&g[a].size()>1&&g[b].size()>1)cuts.push_back(side(g,idx,a,b));assert((int)cuts.size()==n-3);splits[n].push_back(cuts);}if(n==11)break;map<string,Graph>next;for(const auto&g:ts)for(int a=0;a<(int)g.size();a++)for(int b:g[a])if(a<b){Graph h=g;int i=h.size();h.resize(i+2);del(h,a,b);add(h,a,i);add(h,b,i);add(h,i,i+1);next.emplace(code(h),h);}ts.clear();for(auto&[s,g]:next)ts.push_back(g);}assert(splits[11].size()==18);}
U minimal(U s){U g=s;for(U r=s;r;r&=r-1){int i=bit(r);if(s&sub[i])g&=~(U(1)<<i);}return g;}
int tau(U fam,const vector<int>&q){for(int k=0;k<=7;k++)for(int s=0;s<128;s++)if(__builtin_popcount(s)==k&&!(fam&~covered[s])){bool ok=true;for(int x:q)if(__builtin_popcount(x&s)<2)ok=false;if(ok)return k;}return 8;}
vector<int> qrows(const vector<Edge>&edges,int c){vector<int>q;for(int s=1;s<(1<<(c-1));s++){int m=0;for(int z=0;z<7;z++)if(((s>>edges[z].first)&1)!=((s>>edges[z].second)&1))m|=1<<z;q.push_back(m);}return q;}
S local(const vector<Edge>&edges,int c,int i){vector<int>labs,inc;for(int j=0;j<7;j++){if(edges[j].first==i)labs.push_back(j);if(edges[j].second==i)labs.push_back(j);}for(int j=0;j<c;j++)if(j!=i){int m=0;for(int z=0;z<7;z++)if((edges[z].first==j)!=(edges[z].second==j))m|=1<<z;inc.push_back(m);}vector<int> shifts(1<<(c-1));for(int b=1;b<(int)shifts.size();b++)shifts[b]=shifts[b&(b-1)]^inc[__builtin_ctz(b)];int n=labs.size();S fs;set<vector<U>> rawpairs;for(auto cuts:splits[n]){sort(labs.begin(),labs.end());do{
if(c==2){int lastloop=-1,lastcross=-1,seen=0;bool canonical=true;for(int z:labs)if(!(seen>>z&1)){seen|=1<<z;bool loop=edges[z].first==edges[z].second;if(loop){if(z<lastloop){canonical=false;break;}lastloop=z;}else if(i==0){if(z<lastcross){canonical=false;break;}lastcross=z;}}if(!canonical)continue;}
U f=0;vector<U> opts;for(int s:cuts){int loc=0;for(int j=0;j<n;j++)if(s>>j&1)loc^=1<<labs[j];U rows=0;bool ok=true;for(int sh:shifts){int m=loc^sh;if(__builtin_popcount(m)<2){ok=false;break;}rows|=U(1)<<m;}if(ok){f|=rows;opts.push_back(rows);}}if(c==2){sort(opts.begin(),opts.end());opts.erase(unique(opts.begin(),opts.end()),opts.end());rawpairs.insert(opts);}else fs.insert(minimal(f));}while(next_permutation(labs.begin(),labs.end()));}
if(c==2)for(const auto&opts:rawpairs)for(int mask=0;mask<(1<<opts.size());mask++){U f=0;for(int j=0;j<(int)opts.size();j++)if(mask>>j&1)f|=opts[j];fs.insert(minimal(f));}return fs;}
void combine(const vector<S>&fs,int i,U f,const vector<int>&q,array<uint64_t,9>&hist,S* out=nullptr){if(i==(int)fs.size()){f=minimal(f);int t=tau(f,q);hist[t]++;if(out)out->insert(f);return;}for(U g:fs[i])combine(fs,i+1,f|g,q,hist,out);}
bool dual(const vector<pair<int,int>>&rows,int start,int remaining,int cap,array<int,7>&loads){if(remaining<=0)return true;for(int j=start;j<(int)rows.size();j++){auto [m,rhs]=rows[j];bool ok=true;for(int z=0;z<7;z++)if((m>>z&1)&&loads[z]>=cap)ok=false;if(!ok)continue;for(int z=0;z<7;z++)loads[z]+=m>>z&1;if(dual(rows,j,remaining-rhs,cap,loads))return true;for(int z=0;z<7;z++)loads[z]-=m>>z&1;}return false;}
void hardcheck(U f,const vector<int>&q,S&seen,array<uint64_t,3>&stats){if(!seen.insert(f).second)return;stats[0]++;vector<pair<int,int>>rows;for(int x:q)rows.push_back({x,2});for(U r=f;r;r&=r-1)rows.push_back({bit(r),1});array<int,7>loads{};if(dual(rows,0,6,2,loads)){stats[1]++;return;}loads={};if(dual(rows,0,8,3,loads)){stats[2]++;return;}cerr<<"FAILED q="<<q[0]<<" rows ";for(U r=f;r;r&=r-1)cerr<<bit(r)<<',';cerr<<endl;exit(1);}
void cases(int c,vector<Edge>&edges,int start){if(edges.size()<7){for(int a=start/c;a<c;a++)for(int b=a;b<c;b++){int j=a*c+b;if(j<start)continue;edges.push_back({a,b});cases(c,edges,j);edges.pop_back();}return;}auto q=qrows(edges,c);for(int x:q)if(__builtin_popcount(x)<3)return;vector<int> p(c);for(int i=0;i<c;i++)p[i]=i;do{vector<Edge> v;for(auto [a,b]:edges)v.push_back(minmax(p[a],p[b]));sort(v.begin(),v.end());if(v<edges)return;}while(next_permutation(p.begin(),p.end()));vector<S>fs;for(int i=0;i<c;i++)fs.push_back(local(edges,c,i));array<uint64_t,9>h{};S out;combine(fs,0,0,q,h,c==2?&out:nullptr);cout<<"c="<<c<<" edges=";for(auto[a,b]:edges)cout<<a<<b<<',';cout<<" local=";for(auto&x:fs)cout<<x.size()<<',';cout<<" hist=";for(auto x:h)cout<<x<<',';cout<<" unique="<<out.size();if(c==2){assert(h[5]+h[6]+h[7]+h[8]==0);S seen;array<uint64_t,3>stats{};for(U f:out)if(tau(f,q)==4)hardcheck(f,q,seen,stats);cout<<" hard="<<stats[0]<<" half="<<stats[1]<<" third="<<stats[2];}else{assert(h[5]+h[6]+h[7]+h[8]==0);if(c==4)assert(h[4]>0&&h[0]+h[1]+h[2]+h[3]==0);}cout<<endl;}
int main(){for(int m=0;m<128;m++)for(int a=0;a<128;a++){if((m&a)==a&&m!=a)sub[m]|=U(1)<<a;if(m&a)covered[m]|=U(1)<<a;}trees();vector<Edge>e;for(int c=2;c<=4;c++)cases(c,e,0);cout<<"PASS\n";}
