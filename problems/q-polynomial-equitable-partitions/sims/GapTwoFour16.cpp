// Exact finite necessary-condition exclusion of d=4 B2 terminals,
// four distinct odd layer primes, arbitrary exponents.
// g++ -O3 -std=c++17 GapTwoFour16.cpp -o gapfour16
// ./gapfour16 [shard=0] [shards=1] [dump=0]
// The only operations used to reject a case are exact bitmask domain
// intersections with necessary local relations; no floating point or SAT oracle.
// See im-results/gap-two-four-complete-agent16.md for the mathematical bridge.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint64_t;using Vec=array<int,4>;
struct St{int l,h,t;array<int,4> c;}; // t=0/1 pure first sheet,2 mixed,3 scalar
vector<St> st; Mask all,nonzero,firstmask,axis,origin,B1,B2,M1,M2,C2,unitmask,oddalways,diagmask;
Mask le[4][8]; Mask shift[32][32];
int si(int l,int h,int t){for(int i=0;i<(int)st.size();i++)if(st[i].l==l&&st[i].h==h&&st[i].t==t)return i;abort();}
int first(Mask m){return __builtin_ctzll(m);} int pc(Mask m){return __builtin_popcountll(m);}
template<class F> void each(Mask m,F f){while(m){int i=first(m);m&=m-1;f(i);}}
template<class F> Mask select(Mask m,F f){Mask n=0;each(m,[&](int i){if(f(i))n|=1ULL<<i;});return n;}
void init(){st.push_back({0,2,2,{0,0,2,2}});for(int a=1;a<=4;a++)for(int b=a;b<=4;b++){
 if(a==b)st.push_back({a,b,3,{a,a,a,a}});else{st.push_back({a,b,0,{a,b,a,b}});st.push_back({a,b,1,{b,a,b,a}});if(b<=a+2)st.push_back({a,b,2,{a,a,b,b}});}}
 all=(1ULL<<st.size())-1;origin=1;nonzero=all^1;firstmask=select(nonzero,[](int i){return st[i].l==1;});B1=1ULL<<si(1,3,2);B2=1ULL<<si(2,4,2);M1=1ULL<<si(1,2,2);M2=1ULL<<si(2,3,2);C2=1ULL<<si(2,2,3);axis=M1|M2|C2;unitmask=nonzero&~(B1|B2);oddalways=B1|B2|origin;diagmask=select(all,[](int i){return st[i].t!=2;});
 for(int i=0;i<(int)st.size();i++)for(int k=0;k<4;k++)for(int v=0;v<=7;v++)if(st[i].c[k]<=v)le[k][v]|=1ULL<<i;
 for(int i=0;i<(int)st.size();i++)for(int j=0;j<(int)st.size();j++)for(int k=0;k<(int)st.size();k++){
  bool ok=true;auto &a=st[i].c,&b=st[j].c,&c=st[k].c;for(int s=0;s<2;s++){
   if(c[s]>a[s]+b[s]||c[s+2]>a[s+2]+b[s]||c[s+2]>a[s]+b[s+2])ok=false;
   if(b[s]>a[s]+c[s]||b[s+2]>a[s+2]+c[s]||b[s+2]>a[s]+c[s+2])ok=false;
  }if(ok)shift[i][j]|=1ULL<<k;
 }
}
// Residue patterns: A=123|4, B=12|34, C=124|3, D=134|2,E=13|24,F=14|23.
const array<array<int,4>,6> types={{{0,0,0,1},{0,0,1,1},{0,0,1,0},{0,1,0,0},{0,1,0,1},{0,1,1,0}}};
// a,b,g; 0=zero, positive order labels compressed. Top is max(a,b,g)+1.
const array<array<int,3>,8> pats={{{0,0,0},{1,0,1},{0,1,1},{1,1,0},{1,1,1},{1,2,2},{2,1,2},{2,2,1}}};
struct Col{int ty,pat,z;}; // z=principal grade residue class
vector<Col> opts;
struct Cell{Vec x;int units,nonz;bool dom,ab;};
struct Edge{int a,b,ax,p;bool trace;};
struct Grid{
 array<Col,4> col;Vec top,A,B,G;int n;vector<Cell> cells;vector<Mask> dom;vector<Edge> fib;vector<pair<int,int>> b1edges;vector<array<int,3>> axisunit;array<array<int,5>,4> f;Mask tr[32];int usedtypes;int idA,idB,idG;
 int id(const Vec &x)const{return ((x[0]*(top[1]+1)+x[1])*(top[2]+1)+x[2])*(top[3]+1)+x[3];}
 bool dominated(const Vec&x,const Vec&y)const{for(int p=0;p<4;p++)if(x[p]>y[p])return false;return true;}
 bool attain(const Vec &a,const Vec &b,const Vec &x)const{for(int p=0;p<4;p++){if(a[p]==b[p]){if(x[p]>a[p])return false;}else if(x[p]!=max(a[p],b[p]))return false;}return true;}
 vector<int> sums(const Vec&a,const Vec&b)const{Vec l,h;for(int p=0;p<4;p++){h[p]=max(a[p],b[p]);l[p]=a[p]==b[p]?0:h[p];}vector<int> out;for(int i=l[0];i<=h[0];i++)for(int j=l[1];j<=h[1];j++)for(int k=l[2];k<=h[2];k++)for(int r=l[3];r<=h[3];r++)out.push_back(id({i,j,k,r}));return out;}
 Grid(array<Col,4> cc):col(cc){usedtypes=0;for(int p=0;p<4;p++){auto v=pats[col[p].pat];A[p]=v[0];B[p]=v[1];G[p]=v[2];top[p]=max({v[0],v[1],v[2]})+1;f[p][0]=col[p].z;for(int j=1;j<=4;j++)f[p][j]=types[col[p].ty][j-1];usedtypes|=1<<col[p].ty;}
 n=1;for(int p=0;p<4;p++)n*=top[p]+1;cells.reserve(n);dom.assign(n,nonzero);idA=id(A);idB=id(B);idG=id(G);
 for(int i=0;i<=top[0];i++)for(int j=0;j<=top[1];j++)for(int k=0;k<=top[2];k++)for(int r=0;r<=top[3];r++){
  Vec x={i,j,k,r};int u=0,v=0;for(int p=0;p<4;p++){if(x[p])v++;if(x[p]==top[p])u|=1<<p;}
  bool d=dominated(x,A)||dominated(x,B),ab=attain(A,B,x);int idx=id(x);cells.push_back({x,u,v,d,ab});Mask m=idx?nonzero:origin;
  if(idx){if(u)m&=unitmask;if(v==1){m&=axis;if(u){int p=__builtin_ctz(u),t=col[p].ty;
    if(t==2||t==3||t==4)m&=~M1;
    if(t==5)m&=M2;
    if(t==1&&col[p].pat!=0)m&=~M2;
   }}if(u==15)m&=~firstmask;
   if(d)m=select(m,[](int a){return st[a].l<=2&&st[a].t>=2;});
   if(ab)m&=le[0][2]&le[1][2];
  }
  dom[idx]=m;
 }
 dom[idA]&=B1;dom[idB]&=B1;dom[idG]&=B2;
 // Product of each fixed B1 with arbitrary retained cell, and all fiber edges.
 for(int i=0;i<n;i++)for(auto a:{A,B})for(int j:sums(a,cells[i].x))if(i!=j)b1edges.push_back({min(i,j),max(i,j)});
 sort(b1edges.begin(),b1edges.end());b1edges.erase(unique(b1edges.begin(),b1edges.end()),b1edges.end());
 for(int i=0;i<n;i++)for(int p=0;p<4;p++){
  auto x=cells[i].x;int l=x[p];for(int h=l+1;h<=top[p];h++){
   x[p]=h;int j=id(x);Vec ax{};ax[p]=h;bool trace=false;for(int q=0;q<4;q++)if(q!=p&&(cells[i].units>>q&1)&&col[p].ty==col[q].ty)trace=true;
   fib.push_back({i,j,id(ax),p,trace});
  }
  if(cells[i].units>>p&1){Vec ax{};ax[p]=top[p];axisunit.push_back({i,id(ax),p});}
 }
 for(int i=0;i<(int)st.size();i++){tr[i]=0;for(int j=0;j<(int)st.size();j++){
  auto a=st[i],b=st[j];if(a.l==0||b.l==0)continue;bool ok=(a.l==b.l&&a.h==b.h);if(!ok&&a.l!=b.l&&a.l!=b.h&&a.h!=b.l&&a.h!=b.h){ok=true;for(int p=0;p<4;p++)if(f[p][a.l]+f[p][a.h]!=f[p][b.l]+f[p][b.h])ok=false;}
  if(ok)tr[i]|=1ULL<<j;
 }}
 }
 bool odd(int i,int s)const{return (oddalways>>s&1)||cells[i].dom||(cells[i].ab&&st[s].t==2&&st[s].h>2);}
 bool resok(int a,int b,int p,int i,int j)const{
  auto x=st[a],y=st[b];int xl=f[p][x.l],xh=f[p][x.h],yl=f[p][y.l],yh=f[p][y.h];if(xl+xh!=yl+yh)return false;
  bool ox=odd(i,a),oy=odd(j,b),dx=x.t!=2,dy=y.t!=2;
  if(ox&&oy&&xl!=yl)return false;
  if(dx&&dy&&f[p][x.c[0]]!=f[p][y.c[0]])return false;
  if(ox&&dy&&xl!=xh)return false;
  if(oy&&dx&&yl!=yh)return false;
  return true;
 }
 bool cut(vector<Mask>&d,int i,Mask m,bool &chg)const{Mask t=d[i]&m;if(t!=d[i]){d[i]=t;chg=true;}return t!=0;}
 // Arc consistency of two-variable relation mask a -> possible b.
 template<class F> bool arc(vector<Mask>&d,int i,int j,F fn,bool&chg)const{
  Mask A=0,B=0;each(d[i],[&](int a){Mask m=fn(a)&d[j];if(m){A|=1ULL<<a;B|=m;}});return A&&cut(d,i,A,chg)&&cut(d,j,B,chg);
 }
 bool propagate(vector<Mask>&d)const{
  for(Mask m:d)if(!m)return false;
  bool chg=true;
  while(chg){chg=false;
   for(auto e:fib){Mask a=0,b=0,k=0;each(d[e.a],[&](int i){each(d[e.b],[&](int j){if(e.trace&&!(tr[i]>>j&1))return;if(!resok(i,j,e.p,e.a,e.b))return;Mask ks=0;each(d[e.ax],[&](int s){if(shift[s][i]>>j&1)ks|=1ULL<<s;});if(e.ax==e.b)ks&=1ULL<<j;if(e.ax==e.a)ks&=1ULL<<i;if(ks){a|=1ULL<<i;b|=1ULL<<j;k|=ks;}});});if(!a||!cut(d,e.a,a,chg)||!cut(d,e.b,b,chg)||!cut(d,e.ax,k,chg))return false;}
   for(auto ij:b1edges)if(!arc(d,ij.first,ij.second,[&](int i){return shift[first(B1)][i];},chg))return false;
   for(auto e:axisunit){int i=e[0],j=e[1];if(i==j)continue;Mask a=0,b=0;each(d[j],[&](int s){Mask m=d[i];if((1ULL<<s)==M2)m&=(~firstmask)|M1;if(m){a|=m;b|=1ULL<<s;}});if(!a||!cut(d,i,a,chg)||!cut(d,j,b,chg))return false;}

  }return true;
 }
};
uint64_t tested=0,selected=0,built=0,survivors=0;int shard=0,shards=1;bool dump=false;
void check(array<Col,4> c){int na=0,nb=0,ng=0,ut=0;for(int p=0;p<4;p++){auto x=pats[c[p].pat];na+=x[0]>0;nb+=x[1]>0;ng+=x[2]>0;ut|=1<<c[p].ty;}if(na<2||nb<2||ng<2||pc(ut)<2)return;
 // Factor exchange symmetry. The sorted column multisets are the same problem.
 auto key=[](Col c){return c.ty*16+c.pat*2+c.z;};array<int,4> kk,sw;for(int p=0;p<4;p++){kk[p]=key(c[p]);auto x=pats[c[p].pat];int v=0;for(;v<8;v++)if(pats[v]==array<int,3>{x[1],x[0],x[2]})break;sw[p]=key({c[p].ty,v,c[p].z});}sort(sw.begin(),sw.end());if(kk>sw)return;
 uint64_t idx=tested++;if(idx%(uint64_t)shards!=(uint64_t)shard)return;selected++;
 Grid g(c);for(auto m:g.dom)if(!m)return;built++;auto d=g.dom;if(!g.propagate(d))return;survivors++;if(dump){cout<<"surv";for(auto a:c)cout<<" "<<a.ty<<":"<<a.pat<<":"<<a.z;cout<<" cells="<<g.n<<" undec="<<count_if(d.begin(),d.end(),[](Mask m){return pc(m)>1;})<<"\n";}
}
void rec(array<Col,4>&c,int pos,int start){if(pos==4){check(c);return;}for(int i=start;i<(int)opts.size();i++){c[pos]=opts[i];rec(c,pos+1,i);}}
int main(int argc,char**argv){if(argc>1)shard=atoi(argv[1]);if(argc>2)shards=atoi(argv[2]);if(argc>3)dump=atoi(argv[3]);if(shards<1||shard<0||shard>=shards)return 2;init();for(int t=0;t<6;t++)for(int p=0;p<8;p++)for(int z=0;z<2;z++){
 if(t==2&&p!=0)continue;
 if(t>=3&&p>=3)continue;
 if(t<3&&p!=0&&z!=0)continue; // active nonsep origin f0=f2=0
 // unit axis allowed by local table, and origin pair constrains z.
 Mask ax=axis;if(t==2||t==3||t==4)ax&=~M1;if(t==5)ax=M2;if(t==1&&p!=0)ax&=~M2;
 int f2=types[t][1];ax=select(ax,[&](int i){return types[t][st[i].l-1]+types[t][st[i].h-1]==z+f2;});if(!ax)continue;
 opts.push_back({t,p,z});}
 cerr<<"options="<<opts.size()<<" shard="<<shard<<"/"<<shards<<"\n";array<Col,4> c;rec(c,0,0);cout<<"canonical_total="<<tested<<" selected="<<selected<<" initial_nonempty="<<built<<" survivors="<<survivors<<"\n";return survivors?1:0;
}
