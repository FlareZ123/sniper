// Agent 30: exact finite necessary-condition exclusion of scalar primitive W2
// for four distinct odd primary factors, arbitrary exponents and sheet supports.
// Build: g++ -std=c++17 -O3 -Wall -Wextra -Werror scalar_primitive_four30.cpp -o scalar30
// Run: ./scalar30 SHARD SHARDS [DUMP_SURVIVORS] (defaults 0 1 0).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <tuple>
#include <vector>
using namespace std;
using Mask=uint32_t;using V=array<int,4>;using Spec=array<int,4>;
struct State{int l,h,t;array<int,4> c;}; // t=0/1 earlier grade on that sheet, 2 mixed, 3 scalar
vector<State> st; Mask all,nz,firstmask,axis,origin,M1,M2,B1,B2,ge[4][8],le[4][8];
Mask shift[32][32];
int first(Mask m){assert(m);return __builtin_ctz(m);}int pc(Mask m){return __builtin_popcount(m);}
template<class F> void each(Mask m,F f){while(m){int i=first(m);m&=m-1;f(i);}}
template<class F> Mask select(Mask m,F f){Mask n=0;each(m,[&](int i){if(f(i))n|=1U<<i;});return n;}
int si(int l,int h,int t){for(int i=0;i<(int)st.size();i++)if(st[i].l==l&&st[i].h==h&&st[i].t==t)return i;abort();}
bool product(const State&a,const State&b,const State&c){for(int s=0;s<2;s++)if(c.c[s]>a.c[s]+b.c[s]||c.c[s+2]>a.c[s+2]+b.c[s]||c.c[s+2]>a.c[s]+b.c[s+2])return false;return true;}
void initStates(){st.push_back({0,1,2,{0,0,1,1}});st.push_back({0,2,2,{0,0,2,2}});for(int a=1;a<=4;a++)for(int b=a;b<=4;b++){
 if(a==b)st.push_back({a,b,3,{a,a,a,a}});else{st.push_back({a,b,0,{a,b,a,b}});st.push_back({a,b,1,{b,a,b,a}});if(b==a+1||b==a+2)st.push_back({a,b,2,{a,a,b,b}});}}
 assert(st.size()<32);all=(1U<<st.size())-1;origin=3;nz=all^origin;firstmask=select(nz,[](int i){return st[i].l==1;});M1=1U<<si(1,2,2);B1=1U<<si(1,3,2);B2=1U<<si(2,4,2);M2=1U<<si(2,3,2);axis=select(nz,[](int i){return st[i].c[0]<=2&&st[i].c[1]<=2&&st[i].c[2]<=3&&st[i].c[3]<=3;});
 for(int i=0;i<(int)st.size();i++)for(int k=0;k<4;k++)for(int v=0;v<=7;v++){if(st[i].c[k]<=v)le[k][v]|=1U<<i;if(st[i].c[k]>=v)ge[k][v]|=1U<<i;}
 for(int i=0;i<(int)st.size();i++)for(int j=0;j<(int)st.size();j++)for(int k=0;k<(int)st.size();k++)if(product(st[i],st[j],st[k])&&product(st[i],st[k],st[j])&&product(st[j],st[k],st[i]))shift[i][j]|=1U<<k;
}
struct Col{array<int,5> f;}; // entries for principal and nonprincipal residue classes
vector<Col> cols;
void initCols(){int ty=0;for(int a=0;a<2;a++)for(int b=0;b<=max(a,0)+1;b++)for(int c=0;c<=max(a,b)+1;c++){
 int n=max({a,b,c})+1;if(n<2)continue;for(int z=0;z<n;z++)cols.push_back({{z,0,a,b,c}});ty++;}assert(ty==14);}

