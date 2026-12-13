// Agent 30: mixed primitive W2, four odd primary factors.
// Exact compressed-rank necessary-condition solver; no numerical prime/exponent cutoff.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <tuple>
#include <vector>
using namespace std;
using Mask=uint64_t;using V=array<int,4>;using Spec=array<int,4>;
struct State{int l,h,t;array<int,4> c;}; // t=0/1 earlier pure sheet,2 mixed,3 scalar
vector<State> st; Mask nz,firstmask,axis,M1,M2,M3,M4,B1,B2,B3,ge[4][8],le[4][8];
Mask shift[64][64];int DEG=5,TERMINAL=0;
int first(Mask m){assert(m);return __builtin_ctzll(m);}int pc(Mask m){return __builtin_popcountll(m);}int bits(int m){return __builtin_popcount((unsigned)m);}
template<class F> void each(Mask m,F f){while(m){int i=first(m);m&=m-1;f(i);}}
template<class F> Mask select(Mask m,F f){Mask n=0;each(m,[&](int i){if(f(i))n|=1ULL<<i;});return n;}
Mask sm(int l,int h,int t){for(int i=0;i<(int)st.size();i++)if(st[i].l==l&&st[i].h==h&&st[i].t==t)return 1ULL<<i;return 0;}
bool product(const State&a,const State&b,const State&c){for(int s=0;s<2;s++)if(c.c[s]>a.c[s]+b.c[s]||c.c[s+2]>a.c[s+2]+b.c[s]||c.c[s+2]>a.c[s]+b.c[s+2])return false;return true;}
void initStates(){st.push_back({0,1,2,{0,0,1,1}});st.push_back({0,2,2,{0,0,2,2}});for(int a=1;a<=DEG;a++)for(int b=a;b<=DEG;b++){
 if(a==b)st.push_back({a,b,3,{a,a,a,a}});else{st.push_back({a,b,0,{a,b,a,b}});st.push_back({a,b,1,{b,a,b,a}});if(b==a+1||b==a+2)st.push_back({a,b,2,{a,a,b,b}});}}
 assert(st.size()<64);nz=((1ULL<<st.size())-1)^3;firstmask=select(nz,[](int i){return st[i].l==1;});M1=sm(1,2,2);M2=sm(2,3,2);M3=sm(3,4,2);M4=sm(4,5,2);B1=sm(1,3,2);B2=sm(2,4,2);B3=sm(3,5,2);
 axis=select(nz,[](int i){return st[i].c[0]<=2&&st[i].c[1]<=2&&st[i].c[2]<=3&&st[i].c[3]<=3;});
 for(int i=0;i<(int)st.size();i++)for(int k=0;k<4;k++)for(int v=0;v<=7;v++){if(st[i].c[k]<=v)le[k][v]|=1ULL<<i;if(st[i].c[k]>=v)ge[k][v]|=1ULL<<i;}
 for(int i=0;i<(int)st.size();i++)for(int j=0;j<(int)st.size();j++)for(int k=0;k<(int)st.size();k++)if(product(st[i],st[j],st[k])&&product(st[i],st[k],st[j])&&product(st[j],st[k],st[i]))shift[i][j]|=1ULL<<k;
}
struct Col{array<int,6> f;};vector<Col> cols;
void initCols(){Col c{};auto rec=[&](auto&&self,int i,int mx)->void{if(i>DEG||i>=6){if(mx==0)return;for(int z=0;z<=mx;z++){c.f[0]=z;cols.push_back(c);}return;}for(int k=0;k<=mx+1;k++){c.f[i]=k;self(self,i+1,max(mx,k));}};c.f[1]=0;rec(rec,2,0);}
bool attain(int a,int b,int g){return a==b?g<=a:g==max(a,b);}
int support(const V&a){int r=0;for(int x:a)r+=(x!=0);return r;}
bool attain(const V&a,const V&b,const V&g){for(int p=0;p<4;p++)if(!attain(a[p],b[p],g[p]))return false;return true;}
bool dominated(const V&a,const V&b){for(int p=0;p<4;p++)if(a[p]>b[p])return false;return true;}
struct RankCol {int other,g,top;};vector<RankCol> pat,commonPat;
void initPatterns(){for(int t=1;t<=3;t++)for(int o=0;o<t;o++)for(int g=0;g<=t;g++){int m=(1<<0)|(1<<o)|(1<<g)|(1<<t);if(m==(1<<(t+1))-1)pat.push_back({o,g,t});}assert(pat.size()==8);commonPat={{0,0,1},{0,1,1},{0,1,2}};}
struct Cell{V x;int units;};struct Edge{int a,b,ax;};struct FixedEdge{int a,b,s;};
struct Grid{
 Spec spec;V top,G;array<V,2>A;int n,sigma,na,nb,nc,maskA,maskB;vector<Cell> cells;vector<Mask> dom;
 array<vector<Edge>,4> fib;array<vector<pair<int,int>>,4> axisunit;vector<FixedEdge> fixedEdges;vector<pair<int,int>> fixed;
 int id(const V&x)const{return ((x[0]*(top[1]+1)+x[1])*(top[2]+1)+x[2])*(top[3]+1)+x[3];}
 vector<int> sums(const V&a,const V&b)const{V l,h;for(int p=0;p<4;p++){h[p]=max(a[p],b[p]);l[p]=a[p]==b[p]?0:h[p];}vector<int> out;for(int i=l[0];i<=h[0];i++)for(int j=l[1];j<=h[1];j++)for(int k=l[2];k<=h[2];k++)for(int r=l[3];r<=h[3];r++)out.push_back(id({i,j,k,r}));return out;}
 bool coset(const V&x,const V&b)const{for(int p=0;p<4;p++)if(G[p]>b[p]?x[p]!=G[p]:x[p]>b[p])return false;return true;}
 bool word(int p,int a,int b,int g)const{int u=A[0][p],v=A[1][p];int m=max(a?u:0,b?v:0);int num=(u==m?a:0)+(v==m?b:0);return num==1?g==m:g<=m;}
 bool conditional(const V&x,int a,int b,int aa=2,int bb=2)const{for(int p=0;p<4;p++){if(!word(p,a,b,x[p]))return false;bool ok=false;for(int y=0;y<=top[p];y++)if(word(p,aa-a,bb-b,y)&&attain(x[p],y,G[p]))ok=true;if(!ok)return false;}return true;}
 Grid(Spec s,int sig,int nA,int nB):spec(s),sigma(sig),na(nA),nb(nB),nc(4-na-nb){maskA=maskB=0;for(int p=0;p<4;p++){auto v=p<na+nb?pat[s[p]]:commonPat[s[p]];G[p]=v.g;top[p]=v.top;
 if(p<na){A[0][p]=v.top;A[1][p]=v.other;maskA|=1<<p;}else if(p<na+nb){A[1][p]=v.top;A[0][p]=v.other;maskB|=1<<p;}else{A[0][p]=A[1][p]=v.top;maskA|=1<<p;maskB|=1<<p;}}
 n=1;for(int p=0;p<4;p++)n*=top[p]+1;cells.reserve(n);dom.assign(n,nz);
 int gU=0;for(int p=0;p<4;p++)if(G[p]==top[p])gU|=1<<p;int gN=15^gU;
 for(int i=0;i<=top[0];i++)for(int j=0;j<=top[1];j++)for(int k=0;k<=top[2];k++)for(int r=0;r<=top[3];r++){
  V x={i,j,k,r};int u=0,v=support(x);for(int p=0;p<4;p++)if(x[p]==top[p])u|=1<<p;
  int idx=id(x);cells.push_back({x,u});Mask m=idx?nz:1ULL<<(sigma-1);
  if(idx){if(u||sigma==1)m&=~(B1|B2|B3);if(v==1)m&=axis&~B1;if(u==15)m&=~firstmask;
   // Both covering first orbits are mixed and upgrade by degree two.
   m&=le[0][4]&le[1][4];
   if(DEG==5)m&=~(select(nz,[](int z){return st[z].h==5;})&~M4); // earlier B3 exclusion
   if((u|maskA)==15||(u|maskB)==15){m&=~firstmask|M1;m&=le[0][3]&le[1][3]&le[2][4]&le[3][4];}
   for(int z=0;z<2;z++)if(dominated(x,A[z])){m&=le[0][2]&le[1][2]&le[2][3]&le[3][3];}
   if(DEG==4)m&=~B2; // excluded by A16 four-primary theorem
   if(DEG==5){
    // Any first projection with a unit mask covering the missing units of G gives purity by four at G.
    if((u&gN)==gN||dominated(G,x))m&=~firstmask;
    for(int z=0;z<2;z++){if(coset(x,A[z]))m&=~firstmask;if(attain(x,A[z],G))m&=ge[0][3]&ge[1][3];}
    // Every conditional subword of the actual shortest 2A+2B word is M_j.
    for(int a=0;a<=2;a++)for(int b=0;b<=2;b++)if(a+b>0&&conditional(x,a,b))m&=sm(a+b,a+b+1,2);
   }else if(TERMINAL==1){
    // A degree-four projection on sheet zero makes 2A+2B a shortest projected word.
    if((u&gN)==gN||dominated(G,x))m&=~select(firstmask,[](int z){return st[z].c[0]==1;});
    for(int z=0;z<2;z++){if(coset(x,A[z]))m&=ge[0][2];if(attain(x,A[z],G))m&=ge[0][3];}
    for(int a=0;a<=2;a++)for(int b=0;b<=2;b++)if(a+b>0&&conditional(x,a,b))m&=ge[0][a+b]&le[0][a+b]&le[1][a+b];
   }else{
    // M3: all conditional subwords of any selected three-letter realization are M_j.
    for(int aa=1;aa<=2;aa++){int bb=3-aa;for(int a=0;a<=aa;a++)for(int b=0;b<=bb;b++)if(a+b>0&&conditional(x,a,b,aa,bb))m&=sm(a+b,a+b+1,2);}
   }
  }
  dom[idx]=m;
 }
 dom[id(A[0])]&=M1;dom[id(A[1])]&=M1;dom[id(top)]&=M2;
 if(DEG==5)dom[id(G)]&=M4;else dom[id(G)]&=TERMINAL==0?M3:ge[0][4];
 for(int i=0;i<n;i++)if(pc(dom[i])==1)fixed.push_back({i,first(dom[i])});
 for(int i=0;i<n;i++)for(int p=0;p<4;p++){
  auto x=cells[i].x;int l=x[p];for(int h=l+1;h<=top[p];h++){x[p]=h;V ax{};ax[p]=h;fib[p].push_back({i,id(x),id(ax)});}if(cells[i].units>>p&1){V ax{};ax[p]=top[p];axisunit[p].push_back({i,id(ax)});}
 }
 }
 void makeFixedEdges(){for(auto [z,s]:fixed)for(int i=0;i<n;i++)for(int j:sums(cells[z].x,cells[i].x))if(i<=j)fixedEdges.push_back({i,j,s});sort(fixedEdges.begin(),fixedEdges.end(),[](FixedEdge a,FixedEdge b){return tie(a.a,a.b,a.s)<tie(b.a,b.b,b.s);});fixedEdges.erase(unique(fixedEdges.begin(),fixedEdges.end(),[](FixedEdge a,FixedEdge b){return a.a==b.a&&a.b==b.b&&a.s==b.s;}),fixedEdges.end());}
 bool resok(int a,int b,const array<int,6>&f)const{
  auto x=st[a],y=st[b];int xl=f[x.l],xh=f[x.h],yl=f[y.l],yh=f[y.h];
  if(!((xl==yl&&xh==yh)||(xl==yh&&xh==yl)))return false;
  if(x.t!=2&&y.t!=2&&f[x.c[0]]!=f[y.c[0]])return false;
  return true;
 }
 bool cut(vector<Mask>&d,int i,Mask m,bool &chg)const{Mask t=d[i]&m;if(t!=d[i]){d[i]=t;chg=true;}return t!=0;}
 bool arc(vector<Mask>&d,const FixedEdge&e,bool&chg)const{Mask A=0,B=0;each(d[e.a],[&](int a){Mask m=shift[e.s][a]&d[e.b];if(e.a==e.b)m&=1ULL<<a;if(m){A|=1ULL<<a;B|=m;}});return A&&cut(d,e.a,A,chg)&&cut(d,e.b,B,chg);}
 bool fixedProp(vector<Mask>&d)const{bool chg=true;while(chg){chg=false;for(const auto&e:fixedEdges)if(!arc(d,e,chg))return false;}return true;}
 bool fiber(vector<Mask>&d,int p,Col col,bool&chg)const{
  auto ff=col.f;bool early=ff[1]!=ff[2]&&ff[1]!=ff[3],present=early&&(ff[0]==ff[1]||ff[sigma]==ff[1]);
  if(early){if(!present&&(sigma!=2||ff[0]!=ff[2]||ff[3]!=ff[2]||ff[4]!=ff[1]))return false;for(int k=1;k<=top[p];k++){V x{};x[p]=k;if(!cut(d,id(x),present?M1:(M2|sm(2,2,3)),chg))return false;}}
  for(auto e:fib[p]){Mask a=0,b=0,k=0;each(d[e.a],[&](int i){each(d[e.b],[&](int j){if(!resok(i,j,ff))return;
   if(present&&e.a!=0){auto x=st[i],y=st[j];if((x.l==1)!=(y.l==1))return;if(x.l==1){if((x.h==1)!=(y.h==1))return;for(int s=0;s<2;s++)if((x.c[s+2]==1&&y.c[s]!=1)||(y.c[s+2]==1&&x.c[s]!=1))return;}}
   Mask ks=shift[i][j]&d[e.ax];if(e.ax==e.b)ks&=1ULL<<j;if(e.ax==e.a)ks&=1ULL<<i;if(ks){a|=1ULL<<i;b|=1ULL<<j;k|=ks;}});});if(!a||!cut(d,e.a,a,chg)||!cut(d,e.b,b,chg)||!cut(d,e.ax,k,chg))return false;}
  for(auto [i,j]:axisunit[p]){if(i==j)continue;Mask a=0,b=0;each(d[j],[&](int s){Mask m=d[i];if((1ULL<<s)==M2)m&=(~firstmask)|M1;if(m){a|=m;b|=1ULL<<s;}});if(!a||!cut(d,i,a,chg)||!cut(d,j,b,chg))return false;}
  return true;
 }
 bool primeFilter(vector<Mask>&d,int p,Col c)const{bool chg=true;while(chg){chg=false;if(!fiber(d,p,c,chg))return false;}return true;}
 // First-support and primitive W2 compatibility on all retained cells.
 bool slabProp(vector<Mask>&d,bool&chg)const{
  for(int i=1;i<n;i++)if(d[i]&firstmask){int mask=cells[i].units;for(int s=0;s<2;s++){
   Mask ff=select(firstmask,[&](int a){return st[a].c[s]==1;});if(!(d[i]&ff))continue;
   bool bad=false;for(int j=1;j<n;j++)if((cells[j].units|mask)==15&&!(d[j]&le[s+2][4])){bad=true;break;}
   if(bad){if(!cut(d,i,~ff,chg))return false;}
   else if(!(d[i]&~ff))for(int j=1;j<n;j++)if((cells[j].units|mask)==15&&!cut(d,j,le[s+2][4],chg))return false;
  }}
  for(int i=1;i<n;i++)if(d[i]&firstmask)for(int j=i+1;j<n;j++)if((cells[i].units|cells[j].units)==15&&(d[j]&firstmask)){
   Mask a=0,b=0;each(d[i],[&](int x){each(d[j],[&](int y){if(shift[x][y]&M2){a|=1ULL<<x;b|=1ULL<<y;}});});if(!a||!cut(d,i,a,chg)||!cut(d,j,b,chg))return false;
  }
  return true;
 }
};
bool coarser(const Col&a,const Col&b){for(int i=1;i<=DEG;i++)for(int j=i+1;j<=DEG;j++)if(b.f[i]==b.f[j]&&a.f[i]!=a.f[j])return false;return true;}
bool noGreatest(const Grid&g,const array<Col,4>&c){int saturated=0;for(int p=0;p<4;p++)if(c[p].f[1]!=c[p].f[2]&&c[p].f[1]!=c[p].f[3]&&(c[p].f[0]==c[p].f[1]||c[p].f[g.sigma]==c[p].f[1]))saturated++;if(saturated>=2)return false;
 for(int m=1;m<15;m++)if((m&g.maskA)==m&&((15^m)&g.maskB)==(15^m)){bool ok[2]={};for(int p=0;p<4;p++){bool b=(m>>p&1)==0;bool all=true;for(int q=0;q<4;q++)if(((m>>q&1)==0)==b&&!coarser(c[p],c[q]))all=false;if(all)ok[b]=true;}if(ok[0]&&ok[1])return false;}
 for(int p=0;p<4;p++){bool greatest=true;for(int q=0;q<4;q++)if(!coarser(c[p],c[q]))greatest=false;if(greatest)return false;
 for(int m:{g.maskA,g.maskB})if(m>>p&1){bool all=true;for(int q=0;q<4;q++)if(!(m>>q&1)&&!coarser(c[p],c[q]))all=false;if(all)return false;}}
 return true;}
