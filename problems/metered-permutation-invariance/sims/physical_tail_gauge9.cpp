// Agent 9: affine physical-tail product gauge and block growth witnesses.
// Inherits visible Ferrers indexing/disjoint streaming from rate_ferrers118.cpp,
// exact base blob 2bd19687cb5d8ad7064e112e588a4dd3842d2a32.
// Exact weighted whole-row minimum: no hidden-layout enumeration at runtime.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <tuple>
#include <vector>
#include <omp.h>
using namespace std;
using V=int16_t; using C=uint64_t;
constexpr int CAP=32760, SENT=32767, J=19;
int n,t,L,G,K0,B,K1,sgn,A,D,H,gaugeA,gaugeB,blk,wmax;
vector<int> board,young; int divi;
constexpr int QW=256;
int weight(int x){return QW+gaugeA+gaugeB*x;}
int64_t floor64(int64_t x,int64_t d){assert(d>0);return x/d-(x<0&&x%d!=0);}
using Wide=__int128_t;
Wide floorWide(Wide x,Wide d){assert(d>0);return x/d-(x<0&&x%d!=0);}
int pc(unsigned m){return __builtin_popcount(m);} int largest(unsigned m){assert(m);return 31-__builtin_clz(m);}
int threshold(int b,int k,int j){return j<k?b:min(b,board[min(j,(int)board.size()-1)]);}
int upper(int b,int j){return b-min(b,young[min(j,(int)young.size()-1)]);}
unsigned hidden(int b,int k,int j,unsigned U){int a=threshold(b,k,j),z=upper(b,j);return a<z?U&(((1u<<z)-1)^((1u<<a)-1)):0u;}
int detail(int m){int b=pc(m);return max(min(K0,b),min(b,pc(m&((1u<<B)-1))+K1));}
struct PList{vector<C> c;bool ready=false;}; PList pats[J][J];
const vector<C>& patterns(int b,int k){auto &p=pats[b][k];if(p.ready)return p.c;p.ready=true;
 function<void(int,unsigned,C)> rec=[&](int j,unsigned U,C c){if(!U){p.c.push_back(c);return;}unsigned Q=hidden(b,k,j,U);for(unsigned V=U^Q;V;V&=V-1){int a=__builtin_ctz(V);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}if(Q){int a=largest(Q);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}};
 rec(0,(1u<<b)-1,0);sort(p.c.begin(),p.c.end());assert(adjacent_find(p.c.begin(),p.c.end())==p.c.end());return p.c;}
C canon(int b,int k,const int*q){unsigned U=(1u<<b)-1;C c=0;for(int j=0;j<b;j++){int T=threshold(b,k,j),Z=upper(b,j),a=q[j];if(T<=a&&a<Z){unsigned Q=hidden(b,k,j,U);assert(Q);a=largest(Q);}assert(U>>a&1);c|=C(a)<<(4*j);U^=1u<<a;}return c;}
int rankcode(int b,int k,const int*q){C c=canon(b,k,q);auto&v=patterns(b,k);auto i=lower_bound(v.begin(),v.end(),c);assert(i!=v.end()&&*i==c);return i-v.begin();}
struct Pair {uint32_t newest,oldest;}; using Maps=map<tuple<int,int,int>,vector<Pair>>;
Maps maps[J];
const Pair* getmap(int b,int k,int l,int h){assert(l<=k+1&&(l<=k||h<l));auto [it,fresh]=maps[b].try_emplace({k,l,h});auto&v=it->second;if(fresh){auto &p=patterns(b,k);v.resize(p.size());for(size_t a=0;a<p.size();a++){int q[J],qq[J];for(int j=0;j<b;j++)q[j]=(p[a]>>(4*j))&15;
 for(int j=0;j<=b;j++)qq[j]=j==h?b:q[j-(j>h)];v[a].newest=rankcode(b+1,l,qq);
 for(int j=0;j<=b;j++)qq[j]=j==h?0:q[j-(j>h)]+1;v[a].oldest=rankcode(b+1,l,qq);
 }}return v.data();}
struct Row{int m,k,off,P,nh,R;int gaps[J],target[J],rank[J];const Pair* mp[J];};
vector<Row> rows[J];vector<int> mrank;size_t nc[J];vector<vector<V>> layers[J];
void prepare(){mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.k=detail(m);r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;else r.R=y;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;else r.R=L;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++){r.target[j]=mrank[r.target[j]];r.mp[j]=getmap(b,r.k,rows[b+1][r.target[j]].k,r.rank[j]);}
 for(int p=0;p<=t;p++){layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(p-pc(S)<=G)layers[p][S].resize(nc[pc(S)]);}}