bool attain(int a,int b,int g){return a==b?g<=a:g==max(a,b);}
int support(const V&a){int r=0;for(int x:a)r+=(x!=0);return r;}
bool attain(const V&a,const V&b,const V&g){for(int p=0;p<4;p++)if(!attain(a[p],b[p],g[p]))return false;return true;}
bool dominated(const V&a,const V&b){for(int p=0;p<4;p++)if(a[p]>b[p])return false;return true;}
struct RankCol {int other,g,top;};vector<RankCol> pat;
void initPatterns(){for(int t=1;t<=3;t++)for(int o=0;o<t;o++)for(int g=0;g<=t;g++){int m=(1<<0)|(1<<o)|(1<<g)|(1<<t);if(m==(1<<(t+1))-1)pat.push_back({o,g,t});}assert(pat.size()==8);}
struct Cell{V x;int units;};struct Edge{int a,b,ax;};struct FixedEdge{int a,b,s;};
struct Grid{
 Spec spec;V top,G;array<V,2>A;int n,sigma,bmask;array<int,2> ast;vector<Cell> cells;vector<Mask> dom;
 array<vector<Edge>,4> fib;array<vector<pair<int,int>>,4> axisunit;vector<FixedEdge> fixedEdges;vector<pair<int,int>> fixed;
 int id(const V&x)const{return ((x[0]*(top[1]+1)+x[1])*(top[2]+1)+x[2])*(top[3]+1)+x[3];}
 vector<int> sums(const V&a,const V&b)const{V l,h;for(int p=0;p<4;p++){h[p]=max(a[p],b[p]);l[p]=a[p]==b[p]?0:h[p];}vector<int> out;for(int i=l[0];i<=h[0];i++)for(int j=l[1];j<=h[1];j++)for(int k=l[2];k<=h[2];k++)for(int r=l[3];r<=h[3];r++)out.push_back(id({i,j,k,r}));return out;}

 Grid(Spec s,int sig,int bm):spec(s),sigma(sig),bmask(bm){for(int p=0;p<4;p++){auto v=pat[s[p]];A[p/2][p]=v.top;A[1-p/2][p]=v.other;G[p]=v.g;top[p]=v.top;}
 int choices[]={si(1,2,2),si(1,1,3),si(1,2,1),si(1,3,1),si(1,4,1)};
 ast={choices[bm%5],choices[bm/5]};
 n=1;for(int p=0;p<4;p++)n*=top[p]+1;cells.reserve(n);dom.assign(n,nz);
 int gU=0;for(int p=0;p<4;p++)if(G[p]==top[p])gU|=1<<p;int gN=15^gU;
 for(int i=0;i<=top[0];i++)for(int j=0;j<=top[1];j++)for(int k=0;k<=top[2];k++)for(int r=0;r<=top[3];r++){
  V x={i,j,k,r};int u=0,v=support(x);for(int p=0;p<4;p++)if(x[p]==top[p])u|=1<<p;
  int idx=id(x);cells.push_back({x,u});Mask m=idx?nz:1U<<(sigma-1);
  if(idx){if(u||sigma==1)m&=~(B1|B2);if(v==1)m&=axis;if(u==15)m&=~firstmask;
   // The terminal is selected deficient on the sheet with no coatom first projection.
   if(pc(u)==3)m&=~select(firstmask,[](int s){return st[s].c[1]==1;});
   if((gN&u)==gN)m&=~select(firstmask,[](int s){return st[s].c[1]==1;});
   if(dominated(G,x))m&=~(select(firstmask,[](int s){return st[s].c[1]==1;})&~B1);
   // Full primitive degree two: first factors with mask M give pure grade three on all targets unit outside M.
   for(int z=0;z<2;z++){
    auto a=st[ast[z]];
    if((u&(z==0?12:3))==(z==0?12:3))for(int s=0;s<2;s++)if(a.c[s]==1)m&=le[s+2][3];
    if(dominated(x,A[z]))for(int s=0;s<2;s++)if(a.c[s]==1){m&=le[s][2];m&=le[s+2][a.c[s+2]==1?2:3];}
   }
  }
  dom[idx]=m;
 }
 for(int z=0;z<2;z++)dom[id(A[z])]&=1U<<ast[z];
 dom[id(G)]&=ge[3][4];dom[id(top)]&=1U<<si(2,2,3);
 for(int i=0;i<n;i++)if(pc(dom[i])==1)fixed.push_back({i,first(dom[i])});
 for(int i=0;i<n;i++)for(int p=0;p<4;p++){
  auto x=cells[i].x;int l=x[p];for(int h=l+1;h<=top[p];h++){x[p]=h;V ax{};ax[p]=h;fib[p].push_back({i,id(x),id(ax)});}if(cells[i].units>>p&1){V ax{};ax[p]=top[p];axisunit[p].push_back({i,id(ax)});}
 }
 }
 void makeFixedEdges(){for(auto [z,s]:fixed)for(int i=0;i<n;i++)for(int j:sums(cells[z].x,cells[i].x))if(i<=j)fixedEdges.push_back({i,j,s});sort(fixedEdges.begin(),fixedEdges.end(),[](FixedEdge a,FixedEdge b){return tie(a.a,a.b,a.s)<tie(b.a,b.b,b.s);});fixedEdges.erase(unique(fixedEdges.begin(),fixedEdges.end(),[](FixedEdge a,FixedEdge b){return a.a==b.a&&a.b==b.b&&a.s==b.s;}),fixedEdges.end());}
 // Characteristic-polynomial congruence, and sheetwise congruence when diagonal.
 bool resok(int a,int b,const array<int,5>&f)const{
  auto x=st[a],y=st[b];int xl=f[x.l],xh=f[x.h],yl=f[y.l],yh=f[y.h];
  if(!((xl==yl&&xh==yh)||(xl==yh&&xh==yl)))return false;
  if(x.t!=2&&y.t!=2&&f[x.c[0]]!=f[y.c[0]])return false;
  return true;
 }
 bool cut(vector<Mask>&d,int i,Mask m,bool &chg)const{Mask t=d[i]&m;if(t!=d[i]){d[i]=t;chg=true;}return t!=0;}
 bool arc(vector<Mask>&d,const FixedEdge&e,bool&chg)const{Mask A=0,B=0;each(d[e.a],[&](int a){Mask m=shift[e.s][a]&d[e.b];if(e.a==e.b)m&=1U<<a;if(m){A|=1U<<a;B|=m;}});return A&&cut(d,e.a,A,chg)&&cut(d,e.b,B,chg);}
 bool fixedProp(vector<Mask>&d)const{bool chg=true;while(chg){chg=false;for(const auto&e:fixedEdges)if(!arc(d,e,chg))return false;}return true;}
 bool fiber(vector<Mask>&d,int p,Col col,bool&chg)const{
  auto ff=col.f;for(auto e:fib[p]){Mask a=0,b=0,k=0;each(d[e.a],[&](int i){each(d[e.b],[&](int j){if(!resok(i,j,ff))return;

 Mask ks=shift[i][j]&d[e.ax];if(e.ax==e.b)ks&=1U<<j;if(e.ax==e.a)ks&=1U<<i;if(ks){a|=1U<<i;b|=1U<<j;k|=ks;}});});if(!a||!cut(d,e.a,a,chg)||!cut(d,e.b,b,chg)||!cut(d,e.ax,k,chg))return false;}
  for(auto [i,j]:axisunit[p]){if(i==j)continue;Mask a=0,b=0;each(d[j],[&](int s){Mask m=d[i];if((1U<<s)==M2)m&=(~firstmask)|M1;if(m){a|=m;b|=1U<<s;}});if(!a||!cut(d,i,a,chg)||!cut(d,j,b,chg))return false;}
  return true;
 }

