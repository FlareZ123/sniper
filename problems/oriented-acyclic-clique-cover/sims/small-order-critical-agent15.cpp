// Enumerate all graphs satisfying necessary minimal-counterexample constraints.
// g++ -O3 -std=c++20 small-order-critical-agent15.cpp -o /tmp/crit
// /tmp/crit 10 5; /tmp/crit 11 5; /tmp/crit 11 6
// Exact graph augmentation, clique cover, forest and parity tests.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std; using U=uint32_t; using K=__uint128_t;
const int N=14;
int low(U x){return __builtin_ctz(x);} int pc(U x){return __builtin_popcount(x);}
using Part=vector<U>;
string hex(K x){string s;do{int d=x&15;s.push_back("0123456789abcdef"[d]);x>>=4;}while(x);reverse(s.begin(),s.end());return s;}
#include <numeric>
struct G{int n=0;array<U,N> adj{};};
// Use exact invariant ordered equitable partition and individualization.
K canon(const G&g,Part p){
 bool changed=true;while(changed){changed=false;Part q;for(U cell:p){map<uint64_t,U> groups;for(U s=cell;s;s&=s-1){int v=low(s);uint64_t c=0;for(U b:p)c=(c<<4)|pc(g.adj[v]&b);groups[c]|=1u<<v;}if(groups.size()>1)changed=true;for(auto [k,b]:groups)q.push_back(b);}p=move(q);}
 int i=0;while(i<(int)p.size()&&pc(p[i])==1)i++;if(i==(int)p.size()){K c=0;for(int a=0;a<g.n;a++)for(int b=a+1;b<g.n;b++)c=(c<<1)|!!(g.adj[low(p[a])]&p[b]);return c;}
 U cell=p[i];K best=~K(0);U done=0;for(U s=cell;s;s&=s-1){int v=low(s);bool twin=false;for(U a=done;a;a&=a-1){int w=low(a);if((g.adj[v]^(g.adj[w]))==0||(g.adj[v]^g.adj[w])==((1u<<v)|(1u<<w))){twin=true;break;}}if(twin)continue;done|=1u<<v;Part q=p;q[i]=1u<<v;q.insert(q.begin()+i+1,cell^(1u<<v));best=min(best,canon(g,move(q)));}return best;
}
G degraph(int n,K c){G g;g.n=n;int bit=n*(n-1)/2;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(c>>--bit&1){g.adj[i]|=1u<<j;g.adj[j]|=1u<<i;}return g;}
bool forest(const G&g,U s){while(s){U a=s;for(;a;a&=a-1){int v=low(a);if(pc(g.adj[v]&s)<=1){s^=1u<<v;break;}}if(!a)return false;}return true;}
bool cover(const G&g,U left,int k){if(!left)return true;if(!k)return false;int v=low(left);U opts=g.adj[v]&left;for(U s=opts;;s=(s-1)&opts){bool clique=true;for(U a=s;a;a&=a-1){int w=low(a);if((g.adj[w]&s)!=(s^(1u<<w))){clique=false;break;}}if(clique&&cover(g,left^(s|(1u<<v)),k-1))return true;if(!s)break;}return false;}
bool conn(const G&g){U c=1;while(true){U t=c;for(U a=c;a;a&=a-1)t|=g.adj[low(a)];if(t==c)return pc(c)==g.n;c=t;}}
struct Parity{
 array<int,91> p{},v{};Parity(){iota(p.begin(),p.end(),0);}
 pair<int,int> root(int a){if(p[a]==a)return {a,0};auto [r,b]=root(p[a]);v[a]^=b;p[a]=r;return {r,v[a]};}
 bool same(int a,int b,int x){auto [r,y]=root(a);auto [s,z]=root(b);if(r==s)return (y^z)==x;p[r]=s;v[r]=x^y^z;return true;}
};
int edgeid(int a,int b){if(a>b)swap(a,b);return b*(b-1)/2+a;}
U core(const G&g,U s){while(s){U a=s;for(;a;a&=a-1){int v=low(a);if(pc(g.adj[v]&s)<=1){s^=1u<<v;break;}}if(!a)break;}return s;}
bool parity_ok(const G&g,int k){Parity p;U all=(1u<<g.n)-1;for(U s=0;s<=all;s++)if(pc(s)==k+1){U c=core(g,s);if(!c)return false;bool regular=true;for(U a=c;a;a&=a-1)if(pc(g.adj[low(a)]&c)!=2){regular=false;break;}if(!regular)continue;
 int v=low(c),u=low(g.adj[v]&c),start=v,prev=v,base=edgeid(v,u),sign=v>u;U used=1u<<v;while(u!=start){used|=1u<<u;int w=low(g.adj[u]&c&~(1u<<prev));prev=u;u=w;}if(used!=c)continue; // more than one disjoint cycle
 prev=v;u=low(g.adj[v]&c);while(u!=start){int w=low(g.adj[u]&c&~(1u<<prev));if(!p.same(base,edgeid(u,w),sign^(u>w)))return false;prev=u;u=w;}
 }return true;}
int main(int argc,char**argv){assert(argc==3);int target=atoi(argv[1]),k=atoi(argv[2]),dmax=target-k;set<K> cur{0};for(int m=1;m<=target;m++){cerr<<"m="<<m<<" count="<<cur.size()<<"\n";if(m==target){int candidates=0;for(K c:cur){G g=degraph(m,c);U all=(1u<<m)-1;if(!conn(g)||cover(g,all,k-1))continue;bool crit=true;for(int v=0;v<m;v++)if(!cover(g,all^(1u<<v),k-1)){crit=false;break;}if(!crit)continue;candidates++;cout<<hex(c)<<"\n";}cerr<<"critical candidates="<<candidates<<"\n";break;}
 set<K> next;for(K c:cur){G g=degraph(m,c);int lb=max(0,4-(target-(m+1)));U must=0,cant=0;for(int i=0;i<m;i++){int d=pc(g.adj[i]);if(d==dmax)cant|=1u<<i;if(d<lb)must|=1u<<i;}if(must&cant)continue;
 vector<unsigned char> save;
 if(m+1==target){U all=(1u<<m)-1;if(cover(g,all,k-2))continue;save.resize(1u<<m);for(U b=1;b<=all;b++){bool clique=true;for(U a=b;a;a&=a-1){int v=low(a);if((g.adj[v]&b)!=(b^(1u<<v))){clique=false;break;}}if(clique&&cover(g,all^b,k-2))save[b]=1;}for(int i=0;i<m;i++)for(U b=0;b<=all;b++)if(b>>i&1)save[b]|=save[b^(1u<<i)];}
 for(U s=0;s<(1u<<m);s++){if((s&must)!=must||(s&cant)||pc(s)<lb||pc(s)>dmax||(!save.empty()&&save[s]))continue;G q=g;q.n++;q.adj[m]=s;for(U a=s;a;a&=a-1)q.adj[low(a)]|=1u<<m;
 bool good=true;if(m>=k){for(U a=0;a<(1u<<m);a++)if(pc(a)==k&&forest(q,a|(1u<<m))){good=false;break;}}if(!good)continue;
 if(q.n>=k+2&&!parity_ok(q,k))continue;
 U all=(1u<<q.n)-1;
 if(q.n<target){if(!cover(q,all,k-1))continue;}
 else {if(!conn(q)||cover(q,all,k-1))continue;bool crit=true;for(int v=0;v<q.n;v++)if(!cover(q,all^(1u<<v),k-1)){crit=false;break;}if(!crit)continue;}
 next.insert(canon(q,{all}));}}
 cur=move(next);}return 0;}
