// Agent28, from A118 exact raw-ratio Ferrers (blob 9fd2e63d806cbec75b99d7bc1c22d844c184ba30).
// Full-only Collatz witness, layer-specific scaling, descending mask batches.
// Keep old fibers only until their rate owner has consumed them. All row reads
// in a batch precede its swaps. No full chronological snapshot.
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
int n,t,L,G,K0,B,K1,sgn,A,D,H; vector<int> board,young; int divi,offset; uint64_t magic;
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
inline V down(int z){int v=z+offset;assert(v>=0);uint32_t q=(uint64_t(v)*magic)>>32;int r=int(q)-CAP;assert(-CAP<=r&&r<=CAP);return r;}
void setdiv(int d){divi=d;offset=CAP*d;magic=((UINT64_C(1)<<32)+d-1)/d;assert(2ull*CAP*d*d<(1ull<<32));}
inline int runmin(int h,int slope){return h==G?h*slope:h*min(0,slope);} // saturated tail has exactly G leading occupied sites
vector<vector<V>> retained,staged; bool checkrate=false;
int ld[J],batch=32;
size_t live_old=0,peak_extra=0,max_retained=0,hidden_cells=0,full_cells=0;
int64_t minslack=INT64_MAX; int rn=0,rd=1;
const vector<V>& old_at(unsigned I){return retained[I].empty()?layers[t][I]:retained[I];}
struct Scratch {vector<V> f,l; int64_t slack=INT64_MAX; int rn=sgn>0?INT32_MAX:0,rd=1;};
inline void test(Scratch& s,int row,V old){int64_t v=int64_t(D)*row-int64_t(A)*old; s.slack=min(s.slack,v);
 int a=abs(row),b=abs(old);assert(b>0&&sgn*old>0&&sgn*row>0);
 if(sgn*(int64_t(a)*s.rd-int64_t(b)*s.rn)<0){s.rn=a;s.rd=b;}
}
void job(int p,int S,Scratch &scratch){int b=pc(S),h=p-b;auto&cur=layers[p][S];auto&far=layers[p+1][S];const V* low=b<L?layers[p+1][S|(1u<<p)].data():nullptr;bool full=p==t-1;
 V* of=nullptr,*ol=nullptr;
 if(full){if(h<G){scratch.f.resize(far.size());of=scratch.f.data();}if(b<L){auto&old=layers[t][S|(1u<<p)];scratch.l.resize(old.size());fill(scratch.l.begin(),scratch.l.end(),SENT);ol=scratch.l.data();}}
 for(const auto&r:rows[b]){int k=r.nh;const V*in[J];V*out[J];for(int j=0;j<k;j++){int off=rows[b+1][r.target[j]].off;in[j]=low+off;if(full)out[j]=ol+off;}
  for(int a=0;a<r.P;a++){int idx=r.off+a,f=h<G?far[idx]:0,z=G*f,w[J+1];w[0]=0;for(int j=0;j<k;j++){int v=in[j][r.mp[j][a].newest];w[j+1]=v;z+=r.gaps[j]*v;}int slope=w[k]-f,base=z+runmin(h,slope);cur[idx]=down(base);
   if(full){if(of){int val=z+runmin(h+1,slope);if(checkrate)test(scratch,val,old_at(S<<1)[idx]);of[idx]=down(val);}for(int j=0;j<k;j++){int d=w[j]-w[j+1],val=(j+1<k?base:z+runmin(h,slope+d))+r.gaps[j]*d;uint32_t jold=r.mp[j][a].oldest;if(checkrate)test(scratch,val,old_at((S<<1)|1)[rows[b+1][r.target[j]].off+jold]);V &v=out[j][jold];V q=down(val);if(q<v)v=q;}}
  }
 }
 if(full){if(of){assert(staged[S].empty());staged[S].swap(scratch.f);}if(b<L){unsigned I=S|(1u<<p);assert(staged[I].empty());staged[I].swap(scratch.l);}}
}
void step(){
 minslack=INT64_MAX;rn=sgn>0?INT32_MAX:0;rd=1;
 live_old=peak_extra=max_retained=0;
 const int half=1<<(t-1),lim=1<<t;
 retained.clear();retained.resize(lim);staged.clear();staged.resize(lim);
 full_cells=hidden_cells=0;
 for(int I=0;I<lim;I++){full_cells+=layers[t][I].size();if(I<half)hidden_cells+=layers[t][I].size();}
 // Increasing partial length is synchronous: p+1 is still old.
 for(int p=0;p<t-1;p++){
  setdiv(ld[p]);
#pragma omp parallel
  {Scratch scratch;
#pragma omp for schedule(dynamic,1)
   for(int S=0;S<(1<<p);S++)if(pc(S)<=L&&p-pc(S)<=G)job(p,S,scratch);
  }
 }
 // The full and t-1 layers consume exactly the same old full values.
 assert(ld[t-1]==ld[t]);setdiv(ld[t]);int p=t-1;
 for(int hi=half;hi>0;){
  int lo=max(0,hi-batch);
  // Read only: all old arrays accessed during this batch stay fixed.
#pragma omp parallel
  {Scratch scratch;
#pragma omp for schedule(dynamic,1)
   for(int S=lo;S<hi;S++)if(pc(S)<=L&&p-pc(S)<=G)job(p,S,scratch);
#pragma omp critical
   if(checkrate){minslack=min(minslack,scratch.slack);if(sgn*(int64_t(scratch.rn)*rd-int64_t(rn)*scratch.rd)<0){rn=scratch.rn;rd=scratch.rd;}}
  }
  size_t pending=0;
  for(int S=lo;S<hi;S++)pending+=staged[S].size()+staged[S|half].size();
  peak_extra=max(peak_extra,live_old+pending);
  // Every old predecessor whose rate-owner is in this batch is now dead.
  for(int S=lo;S<hi;S++)for(unsigned I:{unsigned(S<<1),unsigned((S<<1)|1)}){
   live_old-=retained[I].size();vector<V>().swap(retained[I]);
  }
  // Each input fiber belongs to exactly one consuming job.
  // If its rate-owner I>>1 is still to come, move the old fiber into
  // retained[I]; otherwise release it. Descending order means that only
  // newest-hidden fibers can survive across batches.
  for(int S=lo;S<hi;S++)for(unsigned I:{unsigned(S),unsigned(S|half)}){
   if(staged[I].empty()){assert(layers[t][I].empty());continue;}
   assert(staged[I].size()==layers[t][I].size());
   layers[t][I].swap(staged[I]); // staged now owns the old array
   if(checkrate&&int(I>>1)<lo){
    assert(I<unsigned(half)&&retained[I].empty());
    retained[I].swap(staged[I]);live_old+=retained[I].size();
   }
   vector<V>().swap(staged[I]);
  }
  max_retained=max(max_retained,live_old);assert(live_old<=hidden_cells);
  hi=lo;
 }
 assert(live_old==0);
 vector<vector<V>> rotated(lim);
 for(unsigned S=0;S<unsigned(lim);S++){unsigned dest=((S<<1)&(lim-1))|(S>>(t-1));rotated[dest].swap(layers[t][S]);}
 layers[t].swap(rotated);if(checkrate)assert(minslack!=INT64_MAX&&rd>0&&rn>0);
}
int floorDiv(int64_t x,int64_t d){return x/d-(x<0&&x%d);}
void init(){int scale=1;size_t total=0,full=0;for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++){int b=pc(S);auto&v=layers[p][S];if(v.empty())continue;total+=v.size();if(p==t)full+=v.size();for(auto&r:rows[b]){int R=r.R;if(R==L&&sgn>0)R+=p-b; // hidden tail min sign; R=L requires all L occupied
 int f=CAP*sgn;assert(abs(f)<=CAP);fill(v.begin()+r.off,v.begin()+r.off+r.P,V(f));}}
 printf("n=%d t=%d L=%d K=%d B=%d K1=%d board=",n,t,L,K0,B,K1);for(int a:board)printf("%d,",a);printf(" young=");for(int a:young)printf("%d,",a);printf(" count=1 layerwise=1 sign=%d A=%d D=%d cap=%d full=%zu total=%zu batch=%d\n",sgn,A,D,CAP,full,total,batch);fflush(stdout);}