 bool primeFilter(vector<Mask>&d,int p,Col c)const{
  bool chg=true;while(chg){chg=false;if(!fiber(d,p,c,chg))return false;}return true;
 }
 // Pure W3 on the slab of every first projection, in both directions as domains narrow.
 bool slabProp(vector<Mask>&d,bool&chg)const{
  for(int i=1;i<n;i++)if(d[i]&firstmask){int mask=cells[i].units;for(int s=0;s<2;s++){
   Mask ff=select(firstmask,[&](int a){return st[a].c[s]==1;});if(!(d[i]&ff))continue;
   bool bad=false;for(int j=1;j<n;j++)if((cells[j].units|mask)==15&&!(d[j]&le[s+2][3])){bad=true;break;}
   if(bad){if(!cut(d,i,~ff,chg))return false;}
   else if(!(d[i]&~ff))for(int j=1;j<n;j++)if((cells[j].units|mask)==15&&!cut(d,j,le[s+2][3],chg))return false;
  }}return true;
 }
};
bool coarser(const Col&a,const Col&b){for(int i=1;i<=4;i++)for(int j=i+1;j<=4;j++)if(b.f[i]==b.f[j]&&a.f[i]!=a.f[j])return false;return true;}
bool noGreatest(const array<Col,4>&c){for(int p=0;p<4;p++){bool greatest=true;for(int q=0;q<4;q++)if(!coarser(c[p],c[q]))greatest=false;if(greatest)return false;}return true;}

void traceTable(const array<Col,4>&c,Mask tr[32]){for(int i=0;i<(int)st.size();i++){tr[i]=0;for(int j=0;j<(int)st.size();j++){
 auto a=st[i],b=st[j];if(a.l==0||b.l==0)continue;bool ok=(a.l==b.l&&a.h==b.h);if(!ok&&a.l!=b.l&&a.l!=b.h&&a.h!=b.l&&a.h!=b.h){ok=true;for(int p=0;p<4;p++){int cc[5]={};auto f=c[p].f;cc[f[a.l]]++;cc[f[a.h]]++;cc[f[b.l]]--;cc[f[b.h]]--;int nonz=0;for(int k:cc)nonz+=(k!=0);if(nonz==2)ok=false;}if(a.l==a.h&&b.l==b.h)ok=false;}if(ok)tr[i]|=1U<<j;
 }}}