void traceTable(const array<Col,4>&c,Mask tr[64]){for(int i=0;i<(int)st.size();i++){tr[i]=0;for(int j=0;j<(int)st.size();j++){
 auto a=st[i],b=st[j];if(a.l==0||b.l==0)continue;bool ok=(a.l==b.l&&a.h==b.h);if(!ok&&a.l!=b.l&&a.l!=b.h&&a.h!=b.l&&a.h!=b.h){ok=true;for(int p=0;p<4;p++){int cc[6]={};auto f=c[p].f;cc[f[a.l]]++;cc[f[a.h]]++;cc[f[b.l]]--;cc[f[b.h]]--;int nonz=0;for(int k:cc)nonz+=(k!=0);if(nonz==2)ok=false;}if(a.l==a.h&&b.l==b.h)ok=false;}if(ok)tr[i]|=1ULL<<j;
 }}}
bool propagate(const Grid&g,vector<Mask>&d,const array<Col,4>&c){Mask tr[64];traceTable(c,tr);bool transport[4][4]={};for(int p=0;p<4;p++)for(int q=0;q<4;q++)transport[p][q]=p!=q&&coarser(c[q],c[p]);bool chg=true;while(chg){chg=false;
 if(!g.slabProp(d,chg))return false;
 for(int p=0;p<4;p++){if(!g.fiber(d,p,c[p],chg))return false;for(auto e:g.fib[p]){bool trace=false;for(int q=0;q<4;q++)if((g.cells[e.a].units>>q&1)&&transport[p][q])trace=true;if(!trace)continue;Mask a=0,b=0;each(d[e.a],[&](int i){Mask m=tr[i]&d[e.b];if(m){a|=1ULL<<i;b|=m;}});if(!a||!g.cut(d,e.a,a,chg)||!g.cut(d,e.b,b,chg))return false;}}
 for(const auto&e:g.fixedEdges)if(!g.arc(d,e,chg))return false;
 }return true;}
