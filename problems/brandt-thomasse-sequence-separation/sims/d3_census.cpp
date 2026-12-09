#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <vector>
#include <set>
#include <unordered_set>
#include <thread>
#include <atomic>
#include <mutex>
using namespace std; using Key=__uint128_t; using ull=unsigned long long;
struct Hash { size_t operator()(Key k)const{return size_t(k)^size_t(k>>64)*0x9e3779b97f4a7c15ull;} };
const int GMAX=20;
struct Graph{int n=0;array<unsigned,GMAX> adj{};};
Graph decode(int n,Key key){Graph g;g.n=n;int k=0;for(int i=1;i<n;i++)for(int j=0;j<i;j++,k++)if((key>>k)&1){g.adj[i]|=1u<<j;g.adj[j]|=1u<<i;}return g;}
using Colors=array<int,GMAX>;
int refine(const Graph&g,Colors& c,int nc){for(;;){array<array<int,GMAX+1>,GMAX> sig{};array<int,GMAX> order{};for(int i=0;i<g.n;i++){order[i]=i;sig[i][0]=c[i];auto m=g.adj[i];while(m){int j=__builtin_ctz(m);m&=m-1;sig[i][1+c[j]]++;}}sort(order.begin(),order.begin()+g.n,[&](int i,int j){return sig[i]<sig[j];});Colors d{};int nn=0;for(int k=0;k<g.n;k++){if(k&&sig[order[k]]!=sig[order[k-1]])nn++;d[order[k]]=nn;}nn++;c=d;if(nn==nc)return nc;nc=nn;}}
Key canon_rec(const Graph&g,Colors c,int nc){nc=refine(g,c,nc);if(nc==g.n){array<int,GMAX> v{};for(int i=0;i<g.n;i++)v[c[i]]=i;Key key=0;int k=0;for(int i=1;i<g.n;i++)for(int j=0;j<i;j++,k++)if(g.adj[v[i]]&(1u<<v[j]))key|=Key(1)<<k;return key;}
 array<unsigned,GMAX> cells{};for(int i=0;i<g.n;i++)cells[c[i]]|=1u<<i;int choice=-1,sz=g.n+1;for(int j=0;j<nc;j++){int s=__builtin_popcount(cells[j]);if(s>1&&s<sz){choice=j;sz=s;}}Key best=~Key(0);unsigned seen=0;for(auto m=cells[choice];m;m&=m-1){int i=__builtin_ctz(m);bool twin=false;for(unsigned q=seen;q;q&=q-1){int j=__builtin_ctz(q);if(((g.adj[i]^g.adj[j])&~((1u<<i)|(1u<<j)))==0){twin=true;break;}}if(twin)continue;seen|=1u<<i;Colors d=c;d[i]=nc;best=min(best,canon_rec(g,d,nc+1));}return best;}
Key canon(const Graph&g){return canon_rec(g,Colors{},1);}

