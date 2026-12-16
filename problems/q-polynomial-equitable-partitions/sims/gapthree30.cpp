// Exact necessary-condition search for a mixed gap-two B3=(3,5) terminal
// at four distinct odd layer primes. Arbitrary primary exponents.
// Local ranks are order labels, never an exponent bound.
// Compile: g++ -O3 -std=c++17 -Wall -Wextra -Werror gapthree30.cpp -o gapthree30
// Run: ./gapthree30 [shard=0] [shards=1] [dump=0]
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using Mask=uint64_t; using V=array<int,4>; using Pat=array<int,4>; using Spec=array<int,4>;
struct State{int l,h,t;array<int,4> c;}; // t=0/1 pure first sheet, 2 mixed, 3 scalar
vector<State> st; Mask all,nonzero,firstmask,axis,origin,B1,B2,B3,M1,M2,C2,unitmask,oddalways;
Mask shift[40][40],le[4][11];
int first(Mask m){assert(m);return __builtin_ctzll(m);} int pc(Mask m){return __builtin_popcountll(m);}
template<class F> void each(Mask m,F f){while(m){int i=first(m);m&=m-1;f(i);}}
template<class F> Mask select(Mask m,F f){Mask n=0;each(m,[&](int i){if(f(i))n|=1ULL<<i;});return n;}
int si(int l,int h,int t){for(int i=0;i<(int)st.size();i++)if(st[i].l==l&&st[i].h==h&&st[i].t==t)return i;abort();}
bool product(const State&a,const State&b,const State&c){for(int s=0;s<2;s++)if(c.c[s]>a.c[s]+b.c[s]||c.c[s+2]>a.c[s+2]+b.c[s]||c.c[s+2]>a.c[s]+b.c[s+2])return false;return true;}
void initStates(){st.push_back({0,2,2,{0,0,2,2}});for(int a=1;a<=5;a++)for(int b=a;b<=5;b++){
 if(a==b)st.push_back({a,b,3,{a,a,a,a}});else{st.push_back({a,b,0,{a,b,a,b}});st.push_back({a,b,1,{b,a,b,a}});if(b<=a+2)st.push_back({a,b,2,{a,a,b,b}});}}
 assert(st.size()<40);all=(1ULL<<st.size())-1;origin=1;nonzero=all^1;firstmask=select(nonzero,[](int i){return st[i].l==1;});B1=1ULL<<si(1,3,2);B2=1ULL<<si(2,4,2);B3=1ULL<<si(3,5,2);M1=1ULL<<si(1,2,2);M2=1ULL<<si(2,3,2);C2=1ULL<<si(2,2,3);axis=M1|M2|C2;unitmask=nonzero&~(B1|B2|B3);oddalways=B1|B2|B3|origin;
 for(int i=0;i<(int)st.size();i++)for(int k=0;k<4;k++)for(int v=0;v<=10;v++)if(st[i].c[k]<=v)le[k][v]|=1ULL<<i;
 for(int i=0;i<(int)st.size();i++)for(int j=0;j<(int)st.size();j++)for(int k=0;k<(int)st.size();k++)if(product(st[i],st[j],st[k])&&product(st[i],st[k],st[j])&&product(st[j],st[k],st[i]))shift[i][j]|=1ULL<<k;
}
// All 12 d5 two-class partitions from the A16 high-lift table.
const array<array<int,5>,12> types={{{0,0,0,0,1},{0,0,0,1,0},{0,0,0,1,1},{0,0,1,0,0},{0,0,1,0,1},{0,0,1,1,1},{0,1,0,0,0},{0,1,0,0,1},{0,1,0,1,0},{0,1,0,1,1},{0,1,1,0,0},{0,1,1,0,1}}};
// A=1234|5, B=1235|4, C=123|45, D=1245|3, E=124|35, F=12|345,
// G=1345|2, H=134|25, I=135|24, J=13|245, K=145|23, L=14|235.
Mask highAxis(int t,bool active){Mask m=axis;
 if(t==1||t==6||t==8||t==9)m&=~M1;
 if(t==3||t==4||t==7||t==10||t==11)m=M2;
 if(active&&t==5)m&=~M2;
 return m;
}
struct Col{int ty,z;}; // z=principal residue class
vector<Pat> pat; int permid[46][6]; vector<array<int,3>> perms;
struct Info {array<int,3> lo,hi;}; vector<Info> info;
bool attain(int a,int b,int g){return a==b?g<=a:g==max(a,b);}
int support(const V&a){int r=0;for(int x:a)r+=(x!=0);return r;}
bool attain(const V&a,const V&b,const V&g){for(int p=0;p<4;p++)if(!attain(a[p],b[p],g[p]))return false;return true;}
bool dominated(const V&a,const V&b){for(int p=0;p<4;p++)if(a[p]>b[p])return false;return true;}
bool attain3(const V&a,const V&b,const V&c,const V&g){for(int p=0;p<4;p++){int M=max({a[p],b[p],c[p]});if(g[p]>M||(int(a[p]==M)+int(b[p]==M)+int(c[p]==M)==1&&g[p]!=M))return false;}return true;}
void initPatterns(){for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++)for(int g=0;g<4;g++){
 Pat p={a,b,c,g};int m=*max_element(p.begin(),p.end()),M=max({a,b,c}),mask=0;for(int x:p)mask|=1<<x;if((mask|1)!=(1<<(m+1))-1||g>M||(int(a==M)+int(b==M)+int(c==M)==1&&g!=M))continue;pat.push_back(p);
 Info in;int x[3]={a,b,c};for(int i=0;i<3;i++){in.lo[i]=99;in.hi[i]=-1;for(int t=0;t<=m;t++)if(attain(x[(i+1)%3],x[(i+2)%3],t)&&attain(t,x[i],g)){in.lo[i]=min(in.lo[i],t);in.hi[i]=max(in.hi[i],t);}assert(in.lo[i]<=in.hi[i]);for(int t=in.lo[i];t<=in.hi[i];t++)assert(attain(x[(i+1)%3],x[(i+2)%3],t)&&attain(t,x[i],g));}info.push_back(in);
 }assert(pat.size()==46);array<int,3> pi={0,1,2};do{perms.push_back(pi);}while(next_permutation(pi.begin(),pi.end()));for(int i=0;i<(int)pat.size();i++)for(int k=0;k<6;k++){Pat a=pat[i];Pat b={a[perms[k][0]],a[perms[k][1]],a[perms[k][2]],a[3]};permid[i][k]=find(pat.begin(),pat.end(),b)-pat.begin();assert(permid[i][k]<46);}}