uint64_t profiles=0,selected=0,built=0,primeOK=0,complete=0,survivors=0;int shard=0,shards=1;bool dump=false;
void run(Spec s,int sigma,int na,int nb){profiles++;if((profiles-1)%(uint64_t)shards!=(uint64_t)shard)return;selected++;Grid g(s,sigma,na,nb);for(auto m:g.dom)if(!m)return;
 if(support(g.G)<2||dominated(g.G,g.A[0])||dominated(g.G,g.A[1]))return;
 if(DEG==5||TERMINAL==1){
 for(int z=0;z<2;z++){bool all=true;for(int p=0;p<4;p++)if(g.A[z][p]>g.A[1-z][p]&&g.G[p]!=g.top[p])all=false;if(all)return;}}
 built++;g.makeFixedEdges();if(!g.fixedProp(g.dom))return;
 struct Option{Col c;vector<Mask>d;};array<vector<Option>,4> opt;for(int p=0;p<4;p++){for(Col c:cols){
 // A single private coordinate implies the opposite coatom and only two residue classes.
 if((p<na&&na==1)||(p>=na&&p<na+nb&&nb==1)){if(c.f[1]!=c.f[3]||c.f[1]==c.f[2])continue;bool ok=true;for(int i=4;i<=DEG;i++)if(c.f[i]!=c.f[1]&&c.f[i]!=c.f[2])ok=false;if(!ok)continue;}
 auto d=g.dom;if(g.primeFilter(d,p,c))opt[p].push_back({c,move(d)});
 }if(opt[p].empty())return;}primeOK++;
 array<int,4> order={0,1,2,3};sort(order.begin(),order.end(),[&](int a,int b){return opt[a].size()<opt[b].size();});array<Col,4> cs;
 auto dfs=[&](auto&&self,int level,const vector<Mask>&d)->void{if(level==4){if(!noGreatest(g,cs))return;complete++;auto dd=d;if(!propagate(g,dd,cs))return;survivors++;if(dump&&survivors<=30){cout<<"surv "<<na<<','<<nb;for(int p=0;p<4;p++){cout<<' '<<s[p]<<':';for(int f:cs[p].f)cout<<f;}cout<<" sigma="<<sigma<<" cells="<<g.n<<" undec="<<count_if(dd.begin(),dd.end(),[](Mask m){return pc(m)>1;})<<'\n';}return;}int p=order[level];for(auto&o:opt[p]){auto dd=d;bool ok=true;for(int i=0;i<g.n;i++){dd[i]&=o.d[i];if(!dd[i]){ok=false;break;}}if(!ok)continue;cs[p]=o.c;self(self,level+1,dd);}};dfs(dfs,0,g.dom);
}
int main(int argc,char**argv){if(argc>1)DEG=atoi(argv[1]);if(argc>2)shard=atoi(argv[2]);if(argc>3)shards=atoi(argv[3]);if(argc>4)dump=atoi(argv[4]);if(argc>5)TERMINAL=atoi(argv[5]);if((DEG!=4&&DEG!=5)||shards<1||shard<0||shard>=shards||(TERMINAL!=0&&TERMINAL!=1))return 2;initStates();initPatterns();initCols();
 for(int na=1;na<=2;na++)for(int nb=na;na+nb<=4;nb++){if(na==1&&nb==1)continue; // both coatoms already excluded
 Spec s{};auto rec=[&](auto&&self,int p)->void{if(p==4){if(na==nb&&lexicographical_compare(s.begin()+na,s.begin()+na+nb,s.begin(),s.begin()+na))return;for(int sig=1;sig<=2;sig++)run(s,sig,na,nb);return;}int l=(p==0||p==na||p==na+nb)?0:s[p-1],h=p<na+nb?pat.size():commonPat.size();for(int i=l;i<h;i++){s[p]=i;self(self,p+1);}};rec(rec,0);}
 cout<<"profiles="<<profiles<<" selected="<<selected<<" built="<<built<<" primeOK="<<primeOK<<" complete="<<complete<<" survivors="<<survivors<<"\n";return survivors?1:0;}
