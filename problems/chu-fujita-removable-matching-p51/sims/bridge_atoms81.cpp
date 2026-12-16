// Exact cubic cyclic-4-connected atom generator via the Wormald handle theorem.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t;
const int MAX=26;
struct Graph{int n=0;array<Mask,MAX> a{};bool operator==(const Graph&b)const{return n==b.n&&a==b.a;}bool operator<(const Graph&b)const{return a<b.a;}};
struct Hash{size_t operator()(const Graph&g)const{uint64_t h=0x9e3779b97f4a7c15ull;for(int i=0;i<g.n;i++){h^=g.a[i]+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2);}return h;}};
using Edge=pair<int,int>;
int bit(Mask m){assert(m);return __builtin_ctz(m);}int cnt(Mask m){return __builtin_popcount(m);}Mask B(int i){return Mask(1)<<i;}
void add(Graph&g,int u,int v){assert(u!=v&&!(g.a[u]&B(v)));g.a[u]|=B(v);g.a[v]|=B(u);}void del(Graph&g,int u,int v){assert(g.a[u]&B(v));g.a[u]^=B(v);g.a[v]^=B(u);}
vector<Edge> edges(const Graph&g){vector<Edge> e;for(int i=0;i<g.n;i++)for(Mask m=g.a[i]&~(B(i+1)-1);m;m&=m-1)e.emplace_back(i,bit(m));return e;}
Graph bridge(Graph g,Edge e,Edge f){auto[u,v]=e;auto[x,y]=f;assert(u!=x&&u!=y&&v!=x&&v!=y);int a=g.n++,b=g.n++;del(g,u,v);del(g,x,y);add(g,u,a);add(g,v,a);add(g,x,b);add(g,y,b);add(g,a,b);return g;}
Graph cube(){Graph g;g.n=8;for(int i=0;i<8;i++)for(int j=0;j<3;j++)if(!(i>>j&1))add(g,i,i^(1<<j));return g;}
Graph wagner(){Graph g;g.n=8;for(int i=0;i<8;i++)add(g,i,(i+1)%8);for(int i=0;i<4;i++)add(g,i,i+4);return g;}
using Colors=array<int,MAX>;
struct Canon{
 const Graph&g;array<array<int,3>,MAX> adj{};Graph best;bool has=false;
 Canon(const Graph&h):g(h){for(int i=0;i<g.n;i++){int j=0;for(Mask m=g.a[i];m;m&=m-1)adj[i][j++]=bit(m);assert(j==3);}}
 int refine(Colors&c,int k){array<pair<unsigned,int>,MAX> a{};while(true){for(int i=0;i<g.n;i++){int x=c[adj[i][0]],y=c[adj[i][1]],z=c[adj[i][2]];if(x>y)swap(x,y);if(y>z)swap(y,z);if(x>y)swap(x,y);a[i]={(unsigned(c[i])<<15)|(unsigned(x)<<10)|(unsigned(y)<<5)|unsigned(z),i};}sort(a.begin(),a.begin()+g.n);int l=0;for(int i=0;i<g.n;i++){if(i&&a[i].first!=a[i-1].first)l++;c[a[i].second]=l;}l++;if(l==k)return l;k=l;}}
 void rec(Colors c,int k){k=refine(c,k);if(k==g.n){Graph h;h.n=g.n;for(int i=0;i<g.n;i++)for(int j:adj[i])h.a[c[i]]|=B(c[j]);if(!has||h<best){best=h;has=true;}return;}array<int,MAX> z{};for(int i=0;i<g.n;i++)z[c[i]]++;int p=-1;for(int i=0;i<k;i++)if(z[i]>1&&(p<0||z[i]<z[p]))p=i;assert(p>=0);for(int i=0;i<g.n;i++)if(c[i]==p){Colors d=c;d[i]=k;rec(d,k+1);}}
 // Lexicographic layer-size code is an exact isomorphism invariant. Root only
 // at vertices with the least code; no need to individualize other roots.
 uint64_t layer(int r){Mask seen=B(r),f=seen;uint64_t h=0;int shift=0;while(f){if(shift<60)h|=uint64_t(cnt(f))<<shift;shift+=5;Mask a=0;for(Mask m=f;m;m&=m-1)a|=g.a[bit(m)];f=a&~seen;seen|=f;}assert(cnt(seen)==g.n);return h;}
 Graph run(){uint64_t mn=~uint64_t(0);array<uint64_t,MAX> ls{};for(int i=0;i<g.n;i++)mn=min(mn,ls[i]=layer(i));for(int i=0;i<g.n;i++)if(ls[i]==mn){Colors c{};c[i]=1;rec(c,2);}assert(has);return best;}
};
Graph canonical(const Graph&g){return Canon(g).run();}
bool hamilton(const Graph&g){Mask all=B(g.n)-1;function<bool(int,Mask)> rec=[&](int v,Mask used){Mask todo=all^used;if(!todo)return bool(g.a[v]&1);if(!(g.a[0]&todo))return false;Mask allowed=todo|B(v)|1;for(Mask m=todo;m;m&=m-1)if(cnt(g.a[bit(m)]&allowed)<2)return false;Mask a=g.a[v]&todo;for(;a;a&=a-1)if(rec(bit(a),used|B(bit(a))))return true;return false;};return rec(0,1);}
bool connected(const Graph&g,int r,const array<Mask,MAX>&rem){Mask all=(B(g.n)-1)^B(r),seen=B(bit(all)),f=seen;while(f){Mask a=0;for(Mask m=f;m;m&=m-1)a|=g.a[bit(m)]&~rem[bit(m)];f=a&all&~seen;seen|=f;}return seen==all;}
// Exact connected-complement near-perfect matchings on G-r. `unmatched`
// includes all vertices deliberately skipped by the matching search.
bool remmatch(const Graph&g,int r,int unmatched){array<Mask,MAX> rem{};Mask all=(B(g.n)-1)^B(r);function<bool(Mask,int)> rec=[&](Mask a,int u){if(!a)return u==0&&connected(g,r,rem);if(cnt(a)<u)return false;if(cnt(a)==u)return connected(g,r,rem);int v=-1,z=4;for(Mask m=a;m;m&=m-1){int x=bit(m),d=cnt(g.a[x]&a);if(d<z){v=x;z=d;if(!z)break;}}assert(v>=0);a^=B(v);for(Mask b=g.a[v]&a;b;b&=b-1){int x=bit(b);rem[v]|=B(x);rem[x]|=B(v);if(rec(a^B(x),u))return true;rem[v]^=B(x);rem[x]^=B(v);}return u&&rec(a,u-1);};return rec(all,unmatched);}
void writeGraph(ostream&out,const Graph&g){out<<g.n;for(auto[u,v]:edges(g))out<<" "<<u<<" "<<v;out<<"\n";}
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):18;assert(limit>=8&&limit<=MAX&&limit%2==0);vector<Graph> old{canonical(cube()),canonical(wagner())};for(int n=8;n<=limit;n+=2){if(n>8){unordered_set<Graph,Hash> seen;uint64_t count=0;for(auto&g:old){auto es=edges(g);for(size_t i=0;i<es.size();i++)for(size_t j=i+1;j<es.size();j++){auto[u,v]=es[i];auto[x,y]=es[j];if(u==x||u==y||v==x||v==y)continue;seen.insert(canonical(bridge(g,es[i],es[j])));count++;}}old.assign(seen.begin(),seen.end());sort(old.begin(),old.end());cerr<<"GENERATED "<<n<<" attempts "<<count<<" types "<<old.size()<<endl;}
 ofstream out("bridge"+to_string(n)+".txt"),non("bridge"+to_string(n)+"-nonham.txt");uint64_t nh=0,d1=0,d2=0,roots=0;for(auto&g:old){writeGraph(out,g);if(hamilton(g))continue;nh++;writeGraph(non,g);for(int r=0;r<n;r++){roots++;if(remmatch(g,r,1))continue;if(remmatch(g,r,3)){d1++;continue;}d2++;cout<<"DEFECT2 n "<<n<<" root "<<r<<" graph ";writeGraph(cout,g);cout.flush();}}
 cout<<"CENSUS "<<n<<" atoms "<<old.size()<<" nonham "<<nh<<" roots "<<roots<<" defect1 "<<d1<<" defect_ge2 "<<d2<<endl;}
return 0;
}