#ifdef ORACLE
void dump(){for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++)for(auto x:layers[p][S])printf("%d ",x);puts("");}
#endif
int main(int argc,char**argv){assert(argc==13||argc==14);if(argc==14)batch=atoi(argv[13]);assert(batch>=1);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K0=atoi(argv[4]);B=atoi(argv[5]);K1=atoi(argv[6]);stringstream ss(argv[7]);string part;while(getline(ss,part,',')){int x=stoi(part);assert(x>=0&&x<=t&& (board.empty()||x<=board.back()));board.push_back(x);}stringstream ys(argv[8]);while(getline(ys,part,',')){int x=stoi(part);assert(x>=0&&x<=t&&(young.empty()||x<=young.back()));young.push_back(x);}sgn=atoi(argv[9]);A=atoi(argv[10]);D=atoi(argv[11]);H=atoi(argv[12]);G=n-L;assert(t>=1&&t<=12&&L>=1&&L<=18&&G>=0&&t<n&&K0>=0&&K0<=t&&B>=0&&B<=L&&K1>=0&&K1<=t&&abs(sgn)==1&&A>=0&&D>0&&!board.empty()&&!young.empty());prepare();init();
#ifdef ORACLE
 dump();uint64_t rng=17;for(int p=0;p<=t;p++)for(auto &v:layers[p])for(auto &x:v){rng=rng*48271%2147483647;x=sgn*(1+int(rng%CAP));}dump();for(int p=0;p<=t;p++)ld[p]=n+((p<t-1?p:t)%2);checkrate=true;step();dump();printf("slack %lld rate %d %d peak %zu keep %zu hidden %zu full %zu\n",(long long)minslack,rn,rd,peak_extra,max_retained,hidden_cells,full_cells);return 0;
#endif
 int witness=-1;
 for(int h=0;h<=H;h++){
  int pmn[J],pmx[J],mn=SENT,mx=-SENT;
  for(int p=0;p<=t;p++){
   int a=SENT,b=-SENT;
#pragma omp parallel for reduction(min:a) reduction(max:b) schedule(dynamic,1)
   for(int S=0;S<(1<<p);S++)for(V x:layers[p][S]){a=min(a,int(x));b=max(b,int(x));}
   assert(a>=-CAP&&b<=CAP&&(sgn>0?a>0:b<0));pmn[p]=a;pmx[p]=b;mn=min(mn,a);mx=max(mx,b);
  }
  printf("%d %d %d %d",h,mn,mx,layers[0][0][0]);for(int p=0;p<=t;p++)printf(" %d",h?ld[p]:0);
  printf(" %lld %d %d %zu %zu %zu %zu\n",(long long)(checkrate?minslack:INT64_MIN),checkrate?rn:0,checkrate?rd:1,peak_extra,max_retained,hidden_cells,full_cells);fflush(stdout);
  if(checkrate&&minslack>=0&&witness<0)witness=h-1;
  if(h==H||(witness>=0&&h>=witness+t))break;
  checkrate=h>=23;
  for(int p=0;p<=t;p++){int j=min(t,p+1);ld[p]=max(1,(n*max(abs(pmn[j]),abs(pmx[j]))+CAP-1)/CAP);}
  step();
 }
}
