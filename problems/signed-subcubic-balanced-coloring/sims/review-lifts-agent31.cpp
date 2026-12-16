#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
struct E { int u,v,s; };
struct G { int n; vector<E> es; };
G mk(int n, string es, string neg) {G g{n,{}}; for(int i=0;i<(int)es.size();i+=3){string e=es.substr(i,2);g.es.push_back({e[0]-'0',e[1]-'0',neg.find(e)!=string::npos});}return g;}
vector<G> obs={mk(4,"01 02 03 12 13 23","01 02 03 12 13 23"),mk(5,"02 03 12 13 23 04 14","02 03 12 13 23 04"),mk(8,"01 02 04 13 17 24 26 35 36 47 56 57","17 24 36"),mk(8,"01 02 04 13 17 24 26 35 37 46 56 57","13 17 24 37"),mk(8,"01 02 03 14 16 24 27 36 37 45 56 57","14 16 27 56")};
// Compute balance by solving the vertex sign equations in each induced component.
struct Solver {int n,full;vector<int>a,b;vector<unsigned char> bal;Solver(const G&g):n(g.n),full((1<<n)-1),a(n),b(n),bal(1<<n){for(E e:g.es){a[e.u]|=1<<e.v;a[e.v]|=1<<e.u;if(e.s){b[e.u]|=1<<e.v;b[e.v]|=1<<e.u;}}
for(int mask=0;mask<=full;mask++){int visited=0,one=0;bool ok=true;while(visited!=mask&&ok){int root=__builtin_ctz(mask^visited),q=1<<root;visited|=q;while(q&&ok){int v=__builtin_ctz(q);q^=1<<v;int ne=a[v]&mask;int req=(one&(1<<v))?ne^b[v]:ne&b[v];req&=ne;if(((req^one)&ne&visited)!=0){ok=false;break;}int newv=ne&~visited;one|=newv&req;visited|=newv;q|=newv;}}bal[mask]=ok;}}
array<int,3> cover(){vector<int> minimal;for(int x=0;x<=full;x++){if(!bal[full^x])continue;bool small=true;for(int j=x;j;j&=j-1)if(bal[full^(x^(j&-j))]){small=false;break;}if(small)minimal.push_back(x);}for(int a:minimal)for(int b:minimal)if(!(a&b)&&bal[a|b])return {full^a,full^b,a|b};return {-1,-1,-1};}
int maxbal(){int m=0;for(int i=0;i<=full;i++)if(bal[i])m=max(m,__builtin_popcount((unsigned)i));return m;}};
// Exact switching-isomorphism test by adjacency bijection and parity equations.
bool iso(const G&g,const G&h){if(g.n!=h.n||g.es.size()!=h.es.size())return false;int n=g.n;int x[12][12],y[12][12];for(int i=0;i<n;i++)for(int j=0;j<n;j++)x[i][j]=y[i][j]=-1;for(E e:g.es)x[e.u][e.v]=x[e.v][e.u]=e.s;for(E e:h.es)y[e.u][e.v]=y[e.v][e.u]=e.s;vector<int> p(n);iota(p.begin(),p.end(),0);do{bool ok=true;for(int i=0;i<n&&ok;i++)for(int j=0;j<i;j++)if((x[i][j]<0)!=(y[p[i]][p[j]]<0)){ok=false;break;}if(!ok)continue;G diff{n,{}};for(E e:g.es)diff.es.push_back({e.u,e.v,e.s^y[p[e.u]][p[e.v]]});if(Solver(diff).bal[(1<<n)-1])return true;}while(next_permutation(p.begin(),p.end()));return false;}
int pass[8]={},fail[8]={};
void verify(int typ,const G&g){Solver s(g);auto c=s.cover();if(c[0]>=0){for(int a:c)assert(s.bal[a]);for(int i=0;i<g.n;i++)assert(((c[0]>>i)&1)+((c[1]>>i)&1)+((c[2]>>i)&1)==2);pass[typ]++;}else{int count=0;for(const G&o:obs)count+=iso(g,o);if(count!=1){cerr<<"unexpected failure type="<<typ<<" n="<<g.n<<"\n";for(E e:g.es)cerr<<e.u<<","<<e.v<<","<<e.s<<" ";cerr<<endl;abort();}fail[typ]++;}}
G removed(G g,vector<int> ids){sort(ids.rbegin(),ids.rend());for(int i:ids)g.es.erase(g.es.begin()+i);return g;}
void add(G&g,int u,int v,int s){assert(u!=v&&u>=0&&v>=0&&u<g.n&&v<g.n);for(E e:g.es)assert(!((e.u==u&&e.v==v)||(e.u==v&&e.v==u)));g.es.push_back({u,v,s});}
bool disj(E a,E b){return a.u!=b.u&&a.u!=b.v&&a.v!=b.u&&a.v!=b.v;}
int main(){// direct extremal bounds and proper-edge-deletion covers
vector<vector<int>> covers={{12,3},{26,28,7,7,25},{218,220,241,241,47,47,47,214},{217,217,230,241,47,62,62,199},{218,220,241,241,47,47,47,214}};
for(int i=0;i<5;i++){auto g=obs[i];Solver s(g);int beta=i==0?2:i==1?3:5;assert(s.maxbal()==beta&&s.cover()[0]<0);for(int a:covers[i])assert(s.bal[a]);for(int v=0;v<g.n;v++){int z=0;for(int a:covers[i])z+=(a>>v)&1;assert(z==(i==0?1:beta));}for(int j=0;j<(int)g.es.size();j++){G h=removed(g,{j});assert(Solver(h).cover()[0]>=0);}cout<<"obstruction "<<i<<" beta="<<beta<<" deletion covers="<<g.es.size()<<"\n";}
// All one-edge subdivisions, normalized by switching new vertex.
for(auto g:obs)for(int i=0;i<(int)g.es.size();i++){auto e=g.es[i];G h=removed(g,{i});int t=h.n++;add(h,e.u,t,0);add(h,t,e.v,e.s);verify(0,h);}
// Diamond lifts, positive triangle expansions, all square matching lifts.
for(int k:{0,2,3,4}){auto g=obs[k];int N=g.n,M=g.es.size();for(int i=0;i<M;i++){auto e=g.es[i];G h=removed(g,{i});h.n+=4;int a=N,b=N+1,c=N+2,d=N+3;for(auto [u,v]:vector<pair<int,int>>{{a,c},{a,d},{b,c},{b,d},{c,d}})add(h,u,v,1);add(h,e.u,a,0);add(h,e.v,b,e.s);verify(1,h);}
for(int v=0;v<N;v++){G h{N+2,{}};int p=0;int t[3]={v,N,N+1};for(E e:g.es){if(e.u==v)e.u=t[p++];else if(e.v==v)e.v=t[p++];add(h,e.u,e.v,e.s);}assert(p==3);add(h,t[0],t[1],0);add(h,t[1],t[2],0);add(h,t[2],t[0],0);verify(2,h);}
for(int i=0;i<M;i++)for(int j=i+1;j<M;j++)if(disj(g.es[i],g.es[j]))for(int o=0;o<4;o++)for(int last=0;last<2;last++)for(int a=0;a<2;a++){E e=g.es[i],f=g.es[j];if(o&1)swap(e.u,e.v);if(o&2)swap(f.u,f.v);G h=removed(g,{i,j});h.n+=4;add(h,N,N+1,0);add(h,N+1,N+2,0);add(h,N+2,N+3,0);add(h,N+3,N,last);add(h,e.u,N,0);add(h,e.v,N+1,e.s);add(h,f.u,N+2,a);add(h,f.v,N+3,a^f.s);verify(6,h);}}
// All 512 sign assignments on triangular prism, no switching quotient.
for(int z=0;z<512;z++){G h=mk(6,"01 12 02 34 45 35 03 14 25","");for(int i=0;i<9;i++)h.es[i].s=(z>>i)&1;verify(3,h);}
// F-tip negative-triangle lifts; both allowed common signs included.
{G g=obs[1];for(int i=0;i<(int)g.es.size();i++){E e=g.es[i];if(e.u==4||e.v==4)continue;for(int a=0;a<2;a++)for(int b=0;b<2;b++){G h=removed(g,{i});h.n+=3;add(h,5,6,1);add(h,6,7,1);add(h,7,5,1);add(h,e.u,5,a);add(h,e.v,6,a^e.s^1);add(h,4,7,b);verify(4,h);}}}
// Star lifts of C, all 8 center signs, normalized subdivision signs.
{G g=obs[4];int m=g.es.size();for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)for(int k=j+1;k<m;k++)if(disj(g.es[i],g.es[j])&&disj(g.es[i],g.es[k])&&disj(g.es[j],g.es[k]))for(int z=0;z<8;z++){G h=removed(g,{i,j,k});h.n+=4;int v=8;for(int l:{i,j,k}){E e=g.es[l];add(h,e.u,v,0);add(h,e.v,v,e.s);add(h,v,11,(z>>(v-8))&1);v++;}verify(5,h);}}
// K4 direct all signings.
for(int z=0;z<64;z++){G g=obs[0];for(int i=0;i<6;i++)g.es[i].s=(z>>i)&1;verify(7,g);}
for(int i=0;i<8;i++)cout<<"lift "<<i<<" pass="<<pass[i]<<" forbidden="<<fail[i]<<"\n";
}
