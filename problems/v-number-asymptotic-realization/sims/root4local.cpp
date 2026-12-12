// Necessary local codegree-four edge-root template census, A71.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){return __builtin_ctz(x);}
constexpr int N=14; constexpr Mask U=(1u<<N)-1, Q=0x3c, A=0x3c0, B=0x3c00, LA=Q|A, LB=Q|B;
struct Side{int code, E, eps, qsum; array<int,4> qm{},am{},ad{};};
Side decode(int c){Side s{};s.code=c;s.E=c>>16;int k=0;for(int a=0;a<4;a++)for(int b=a+1;b<4;b++,k++)if(s.E>>k&1){s.am[a]|=1<<b;s.am[b]|=1<<a;}for(int q=0;q<4;q++){int m=c>>(4*q)&15;s.qsum+=pc(m);for(int a=0;a<4;a++)if(m>>a&1)s.qm[a]|=1<<q;}for(int a=0;a<4;a++)s.ad[a]=pc(s.qm[a])+pc(s.am[a]);s.eps=pc(s.E)+s.qsum-5;return s;}
vector<Side> read_sides(const char* path){ifstream f(path);int c;vector<Side> s;while(f>>c)s.push_back(decode(c));return s;}
struct DSU{int p[16],unit[16]{};DSU(){iota(p,p+16,0);}int root(int x){while(x!=p[x])x=p[x];return x;}bool join(int x,int y){x=root(x);y=root(y);if(x==y||unit[x]+unit[y]>1)return false;p[x]=y;unit[y]+=unit[x];return true;}};
bool independent(const array<Mask,N>&g,Mask S){for(Mask m=S;m;m&=m-1)if(g[first(m)]&S)return false;return true;}
bool indep_pair(const array<Mask,N>&g,Mask S){if(pc(S)<2)return false;for(Mask m=S;m;m&=m-1){int x=first(m);if(S&~g[x]&~(1u<<x))return true;}return false;}
int edges(const array<Mask,N>&g,Mask S){int k=0;for(Mask m=S;m;m&=m-1)k+=pc(g[first(m)]&S);return k/2;}
int comps(const array<Mask,N>&g,Mask S){int c=0;while(S){++c;Mask todo=S&-S;S^=todo;while(todo){int x=first(todo);todo&=todo-1;Mask add=g[x]&S;todo|=add;S^=add;}}return c;}
bool forest(const array<Mask,N>&g,Mask S){return edges(g,S)==pc(S)-comps(g,S);}
void add(array<Mask,N>&g,int a,int b){g[a]|=1u<<b;g[b]|=1u<<a;}
struct Counts{uint64_t row=0,local=0,rank=0,graph=0,masks=0,columns=0,feasible=0;};
struct Template {array<Mask,N> g{};array<int,N> rem{};vector<Mask> masks;int h1=0,slack0,slack1;};
int maxrank(const Side& s,const Side&t,const array<int,4>&r,int& h1){DSU d;int vertices=0,cols=0;for(int a=0;a<4;a++)for(int b=0;b<4;b++)if(r[a]>>b&1){++vertices;int k=pc(s.qm[a]&t.qm[b]);if(k>1)return 0;d.unit[4*a+b]=k;cols+=k;}
 for(int a=0;a<4;a++)for(int aa=a+1;aa<4;aa++)if(s.am[a]>>aa&1)for(int b=0;b<4;b++)if((r[a]&r[aa])>>b&1){++cols;if(!d.join(4*a+b,4*aa+b))return 0;}
 for(int b=0;b<4;b++)for(int bb=b+1;bb<4;bb++)if(t.am[b]>>bb&1)for(int a=0;a<4;a++)if((r[a]>>b&1)&&(r[a]>>bb&1)){++cols;if(!d.join(4*a+b,4*a+bb))return 0;}
 h1=vertices-cols;return 1;
}
bool build(const Side&s,const Side&t,const array<int,4>&r,Template&z){auto&g=z.g;add(g,0,1);for(int q=2;q<6;q++){add(g,0,q);add(g,1,q);}for(int a=0;a<4;a++){add(g,0,6+a);add(g,1,10+a);for(int q=0;q<4;q++){if(s.qm[a]>>q&1)add(g,6+a,2+q);if(t.qm[a]>>q&1)add(g,10+a,2+q);}for(int b=a+1;b<4;b++){if(s.am[a]>>b&1)add(g,6+a,6+b);if(t.am[a]>>b&1)add(g,10+a,10+b);}for(int b=0;b<4;b++)if(r[a]>>b&1)add(g,6+a,10+b);}
 for(int x=0;x<N;x++){z.rem[x]=9-pc(g[x]);if(z.rem[x]<0||z.rem[x]>8)return false;}
 z.slack0=6-2*s.eps;z.slack1=6-2*t.eps;
 for(int b=10;b<14;b++)z.slack0-=pc(g[b]&g[0])-4;
 for(int a=6;a<10;a++)z.slack1-=pc(g[a]&g[1])-4;
 if(z.slack0<0||z.slack1<0)return false;
 for(int x=0;x<N;x++)for(int y=x+1;y<N;y++){Mask C=g[x]&g[y];int c=pc(C),possible=min(z.rem[x],z.rem[y]);if(g[x]>>y&1){if(c>4||c+possible<2||!independent(g,C))return false;}else{if(c+possible<4||c>8||!forest(g,C))return false;if(!possible&&!indep_pair(g,C))return false;}}
 for(int x=0;x<N;x++)for(int y=x+1;y<N;y++)if(!(g[x]>>y&1))for(int w=y+1;w<N;w++)if(!(g[w]&((1u<<x)|(1u<<y)))){Mask C=g[x]&g[y]&g[w];int cap=min({z.rem[x],z.rem[y],z.rem[w]});if(!indep_pair(g,C)&&pc(C)+cap<2)return false;if(!indep_pair(g,C)&&cap==0)return false;}
 return true;}