unsigned cover(const Graph& g,int i){unsigned seen=g.adj[i]|(1u<<i);for(auto m=g.adj[i];m;m&=m-1)seen|=g.adj[__builtin_ctz(m)];return seen;}
bool mtf(const Graph&g){unsigned all=(1u<<g.n)-1;for(int i=0;i<g.n;i++)if(cover(g,i)!=all)return false;return true;}
vector<Key> gen(vector<Key>& prev,int n,int jobs){atomic<size_t> cursor{0};vector<unordered_set<Key,Hash>> lists(jobs);vector<thread> threads;unsigned all=(1u<<(n-1))-1;for(int ti=0;ti<jobs;ti++)threads.emplace_back([&,ti]{auto& found=lists[ti];for(;;){size_t i=cursor.fetch_add(1);if(i>=prev.size())break;Graph base=decode(n-1,prev[i]);base.n=n;for(unsigned S=1;S<=all;S++){unsigned outside=all^S;bool good=true;for(unsigned m=outside;m;m&=m-1)if(!(base.adj[__builtin_ctz(m)]&S)){good=false;break;}if(!good)continue;Graph g=base;g.adj[n-1]=S;for(unsigned m=S;m;m&=m-1){int v=__builtin_ctz(m);g.adj[v]=(g.adj[v]&~S)|(1u<<(n-1));}if(!mtf(g))continue;found.insert(canon(g));}}});for(auto& t:threads)t.join();unordered_set<Key,Hash> found;for(auto& f:lists)found.insert(f.begin(),f.end());vector<Key> out(found.begin(),found.end());sort(out.begin(),out.end());return out;}
struct Pack{Graph g;int cap[GMAX]{};int x[GMAX]{};int k;ull nodes=0;unsigned all;Pack(Graph h):g(h),all((1u<<h.n)-1){}
bool dfs(unsigned allow,int left,int capsum){++nodes;if(!left)return true;if(!allow)return false;int upper=0,mindeg=g.n;for(unsigned a=allow;a;a&=a-1){int i=__builtin_ctz(a),mx=k;for(unsigned m=g.adj[i];m;m&=m-1)mx=min(mx,cap[__builtin_ctz(m)]);upper+=mx;mindeg=min(mindeg,__builtin_popcount(g.adj[i]));}if(upper<left||mindeg*left>capsum)return false;int v=__builtin_ctz(allow);unsigned rest=allow&~(1u<<v);int mx=min(k,left);for(unsigned m=g.adj[v];m;m&=m-1)mx=min(mx,cap[__builtin_ctz(m)]);for(int a=mx;a>=0;a--){unsigned next=rest;for(unsigned m=g.adj[v];m;m&=m-1){int i=__builtin_ctz(m);cap[i]-=a;if(cap[i]==0)next&=~g.adj[i];}x[v]=a;if(dfs(next,left-a,capsum-a*__builtin_popcount(g.adj[v])))return true;x[v]=0;for(unsigned m=g.adj[v];m;m&=m-1)cap[__builtin_ctz(m)]+=a;}return false;}
bool fail(int m){k=m;nodes=0;fill(cap,cap+g.n,m);fill(x,x+g.n,0);return dfs(all,3*m,g.n*m);} };
Graph quotient(const Graph&g){Graph h;array<int,GMAX> rep{},cl{};for(int i=0;i<g.n;i++){int j=0;while(j<i&&g.adj[j]!=g.adj[i])j++;if(j==i){cl[i]=h.n;rep[h.n++]=i;}else cl[i]=cl[j];}for(int i=0;i<h.n;i++)for(unsigned m=g.adj[rep[i]];m;m&=m-1)h.adj[i]|=1u<<cl[__builtin_ctz(m)];return h;}
struct Stats{int n=0,d2=0,d3=0,d4=0,twinfree=0,twinfree_sep=0;ull nodes=0;};
void show(const Graph&g,Pack&p,int k){cout<<"SEPARATION D"<<k<<"-D"<<k+1<<" order="<<g.n<<" rows=";for(int i=0;i<g.n;i++)cout<<g.adj[i]<<",";cout<<" witness=";for(int i=0;i<g.n;i++)cout<<p.x[i]<<",";cout<<"\n";}
Stats classify(vector<Key>&gs,int n,int jobs){atomic<size_t> cursor{0};vector<Stats> ss(jobs);vector<thread> tt;mutex mx;for(int ti=0;ti<jobs;ti++)tt.emplace_back([&,ti]{auto& s=ss[ti];for(;;){size_t i=cursor.fetch_add(1);if(i>=gs.size())break;Graph orig=decode(n,gs[i]),g=quotient(orig);s.n++;s.twinfree+=g.n==n;Pack p(g);if(p.fail(2)){s.nodes+=p.nodes;continue;}s.nodes+=p.nodes;s.d2++;if(p.fail(3)){s.nodes+=p.nodes;if(g.n==n){lock_guard<mutex> lk(mx);show(g,p,2);}continue;}s.nodes+=p.nodes;s.d3++;bool fail4=p.fail(4);s.nodes+=p.nodes;if(!fail4){s.d4++;continue;}s.twinfree_sep+=g.n==n;if(g.n==n){lock_guard<mutex> lk(mx);show(g,p,3);}}});for(auto&t:tt)t.join();Stats z;for(auto s:ss){z.n+=s.n;z.d2+=s.d2;z.d3+=s.d3;z.d4+=s.d4;z.twinfree+=s.twinfree;z.twinfree_sep+=s.twinfree_sep;z.nodes+=s.nodes;}return z;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):16,jobs=argc>2?atoi(argv[2]):2;assert(maxn>=2&&maxn<=16);vector<Key> g{0};auto t0=chrono::steady_clock::now();for(int n=2;n<=maxn;n++){g=gen(g,n,jobs);cerr<<"GENERATED "<<n<<" "<<g.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<endl;Stats s=classify(g,n,jobs);cout<<"ORDER "<<n<<" TOTAL "<<s.n<<" TWINFREE "<<s.twinfree<<" D2 "<<s.d2<<" D3 "<<s.d3<<" D4 "<<s.d4<<" SEPARATION "<<s.d3-s.d4<<" TWINFREE_SEP "<<s.twinfree_sep<<" NODES "<<s.nodes<<endl;}}
