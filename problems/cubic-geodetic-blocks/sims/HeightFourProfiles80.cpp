// Exact finite necessary-profile eliminator, Agent80, 2026-12-07.
// g++ -O3 -std=c++20 HeightFourProfiles80.cpp -o height_four && ./height_four [pair|C|D|all]
// No ambient order bound. Assertions certify isolated ports, not realizability of survivors.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <string>
#include <numeric>
#include <queue>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint64_t;
struct Graph{vector<vector<int>> adj; vector<int> pent; Graph(int n):adj(n){} void edge(int a,int b){adj[a].push_back(b);adj[b].push_back(a);} int add(){adj.emplace_back();return adj.size()-1;} };
Graph core(int h,bool star){Graph G(5);for(int i=0;i<5;i++){G.edge(i,(i+1)%5);G.pent.push_back(i);}if(!star){int c=G.add();for(auto [p,L]:vector<pair<int,int>>{{0,h},{1,h},{3,h+1}}){for(int i=1;i<L;i++){int q=G.add();G.edge(p,q);p=q;}G.edge(p,c);}}else{vector<int> top;for(int p=0;p<5;p++){int v=p;for(int i=0;i<h;i++){int q=G.add();G.edge(v,q);v=q;}top.push_back(v);G.pent.push_back(v);}for(int i=0;i<5;i++)G.edge(top[i],top[(i+2)%5]);}return G;}
struct State{vector<int> w,f,p;Mask boundary=0;bool gate=false;};
struct Move{int j,delta;Mask mask;};
struct Solver{Graph G;int n,L=0,m;Mask full;vector<int>P;vector<vector<int>> D;vector<State>S;vector<vector<Move>> M;uint64_t visited=0;
Solver(Graph g):G(move(g)),n(G.adj.size()),D(n,vector<int>(n,-1)){assert(n<64);full=(Mask(1)<<n)-1;for(int a=0;a<n;a++){if(G.adj[a].size()==2)P.push_back(a);else assert(G.adj[a].size()==3);queue<int>q;q.push(a);D[a][a]=0;vector<int> c(n);c[a]=1;while(!q.empty()){int u=q.front();q.pop();for(int v:G.adj[u]){if(D[a][v]<0){D[a][v]=D[a][u]+1;q.push(v);}if(D[a][v]==D[a][u]+1)c[v]+=c[u];}}for(int b=0;b<n;b++){assert(c[b]==1);L=max(L,D[a][b]);}}m=P.size();}
// enumerate states with minimum 0 at least one active portal; active indices strict pairwise; pruning by targets whose current ties cannot be removed by future portals.
void rec(int i,vector<int>&w,vector<int>&f,vector<int>&p,vector<int>&act,bool zero){++visited;if(i==m){if(!zero||find(p.begin(),p.end(),-1)!=p.end())return;State s{w,f,p};s.gate=act.size()==1;int z=-1;for(int j:act)if(w[j]==0){if(z!=-1){z=-2;break;}z=j;}if(z>=0){bool ok=true;for(int j:act)if(j!=z){int dist=D[P[z]][P[j]],len=w[j]+2,cyc=len+dist;if(len<=dist||cyc<5||cyc==6)ok=false;if(cyc==5)for(int v:G.pent)if(D[P[z]][v]+D[v][P[j]]==dist)ok=false;}if(ok)for(int v=0;v<n;v++)if(p[v]==z)s.boundary|=Mask(1)<<v;}S.push_back(move(s));return;}
// Inactive portal.
w[i]=L;rec(i+1,w,f,p,act,zero);
for(int t=0;t<L;t++){bool ok=true;for(int j:act)if(abs(t-w[j])>=D[P[i]][P[j]]){ok=false;break;}if(!ok)continue;w[i]=t;auto ff=f,pp=p;for(int v=0;v<n;v++){int d=t+D[P[i]][v];if(d<ff[v]){ff[v]=d;pp[v]=i;}else if(d==ff[v])pp[v]=-1;}
// Every unresolved minimum tie must be strictly improved by a remaining portal; if impossible with active inequalities, prune.
act.push_back(i);for(int v=0;v<n&&ok;v++)if(pp[v]==-1&&ff[v]<3*L){bool repair=false;for(int j=i+1;j<m&&!repair;j++){int lo=0,hi=L-1;for(int a:act){int d=D[P[a]][P[j]];lo=max(lo,w[a]-d+1);hi=min(hi,w[a]+d-1);}if(lo<=hi&&lo+D[P[j]][v]<ff[v])repair=true;}if(!repair)ok=false;}
if(ok)rec(i+1,w,ff,pp,act,zero||t==0);act.pop_back();}
}
void run(const vector<int>& isolated){vector<int>w(m,L),f(n,3*L),p(n,-1),act;rec(0,w,f,p,act,false);cerr<<"N="<<n<<" P="<<m<<" diameter="<<L<<" visited="<<visited<<" states="<<S.size()<<endl;int N=S.size();M.resize(N);uint64_t cnt=0;for(int i=0;i<N;i++){for(int j=0;j<N;j++)for(int e=-1;e<=1;e++){bool ok=true;Mask mask=0;for(int v=0;v<n;v++){int d=e+S[j].f[v]-S[i].f[v];if(abs(d)>1||(d&&S[j].p[v]!=S[i].p[v])){ok=false;break;}if(d==-1)mask|=Mask(1)<<v;}if(ok)M[i].push_back({j,e,mask}),cnt++;}}cerr<<"moves="<<cnt<<endl;vector<char> live(N,1),bd(N),next(N),nb(N);for(int i=0;i<N;i++)bd[i]=S[i].boundary!=0;while(true){cerr<<count(live.begin(),live.end(),1)<<","<<count(bd.begin(),bd.end(),1)<<endl;fill(next.begin(),next.end(),0);fill(nb.begin(),nb.end(),0);for(int i=0;i<N;i++)if(live[i]){if(S[i].gate){next[i]=nb[i]=1;continue;}unordered_set<Mask> b,s;for(auto [j,e,mask]:M[i])if(live[j]){if(bd[i]&&(e==1||(e==0&&bd[j])))b.insert(mask);if(i!=j||e!=-1)s.insert(mask);}Mask R=full^S[i].boundary;for(Mask a:b)if((a&R)==a&&b.contains(R^a)){nb[i]=next[i]=1;break;}for(Mask a:s){for(Mask c:s)if(!(a&c)&&s.contains(full^(a|c))){next[i]=1;break;}if(next[i])break;}}
if(next==live&&nb==bd)break;live.swap(next);bd.swap(nb);}int residual=0;for(int i=0;i<N;i++)if(live[i]&&!S[i].gate)residual++;cout<<"residual="<<residual<<endl;for(int z=0;z<m;z++){int c=0;for(int i=0;i<N;i++)if(live[i]&&!S[i].gate&&S[i].w[z]<L)c++;cout<<"port "<<P[z]<<" nongate active "<<c<<"\n";if(find(isolated.begin(),isolated.end(),P[z])!=isolated.end())assert(c==0);} }
};
struct ArcSolver:Solver{
using Solver::Solver;
struct Arc{int j,delta;Mask mask;int rev;bool live;};
vector<vector<Arc>> A;
int pheight(const State&s,int offset){int m=100;for(int i=0;i<5;i++)m=min(m,s.f[G.pent[offset+i]]);return m;}
bool allowed(const State&s,int height,int hmin){for(int off=0;off<(int)G.pent.size();off+=5){int m=pheight(s,off);array<int,5> a, win;for(int i=0;i<5;i++){a[i]=s.f[G.pent[off+i]]-m;int v=P[s.p[G.pent[off+i]]];while(find(G.pent.begin()+off,G.pent.begin()+off+5,v)==G.pent.begin()+off+5){int z=-1;for(int u:G.adj[v])if(D[u][G.pent[off+i]]==D[v][G.pent[off+i]]-1){assert(z==-1);z=u;}assert(z>=0);v=z;}win[i]=find(G.pent.begin()+off,G.pent.begin()+off+5,v)-(G.pent.begin()+off);}bool gate=false,legal=false;for(int k=0;k<5;k++){array<int,5> b,w;for(int i=0;i<5;i++){int j=(i-k+5)%5;b[i]=min(j,5-j);w[i]=k;}if(a==b&&win==w)gate=legal=true;array<int,5> c={0,0,1,1,1},cw={0,1,1,3,0},d={0,1,1,1,1},dw={0,0,2,3,0};for(int i=0;i<5;i++){b[(i+k)%5]=c[i];w[(i+k)%5]=(cw[i]+k)%5;}if(a==b&&win==w)legal=true;for(int i=0;i<5;i++){b[(i+k)%5]=d[i];w[(i+k)%5]=(dw[i]+k)%5;}if(a==b&&win==w)legal=true;}if(a==array<int,5>{0,0,0,0,0}&&win==array<int,5>{0,1,2,3,4})legal=true;if(!legal||(!gate&&height+m<hmin))return false;}return true;}
void run2(int T,int hmin){vector<int>w(m,L),f(n,3*L),p(n,-1),act;rec(0,w,f,p,act,false);cerr<<"N="<<n<<" P="<<m<<" diameter="<<L<<" visited="<<visited<<" states="<<S.size()<<endl;int N=S.size();
// height layers 1..T and T+1 tail, tail heights all >=T+1
int K=T+1;int Z=N*K;A.resize(Z);vector<char> alive(Z),bd(Z);auto idx=[&](int i,int h){return (h-1)*N+i;};for(int h=1;h<=K;h++)for(int i=0;i<N;i++)alive[idx(i,h)]=allowed(S[i],h,hmin)&&(h!=1||S[i].boundary);cerr<<"initial allowed="<<count(alive.begin(),alive.end(),1)<<endl;
// Edges from states at fixed heights. Tail abstracts all heights beyond T; an edge from tail to tail may have any delta, and a tail-to-T edge must descend.
uint64_t total=0;
for(int i=0;i<N;i++)for(int j=i;j<N;j++)for(int e=-1;e<=1;e++){if(i==j&&e<0)continue;bool ok=true;Mask mask=0,rmask=0;for(int v=0;v<n;v++){int d=e+S[j].f[v]-S[i].f[v];if(abs(d)>1||(d&&S[j].p[v]!=S[i].p[v])){ok=false;break;}if(d==-1)mask|=Mask(1)<<v;if(d==1)rmask|=Mask(1)<<v;}if(!ok)continue;for(int h=1;h<=K;h++){
int h2=h+e;if(h==K){if(e>=0)h2=K;else { // tail descent can stay tail or hit T
if(alive[idx(i,K)]&&alive[idx(j,K)]){int a=idx(i,K),b=idx(j,K);int x=A[a].size(),y=A[b].size();if(a==b)y++;A[a].push_back({b,e,mask,y,true});A[b].push_back({a,-e,rmask,x,true});total+=2;} }}else if(h2>K)h2=K;
if(h2<1||h2>K||!alive[idx(i,h)]||!alive[idx(j,h2)])continue;
// At heights one/two, two lateral endpoints cannot share a nearest H
// portal. At height one there is only one external neighbor of each
// portal. At height two sharing a nearest portal gives a common height-one
// neighbor, so a lateral edge would make a triangle.
if(e==0&&h<=2){bool share=false;for(int z=0;z<m;z++)if(S[i].w[z]==0&&S[j].w[z]==0)share=true;if(share)continue;}
int a=idx(i,h),b=idx(j,h2);if(a==b&&e==0){int x=A[a].size();A[a].push_back({b,e,mask,x,true});total++;continue;}int x=A[a].size(),y=A[b].size();if(a==b)y++;A[a].push_back({b,e,mask,y,true});A[b].push_back({a,-e,rmask,x,true});total+=2;
}}
// The i<=j orientation misses tail->tail when e=+1 and lower height=T, if smaller index is upper state (e=-1) handled; all cases above correct.
cerr<<"arcs="<<total<<endl;
vector<char> next(Z);int iter=0;while(true){uint64_t removed=0;int dead=0;fill(next.begin(),next.end(),0);vector<vector<char>> retain(Z);vector<char> exists(N);for(int a=0;a<Z;a++)if(alive[a]){
int h=a/N+1,i=a%N;auto& ar=A[a];retain[a].resize(ar.size(),0);unordered_set<Mask> ms,msNoSameDescent;for(auto x:ar)if(x.live&&alive[x.j]){ms.insert(x.mask);if(x.j%N!=i||x.delta!=-1)msNoSameDescent.insert(x.mask);}
if(h==1){Mask R=full^S[i].boundary;for(int k=0;k<(int)ar.size();k++){auto x=ar[k];if(x.live&&alive[x.j]&&(x.mask&R)==x.mask&&ms.contains(R^x.mask))retain[a][k]=1,next[a]=1;}}
else{for(int k=0;k<(int)ar.size();k++){auto x=ar[k];if(!x.live||!alive[x.j])continue;Mask R=full^x.mask;for(auto y:ms)if((y&R)==y&&ms.contains(R^y)){retain[a][k]=1;next[a]=1;break;}}
}
if(next[a]){if(h<K)exists[i]=1;else for(Mask x:msNoSameDescent){for(Mask y:msNoSameDescent)if(!(x&y)&&msNoSameDescent.contains(full^(x|y))){exists[i]=1;break;}if(exists[i])break;}}
}
// All realized profiles have some minimum-height occurrence; in tail its triple has no identical-state descending neighbor.
for(int a=0;a<Z;a++)if(alive[a]&&(!next[a]||!exists[a%N]))alive[a]=0,dead++;
for(int a=0;a<Z;a++)if(alive[a])for(int k=0;k<(int)A[a].size();k++){auto&x=A[a][k];if(x.live&&(!retain[a][k]||!alive[x.j]||!retain[x.j][x.rev])){x.live=false;removed++;}}
// Finite-height well-founded support: for each direction, a realized
// type has a local star in which all neighbors strictly farther in that
// direction already have supported types. Start at the extremal height.
for(int sign:{-1,1}){vector<char> good(Z);bool change=true;int passes=0;while(change){change=false;passes++;for(int a=0;a<Z;a++)if(alive[a]&&!good[a]){int h=a/N+1,i=a%N;unordered_set<Mask> ms;for(auto x:A[a])if(x.live&&alive[x.j]&&(x.delta!=sign||good[x.j]))ms.insert(x.mask);Mask R=h==1?(full^S[i].boundary):full;bool ok=false;if(h==1){for(auto x:ms)if((x&R)==x&&ms.contains(R^x)){ok=true;break;}}else{for(auto x:ms){for(auto y:ms)if(!(x&y)&&ms.contains(full^(x|y))){ok=true;break;}if(ok)break;}}if(ok){good[a]=1;change=true;}}}int d=0;for(int a=0;a<Z;a++)if(alive[a]&&!good[a])alive[a]=0,dead++,d++;cerr<<" support "<<sign<<":"<<passes<<","<<d;}
// A realized state/height must connect to H by a descending path. For tail retain states reachable from lower heights via delta +1 edges, tail->tail +1 also.
vector<char> reach(Z);queue<int>q;for(int a=0;a<N;a++)if(alive[a]){reach[a]=1;q.push(a);}while(!q.empty()){int a=q.front();q.pop();for(auto x:A[a])if(x.live&&x.delta==1&&alive[x.j]&&!reach[x.j])reach[x.j]=1,q.push(x.j);}for(int a=0;a<Z;a++)if(alive[a]&&!reach[a])alive[a]=0,dead++;
cerr<<"iteration="<<++iter<<" dead="<<dead<<" arc-rem="<<removed<<" layers";for(int h=1;h<=K;h++)cerr<<" "<<count(alive.begin()+(h-1)*N,alive.begin()+h*N,1);cerr<<endl;if(!dead&&!removed)break;}
int residual=0;for(int a=0;a<Z;a++)if(alive[a]&&!S[a%N].gate)residual++;cout<<"residual="<<residual<<endl;for(int z=0;z<m;z++){int c=0;for(int a=0;a<Z;a++)if(alive[a]&&!S[a%N].gate&&S[a%N].w[z]<L)c++;cout<<"port "<<P[z]<<" nongate active "<<c<<"\n";if(P[z]==2||P[z]==4||P[z]==14)assert(c==0);}for(int a=0;a<N;a++)if(alive[a]){cout<<"boundary state "<<a<<" w=";for(int w:S[a].w)cout<<w<<",";cout<<" f=";for(int f:S[a].f)cout<<f<<",";cout<<endl;}
}
};
Graph paircore(){Graph G(10);for(int i=0;i<5;i++){G.edge(i,(i+1)%5);G.edge(5+i,5+(i+1)%5);G.pent.push_back(i);}for(int i=5;i<10;i++)G.pent.push_back(i);int w=G.add();G.edge(0,w);G.edge(w,5);int z[4],x[4];for(int i:{2,3}){z[i]=G.add();x[i]=G.add();G.edge(i,z[i]);G.edge(i+5,x[i]);}for(int i:{2,3})for(int j:{2,3}){int a=G.add(),b=G.add();G.edge(z[i],a);G.edge(a,b);G.edge(b,x[j]);}return G;}
int main(int argc,char**argv){string mode=argc>1?argv[1]:"all";
if(mode=="all"||mode=="pair")Solver(paircore()).run({1,4,6,9});
if(mode=="all"||mode=="C"){ArcSolver(core(4,false)).run2(4,4);}
if(mode=="all"||mode=="D")Solver(core(4,true)).run({6,7,8});
}