void make_masks(Template&z){auto&g=z.g;Mask avail=0;for(int x=2;x<N;x++)if(z.rem[x]>0)avail|=1u<<x;
 // A mask contains only nonroot vertices of positive residual degree.
 for(Mask S=avail;S;S=(S-1)&avail){int sz=pc(S);if(sz>9||sz<2)continue;int c0=pc(S&LA),c1=pc(S&LB);if(c0<4||c1<4||c0>4+z.slack0||c1>4+z.slack1)continue;
  if(!forest(g,S&LA)||!forest(g,S&LB))continue;
  bool ok=true;for(Mask m=S;m;m&=m-1){int x=first(m);if(!independent(g,g[x]&S)){ok=false;break;}}if(!ok)continue;
  // H1(S) injects into H1(H[U]) when attaching the cone over S.
  if(edges(g,S)-sz+comps(g,S)>z.h1)continue;
  int rr=9-sz;
  for(int x=2;x<N;x++){Mask C=g[x]&S;int c=pc(C),cap=min(rr,z.rem[x]-int(S>>x&1));if(S>>x&1){if(c>4||c+cap<2){ok=false;break;}}else{if(c>8||c+cap<4||!forest(g,C)||(!cap&&!indep_pair(g,C))){ok=false;break;}}}
  if(!ok)continue;
  // Independent triple involving a root and a nonneighbor b/a.
  for(int x=10;x<14;x++)if(!(S>>x&1)&&!indep_pair(g,S&LA&g[x])){ok=false;break;}
  if(!ok)continue;for(int x=6;x<10;x++)if(!(S>>x&1)&&!indep_pair(g,S&LB&g[x])){ok=false;break;}
  if(!ok)continue;
  // Existing triangle codegree cap and nonedge common-forest obstruction.
  for(Mask m=S;m&&ok;m&=m-1){int x=first(m);for(Mask k=m&(m-1);k;k&=k-1){int y=first(k);Mask C=g[x]&g[y];if(g[x]>>y&1){if(pc(C)>=4){ok=false;break;}}else{Mask T=S&C;if(pc(T)>=2){// component test below
      Mask left=C;while(left){Mask todo=left&-left,comp=0;left^=todo;while(todo){int a=first(todo);todo&=todo-1;comp|=1u<<a;Mask b=g[a]&left;todo|=b;left^=b;}if(pc(T&comp)>=2){ok=false;break;}}if(!ok)break;}}}}
  if(ok)z.masks.push_back(S);
 }
}
bool column_test(const Template&z){if(z.masks.empty())return false;Mask possible=0,forced=U;for(auto S:z.masks){possible|=S;forced&=S;}for(int x=2;x<N;x++){if(z.rem[x]&&!(possible>>x&1))return false;if(z.rem[x]!=8&&(forced>>x&1))return false;}return true;}
int main(int argc,char**argv){auto as=read_sides("root4sideA.txt"),bs=read_sides("root4sideB.txt");Counts cnt;ofstream f("root4local-survivors.txt");int begin=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):as.size();for(int ai=begin;ai<end;ai++){const auto&s=as[ai];for(const auto&t:bs){int lo=max(12-s.qsum,12-t.qsum),hi=min(18-2*t.eps-s.qsum,18-2*s.eps-t.qsum);if(lo>hi)continue;array<vector<int>,4> opts;bool ok=true;for(int a=0;a<4;a++){int avail=0;for(int b=0;b<4;b++)if(pc(s.qm[a]&t.qm[b])<=1)avail|=1<<b;for(int m=avail;;m=(m-1)&avail){int k=pc(m);if(k>=max(0,3-pc(s.qm[a]))&&k<=8-s.ad[a])opts[a].push_back(m);if(!m)break;}if(opts[a].empty()){ok=false;break;}}if(!ok)continue;
 for(int r0:opts[0])for(int r1:opts[1]){if(!(s.am[0]&2)&&pc(s.qm[0]&s.qm[1])<2&&!(r0&r1))continue;for(int r2:opts[2]){if(!(s.am[0]&4)&&pc(s.qm[0]&s.qm[2])<2&&!(r0&r2))continue;if(!(s.am[1]&4)&&pc(s.qm[1]&s.qm[2])<2&&!(r1&r2))continue;int p=pc(r0)+pc(r1)+pc(r2);if(p>hi||p+4<lo)continue;for(int r3:opts[3]){int gamma=p+pc(r3);if(gamma<lo||gamma>hi)continue;array<int,4> r{r0,r1,r2,r3};++cnt.row;bool good=true;for(int a=0;a<3;a++)if(!(s.am[a]&8)&&pc(s.qm[a]&s.qm[3])<2&&!(r[a]&r3)){good=false;break;}if(!good)continue;array<int,4> col{};for(int a=0;a<4;a++)for(int b=0;b<4;b++)if(r[a]>>b&1)col[b]|=1<<a;for(int b=0;b<4;b++){if(pc(col[b])<max(0,3-pc(t.qm[b]))||pc(col[b])>8-t.ad[b]){good=false;break;}for(int bb=b+1;bb<4;bb++)if(!(t.am[b]>>bb&1)&&pc(t.qm[b]&t.qm[bb])<2&&!(col[b]&col[bb])){good=false;break;}if(!good)break;}if(!good)continue;++cnt.local;Template z;if(!maxrank(s,t,r,z.h1))continue;++cnt.rank;if(!build(s,t,r,z))continue;++cnt.graph;make_masks(z);if(z.masks.empty())continue;++cnt.masks;if(!column_test(z))continue;++cnt.columns;f<<s.code<<' '<<t.code<<' '<<r0<<' '<<r1<<' '<<r2<<' '<<r3<<' '<<z.h1<<' '<<z.slack0<<' '<<z.slack1<<' '<<z.masks.size();for(auto m:z.masks)f<<' '<<m;f<<'\n';
 }}}}
 cerr<<"A="<<ai+1<<"/"<<end<<" row="<<cnt.row<<" local="<<cnt.local<<" rank="<<cnt.rank<<" graph="<<cnt.graph<<" masks="<<cnt.masks<<" columns="<<cnt.columns<<'\n';f.flush();} return 0;}
