// Solver-free incidence certificate for six direct paths. C++20, no dependencies.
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
using U=uint64_t;
using Graph=vector<vector<int>>;
using Edge=pair<int,int>;
U sub[64],covered[64];
map<int,vector<vector<int>>> splits;
void add(Graph&g,int a,int b){g[a].push_back(b);g[b].push_back(a);}
void del(Graph&g,int a,int b){g[a].erase(find(g[a].begin(),g[a].end(),b));g[b].erase(find(g[b].begin(),g[b].end(),a));}
string rootcode(const Graph&g,int a,int p){vector<string> s;for(int b:g[a])if(b!=p)s.push_back(rootcode(g,b,a));sort(s.begin(),s.end());string z="(";for(auto&x:s)z+=x;return z+")";}
string code(const Graph&g){string z=rootcode(g,0,-1);for(int a=1;a<(int)g.size();a++)z=min(z,rootcode(g,a,-1));return z;}
int side(const Graph&g,const vector<int>&idx,int a,int p){int m=idx[a]<0?0:1<<idx[a];for(int b:g[a])if(b!=p)m|=side(g,idx,b,a);return m;}
void trees(){Graph star(4);for(int i=0;i<3;i++)add(star,i,3);vector<Graph> ts{star};for(int n=3;n<=12;n++){for(const auto&g:ts){vector<int> idx(g.size(),-1);int j=0;for(int a=0;a<(int)g.size();a++)if(g[a].size()==1)idx[a]=j++;assert(j==n);vector<int> cuts;for(int a=0;a<(int)g.size();a++)for(int b:g[a])if(a<b&&g[a].size()>1&&g[b].size()>1)cuts.push_back(side(g,idx,a,b));assert((int)cuts.size()==n-3);splits[n].push_back(cuts);}if(n==12)break;map<string,Graph> next;for(const auto&g:ts)for(int a=0;a<(int)g.size();a++)for(int b:g[a])if(a<b){Graph h=g;int i=h.size();h.resize(i+2);del(h,a,b);add(h,a,i);add(h,b,i);add(h,i,i+1);next.emplace(code(h),h);}ts.clear();for(auto&[s,g]:next)ts.push_back(g);}assert(splits[12].size()==37);}
U minimal(U s){U g=s;for(U r=s;r;r&=r-1){int i=__builtin_ctzll(r);if(s&sub[i])g&=~(U(1)<<i);}return g;}
int tau(U fam,const vector<int>&q={}){for(int k=0;k<=6;k++)for(int s=0;s<64;s++)if(__builtin_popcount(s)==k&&!(fam&~covered[s])){bool ok=true;for(int x:q)if(__builtin_popcount(x&s)<2)ok=false;if(ok)return k;}return 7;}
bool dual(const vector<pair<int,int>>&r,int i,int left,int cap,int loads[6]){if(left<=0)return true;for(int j=i;j<(int)r.size();j++){int m=r[j].first;bool ok=true;for(int z=0;z<6;z++)if((m>>z&1)&&loads[z]>=cap)ok=false;if(!ok)continue;for(int z=0;z<6;z++)loads[z]+=m>>z&1;if(dual(r,j,left-r[j].second,cap,loads))return true;for(int z=0;z<6;z++)loads[z]-=m>>z&1;}return false;}
void cert(U f,int t,const vector<int>&q={}){vector<pair<int,int>> rows;for(int x:q)rows.push_back({x,2});for(U r=f;r;r&=r-1)rows.push_back({__builtin_ctzll(r),1});int loads[6]={};assert(dual(rows,0,2*(t-1),2,loads));}
vector<array<int,6>> matchings;
void match(int rem,array<int,6>&x,int n){if(!rem){matchings.push_back(x);return;}int a=__builtin_ctz(rem),rest=rem^(1<<a);for(int b=rest;b;b&=b-1){int j=__builtin_ctz(b);x[n]=(1<<a)|(1<<j);match(rest^(1<<j),x,n+1);}}
void connected(){array<int,6>x;match((1<<12)-1,x,0);assert(matchings.size()==10395);unordered_set<U> raws,fams;for(auto cuts:splits[12])for(auto a:matchings){U f=0;for(int s:cuts){int r=0;for(int i=0;i<6;i++)if(__builtin_popcount(s&a[i])==1)r|=1<<i;if(__builtin_popcount(r)>=2)f|=U(1)<<r;}raws.insert(f);}for(U f:raws)for(U s=f;;s=(s-1)&f){fams.insert(minimal(s));if(!s)break;}array<int,8> hist{};for(U f:fams){int t=tau(f);assert(t<=4);hist[t]++;if(t>=3)cert(f,t);}assert((hist==array<int,8>{1,3480,38865,19863,244,0,0,0}));cout<<"connected families "<<fams.size()<<" histogram";for(int v:hist)cout<<' '<<v;cout<<'\n';}
// All valid bridge-cut incidence families inside one of two components.
unordered_set<U> local2(int e,int start,int stop){vector<int> labs;for(int j=0;j<e;j++)labs.push_back(j);for(int j=start;j<stop;j++){labs.push_back(j);labs.push_back(j);}int n=labs.size(),cross=(1<<e)-1;unordered_set<U> fs;for(auto cuts:splits[n]){sort(labs.begin(),labs.end());do{vector<U> opts;for(int s:cuts){int a=0,b=0;for(int i=0;i<n;i++)if(s>>i&1){if(labs[i]<e)a^=1<<labs[i];else b^=1<<labs[i];}int aa=a|b,bb=(cross^a)|b;if(__builtin_popcount(aa)>=2&&__builtin_popcount(bb)>=2)opts.push_back((U(1)<<aa)|(U(1)<<bb));}sort(opts.begin(),opts.end());opts.erase(unique(opts.begin(),opts.end()),opts.end());for(int s=0;s<(1<<opts.size());s++){U f=0;for(int i=0;i<(int)opts.size();i++)if(s>>i&1)f|=opts[i];fs.insert(minimal(f));}}while(next_permutation(labs.begin(),labs.end()));}return fs;}
void disconnected2(){for(int e=3;e<=6;e++)for(int s=0;s<=(6-e)/2;s++){auto F=local2(e,e,e+s),G=local2(e,e+s,6);unordered_set<U> H;for(U a:F)for(U b:G)H.insert(minimal(a|b));array<int,8> hist{};int cross=(1<<e)-1;for(U f:H){int t=tau(f,{cross});assert(t>=2&&t<=4);hist[t]++;if(t==4)cert(f,t,{cross});}cout<<"two components "<<e<<' '<<s<<" families "<<H.size()<<" histogram";for(int v:hist)cout<<' '<<v;cout<<'\n';}}
// Superset of all bridge constraints from each binary refinement of component i.
unordered_set<U> local3(const vector<Edge>&edges,int i){vector<int> labs,other;for(int j=0;j<6;j++){if(edges[j].first==i)labs.push_back(j);if(edges[j].second==i)labs.push_back(j);}for(int j=0;j<3;j++)if(j!=i)other.push_back(j);int n=labs.size();unordered_set<U> fs;for(auto cuts:splits[n]){sort(labs.begin(),labs.end());do{U f=0;for(int s:cuts){int local=0;for(int j=0;j<n;j++)if(s>>j&1)local^=1<<labs[j];U rows=0;bool ok=true;for(int b=0;b<4;b++){int m=local;for(int j=0;j<2;j++)if(b>>j&1)for(int z=0;z<6;z++){if(edges[z].first==other[j])m^=1<<z;if(edges[z].second==other[j])m^=1<<z;}if(__builtin_popcount(m)<2)ok=false;rows|=U(1)<<m;}if(ok)f|=rows;}fs.insert(minimal(f));}while(next_permutation(labs.begin(),labs.end()));}return fs;}
void disconnected3(){for(int a=0;a<=6;a++)for(int b=0;b<=a;b++)for(int c=0;c<=b;c++){int e=a+b+c;if((e!=5&&e!=6)||min({a+b,a+c,b+c})<3)continue;for(int i=(e==5?0:-1);i<(e==5?3:0);i++){vector<Edge> edges;for(int j=0;j<a;j++)edges.push_back({0,1});for(int j=0;j<b;j++)edges.push_back({0,2});for(int j=0;j<c;j++)edges.push_back({1,2});if(i>=0)edges.push_back({i,i});assert(edges.size()==6);vector<int> q;for(int j=0;j<3;j++){int m=0;for(int z=0;z<6;z++)if((edges[z].first==j)!=(edges[z].second==j))m|=1<<z;q.push_back(m);}int base=(c==0?4:3);auto F=local3(edges,0),G=local3(edges,1),K=local3(edges,2);array<int,8> hist{};for(U f:F)for(U g:G)for(U k:K){int t=tau(minimal(f|g|k),q);assert(t>=base&&t<=base+1);hist[t]++;}cout<<"three components "<<a<<' '<<b<<' '<<c<<' '<<i<<" local "<<F.size()<<' '<<G.size()<<' '<<K.size()<<" histogram";for(int v:hist)cout<<' '<<v;cout<<'\n';}}}
int main(){for(int m=0;m<64;m++)for(int a=0;a<64;a++){if((m&a)==a&&m!=a)sub[m]|=U(1)<<a;if(m&a)covered[m]|=U(1)<<a;}trees();connected();disconnected2();disconnected3();cout<<"PASS\n";}
