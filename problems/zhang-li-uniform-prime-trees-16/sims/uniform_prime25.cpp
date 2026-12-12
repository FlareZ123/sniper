#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Graph { int n=0; array<Mask,16> a{}; void add(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;} };
int pc(Mask x){return __builtin_popcount(x);} int low(Mask x){assert(x);return __builtin_ctz(x);}
string rootcode(const Graph& g,int u,int p){vector<string> s; for(Mask m=g.a[u];m;m&=m-1){int v=low(m);if(v!=p)s.push_back(rootcode(g,v,u));}sort(s.begin(),s.end());string r="(";for(auto&c:s)r+=c;return r+")";}
string canonical(const Graph&g){string s=rootcode(g,0,-1);for(int u=1;u<g.n;u++)s=min(s,rootcode(g,u,-1));return s;}
Graph parse(const string&s){Graph g;vector<int> st;for(char c:s){if(c=='('){int v=g.n++;assert(g.n<=16);if(!st.empty())g.add(st.back(),v);st.push_back(v);}else{assert(c==')'&&!st.empty());st.pop_back();}}assert(st.empty());return g;}
vector<string> grow(const vector<string>&prev){set<string> s;for(auto&c:prev){Graph g=parse(c);for(int u=0;u<g.n;u++){Graph h=g;int v=h.n++;h.add(u,v);s.insert(canonical(h));}}return {s.begin(),s.end()};}
struct Host {Graph g;int a,edges;};
vector<int> primes(int n){vector<int>p;for(int x=2;x<n;x++){bool prime=true;for(int y=2;y*y<=x;y++)if(x%y==0)prime=false;if(prime)p.push_back(x);}return p;}
vector<Host> hosts(int n){auto ps=primes(n);int P=1;for(int p:ps)P*=p;vector<Host> H;for(int a=0;a<P;a++){
 // A residue with fewer than two multiples of p creates no forbidden edge;
 // it is dominated by any residue having at least two such multiples.
 bool good=true;for(int p:ps){int first=(p-a%p)%p;if(first+p>=n){good=false;break;}}
 if(!good)continue;
 // Reversal of the offsets: H_a is isomorphic to H_{-(a+n-1)} modulo P.
 int rev=(P-((a+n-1)%P))%P;if(a>rev)continue;
 Graph g;g.n=n;int e=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(gcd(a+i,a+j)==1){g.add(i,j);++e;}
 H.push_back({g,a,e});}
 sort(H.begin(),H.end(),[](auto&x,auto&y){return pair(x.edges,x.a)<pair(y.edges,y.a);});return H;}