// For h occupied hidden sites and initial run r, hidden preference weights
// sum to sum_{j=r}^{G-1} weight(j) minus gaugeB times the triangular run sum.
int64_t tri(int x){return int64_t(x)*(x+1)/2;}
int64_t sumweight(int r){return int64_t(G-r)*(QW+gaugeA)+int64_t(gaugeB)*(r+G-1)*(G-r)/2;}
int64_t tailSum(int h,int r,int f){
 if(h==G){assert(r==G);return 0;}
 assert(0<=r&&r<=h);
 int d=G-h,u=h-r,q=u/d,j=u%d;
 int64_t loss=int64_t(gaugeB)*f>=0?tri(u):int64_t(d)*tri(q)+int64_t(j)*(q+1);
 return sumweight(r)-gaugeB*loss;
}
int64_t numerator(int h,int r,int base,int last,int f){
 return int64_t(QW)*(base+int64_t(r)*last)+tailSum(h,r,f)*f;
}
// Concentrated runs: concave numerator. Balanced: convex, discrete derivative
// QW*last+f*(-weight(r)+gaugeB*ceil((h-r)/D)).
int64_t bestNumerator(int h,int lo,int hi,int base,int last,int f){
 assert(0<=lo&&lo<=hi&&hi<=h);
 if(h==G){assert(lo==h&&hi==h);return numerator(h,h,base,last,f);}
 if(int64_t(gaugeB)*f>=0)return min(numerator(h,lo,base,last,f),numerator(h,hi,base,last,f));
 const int d=G-h;
 while(lo<hi){
  int mid=lo+(hi-lo)/2;
  int64_t delta=int64_t(QW)*last+int64_t(f)*(-weight(mid)+int64_t(gaugeB)*((h-mid+d-1)/d));
  if(delta>=0)hi=mid;else lo=mid+1;
 }
 return numerator(h,lo,base,last,f);
}
void setdiv(int d){assert(d>0);divi=d;}
inline V checked(int64_t x){assert(-CAP<=x&&x<=CAP);return V(x);}
V visibleRow(int h,int base,int last,int f){
 int64_t num=bestNumerator(h,h==G?h:0,h,base,last,f);
 return checked(floor64(num,int64_t(QW)*divi));
}
// At fixed r the smallest/largest occupied tail index can simultaneously
// attain either triangular extremum (permute post-hole run lengths).
int64_t oldestPart(int h,int lo,int hi,int small,int large,int base,int last,int f){
 int64_t num=bestNumerator(h,lo,hi,base,last,f);
 int u=weight(small),v=weight(large);
 int den=num>=0?max(u,v):min(u,v);
 return floor64(num,int64_t(den)*divi);
}
V hiddenOldestRow(int h,int base,int last,int f){
 assert(1<=h&&h<=G);
 if(h==G)return checked(oldestPart(h,h,h,0,G-1,base,last,f));
 int64_t v=min(oldestPart(h,0,0,1,G-1,base,last,f),oldestPart(h,h,h,0,h-1,base,last,f));
 if(h>=2)v=min(v,oldestPart(h,1,h-1,0,G-1,base,last,f));
 return checked(v);
}
struct Scratch {vector<V> f,l;};
void job(int p,int S,Scratch &scratch){int b=pc(S),h=p-b;auto&cur=layers[p][S];auto&far=layers[p+1][S];const V* low=b<L?layers[p+1][S|(1u<<p)].data():nullptr;bool full=p==t-1;
 V* of=nullptr,*ol=nullptr;
 if(full){if(h<G){scratch.f.resize(far.size());of=scratch.f.data();}if(b<L){auto&old=layers[t][S|(1u<<p)];scratch.l.resize(old.size());fill(scratch.l.begin(),scratch.l.end(),SENT);ol=scratch.l.data();}}
 for(const auto&r:rows[b]){int k=r.nh;const V*in[J];V*out[J];for(int j=0;j<k;j++){int off=rows[b+1][r.target[j]].off;in[j]=low+off;if(full)out[j]=ol+off;}
  for(int a=0;a<r.P;a++){int idx=r.off+a,f=h<G?far[idx]:0,base=0,w[J+1];w[0]=0;for(int j=0;j<k;j++){int v=in[j][r.mp[j][a].newest];w[j+1]=v;base+=r.gaps[j]*v;}cur[idx]=visibleRow(h,base,w[k],f);
   if(full){if(of)of[idx]=hiddenOldestRow(h+1,base,w[k],f);for(int j=0;j<k;j++){int d=w[j]-w[j+1],last=w[k]+(j+1==k?d:0);V &v=out[j][r.mp[j][a].oldest];V q=visibleRow(h,base+r.gaps[j]*d,last,f);if(q<v)v=q;}}
  }
 }
 if(full){if(of)copy(scratch.f.begin(),scratch.f.end(),far.begin());if(b<L)copy(scratch.l.begin(),scratch.l.end(),layers[t][S|(1u<<p)].begin());}
}
void step(){for(int p=0;p<t;p++){
#pragma omp parallel
 {Scratch scratch;
#pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++)if(pc(S)<=L&&p-pc(S)<=G)job(p,S,scratch);}
 }
 // Each full input age mask was consumed exactly once, then overwritten by
 // its corresponding predecessor. Rotate the ownership, not the contents.
 vector<vector<V>> rotated(1u<<t);for(unsigned S=0;S<(1u<<t);S++){unsigned dest=((S<<1)&((1u<<t)-1))|(S>>(t-1));rotated[dest].swap(layers[t][S]);}layers[t].swap(rotated);
}
int floorDiv(int64_t x,int64_t d){return x/d-(x<0&&x%d);}
int initial(int h){
 vector<int> weights;for(int j=0;j<G;j++)weights.push_back(weight(j));
 sort(weights.begin(),weights.end());
 Wide num=sgn*CAP,den=1;
 for(int j=0;j<h;j++){num*=QW;den*=weights[sgn>0?G-1-j:j];}
 return int(floorWide(num,den));
}
void init(){size_t total=0,full=0;
 vector<int> initval(t+1);for(int h=0;h<=min(t,G);h++)initval[h]=initial(h);
 for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++){auto&v=layers[p][S];if(v.empty())continue;total+=v.size();if(p==t)full+=v.size();int f=initval[p-pc(S)];assert(-CAP<=f&&f<=CAP);fill(v.begin(),v.end(),V(f));}
 printf("n=%d t=%d L=%d K=%d B=%d K1=%d board=",n,t,L,K0,B,K1);for(int a:board)printf("%d,",a);printf(" young=");for(int a:young)printf("%d,",a);
 printf(" count=1 sign=%d A=%d D=%d cap=%d full=%zu total=%zu gaugeA=%d gaugeB=%d weightQ=%d block=%d\n",sgn,A,D,CAP,full,total,gaugeA,gaugeB,QW,blk);fflush(stdout);
}
#ifdef ORACLE
void dump(){for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++)for(auto x:layers[p][S])printf("%d ",x);puts("");}
#endif
int main(int argc,char**argv){assert(argc==16);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K0=atoi(argv[4]);B=atoi(argv[5]);K1=atoi(argv[6]);stringstream ss(argv[7]);string part;while(getline(ss,part,',')){int x=stoi(part);assert(x>=0&&x<=t&& (board.empty()||x<=board.back()));board.push_back(x);}stringstream ys(argv[8]);while(getline(ys,part,',')){int x=stoi(part);assert(x>=0&&x<=t&&(young.empty()||x<=young.back()));young.push_back(x);}sgn=atoi(argv[9]);A=atoi(argv[10]);D=atoi(argv[11]);H=atoi(argv[12]);gaugeA=atoi(argv[13]);gaugeB=atoi(argv[14]);blk=atoi(argv[15]);G=n-L;assert(t>=1&&t<=12&&L>=1&&L<=18&&G>=0&&t<n&&K0>=0&&K0<=t&&B>=0&&B<=L&&K1>=0&&K1<=t&&abs(sgn)==1&&A>=0&&D>0&&!board.empty()&&!young.empty());assert(n<=10000&&blk>=1&&H>=blk&&G>=0);wmax=QW;for(int j=0;j<G;j++){assert(QW<=weight(j)&&weight(j)<=1024);wmax=max(wmax,weight(j));}prepare();init();
#ifdef ORACLE
 dump();uint64_t rng=17;for(int p=0;p<=t;p++)for(auto &v:layers[p])for(auto &x:v){rng=rng*48271%2147483647;x=int(rng%(2*CAP+1))-CAP;}dump();setdiv((n*wmax+QW-1)/QW);step();dump();return 0;
#endif
 vector<vector<V>> prev[J];
 int rn=0,rd=1;
 for(int h=0;h<=H;h++){
  int mn=SENT,mx=-SENT;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
  for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(V x:layers[p][S]){mn=min(mn,int(x));mx=max(mx,int(x));}
  assert(mn>=-CAP&&mx<=CAP&&(sgn>0?mn>0:mx<0));
  bool ratio=h>=blk&&h%blk==0;
  if(ratio){rn=sgn>0?CAP:0;rd=1;
#pragma omp parallel
   {
    int a=sgn>0?CAP:0,b=1;
#pragma omp for schedule(dynamic,1)
    for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p)){
     auto &old=prev[p][S],&now=layers[p][S];assert(old.size()==now.size());
     for(size_t i=0;i<now.size();i++)if(sgn*(int64_t(abs(now[i]))*b-int64_t(abs(old[i]))*a)<0){a=abs(now[i]);b=abs(old[i]);}
    }
#pragma omp critical
    {if(sgn*(int64_t(a)*rd-int64_t(rn)*b)<0){rn=a;rd=b;}}
   }
  }else{rn=0;rd=1;}
  printf("%d %d %d %d %d %d %d\n",h,mn,mx,layers[0][0][0],h?divi:0,rn,rd);fflush(stdout);
  if(h==H)break;
  if(h%blk==0)for(int p=0;p<=t;p++)prev[p]=layers[p];
  setdiv(int(max<int64_t>(1,(int64_t(n)*wmax*max(abs(mn),abs(mx))+int64_t(QW)*CAP-1)/(int64_t(QW)*CAP))));step();
 }
}