bool propagate(const Grid&g,vector<Mask>&d,const array<Col,4>&c){Mask tr[32];traceTable(c,tr);bool transport[4][4]={};for(int p=0;p<4;p++)for(int q=0;q<4;q++)transport[p][q]=p!=q&&coarser(c[q],c[p]);bool chg=true;while(chg){chg=false;
 if(!g.slabProp(d,chg))return false;
 for(int p=0;p<4;p++){if(!g.fiber(d,p,c[p],chg))return false;for(auto e:g.fib[p]){bool trace=false;for(int q=0;q<4;q++)if((g.cells[e.a].units>>q&1)&&transport[p][q])trace=true;if(!trace)continue;Mask a=0,b=0;each(d[e.a],[&](int i){Mask m=tr[i]&d[e.b];if(m){a|=1U<<i;b|=m;}});if(!a||!g.cut(d,e.a,a,chg)||!g.cut(d,e.b,b,chg))return false;}}
 for(const auto&e:g.fixedEdges)if(!g.arc(d,e,chg))return false;
 }return true;}

uint64_t profiles=0,selected=0,built=0,primeOK=0,complete=0,survivors=0;int shard=0,shards=1;bool dump=false;
void run(Spec s,int sigma,int bm){profiles++;if((profiles-1)%(uint64_t)shards!=(uint64_t)shard)return;selected++;Grid g(s,sigma,bm);for(auto m:g.dom)if(!m)return;built++;g.makeFixedEdges();if(!g.fixedProp(g.dom))return;
 struct Option{Col c;vector<Mask>d;};array<vector<Option>,4> opt;for(int p=0;p<4;p++){for(Col c:cols){
 auto d=g.dom;if(g.primeFilter(d,p,c))opt[p].push_back({c,move(d)});
 }if(opt[p].empty())return;}primeOK++;
 array<int,4> order={0,1,2,3};sort(order.begin(),order.end(),[&](int a,int b){return opt[a].size()<opt[b].size();});array<Col,4> cs;
 auto dfs=[&](auto&&self,int level,const vector<Mask>&d)->void{if(level==4){if(!noGreatest(cs))return;complete++;auto dd=d;if(!propagate(g,dd,cs))return;survivors++;if(dump&&survivors<=30){cout<<"surv";for(int p=0;p<4;p++){cout<<' '<<s[p]<<':';for(int f:cs[p].f)cout<<f;}cout<<" sigma="<<sigma<<" bm="<<bm<<" cells="<<g.n<<" undec="<<count_if(dd.begin(),dd.end(),[](Mask m){return pc(m)>1;})<<'\n';}return;}int p=order[level];for(auto&o:opt[p]){auto dd=d;bool ok=true;for(int i=0;i<g.n;i++){dd[i]&=o.d[i];if(!dd[i]){ok=false;break;}}if(!ok)continue;cs[p]=o.c;self(self,level+1,dd);}};dfs(dfs,0,g.dom);
}
void check(Spec s){if(tie(s[2],s[3])<tie(s[0],s[1]))return;
 V A{},B{},G{},top{};for(int p=0;p<4;p++){auto v=pat[s[p]];top[p]=v.top;G[p]=v.g;A[p]=p<2?v.top:v.other;B[p]=p<2?v.other:v.top;}
 if(support(G)<2||dominated(G,A)||dominated(G,B))return;
 int u=0;for(int p=0;p<4;p++)if(G[p]==top[p])u|=1<<p;if((u&3)==3||(u&12)==12)return;
 for(int sigma=1;sigma<=2;sigma++)for(int bm=0;bm<25;bm++)run(s,sigma,bm);
}
int main(int argc,char**argv){if(argc>1)shard=atoi(argv[1]);if(argc>2)shards=atoi(argv[2]);if(argc>3)dump=atoi(argv[3]);if(shards<1||shard<0||shard>=shards)return 2;initStates();initPatterns();initCols();int k=pat.size();for(int i=0;i<k;i++)for(int j=i;j<k;j++)for(int a=0;a<k;a++)for(int b=a;b<k;b++)check({i,j,a,b});cout<<"profiles="<<profiles<<" selected="<<selected<<" built="<<built<<" primeOK="<<primeOK<<" complete="<<complete<<" survivors="<<survivors<<"\n";return survivors?1:0;}
