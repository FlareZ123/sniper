#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using U64=uint64_t; using U128=__uint128_t;
inline int pc(U64 x){return __builtin_popcountll(x);} inline int lsb(U64 x){return __builtin_ctzll(x);}
inline int lsb128(U128 x){return (U64)x?lsb((U64)x):64+lsb((U64)(x>>64));}
inline U128 bit128(int i){return (U128)1<<i;}
inline int eidx(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
inline bool edge(uint32_t m,int i,int j){return (m>>eidx(i,j))&1;}
uint32_t canon(uint32_t m,int n){
 array<int,8>d{};vector<int>ord(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(edge(m,i,j))d[i]++,d[j]++;
 iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){return d[i]!=d[j]?d[i]<d[j]:i<j;});
 vector<pair<int,int>> groups;for(int i=0,j;i<n;i=j){for(j=i+1;j<n&&d[ord[i]]==d[ord[j]];j++);groups.push_back({i,j});}
 uint32_t best=UINT32_MAX;
 auto rec=[&](auto&&self,int g)->void{if(g==(int)groups.size()){uint32_t v=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(edge(m,ord[i],ord[j]))v|=1u<<eidx(i,j);best=min(best,v);return;}auto [i,j]=groups[g];do{self(self,g+1);}while(next_permutation(ord.begin()+i,ord.begin()+j));};
 rec(rec,0);return best;
}
vector<uint32_t> graph_reps(){vector<uint32_t> v{0};int known[9]={0,1,2,4,11,34,156,1044,12346};for(int n=2;n<=8;n++){set<uint32_t>s;int k=(n-1)*(n-2)/2;for(auto m:v)for(int ext=0;ext<(1<<(n-1));ext++)s.insert(canon(m|((uint32_t)ext<<k),n));v.assign(s.begin(),s.end());if((int)v.size()!=known[n])abort();fprintf(stderr,"graphs %d: %zu\n",n,v.size());}return v;}
struct Data{
 int tm[56],qm[70],ti[256],qi[256];uint32_t tp[56];U64 uf[70];U128 contain[56];U64 pairtri[28];
 Data(){fill(ti,ti+256,-1);fill(qi,qi+256,-1);int t=0,q=0;for(int m=0;m<256;m++){if(__builtin_popcount((unsigned)m)==3){tm[t]=m;ti[m]=t++;}if(__builtin_popcount((unsigned)m)==4){qm[q]=m;qi[m]=q++;}}
 for(int i=0;i<56;i++){uint32_t p=0;for(int x=0;x<8;x++)if(tm[i]>>x&1)for(int y=x+1;y<8;y++)if(tm[i]>>y&1)p|=1u<<eidx(x,y);tp[i]=p;for(uint32_t z=p;z;z&=z-1)pairtri[__builtin_ctz(z)]|=1ull<<i;}
 for(int j=0;j<70;j++)for(int i=0;i<56;i++)if((tm[i]&qm[j])==tm[i]){uf[j]|=1ull<<i;contain[i]|=bit128(j);}}
} D;
struct Outer{U64 cov=0,miss=0,mand=0;U128 sel=0,ban=0;int sz=0,cost=0;array<uint8_t,8> deg{},f{};};
struct Inner{U64 chosen=0,ban=0;uint32_t paircov=0;int sz=0;array<uint8_t,8> deg{};};
struct Search{
 int a,b,F,E,cv,ev,fv,ov,fo,goal,missgoal;uint32_t L;U64 good,bad,ug[70],ub[70];array<int,8> ld{},maxOut{},maxInner{};U128 allQ=((U128)1<<70)-1;
 uint64_t onodes=0,oleaves=0,inodes=0,witnesses=0,graphs=0;bool found=false;int max_nodes=0;bool aborted=false;
 Search(int a_,int b_):a(a_),b(b_),F(a+4*b-84),E(6*a+b-126){}
 bool setup(uint32_t graph,int center){L=graph;cv=center;ev=__builtin_popcount(L);fv=3*cv-(28-ev);ov=b-cv;fo=F-fv;if(fv<0||fo<0||ov<0)return false;good=bad=0;ld.fill(0);for(int x=0;x<8;x++)for(int y=x+1;y<8;y++)if(edge(L,x,y))ld[x]++,ld[y]++;
 for(int t=0;t<56;t++)if(D.tp[t]&L)good|=1ull<<t;else bad|=1ull<<t;
 goal=4*ov-fo;missgoal=pc(good)-goal;if(goal<0||missgoal<0)return false;
 int minInSum=0;for(int y=0;y<8;y++){int mn=(8-ld[y])/2;minInSum+=mn;maxOut[y]=cv-mn;if(maxOut[y]<0)return false;}
 if(minInSum>3*cv||accumulate(maxOut.begin(),maxOut.end(),0)<4*ov)return false;
 for(int q=0;q<70;q++){ug[q]=D.uf[q]&good;ub[q]=D.uf[q]&bad;}
 return true;}
 bool addOuter(Outer &s,int q){
 U128 todo=bit128(q);
 while(todo){int j=lsb128(todo);todo&=todo-1;U128 bj=bit128(j);if(s.sel&bj)continue;if(s.ban&bj)return false;
  U64 ng=ug[j]&~s.cov,nb=ub[j]&~s.mand;int add=4-pc(ng);if((ug[j]&s.miss)||s.sz>=ov||s.cost+add>fo||pc(s.cov|ng)>goal)return false;
  for(int x=0;x<8;x++)if(D.qm[j]>>x&1){if(++s.deg[x]>maxOut[x])return false;}
  U64 repeated=D.uf[j]&~ng;for(U64 z=repeated;z;z&=z-1){int t=lsb(z);for(int x=0;x<8;x++)if(D.tm[t]>>x&1)s.f[x]++;}
  s.sel|=bj;s.sz++;s.cost+=add;s.cov|=ng;s.mand|=nb;
  if(pc(s.mand)>cv)return false;
  U64 all=s.cov|s.mand;U128 cand=0;for(U64 z=ng|nb;z;z&=z-1)cand|=D.contain[lsb(z)];cand&=~s.sel;
  for(;cand;cand&=cand-1){int k=lsb128(cand);if(!(D.uf[k]&~all))todo|=bit128(k);}
 }
 return true;}
 bool feasibleOuter(const Outer&s,int q)const{if((s.sel|s.ban)&bit128(q))return false;if(ug[q]&s.miss)return false;int add=4-pc(ug[q]&~s.cov);if(s.cost+add>fo||pc(s.cov|ug[q])>goal||pc(s.mand|ub[q])>cv)return false;for(int x=0;x<8;x++)if((D.qm[q]>>x&1)&&s.deg[x]>=maxOut[x])return false;return true;}
 bool addInner(Inner &s,int t,const Outer&o){U64 bt=1ull<<t;if(s.chosen&bt)return true;if((s.ban&bt)||!(bad&bt)||s.sz>=cv)return false;for(int x=0;x<8;x++)if((D.tm[t]>>x&1)&&++s.deg[x]>maxInner[x])return false;s.chosen|=bt;s.sz++;s.paircov|=D.tp[t];U64 all=o.cov|s.chosen;for(U128 z=D.contain[t]&~o.sel;z;z&=z-1){int q=lsb128(z);if(!(D.uf[q]&~all))return false;}return true;}
 bool feasibleInner(const Inner&s,int t,const Outer&o)const{U64 bt=1ull<<t;if((s.chosen|s.ban)&bt)return false;for(int x=0;x<8;x++)if((D.tm[t]>>x&1)&&s.deg[x]>=maxInner[x])return false;U64 all=o.cov|s.chosen|bt;for(U128 z=D.contain[t]&~o.sel;z;z&=z-1){int q=lsb128(z);if(!(D.uf[q]&~all))return false;}return true;}
 void report(const Inner&s,const Outer&o){
  // Reconstruct original A,B and verify both closure directions explicitly.
  vector<int> A,B;for(int t=0;t<56;t++){if(!(D.tp[t]&L)&&!(s.chosen>>t&1))assert(!(o.cov>>t&1));if(!((o.cov|s.chosen)>>t&1))A.push_back(D.tm[t]);if(s.chosen>>t&1)B.push_back(D.tm[t]|256);}
  for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)if(edge(L,i,j))A.push_back((1<<i)|(1<<j)|256);
  for(int q=0;q<70;q++)if(o.sel&bit128(q))B.push_back(D.qm[q]);
  if((int)A.size()!=a||(int)B.size()!=b)abort();
  for(int m=0;m<512;m++){int k=__builtin_popcount((unsigned)m);if(k==3){bool z=find(A.begin(),A.end(),m)!=A.end();bool cov=false;for(int u:B)cov|=(u&m)==m;if(z==cov)abort();}if(k==4){bool z=find(B.begin(),B.end(),m)!=B.end();bool cov=false;for(int t:A)cov|=(m&t)==t;if(z==cov)abort();}}
  printf("WITNESS a=%d b=%d center=%d L=%u Fv=%d\n",a,b,cv,L,fv);for(int x:A){for(int i=0;i<9;i++)if(x>>i&1)printf("%d",i);printf(" ");}printf("\n");for(int x:B){for(int i=0;i<9;i++)if(x>>i&1)printf("%d",i);printf(" ");}printf("\n");fflush(stdout);witnesses++;found=true;
 }
 void inner(Inner s,const Outer&o){if(found)return;inodes++;int need=cv-s.sz;if(need<0)return;uint32_t unc=((1u<<28)-1)&~L&~s.paircov;if(__builtin_popcount(unc)>3*need)return;
  if(!need){if(!unc)report(s,o);return;}
  U64 avail=bad&~(s.chosen|s.ban);U64 feas=0;for(U64 z=avail;z;z&=z-1){int t=lsb(z);if(feasibleInner(s,t,o))feas|=1ull<<t;}
  if(pc(feas)<need)return;
  // every still-uncovered pair must have a feasible triangle
  U64 opts=0;int best=100;for(uint32_t z=unc;z;z&=z-1){int p=__builtin_ctz(z);U64 q=feas&D.pairtri[p];int k=pc(q);if(!k)return;if(k<best){best=k;opts=q;}}
  if(!unc){ // choose remaining distinct triangles in increasing order
   opts=feas;
  }
  for(U64 z=opts;z&&!found;z&=z-1){int t=lsb(z);Inner x=s;if(addInner(x,t,o))inner(x,o);s.ban|=1ull<<t;}
 }
 void outerLeaf(const Outer&o){oleaves++;if(pc(o.cov)!=goal||o.cost!=fo||o.sz!=ov)abort();
  int minsum=0,maxsum=0;for(int y=0;y<8;y++){
   int mn=(8-ld[y])/2;
   // E_y=49+a-14*outdeg-4*innerdeg+5*deg_L+5*outside_excess_y.
   int rhs=49+a-14*o.deg[y]+5*ld[y]+5*o.f[y];if(rhs<0)return;
   int mx=min(cv-o.deg[y],rhs/4);if(mx<mn)return;maxInner[y]=mx;minsum+=mn;maxsum+=mx;
  }if(minsum>3*cv||maxsum<3*cv)return;
  Inner s;for(U64 z=o.mand;z;z&=z-1)if(!addInner(s,lsb(z),o))return;inner(s,o);
 }
 void outer(Outer s){if(found||aborted)return;onodes++;if(max_nodes&&onodes>(uint64_t)max_nodes){aborted=true;return;}int cov=pc(s.cov),miss=pc(s.miss),need=ov-s.sz;if(cov>goal||miss>missgoal||need<0||goal-cov>4*need||s.cost>fo)return;
  if(!need){if(cov==goal&&s.cost==fo)outerLeaf(s);return;}
  U128 feas=0;U64 unionGood=0;for(int q=0;q<70;q++)if(feasibleOuter(s,q)){feas|=bit128(q);unionGood|=ug[q];}
  int fcount=pc((U64)feas)+pc((U64)(feas>>64));if(fcount<need||pc(s.cov|unionGood)<goal)return;
  // All triples no longer coverable must be missed; monotonic feasibility makes this safe.
  U64 un=good&~(s.cov|s.miss),forcedMiss=un&~unionGood;
  if(forcedMiss){s.miss|=forcedMiss;if(pc(s.miss)>missgoal)return;for(U64 z=forcedMiss;z;z&=z-1)s.ban|=D.contain[lsb(z)];un&=~forcedMiss;}
  if(cov==goal){ // no remaining good triple can be covered; enumerate zero-new-good blocks
   for(U128 z=feas;z&&!found&&!aborted;z&=z-1){int q=lsb128(z);Outer x=s;if(addOuter(x,q))outer(x);s.ban|=bit128(q);}return;
  }
  if(!un)return;
  U128 opts=0;int best=100,pivot=-1;for(U64 z=un;z;z&=z-1){int t=lsb(z);U128 q=feas&D.contain[t];int k=pc((U64)q)+pc((U64)(q>>64));if(k<best){best=k;opts=q;pivot=t;if(k==1)break;}}
  if(pivot<0)abort();
  // Option: pivot remains an A-triple outside center (uncovered).
  if(pc(s.miss)<missgoal){Outer x=s;x.miss|=1ull<<pivot;x.ban|=D.contain[pivot];outer(x);}
  // Or the first selected available block covering pivot is q.
  for(U128 z=opts;z&&!found&&!aborted;z&=z-1){int q=lsb128(z);Outer x=s;if(addOuter(x,q))outer(x);s.ban|=bit128(q);}
 }
 void run(uint32_t g,int center){if(!setup(g,center))return;graphs++;Outer s;for(int q=0;q<70;q++)if(pc(ub[q])>fo)s.ban|=bit128(q);outer(s);}
};
int main(int argc,char**argv){
 if(argc==2&&string(argv[1])=="gen"){auto v=graph_reps();for(auto g:v)printf("%u\n",g);return 0;}
 if(argc<7){fprintf(stderr,"usage: %s a b center start end graphs-file [node-limit]\n",argv[0]);return 2;}
 int a=atoi(argv[1]),b=atoi(argv[2]),center=atoi(argv[3]),start=atoi(argv[4]),end=atoi(argv[5]);ifstream f(argv[6]);vector<uint32_t>v;uint32_t g;while(f>>g)v.push_back(g);assert(v.size()==12346);Search s(a,b);if(argc>7)s.max_nodes=atoi(argv[7]);auto t=chrono::steady_clock::now();for(int i=start;i<min(end,(int)v.size())&&!s.found&&!s.aborted;i++){s.run(v[i],center);if((i-start)%100==99)fprintf(stderr,"a=%d b=%d cv=%d through=%d graphs=%llu onodes=%llu leaves=%llu inodes=%llu elapsed=%.3f\n",a,b,center,i+1,(unsigned long long)s.graphs,(unsigned long long)s.onodes,(unsigned long long)s.oleaves,(unsigned long long)s.inodes,chrono::duration<double>(chrono::steady_clock::now()-t).count());}
 printf("DONE a=%d b=%d cv=%d range=%d:%d graphs=%llu outer_nodes=%llu outer_leaves=%llu inner_nodes=%llu witness=%llu aborted=%d time=%.3f\n",a,b,center,start,end,(unsigned long long)s.graphs,(unsigned long long)s.onodes,(unsigned long long)s.oleaves,(unsigned long long)s.inodes,(unsigned long long)s.witnesses,s.aborted,chrono::duration<double>(chrono::steady_clock::now()-t).count());return s.aborted?3:0;
}
