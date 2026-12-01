#define main prefix_main
#include "triangle-pattern-prefix-agent36.cpp"
#undef main
struct EComp {int x,y,w,z;}; // z=-1 singleton; w,z are port IDs 0..5, group ID = /3
struct Option {int c,e,sx,sy;};
struct EdgeSearch {
 int s,full,maxM,mixed,pure0,pure1,q; vector<int> masks; vector<EComp> comps; array<int,MAXS> inc{},adj{},d{},col{},same{}; Index original[MAXS],bad[MAXS],improved[MAXS][6];
 long long graphs=0,structural=0,portpass=0,critical=0,pruned=0; array<array<int,6>,MAXS> order{}; int singletonMask=0,active=0;bool stop=false;
 EdgeSearch(int n,int t,int p0,int p1,vector<int>a):s(n),full((1<<s)-1),maxM((s+1)/2),mixed(t),pure0(p0),pure1(p1),masks(move(a)){
  while((int)masks.size()<s)masks.push_back(0);sort(masks.begin(),masks.end(),[](int a,int b){int x=__builtin_popcount((unsigned)a),y=__builtin_popcount((unsigned)b);return x!=y?x>y:a<b;});
  for(int v=0;v<s;v++)inc[v]=d[v]=__builtin_popcount((unsigned)masks[v]);
  auto exits=[&](int bit){vector<int> x;for(int v=0;v<s;v++)if(masks[v]>>bit&1)x.push_back(v);return x;};int b=0;
  for(int i=0;i<mixed;i++){auto x=exits(b++),y=exits(b++);assert(x.size()==1&&y.size()==1&&x[0]!=y[0]);comps.push_back({x[0],y[0],i,3+i});}
  for(int g=0;g<2;g++){int p=g?pure1:pure0;int w=mixed+3*g;for(int j=0;j<p;j++){auto x=exits(b++);assert(x.size()==2);comps.push_back({x[0],x[1],w,w+1});w+=2;}for(;w<3*(g+1);w++){singletonMask|=1<<b;auto x=exits(b++);assert(x.size()==2);comps.push_back({x[0],x[1],w,-1});}}
  q=comps.size();parts(0,0,false);
  for(int m=2;m<=maxM;m++){bool ok=!original[m].cases.empty();for(int w=0;w<6;w++)ok &= !improved[m][w].cases.empty();if(ok)active|=1<<m;}
  if(!active)return;
  parts(0,1,true);
  for(int m=0;m<=s/2+2;m++){iota(order[m].begin(),order[m].end(),0);sort(order[m].begin(),order[m].end(),[&](int a,int b){return improved[m][a].cases.size()<improved[m][b].cases.size();});original[m].build(s,inc);bad[m].build(s,inc);if(active>>m&1)for(int w=0;w<6;w++)improved[m][w].build(s,inc);}
 }
 void put(Index &idx,array<int,MAXS> sup){Scenario sc;sc.same=same;for(int v=0;v<s;v++){sc.budget[v]=2*sup[v]-inc[v];int ns=__builtin_popcount((unsigned)same[v])-1;if(sc.budget[v]<-min(4-inc[v],ns)||(!inc[v]&&!ns))return;}idx.cases.push_back(sc);}
 vector<Option> options(EComp e,bool split,int del){int hx=split?e.w/3:0,hy=split?e.z/3:0;int x=col[e.x],y=col[e.y];int cs[4]={hx,hy,x,y};sort(cs,cs+4);int nc=unique(cs,cs+4)-cs;vector<Option> out;
  if(e.z<0){for(int i=0;i<nc;i++){int c=cs[i],k=(c==x)+(c==y);if(e.w==del?c!=hx&&k==1:k+(c==hx)>=2)out.push_back({c,-1,c==x,c==y});}}
  else for(int i=0;i<nc;i++)for(int j=0;j<nc;j++){int c=cs[i],z=cs[j];int a=(c==x)+(c==z),b=(z==y)+(c==z);if((e.w==del?c!=hx&&a==1:a+(c==hx)>=2)&&(e.z==del?z!=hy&&b==1:b+(z==hy)>=2))out.push_back({c,z,c==x,z==y});}
  return out;}
 void generate(int M,bool split,int del){array<vector<Option>,6> opts;for(int j=0;j<q;j++){opts[j]=options(comps[j],split,del);if(opts[j].empty())return;}array<int,MAXS> sup{};array<int,6> ports{};auto rec=[&](auto &&self,int j)->void{if(j==q){int a[2]={},b[2]={};int B=del<0?-1:ports[del];for(int w=0;w<6;w++){a[w/3]+=ports[w]==(split?w/3:0);b[w/3]+=(ports[w]==0||ports[w]==B);}if(split){if(a[0]>=2&&a[1]>=2)put(bad[M],sup);}else if(del<0){if(a[0]>=1&&a[1]>=1){put(original[M],sup);if(a[0]>=2&&a[1]>=2)put(bad[M],sup);}}else if(a[0]>=1&&a[1]>=1&&b[1-del/3]==1)put(improved[M][del],sup);return;}
  auto e=comps[j];for(auto o:opts[j]){ports[e.w]=o.c;if(e.z>=0)ports[e.z]=o.e;sup[e.x]+=o.sx;sup[e.y]+=o.sy;self(self,j+1);sup[e.x]-=o.sx;sup[e.y]-=o.sy;}};rec(rec,0);}
 void parts(int v,int k,bool split){if(v<s){if(k>s/2+1)return;for(int c=0;c<=k+1;c++){col[v]=c;parts(v+1,max(k,c),split);}return;}
  int cnt[MAXS+1]={};for(int w=0;w<s;w++)cnt[col[w]]++;int singles=0;for(int c=split?2:1;c<=k;c++)singles+=(cnt[c]==1);if(singles>(split?0:1))return;
  for(int v=0;v<s;v++){same[v]=0;for(int w=0;w<s;w++)if(col[v]==col[w])same[v]|=1<<w;}
  if(split){if(k+1<=maxM&&(active>>(k+1)&1))generate(k+1,true,-1);return;}
  if(!singles&&k+1<=s/2+1)generate(k+1,false,-1);if(k>=2&&k<=maxM)for(int w=0;w<6;w++)generate(k,false,w);
 }
 bool structure(){for(int v=0;v<s;v++)if(!d[v])return false;
  int reach=0;for(int v=0;v<s;v++)if(inc[v])reach|=1<<v;for(int i=0;i<s;i++)for(int v=0;v<s;v++)if(reach>>v&1)reach|=adj[v];if(reach!=full)return false;
  int even=0,leaf=0;for(int v=0;v<s;v++){if(d[v]%2==0)even|=1<<v;if(d[v]==1)leaf|=1<<v;}
  for(int v=0;v<s;v++)if(even>>v&1){int h=adj[v]&even;if(!h)continue;if(d[v]!=4||__builtin_popcount((unsigned)(h|(adj[v]&leaf)))>2)return false;for(int t=h;t;t&=t-1){int w=__builtin_ctz(t);if((adj[v]&adj[w]&~even)||(masks[v]&masks[w]&singletonMask))return false;}}
  return true;}
 void test(){++graphs;if(!structure())return;++structural;int m=0;for(int k=maxM;k>=2;k--){bool ok=true;for(int w=0;w<6;w++)if(!improved[k][w].feasible(adj)){ok=false;break;}if(!ok)continue;if(!original[k].feasible(adj)||bad[k].feasible(adj))continue;bool larger=false;for(int l=k+1;l<=s/2+1;l++)if(original[l].feasible(adj)){larger=true;break;}if(larger)continue;m=k;break;}if(!m)return;++portpass;
  vector<pair<int,int>> E={{0,1}};for(int i=0;i<6;i++)E.emplace_back(i/3,2+i);for(int u=0;u<s;u++)for(int v=u+1;v<s;v++)if(adj[u]>>v&1)E.emplace_back(8+u,8+v);for(auto e:comps){int u=2+e.w;if(e.z>=0){int v=2+e.z;E.emplace_back(u,v);E.emplace_back(u,8+e.x);E.emplace_back(v,8+e.y);}else{E.emplace_back(u,8+e.x);E.emplace_back(u,8+e.y);}}
  Exact ex(s+8,E);ex.go(0,0);if(!ex.critical())return;++critical;stop=true;cout<<"WITNESS n="<<s+8<<" M="<<ex.M<<" E=";for(auto [u,v]:E)cout<<u<<","<<v<<";";cout<<" values=";for(int v:ex.best)cout<<v<<",";cout<<endl;}
#include "single-edge-row-domain-agent36.inc"
};
int main(int argc,char**argv){int s=atoi(argv[1]);string line;long long G=0,S=0,P=0,C=0,N=0;int t=0;while(getline(cin,line)){if(line.empty())continue;vector<int>a;int m,p0,p1,x;stringstream in(line);in>>m>>p0>>p1;while(in>>x)a.push_back(x);EdgeSearch z(s,m,p0,p1,a);z.csp();G+=z.graphs;S+=z.structural;P+=z.portpass;C+=z.critical;N+=z.nodes;cerr<<"pattern="<<++t<<" type="<<m<<","<<p0<<","<<p1<<" masks="<<a.size()<<" graphs="<<z.graphs<<" structural="<<z.structural<<" nodes="<<z.nodes<<" survivors="<<z.portpass<<" critical="<<z.critical<<endl;if(z.stop)break;}cerr<<"TOTAL s="<<s<<" patterns="<<t<<" graphs="<<G<<" structural="<<S<<" nodes="<<N<<" survivors="<<P<<" critical="<<C<<endl;}
