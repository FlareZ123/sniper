// Solver-free seven-link connected bridge-tree incidence certificate, C++20/GNU uint128.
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
struct Hash { size_t operator()(U x) const { return (uint64_t)x ^ ((uint64_t)(x>>64)*0x9e3779b97f4a7c15ULL); }};
int ctz(U x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
using Graph=vector<vector<int>>;
using Edge=pair<int,int>;
U sub[128],covered[128];
map<int,vector<vector<int>>> splits;
void add(Graph&g,int a,int b){g[a].push_back(b);g[b].push_back(a);}
void del(Graph&g,int a,int b){g[a].erase(find(g[a].begin(),g[a].end(),b));g[b].erase(find(g[b].begin(),g[b].end(),a));}
string rootcode(const Graph&g,int a,int p){vector<string> s;for(int b:g[a])if(b!=p)s.push_back(rootcode(g,b,a));sort(s.begin(),s.end());string z="(";for(auto&x:s)z+=x;return z+")";}
string code(const Graph&g){string z=rootcode(g,0,-1);for(int a=1;a<(int)g.size();a++)z=min(z,rootcode(g,a,-1));return z;}
int side(const Graph&g,const vector<int>&idx,int a,int p){int m=idx[a]<0?0:1<<idx[a];for(int b:g[a])if(b!=p)m|=side(g,idx,b,a);return m;}
void trees(){Graph star(4);for(int i=0;i<3;i++)add(star,i,3);vector<Graph> ts{star};for(int n=3;n<=14;n++){for(const auto&g:ts){vector<int> idx(g.size(),-1);int j=0;for(int a=0;a<(int)g.size();a++)if(g[a].size()==1)idx[a]=j++;assert(j==n);vector<int> cuts;for(int a=0;a<(int)g.size();a++)for(int b:g[a])if(a<b&&g[a].size()>1&&g[b].size()>1)cuts.push_back(side(g,idx,a,b));assert((int)cuts.size()==n-3);splits[n].push_back(cuts);}if(n==14)break;map<string,Graph> next;for(const auto&g:ts)for(int a=0;a<(int)g.size();a++)for(int b:g[a])if(a<b){Graph h=g;int i=h.size();h.resize(i+2);del(h,a,b);add(h,a,i);add(h,b,i);add(h,i,i+1);next.emplace(code(h),h);}ts.clear();for(auto&[s,g]:next)ts.push_back(g);}assert(splits[14].size()==135);}
U minimal(U s){U g=s;for(U r=s;r;r&=r-1){int i=ctz(r);if(s&sub[i])g&=~(U(1)<<i);}return g;}
int tau(U fam,const vector<int>&q={}){for(int k=0;k<=7;k++)for(int s=0;s<128;s++)if(__builtin_popcount(s)==k&&!(fam&~covered[s])){bool ok=true;for(int x:q)if(__builtin_popcount(x&s)<2)ok=false;if(ok)return k;}return 7;}
bool dual(const vector<pair<int,int>>&r,int i,int left,int cap,int loads[7]){if(left<=0)return true;for(int j=i;j<(int)r.size();j++){int m=r[j].first;bool ok=true;for(int z=0;z<7;z++)if((m>>z&1)&&loads[z]>=cap)ok=false;if(!ok)continue;for(int z=0;z<7;z++)loads[z]+=m>>z&1;if(dual(r,j,left-r[j].second,cap,loads))return true;for(int z=0;z<7;z++)loads[z]-=m>>z&1;}return false;}
void cert(U f,int t,const vector<int>&q={}){vector<pair<int,int>> rows;for(int x:q)rows.push_back({x,2});for(U r=f;r;r&=r-1)rows.push_back({ctz(r),1});int loads[7]={};assert(dual(rows,0,2*(t-1),2,loads));}
vector<array<int,7>> matchings;
void match(int rem,array<int,7>&x,int n){if(!rem){matchings.push_back(x);return;}int a=__builtin_ctz(rem),rest=rem^(1<<a);for(int b=rest;b;b&=b-1){int j=__builtin_ctz(b);x[n]=(1<<a)|(1<<j);match(rest^(1<<j),x,n+1);}}
vector<int> triples;unordered_set<U,Hash> exceptional;
void exceptions(){int rows[7]={3,5,14,22,56,88,96}, y[7]={4,4,2,2,3,3,5}, x[7]={5,3,3,2,2,4,4};int sy=0,sx=0;for(int j=0;j<7;j++){sy+=y[j];sx+=x[j];int row=0,col=0;for(int i=0;i<7;i++){if(rows[j]>>i&1)row+=x[i];if(rows[i]>>j&1)col+=y[i];}assert(row>=8&&col<=8);}assert(sy==23&&sx==23);array<int,7> p{0,1,2,3,4,5,6};do{U f=0;for(int r:rows){int z=0;for(int j=0;j<7;j++)if(r>>j&1)z|=1<<p[j];f|=U(1)<<z;}exceptional.insert(f);}while(next_permutation(p.begin(),p.end()));}
bool hard(U f){for(int s:triples)if(!(f&~covered[s]))return false;return true;}unordered_set<U,Hash> seen,minima;void visit(U f){if(!seen.insert(f).second)return;bool minimal=true;for(U r=f;r;r&=r-1){U g=f^(r&-r);if(hard(g)){minimal=false;visit(g);}}if(minimal)minima.insert(f);}
void connected(int lo,int hi){seen.clear();minima.clear();long long raws_n=0,hard_n=0;for(int z=lo;z<hi;z++){auto cuts=splits[14][z];unordered_set<U,Hash> raws;for(auto a:matchings){U f=0;for(int s:cuts){int r=0;for(int i=0;i<7;i++)if(__builtin_popcount(s&a[i])==1)r|=1<<i;if(__builtin_popcount(r)>=2)f|=U(1)<<r;}raws.insert(f);}raws_n+=raws.size();for(U f:raws)if(hard(f)){hard_n++;assert(tau(f)==4);visit(f);}}int bad=0;for(U f:minima){vector<pair<int,int>> rows;for(U r=f;r;r&=r-1)rows.push_back({ctz(r),1});int loads[7]={};if(!dual(rows,0,6,2,loads)){bad++;assert(exceptional.count(f));}}cout<<lo<<".."<<hi<<" raws "<<raws_n<<" hard "<<hard_n<<" seen "<<seen.size()<<" minima "<<minima.size()<<" exceptional "<<bad<<'\n';}
int main(){for(int m=0;m<128;m++)for(int a=0;a<128;a++){if((m&a)==a&&m!=a)sub[m]|=U(1)<<a;if(m&a)covered[m]|=U(1)<<a;}trees();array<int,7>x;match((1<<14)-1,x,0);assert(matchings.size()==135135);for(int s=0;s<128;s++)if(__builtin_popcount(s)==3)triples.push_back(s);exceptions();for(int lo=0;lo<135;lo+=25)connected(lo,min(135,lo+25));cout<<"PASS\n";}