uint64_t stage[8]={};
bool prefilter(const Spec&s){stage[0]++;for(int k=1;k<6;k++){Spec ss;for(int p=0;p<4;p++)ss[p]=permid[s[p]][k];sort(ss.begin(),ss.end());if(ss<s)return false;}stage[1]++;
 array<V,3> A;V G;for(int p=0;p<4;p++){Pat x=pat[s[p]];for(int i=0;i<3;i++)A[i][p]=x[i];G[p]=x[3];}if(support(G)<2)return false;for(V a:A)if(support(a)<2)return false;stage[2]++;
 for(int i=0;i<3;i++)for(int j=i;j<3;j++){if(attain(A[i],A[j],G))return false;}
 stage[3]++;
 for(int i=0;i<3;i++){V l,h;for(int p=0;p<4;p++){l[p]=info[s[p]].lo[i];h[p]=info[s[p]].hi[i];}if(support(l)<2)return false;auto contains=[&](V a){for(int p=0;p<4;p++)if(a[p]<l[p]||a[p]>h[p])return false;return true;};for(auto a:A)if(contains(a))return false;if(contains(G))return false;}
 stage[4]++;return true;}
struct Cell{V x;int units,nonz,knownWord;bool dom;};
struct Edge{int a,b,ax;};
struct FixedEdge{int a,b,s;};
struct Grid{
 Spec spec;V top,G;array<V,3>A;int n;vector<Cell> cells;vector<Mask> dom;
 array<vector<Edge>,4> fib;array<vector<pair<int,int>>,4> axisunit;
 vector<FixedEdge> fixedEdges;array<vector<Col>,4> opts;
 vector<pair<int,int>> fixed; // index, state
 int id(const V&x)const{return ((x[0]*(top[1]+1)+x[1])*(top[2]+1)+x[2])*(top[3]+1)+x[3];}
 vector<int> sums(const V&a,const V&b)const{V l,h;for(int p=0;p<4;p++){h[p]=max(a[p],b[p]);l[p]=a[p]==b[p]?0:h[p];}vector<int> out;for(int i=l[0];i<=h[0];i++)for(int j=l[1];j<=h[1];j++)for(int k=l[2];k<=h[2];k++)for(int r=l[3];r<=h[3];r++)out.push_back(id({i,j,k,r}));return out;}
 Grid(Spec s):spec(s){for(int p=0;p<4;p++){Pat v=pat[s[p]];for(int i=0;i<3;i++)A[i][p]=v[i];G[p]=v[3];top[p]=*max_element(v.begin(),v.end())+1;}
 n=1;for(int p=0;p<4;p++)n*=top[p]+1;cells.reserve(n);dom.assign(n,nonzero);
 for(int i=0;i<=top[0];i++)for(int j=0;j<=top[1];j++)for(int k=0;k<=top[2];k++)for(int r=0;r<=top[3];r++){
  V x={i,j,k,r};int u=0,v=support(x),kw=99;for(int p=0;p<4;p++)if(x[p]==top[p])u|=1<<p;bool d=false;
  for(int z=0;z<3;z++){d|=dominated(x,A[z]);if(x==A[z])kw=1;for(int w=z;w<3;w++){if(attain(A[z],A[w],x))kw=min(kw,2);for(int t=w;t<3;t++)if(attain3(A[z],A[w],A[t],x))kw=min(kw,3);}}
  int idx=id(x);cells.push_back({x,u,v,kw,d});Mask m=idx?nonzero:origin;
  if(idx){if(u)m&=unitmask;if(v==1)m&=axis;if(u==15)m&=~firstmask;if(d)m=select(m,[](int a){return st[a].l<=2&&st[a].t>=2;});if(kw<=3)m&=le[0][kw]&le[1][kw];}
  dom[idx]=m;
 }
 for(int z=0;z<3;z++)dom[id(A[z])]&=B1;
 dom[id(G)]&=B3;
 for(int i=1;i<n;i++)for(int z=0;z<3;z++){bool in=true;for(int p=0;p<4;p++){int r=cells[i].x[p];if(r<info[spec[p]].lo[z]||r>info[spec[p]].hi[z])in=false;}if(in)dom[i]&=B2;}
 for(int i=1;i<n;i++)if(pc(dom[i])==1&&(dom[i]&(B1|B2|B3)))fixed.push_back({i,first(dom[i])});
 for(auto [i,s]:fixed)for(int p=0;p<4;p++){V x=cells[i].x;x[p]=top[p];int j=st[s].l;dom[id(x)]&=select(nonzero,[&](int a){return st[a].c[0]>=j&&st[a].c[1]>=j;});}
 for(int i=0;i<n;i++)for(int p=0;p<4;p++){
   auto x=cells[i].x;int l=x[p];for(int h=l+1;h<=top[p];h++){x[p]=h;V ax{};ax[p]=h;fib[p].push_back({i,id(x),id(ax)});}
   if(cells[i].units>>p&1){V ax{};ax[p]=top[p];axisunit[p].push_back({i,id(ax)});}
 }
 // Enumerate residue types and origin classes compatible with the column.
 for(int p=0;p<4;p++){Pat x=pat[spec[p]];bool active=top[p]>1;bool sepShape=(int(x[0]>0)+int(x[1]>0)+int(x[2]>0)<=1)&&x[3]==max({x[0],x[1],x[2]});for(int t=0;t<12;t++)for(int z=0;z<2;z++){
   if(t>=6&&!sepShape)continue;
   if(t<6&&active&&(t==3||t==4||z!=0))continue;
   Mask m=select(highAxis(t,active),[&](int i){return types[t][st[i].l-1]+types[t][st[i].h-1]==z+types[t][1];});if(m)opts[p].push_back({t,z});
 }}
 }
 void makeFixedEdges(){if(!fixedEdges.empty())return;for(auto [z,s]:fixed)for(int i=0;i<n;i++)for(int j:sums(cells[z].x,cells[i].x))if(i<=j)fixedEdges.push_back({i,j,s});
 sort(fixedEdges.begin(),fixedEdges.end(),[](FixedEdge a,FixedEdge b){return tie(a.a,a.b,a.s)<tie(b.a,b.b,b.s);});fixedEdges.erase(unique(fixedEdges.begin(),fixedEdges.end(),[](FixedEdge a,FixedEdge b){return a.a==b.a&&a.b==b.b&&a.s==b.s;}),fixedEdges.end());}
 bool odd(int i,int s)const{return (oddalways>>s&1)||cells[i].dom||(cells[i].knownWord<st[s].h&&st[s].t==2);}
 bool resok(int a,int b,const array<int,6>&f,int i,int j)const{
  auto x=st[a],y=st[b];int xl=f[x.l],xh=f[x.h],yl=f[y.l],yh=f[y.h];if(xl+xh!=yl+yh)return false;
  bool ox=odd(i,a),oy=odd(j,b),dx=x.t!=2,dy=y.t!=2;
  if(ox&&oy&&xl!=yl)return false;
  if(dx&&dy&&f[x.c[0]]!=f[y.c[0]])return false;
  if(ox&&dy&&xl!=xh)return false;
  if(oy&&dx&&yl!=yh)return false;
  return true;
 }
 bool cut(vector<Mask>&d,int i,Mask m,bool &chg)const{Mask t=d[i]&m;if(t!=d[i]){d[i]=t;chg=true;}return t!=0;}
 bool arc(vector<Mask>&d,const FixedEdge&e,bool&chg)const{
  Mask A=0,B=0;each(d[e.a],[&](int a){Mask m=shift[e.s][a]&d[e.b];if(e.a==e.b)m&=1ULL<<a;if(m){A|=1ULL<<a;B|=m;}});return A&&cut(d,e.a,A,chg)&&cut(d,e.b,B,chg);
 }
 array<int,6> f(Col c)const{array<int,6> a;a[0]=c.z;for(int i=1;i<=5;i++)a[i]=types[c.ty][i-1];return a;}
 bool axisInit(vector<Mask>&d,int p,Col c)const{V ax{};ax[p]=top[p];d[id(ax)]&=highAxis(c.ty,top[p]>1);return d[id(ax)]!=0;}
 bool fiber(vector<Mask>&d,int p,Col col,bool &chg)const{
  auto ff=f(col);
  for(auto e:fib[p]){Mask a=0,b=0,k=0;each(d[e.a],[&](int i){each(d[e.b],[&](int j){if(!resok(i,j,ff,e.a,e.b))return;Mask ks=0;each(d[e.ax],[&](int s){if(shift[s][i]>>j&1)ks|=1ULL<<s;});if(e.ax==e.b)ks&=1ULL<<j;if(e.ax==e.a)ks&=1ULL<<i;if(ks){a|=1ULL<<i;b|=1ULL<<j;k|=ks;}});});if(!a||!cut(d,e.a,a,chg)||!cut(d,e.b,b,chg)||!cut(d,e.ax,k,chg))return false;}
  for(auto [i,j]:axisunit[p]){if(i==j)continue;Mask a=0,b=0;each(d[j],[&](int s){Mask m=d[i];if((1ULL<<s)==M2)m&=(~firstmask)|M1;if(m){a|=m;b|=1ULL<<s;}});if(!a||!cut(d,i,a,chg)||!cut(d,j,b,chg))return false;}
  return true;
 }
 bool primeFilter(vector<Mask>&d,int p,Col c)const{if(!axisInit(d,p,c))return false;bool chg=true;while(chg){chg=false;if(!fiber(d,p,c,chg))return false;}return true;}

};
uint64_t tested=0,selected=0,built=0,primeOK=0,complete=0,survivors=0;int shard=0,shards=1;bool dump=false;
void check(Spec s){if(!prefilter(s))return;uint64_t idx=tested++;if(idx%(uint64_t)shards!=(uint64_t)shard)return;selected++;Grid g(s);for(auto m:g.dom)if(!m)return;built++;
 // A fixed B_j is genuinely mixed. The product relation is also valid with
 // negative frequencies, since each rank orbit is closed under negation.
 g.makeFixedEdges();bool chg=true;while(chg){chg=false;for(const auto&e:g.fixedEdges)if(!g.arc(g.dom,e,chg))return;}
 struct Option{Col c;vector<Mask>d;};array<vector<Option>,4> opt;
 for(int p=0;p<4;p++){for(Col c:g.opts[p]){auto d=g.dom;if(g.primeFilter(d,p,c))opt[p].push_back({c,move(d)});}if(opt[p].empty())return;}primeOK++;
 array<int,4> order={0,1,2,3};sort(order.begin(),order.end(),[&](int a,int b){return opt[a].size()<opt[b].size();});array<Col,4> cs;
 auto dfs=[&](auto&&self,int level,const vector<Mask>&d)->void{
  if(level==4){complete++;survivors++;auto dd=d;if(dump){cout<<"surv";for(int p=0;p<4;p++)cout<<' '<<s[p]<<':'<<cs[p].ty<<':'<<cs[p].z;cout<<" cells="<<g.n<<" undec="<<count_if(dd.begin(),dd.end(),[](Mask m){return pc(m)>1;})<<'\n';}return;}
  int p=order[level];for(auto&o:opt[p]){auto dd=d;bool ok=true;for(int i=0;i<g.n;i++){dd[i]&=o.d[i];if(!dd[i]){ok=false;break;}}if(!ok)continue;cs[p]=o.c;self(self,level+1,dd);}
 };dfs(dfs,0,g.dom);
}
int main(int argc,char**argv){if(argc>1)shard=atoi(argv[1]);if(argc>2)shards=atoi(argv[2]);if(argc>3)dump=atoi(argv[3]);if(shards<1||shard<0||shard>=shards)return 2;initStates();initPatterns();for(int i=0;i<(int)pat.size();i++)for(int j=i;j<(int)pat.size();j++)for(int k=j;k<(int)pat.size();k++)for(int l=k;l<(int)pat.size();l++)check({i,j,k,l});cout<<"stages";for(int i=0;i<5;i++)cout<<' '<<stage[i];cout<<"\ncanonical_total="<<tested<<" selected="<<selected<<" built="<<built<<" primeOK="<<primeOK<<" complete="<<complete<<" survivors="<<survivors<<"\n";return survivors?1:0;}
