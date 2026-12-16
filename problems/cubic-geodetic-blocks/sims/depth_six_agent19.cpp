#include <bits/stdc++.h>
// Exhaustive local obstruction for adjacent triangles at min junction depth 6.
// Compile: g++ -O3 -std=c++17 depth_six_agent19.cpp -o depth_six; ./depth_six
// Optional first argument 2,3,4,5 selects the four canonical cases.
// All real core edges are present; virtual edges are lower bounds only.
using namespace std;
using Mask=int;
int m, sig[4], ix[4][4], aedge[6], bedge[6], np;
int P(int a,int b){return a==b?0:1<<ix[a][b];}
int mp(int i,int j,int t){return i==1&&j==1?sig[t]:t;}
Mask image(Mask x,int i,int j){Mask y=0;for(int e=0;e<np;e++)if(x>>e&1)y|=P(mp(i,j,aedge[e]),mp(i,j,bedge[e]));return y;}
vector<Mask> matchings;
struct State{int nleaf;array<int,4> labels;Mask H;int hgraph;bool pairparent;};
vector<State> states;
int C[2][2], J[2][2], U[4];
long long tested,rej,passed,cells;
int foundLimit=10;
int id[4][4], cr[2][2][4];
struct V{int sx=-1,sy=-1,dx=0,dy=0;};
struct Graph{int n=0,deg[80]={},adj[80][3]={};V v[80];int add(V w={}){v[n]=w;return n++;}void edge(int a,int b){assert(deg[a]<3&&deg[b]<3);adj[a][deg[a]++]=b;adj[b][deg[b]++]=a;}};
Graph core;
int virt(const V&a,const V&b){int d=3;bool x=a.sx!=b.sx,y=a.sy!=b.sy;if(x)d=max(d,14-a.dx-b.dx);if(y)d=max(d,14-a.dy-b.dy);if(x&&y)d=max(d,min(16-a.dx-b.dy,16-a.dy-b.dx));return d;}
// Optimistic unknown-only segments: endpoints free, length >=3; each changed sector crosses a higher junction.
// A duplicate shortest core path with no possible strict shortcut is a genuine obstruction.
bool legal(Graph &g,int* reason=nullptr){
 int n=g.n,free[80],nf=0;for(int i=0;i<n;i++)if(g.deg[i]<3){assert(g.v[i].sx>=0&&g.v[i].sy>=0);free[nf++]=i;}
 int vv[80][80];for(int i=0;i<nf;i++)for(int j=0;j<nf;j++)vv[free[i]][free[j]]=virt(g.v[free[i]],g.v[free[j]]);
 int dist[80],cnt[80],q[80],dups[80],nDup;
 // Check min junctions first, then all other vertices.
 for(int it=0;it<n;it++){
  int s=it<4*m?it+6:it<4*m+6?it-4*m:it;
  fill(dist,dist+n,99);fill(cnt,cnt+n,0);dist[s]=0;cnt[s]=1;int qn=1,qk=0;q[0]=s;nDup=0;
  while(qk<qn){int x=q[qk++];if(cnt[x]>1){if(dist[x]<=3){if(reason)*reason=dist[x];return false;}dups[nDup++]=x;}
   for(int a=0;a<g.deg[x];a++){int y=g.adj[x][a];if(dist[y]>dist[x]+1){dist[y]=dist[x]+1;cnt[y]=cnt[x];q[qn++]=y;}else if(dist[y]==dist[x]+1)cnt[y]=min(2,cnt[y]+cnt[x]);}
  }
  if(!nDup)continue;
  // Dijkstra on all ordinary edges + lower-bound virtual edges, truncated when duplicate reached.
  int d[80];bool done[80]={};fill(d,d+n,99);d[s]=0;
  for(int z=0;z<n;z++){
   int x=-1;for(int j=0;j<n;j++)if(!done[j]&&(x<0||d[j]<d[x]))x=j;assert(x>=0);done[x]=true;
   if(cnt[x]>1&&d[x]==dist[x]){if(reason)*reason=dist[x];return false;}
   for(int a=0;a<g.deg[x];a++){int y=g.adj[x][a];d[y]=min(d[y],d[x]+1);}
   if(g.deg[x]<3)for(int a=0;a<nf;a++){int y=free[a];if(y!=x)d[y]=min(d[y],d[x]+vv[x][y]);}
  }
 }
 return true;
}
void add_out(Graph &g,int group,const State&st){
 bool f=group<2;int lab=group%2+1;int port=f?lab:3+lab;
 auto vv=[&](int d){return f?V{lab,0,d,d+2}:V{0,lab,d+2,d};};
 int a=g.add(vv(1)),p=g.add(vv(2)),p2=g.add(vv(2));g.edge(port,a);g.edge(a,p);g.edge(a,p2);if(st.pairparent)g.edge(p,p2);
 int leaves[4];for(int b=0;b<st.nleaf;b++){leaves[b]=g.add(vv(3));g.edge(leaves[b],b<st.nleaf/2?p:p2);if(st.labels[b]>=0)g.edge(leaves[b],id[group][st.labels[b]]);}
 for(int a=0,k=0;a<st.nleaf;a++)for(int b=a+1;b<st.nleaf;b++,k++)if(st.hgraph>>k&1)g.edge(leaves[a],leaves[b]);
}
void init_core(){core=Graph();for(int k=0;k<6;k++)core.add();for(int t=0;t<3;t++){core.edge(t,(t+1)%3);core.edge(t+3,(t+1)%3+3);}core.edge(0,3);
 for(int g=0;g<4;g++)for(int t=0;t<m;t++)id[g][t]=core.add();
 for(int i=0;i<2;i++)for(int j=0;j<2;j++){
  for(int t=0;t<m;t++){cr[i][j][t]=core.add({i+1,j+1,5,5});core.edge(cr[i][j][t],id[i][t]);core.edge(cr[i][j][t],id[j+2][mp(i,j,t)]);}
  for(int e=0;e<np;e++)if(C[i][j]>>e&1)core.edge(cr[i][j][aedge[e]],cr[i][j][bedge[e]]);
 }
}
void genstate(array<int,4> a,int nleaf,bool paired){
 int nedge=nleaf*(nleaf-1)/2;
 for(int b=0;b<1<<nedge;b++){
  int deg[4]={};Mask H=0;for(int i=0,k=0;i<nleaf;i++)for(int j=i+1;j<nleaf;j++,k++)if(b>>k&1){deg[i]++;deg[j]++;if(a[i]>=0&&a[j]>=0)H|=P(a[i],a[j]);}
  bool ok=true;for(int i=0;i<nleaf;i++)if(deg[i]>(a[i]>=0?1:2))ok=false;
  if(ok)states.push_back({nleaf,a,H,b,paired});
 }
}
void init_states(){
 states.clear(); // canonical leaf injection modulo parent/child symmetry, extras identical
 array<int,4>a;for(int i=0;i<4;i++)a[i]=i<m?i:-1;sort(a.begin(),a.end());
 do{if(a[0]>a[1]||a[2]>a[3]||pair(a[0],a[1])>pair(a[2],a[3]))continue;genstate(a,4,false);}while(next_permutation(a.begin(),a.end()));
 if(m==2)genstate({0,1,-1,-1},2,true);
}
void show(const State&s){cerr<<"leafs="<<s.nleaf<<" a=";for(int i=0;i<s.nleaf;i++)cerr<<s.labels[i]<<",";cerr<<" horiz="<<s.hgraph<<" H="<<s.H<<" parent="<<s.pairparent<<"; ";}
void solve(int M,vector<int>sg,long long maxTest=LLONG_MAX){m=M;for(int i=0;i<m;i++)sig[i]=sg[i];np=0;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)ix[i][j]=ix[j][i]=np,aedge[np]=i,bedge[np++]=j;
 matchings.clear();for(int b=0;b<1<<np;b++){int ct[4]={};for(int i=0;i<np;i++)if(b>>i&1)ct[aedge[i]]++,ct[bedge[i]]++;if(*max_element(ct,ct+m)<=1)matchings.push_back(b);}init_states();tested=rej=passed=cells=0;long long reasons[100]={};
 cerr<<"m="<<m<<" sigma=";for(int x:sg)cerr<<x;cerr<<" states="<<states.size()<<"\n";
 for(Mask a:matchings)for(Mask b:matchings)for(Mask c:matchings)for(Mask d:matchings){C[0][0]=a;C[0][1]=b;C[1][0]=c;C[1][1]=d;for(int i=0;i<2;i++)for(int j=0;j<2;j++)J[i][j]=image(C[i][j],i,j);
  if((a&b)||(c&d)||(J[0][0]&J[1][0])||(J[0][1]&J[1][1]))continue;
  U[0]=a|b;U[1]=c|d;U[2]=J[0][0]|J[1][0];U[3]=J[0][1]|J[1][1];vector<const State*>opts[4];
  for(int g=0;g<4;g++)for(auto&s:states)if(!(s.H&U[g]))opts[g].push_back(&s);
  if(any_of(opts,opts+4,[](auto&v){return v.empty();}))continue;
  cells++;init_core();
  for(auto p:opts[0])for(auto q:opts[1]){
   Mask R[2]={p->H|U[0],q->H|U[1]};vector<const State*>col[2];
   for(int j=0;j<2;j++)for(auto s:opts[j+2]){Mask X=s->H|U[j+2];if((image(R[0],0,j)&X)==J[0][j]&&(image(R[1],1,j)&X)==J[1][j])col[j].push_back(s);}
   if(col[0].empty()||col[1].empty())continue;
   Graph g0=core;add_out(g0,0,*p);add_out(g0,1,*q);
   for(auto r:col[0]){Graph g1=g0;add_out(g1,2,*r);for(auto s:col[1]){Graph g=g1;add_out(g,3,*s);tested++;int re=0;if(!legal(g,&re)){rej++;reasons[re]++;}else{passed++;if(passed<=foundLimit){cerr<<"PASS C="<<a<<","<<b<<","<<c<<","<<d<<"; ";show(*p);show(*q);show(*r);show(*s);cerr<<"\n";}}if(tested>=maxTest)goto end;}}
  }
 }
 end:cout<<"m="<<m<<" tested="<<tested<<" rejected="<<rej<<" survived="<<passed<<" cells="<<cells<<" reasons:";for(int i=0;i<100;i++)if(reasons[i])cout<<" "<<i<<":"<<reasons[i];cout<<endl;
}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):0;long long lim=argc>2?atoll(argv[2]):LLONG_MAX;if(n==0||n==2)solve(2,{1,0},lim);if(n==0||n==3)solve(3,{1,2,0},lim);if(n==0||n==4)solve(4,{1,2,3,0},lim);if(n==0||n==5)solve(4,{1,0,3,2},lim);}
