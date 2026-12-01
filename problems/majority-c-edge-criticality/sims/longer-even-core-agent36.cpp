#define main prefix_main
#include "triangle-pattern-prefix-agent36.cpp"
#undef main
#include <set>
#include <map>
#include <functional>
#include <fstream>
constexpr int MAXP=12;
struct PatComp{vector<int> g;int b1,b2;};
struct Attachment{int h,p;};
struct COpt{array<int,5>A{},U{};int sx=0,sy=0;};
struct Partition{array<int,MAXS> col{},same{};int k,singles;};
struct LongerSearch{
 int r,cyc,shared,s,full,maxM,nOrd,nPorts,nTargets,q,active=0,singletonMask=0;vector<int> masks;vector<PatComp> pc;vector<pair<int,int>> exits,H;vector<Attachment> targets;vector<int> hd;vector<Partition>& partitions;
 array<int,MAXS> inc{},adj{},d{},col{},same{};Index original[MAXS],bad[MAXS],improved[MAXS][MAXP];array<vector<int>,MAXS> order;long long graphs=0,structural=0,portpass=0,critical=0,pruned=0;bool stop=false;int scenarioPassed=0;
 LongerSearch(int rr,int cc,int sh,int ss,vector<int> a,vector<PatComp> pp,vector<Partition>& parts):r(rr),cyc(cc),shared(sh),s(ss),full((1<<ss)-1),maxM((ss+1)/2),masks(move(a)),pc(move(pp)),partitions(parts){
  while((int)masks.size()<s)masks.push_back(0);sort(masks.begin(),masks.end(),[](int a,int b){int x=__builtin_popcount((unsigned)a),y=__builtin_popcount((unsigned)b);return x!=y?x>y:a<b;});
  hd.assign(r,0);for(int i=1;i<r;i++)H.emplace_back(i-1,i);if(cyc)H.emplace_back(r-1,0);for(auto [u,v]:H){hd[u]++;hd[v]++;}
  for(int v=0;v<s;v++)inc[v]=d[v]=__builtin_popcount((unsigned)masks[v]);
  q=pc.size();nOrd=0;for(auto &p:pc){vector<int>x,y;for(int v=0;v<s;v++){if(masks[v]>>p.b1&1)x.push_back(v);if(masks[v]>>p.b2&1)y.push_back(v);}if(p.b1==p.b2){assert(x.size()==2);exits.emplace_back(x[0],x[1]);}else{assert(x.size()==1&&y.size()==1&&x[0]!=y[0]);exits.emplace_back(x[0],y[0]);}if(p.g.size()==1)singletonMask|=1<<p.b1;for(int g:p.g)targets.push_back({g,nOrd++});}
  nPorts=nOrd+shared;if(shared){int bit=0;for(auto &p:pc)bit=max(bit,max(p.b1,p.b2)+1);vector<int>x;for(int v=0;v<s;v++)if(masks[v]>>bit&1)x.push_back(v);assert(x.size()==1);exits.emplace_back(x[0],-1);targets.push_back({0,nOrd});targets.push_back({r-1,nOrd});}nTargets=targets.size();assert(nTargets<=MAXP);
  // A target deletion makes its H endpoint surplus after the merge.
  for(int t=0;t<nTargets;t++){
   auto [h,p]=targets[t];int forb=0;for(auto [u,v]:H){if(u==h&&(hd[v]==2||shared))forb|=1<<v;if(v==h&&(hd[u]==2||shared))forb|=1<<u;}
   if(p==nOrd&&shared){int j=r-1-h;for(auto [u,v]:H){if(u==j&&(hd[v]==2||shared))forb|=1<<v;if(v==j&&(hd[u]==2||shared))forb|=1<<u;}}
   int F=0;for(int j=0;j<q;j++){bool yes=false;for(int g:pc[j].g)yes|=forb>>g&1;if(yes)F|=(1<<exits[j].first)|(1<<exits[j].second);}
   if(p==nOrd&&shared){if(F>>exits[q].first&1)return;continue;}
   int off=0,j=0;while(p>=off+(int)pc[j].g.size()){off+=pc[j].g.size();j++;}int pos=p-off,L=pc[j].g.size();auto [x,y]=exits[j];if(L==1){if((F>>x&1)&&(F>>y&1))return;}else if((pos>0&&(F>>x&1))||(pos+1<L&&(F>>y&1)))return;
  }
  for(int m=2;m<=maxM;m++)active|=1<<m;
  for(int t=0;t<nTargets;t++){
   for(auto &P:partitions)if(active>>P.k&1){col=P.col;same=P.same;generate(P.k,t);}
   for(int m=2;m<=maxM;m++)if(improved[m][t].cases.empty())active&=~(1<<m);
   if(!active)return;
  }
  for(auto &P:partitions)if(!P.singles&&P.k+1<=s/2+1){col=P.col;same=P.same;generate(P.k+1,-1);}
  for(int m=2;m<=maxM;m++)if(original[m].cases.empty())active&=~(1<<m);if(!active)return;
  scenarioPassed=1;
  for(int m=0;m<=s/2+1;m++){original[m].build(s,inc);if(!(active>>m&1))continue;bad[m].build(s,inc);order[m].resize(nTargets);iota(order[m].begin(),order[m].end(),0);sort(order[m].begin(),order[m].end(),[&](int a,int b){return improved[m][a].cases.size()<improved[m][b].cases.size();});for(int t=0;t<nTargets;t++)improved[m][t].build(s,inc);}
 }
 void put(Index &idx,array<int,MAXS> sup){Scenario sc;sc.same=same;for(int v=0;v<s;v++){sc.budget[v]=2*sup[v]-inc[v];int ns=__builtin_popcount((unsigned)same[v])-1;if(sc.budget[v]<-min(4-inc[v],ns)||(!inc[v]&&!ns))return;}idx.cases.push_back(sc);}
 vector<COpt> options(int j,int off,int del,int B){vector<COpt> out;auto [x,y]=exits[j];int X=col[x],Y=y>=0?col[y]:-1;
  if(j==q){COpt o;int z=del==nOrd?B:0;if(del==nOrd&&(B<=0||B!=X))return out;if(!z)o.A[0]=o.A[r-1]=1;if(!z||z==B)o.U[0]=o.U[r-1]=1;o.sx=z==X;out.push_back(o);return out;}
  auto &g=pc[j].g;int L=g.size();auto add=[&](vector<int> c){COpt o;for(int k=0;k<L;k++){o.A[g[k]]+=c[k]==0;o.U[g[k]]+=c[k]==0||c[k]==B;}o.sx=c[0]==X;o.sy=c.back()==Y;out.push_back(o);};
  if(del>=off&&del<off+L){int pos=del-off;if(B<=0)return out;if(pos>0&&X!=0&&X!=B)return out;if(pos+1<L&&Y!=0&&Y!=B)return out;if((X==B)+(Y==B)!=1)return out;vector<int> c(L,B);for(int k=0;k<pos;k++)c[k]=X;for(int k=pos+1;k<L;k++)c[k]=Y;add(c);}
  else{if(L>=2||X==0||Y==0)add(vector<int>(L,0));if(X==Y&&X!=0)add(vector<int>(L,X));}
  return out;
 }
 void generate(int M,int t){int del=t<0?-1:targets[t].p;int bs=s;for(int B=t<0?-1:1;B<=(t<0?-1:bs);B++){
  if(t>=0){bool has=false;for(int v=0;v<s;v++)has|=col[v]==B;if(!has)continue;}
  vector<vector<COpt>> opts;int off=0;bool ok=true;for(int j=0;j<q+shared;j++){opts.push_back(options(j,off,del,B));if(opts.back().empty()){ok=false;break;}if(j<q)off+=pc[j].g.size();}if(!ok)continue;
  array<int,5>A{},U{};array<int,MAXS>sup{};auto rec=[&](auto &&self,int j)->void{if(j==q+shared){for(int i=0;i<r;i++)if(hd[i]+A[i]<2)return;bool isbad=false;for(auto [u,v]:H)if(hd[u]+U[u]>2&&hd[v]+U[v]>2)isbad=true;if(t<0){put(original[M],sup);if(isbad)put(bad[M],sup);}else if(!isbad)put(improved[M][t],sup);return;}
   auto [x,y]=exits[j];for(auto &o:opts[j]){for(int i=0;i<r;i++){A[i]+=o.A[i];U[i]+=o.U[i];}sup[x]+=o.sx;if(y>=0)sup[y]+=o.sy;self(self,j+1);for(int i=0;i<r;i++){A[i]-=o.A[i];U[i]-=o.U[i];}sup[x]-=o.sx;if(y>=0)sup[y]-=o.sy;}};rec(rec,0);
 }}
 bool structure(){for(int v=0;v<s;v++)if(!d[v])return false;
  int reach=0;for(int v=0;v<s;v++)if(inc[v])reach|=1<<v;for(int i=0;i<s;i++)for(int v=0;v<s;v++)if(reach>>v&1)reach|=adj[v];if(reach!=full)return false;
  int even=0,leaf=0;for(int v=0;v<s;v++){if(d[v]%2==0)even|=1<<v;if(d[v]==1)leaf|=1<<v;}
  for(int v=0;v<s;v++)if(even>>v&1){int h=adj[v]&even;if(!h)continue;if(d[v]!=4||__builtin_popcount((unsigned)(h|(adj[v]&leaf)))>2)return false;for(int t=h;t;t&=t-1){int w=__builtin_ctz(t);if((adj[v]&adj[w]&~even)||(masks[v]&masks[w]&singletonMask))return false;}}
  return true;}
 void test(){++graphs;if(!structure())return;++structural;int m=0;for(int k=maxM;k>=2;k--)if(active>>k&1){bool ok=true;for(int w=0;w<nTargets;w++)if(!improved[k][w].feasible(adj)){ok=false;break;}if(!ok)continue;if(!original[k].feasible(adj)||bad[k].feasible(adj))continue;bool larger=false;for(int l=k+1;l<=s/2+1;l++)if(original[l].feasible(adj)){larger=true;break;}if(larger)continue;m=k;break;}if(!m)return;++portpass;
  vector<pair<int,int>>E=H;for(auto [h,p]:targets)E.emplace_back(h,r+p);for(int u=0;u<s;u++)for(int v=u+1;v<s;v++)if(adj[u]>>v&1)E.emplace_back(r+nPorts+u,r+nPorts+v);int off=0;for(int j=0;j<q;j++){int L=pc[j].g.size();for(int k=1;k<L;k++)E.emplace_back(r+off+k-1,r+off+k);E.emplace_back(r+off,r+nPorts+exits[j].first);E.emplace_back(r+off+L-1,r+nPorts+exits[j].second);off+=L;}if(shared)E.emplace_back(r+nOrd,r+nPorts+exits[q].first);
  Exact ex(r+nPorts+s,E);ex.go(0,0);if(!ex.critical())return;++critical;stop=true;cout<<"WITNESS n="<<r+nPorts+s<<" M="<<ex.M<<" E=";for(auto [u,v]:E)cout<<u<<","<<v<<";";cout<<" values=";for(int v:ex.best)cout<<v<<",";cout<<endl;}
#include "single-edge-row-domain-agent36.inc"
};
struct Run{
 int r,c,sh,s,q;vector<PatComp>pc;vector<Partition>parts;long long patterns=0,local=0,nodes=0,graphs=0,structural=0,survivors=0,critical=0;bool stop=false;
 vector<vector<int>> syms;
 Run(int R,int C,int S,int ss):r(R),c(C),sh(S),s(ss){Partition p{};auto rec=[&](auto&&self,int v,int k)->void{if(v<s){if(k>(s+1)/2)return;for(int z=0;z<=k+1;z++){p.col[v]=z;self(self,v+1,max(k,z));}return;}int cnt[MAXS]={};for(int w=0;w<s;w++)cnt[p.col[w]]++;int sing=0;for(int z=1;z<=k;z++)sing+=cnt[z]==1;if(sing>1)return;p.k=k;p.singles=sing;for(int v=0;v<s;v++){p.same[v]=0;for(int w=0;w<s;w++)if(p.col[v]==p.col[w])p.same[v]|=1<<w;}parts.push_back(p);};rec(rec,0,0);}
 void complete(vector<int>a){if(stop)return;
  for(auto &perm:syms){vector<int>b;for(int m:a){int y=0;for(int j=0;j<(int)perm.size();j++)if(m>>j&1)y|=1<<perm[j];b.push_back(y);}sort(b.begin(),b.end());if(b<a)return;}
  ++patterns;LongerSearch z(r,c,sh,s,a,pc,parts);local+=z.scenarioPassed;if(z.active&&z.scenarioPassed)z.csp();nodes+=z.nodes;graphs+=z.graphs;structural+=z.structural;survivors+=z.portpass;critical+=z.critical;if(z.stop)stop=true;
 }
 void gen(int j,vector<int>a){if(stop)return;if(j==q+sh){complete(a);return;}
  int b1,b2;if(j==q){b1=b2=0;for(auto&p:pc)b1=max(b1,max(p.b1,p.b2)+1);b2=b1;}else{b1=pc[j].b1;b2=pc[j].b2;}
  set<vector<int>> children;for(int x=0;x<s;x++)if(__builtin_popcount((unsigned)a[x])<4){if(j==q){auto b=a;b[x]|=1<<b1;sort(b.begin(),b.end());children.insert(b);continue;}for(int y=0;y<s;y++)if(x!=y&&(b1!=b2||x<y)&&__builtin_popcount((unsigned)a[y])<4){auto b=a;b[x]|=1<<b1;b[y]|=1<<b2;sort(b.begin(),b.end());children.insert(b);}}
  for(auto &b:children)gen(j+1,b);
 }
 void run(vector<vector<int>> ws){pc.clear();syms.clear();q=ws.size();int bit=0;for(auto &w:ws){int b=bit++;int b2=b;auto rev=w;reverse(rev.begin(),rev.end());if(w!=rev)b2=bit++;pc.push_back({w,b,b2});}int nbit=bit+sh;
  vector<vector<int>> blocks;for(int i=0;i<q;){int j=i+1;while(j<q&&pc[i].g==pc[j].g)j++;vector<int>b;for(int k=i;k<j;k++)b.push_back(k);if(b.size()>1)blocks.push_back(b);i=j;}
  vector<int> perm(nbit);iota(perm.begin(),perm.end(),0);auto rec=[&](auto&&self,int i)->void{if(i==(int)blocks.size()){syms.push_back(perm);return;}auto b=blocks[i];do{for(int k=0;k<(int)b.size();k++){auto &x=pc[blocks[i][k]],&y=pc[b[k]];perm[x.b1]=y.b1;perm[x.b2]=y.b2;}self(self,i+1);}while(next_permutation(b.begin(),b.end()));};rec(rec,0);
  gen(0,vector<int>(s,0));
 }
};
int main(int argc,char**argv){int r=atoi(argv[1]),c=atoi(argv[2]),sh=atoi(argv[3]),s=atoi(argv[4]);Run run(r,c,sh,s);string line;int i=0;while(getline(cin,line)){if(line.empty())continue;vector<vector<int>>ws;stringstream in(line);string w;while(in>>w){vector<int>g;for(char x:w)g.push_back(x-'0');ws.push_back(g);}auto p=run.patterns,l=run.local,n=run.nodes,g=run.graphs,h=run.structural,v=run.survivors,k=run.critical;run.run(ws);cerr<<"word="<<++i<<" q="<<ws.size()<<" patterns="<<run.patterns-p<<" local="<<run.local-l<<" nodes="<<run.nodes-n<<" graphs="<<run.graphs-g<<" structural="<<run.structural-h<<" survivors="<<run.survivors-v<<" critical="<<run.critical-k<<endl;if(run.stop)break;}cerr<<"TOTAL words="<<i<<" patterns="<<run.patterns<<" local="<<run.local<<" nodes="<<run.nodes<<" graphs="<<run.graphs<<" structural="<<run.structural<<" survivors="<<run.survivors<<" critical="<<run.critical<<endl;}