struct Embed {
 const Graph &t,&h;int n;Mask all,core;array<int,16>deg{},mapv{},mate{},score{},nl{};Mask evenHost,evenTree;array<Mask,16> domains{};long long calls=0,budget;uint32_t seed;
 Embed(const Graph&tt,const Graph&hh,long long b=0,uint32_t sd=0,Mask eh=0,Mask et=0):t(tt),h(hh),n(t.n),all((1u<<n)-1),core(0),evenHost(eh),evenTree(et),budget(b),seed(sd){mapv.fill(-1);for(int i=0;i<n;i++){deg[i]=pc(t.a[i]);if(deg[i]>=2)core|=1u<<i;score[i]=pc(h.a[i]);}for(int i=0;i<n;i++){nl[i]=pc(t.a[i]&~core);for(int j=0;j<n;j++)if(score[j]>=deg[i]&&(!evenHost||(((evenHost>>j)^(evenTree>>i))&1)==0))domains[i]|=1u<<j;}}
 bool augment(int u,Mask avail,Mask &seen){int par=low(t.a[u]);assert(mapv[par]>=0);Mask m=h.a[mapv[par]]&avail&~seen&domains[u];while(m){int x=low(m);m&=m-1;if(seen>>x&1)continue;seen|=1u<<x;if(mate[x]<0||augment(mate[x],avail,seen)){mate[x]=u;return true;}}return false;}
 bool leaves(Mask avail){mate.fill(-1);for(Mask m=all&~core;m;m&=m-1){int u=low(m);Mask seen=0;if(!augment(u,avail,seen))return false;}for(Mask m=avail;m;m&=m-1){int j=low(m);assert(mate[j]>=0);mapv[mate[j]]=j;}return true;}
 bool dfs(Mask left,Mask avail){++calls;if(budget&&calls>budget)return false;if(!left)return leaves(avail);int best=-1,bnum=17,bass=-1;Mask choices=0,coreUnion=0,possibleParents=0;
 for(Mask m=core&~left;m;m&=m-1){int u=low(m);if(nl[u])possibleParents|=1u<<mapv[u];}
 for(Mask mm=left;mm;mm&=mm-1){int u=low(mm),ass=0;Mask c=domains[u]&avail;for(Mask m=t.a[u]&core&~left;m;m&=m-1){int x=low(m);c&=h.a[mapv[x]];++ass;}
 int need=deg[u]-ass;Mask un=t.a[u]&(left|(all&~core));int ne=pc(un&evenTree),no=pc(un&~evenTree);for(Mask m=c;m;m&=m-1){int x=low(m);Mask ha=h.a[x]&avail;if(pc(ha)<need||(evenHost&&(pc(ha&evenHost)<ne||pc(ha&~evenHost)<no)))c^=1u<<x;}
 coreUnion|=c;if(nl[u])possibleParents|=c;int cnt=pc(c);if(!cnt)return false;if(cnt<bnum||(cnt==bnum&&(ass>bass||(ass==bass&&deg[u]>deg[best])))){best=u;bnum=cnt;bass=ass;choices=c;}}
 Mask leafUnion=0;for(Mask m=possibleParents;m;m&=m-1)leafUnion|=h.a[low(m)];if(pc(coreUnion)<pc(left)||(avail&~(coreUnion|leafUnion)))return false;
 // Branch in increasing number of non-dyadic already-fixed edges, then
 // favor high-degree labels. All remaining candidates are still exhausted.
 vector<pair<int,int>> order;for(Mask m=choices;m;m&=m-1){int x=low(m),s=score[x];for(Mask k=t.a[best]&core&~left;k;k&=k-1){int d=abs(x-mapv[low(k)]);if(d&&(d&(d-1))==0)s+=32;}if(seed){uint32_t r=seed ^ uint32_t(x+17*best+257*pc(left))*0x9e3779b9u;r^=r>>16;r*=0x85ebca6bu;r^=r>>13;s=2*s+int(r%100);}order.push_back({-s,x});}sort(order.begin(),order.end());
 for(auto [s,x]:order){mapv[best]=x;Mask av=avail^(1u<<x),l=left^(1u<<best);bool ok=true;for(Mask m=core&~l;m;m&=m-1){int u=low(m);Mask un=t.a[u]&(l|(all&~core));int need=pc(un);Mask ha=h.a[mapv[u]]&av;if(pc(ha)<need||(evenHost&&(pc(ha&evenHost)<pc(un&evenTree)||pc(ha&~evenHost)<pc(un&~evenTree)))){ok=false;break;}}if(ok&&dfs(l,av))return true;mapv[best]=-1;}
 return false;}
 bool run(){if(n<=2){for(int i=0;i<n;i++)mapv[i]=i;return n==1||((h.a[0]&2)!=0);}return dfs(core,all);}
};
vector<Mask> indep(const Graph&t,int k){vector<pair<int,Mask>> v;function<void(Mask,Mask,int,int)> go=[&](Mask a,Mask chosen,int rem,int sum){if(rem==0){v.push_back({sum,chosen});return;}if(pc(a)<rem)return;int u=low(a);a^=1u<<u;go(a&~t.a[u],chosen|(1u<<u),rem-1,sum+pc(t.a[u]));go(a,chosen,rem,sum);};go((1u<<t.n)-1,0,k,0);sort(v.begin(),v.end());vector<Mask> r;for(auto [score,m]:v)r.push_back(m);return r;}
bool witness(const Graph&t,const Graph&h,const array<int,16>&m){Mask seen=0;for(int u=0;u<t.n;u++){int v=m[u];if(v<0||v>=t.n||(seen>>v&1))return false;seen|=1u<<v;for(Mask e=t.a[u]&((1u<<u)-1);e;e&=e-1){if(!(h.a[v]>>m[low(e)]&1))return false;}}return true;}
Graph dyadic(int n,int parity){Graph h;h.n=n;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int d=j-i;if(d==1||((d&(d-1))==0&&(i+parity)%2==1))h.add(i,j);}return h;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):16,minn=argc>2?atoi(argv[2]):1;assert(maxn>=1&&maxn<=16&&minn>=1&&minn<=maxn);vector<string>ts={"()"};long long count[]={0,1,1,1,2,3,6,11,23,47,106,235,551,1301,3159,7741,19320};
 for(int n=1;n<=maxn;n++){if(n>1)ts=grow(ts);assert((long long)ts.size()==count[n]);if(n<minn)continue;auto H=hosts(n);assert(!H.empty());Graph d0=dyadic(n,0),d1=dyadic(n,1);long long tries=0,steps=0,dy=0;int checked=0;vector<string> cert(ts.size());auto start=chrono::steady_clock::now();bool failed=false;
 #pragma omp parallel for reduction(+:tries,steps,dy) schedule(dynamic,16)
 for(int k=0;k<(int)ts.size();k++){Graph t=parse(ts[k]);auto independent0=indep(t,(n+1)/2);auto independent1=n%2?indep(t,n/2):independent0;vector<unsigned char>covered(H.size(),0);int remain=H.size();auto cover=[&](const array<int,16>&m){int old=remain;for(int i=0;i<(int)H.size();i++)if(!covered[i]&&witness(t,H[i].g,m)){covered[i]=1;--remain;}if(remain<old){cert[k]+=" ";for(int u=0;u<n;u++)cert[k]+="0123456789abcdef"[m[u]];}};
 // Dyadic graph supplies residue-independent witnesses for its parity.
 Embed e0(t,d0,20000);if(e0.run()){assert(witness(t,d0,e0.mapv));cover(e0.mapv);++dy;}steps+=e0.calls;
 if(remain){Embed e1(t,d1,20000);if(e1.run()){assert(witness(t,d1,e1.mapv));cover(e1.mapv);++dy;}steps+=e1.calls;}
 for(int i=0;i<(int)H.size()&&remain;i++)if(!covered[i]){Mask even=0;for(int x=0;x<n;x++)if((x+H[i].a)%2==0)even|=1u<<x;auto &sets=pc(even)==(n+1)/2?independent0:independent1; ++tries;bool ok=false;array<int,16>w{}; for(int phase=0;phase<3&&!ok;phase++)for(Mask m:sets){Embed R(t,H[i].g,phase==0?1000:phase==1?10000:0,phase==1?uint32_t(7919+k*31+i):0,even,m);ok=R.run();steps+=R.calls;if(ok){w=R.mapv;break;}}if(!ok){
 #pragma omp critical
 {cerr<<"COUNTEREXAMPLE n="<<n<<" start="<<H[i].a<<" tree="<<ts[k]<<" calls="<<steps<<endl;failed=true;}
 break;}assert(witness(t,H[i].g,w));cover(w);assert(covered[i]);}
 if(remain){
 #pragma omp critical
 {cerr<<"UNCOVERED n="<<n<<" tree="<<ts[k]<<" count="<<remain<<endl;failed=true;}
 }
 #pragma omp critical
 {checked++;if(checked%1000==0)cerr<<"progress n="<<n<<" trees="<<checked<<" / "<<ts.size()<<endl;}
 }
 double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();cout<<"n="<<n<<" trees="<<ts.size()<<" hosts="<<H.size()<<" checked_pairs="<<ts.size()*H.size()<<" solves="<<tries<<" dyadic="<<dy<<" recursion="<<steps<<" seconds="<<sec<<" result="<<(failed?"FAIL":"PASS")<<endl;if(failed)return 1; if(argc>3){ofstream out(argv[3],ios::app);assert(out);for(int k=0;k<(int)ts.size();k++)out<<n<<" "<<ts[k]<<cert[k]<<"\n";}
 }
}
