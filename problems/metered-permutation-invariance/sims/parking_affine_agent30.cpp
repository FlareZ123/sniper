// A30: row-affine directed grid and read-only full-rate pass for A124's
// chronology-conditioned insertion-closed exact common-completion board.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <map>
#include <deque>
#include <random>
#include <limits>
#include <numeric>
#include <tuple>
#include <vector>
#include <omp.h>
#include <climits>
#include <chrono>
using namespace std;
using V=uint16_t;using C=uint64_t;using I=int64_t;
constexpr int J=19,CAP=(1<<28)-1,MAXCODE=65534;
constexpr int32_t INF=INT32_MAX;
int n,t,L,G,K,O,sgn,H,B,QLOW,CHRONO;bool needrate;int divi;uint64_t magic,offset;
// Exact affine lattice on one spatial/chronological row. lo is the actual
// minimum of the signed integer raw scores after division. step is chosen
// from the actual width. Every decoded score <= its raw score, both signs.
struct Meta{int32_t lo=0,hi=0;uint32_t step=1;};
struct Layer{vector<V> v;vector<Meta> m;};
inline I decode(const V* v,const Meta& m,int a){assert(v[a]<=MAXCODE);return I(m.lo)+I(m.step)*v[a];}
void encode_row(const int32_t* raw,int P,V* out,Meta& m){
 assert(P>0);int lo=raw[0],hi=raw[0];for(int a=1;a<P;a++){lo=min(lo,raw[a]);hi=max(hi,raw[a]);}
 assert(lo>=-CAP&&hi<=CAP&&(sgn>0?lo>0:hi<0));
 unsigned w=unsigned(hi-lo);m.lo=lo;m.step=max(1u,(w+MAXCODE-1)/MAXCODE);m.hi=lo+int(m.step*(w/m.step));
 if(m.step==1){for(int a=0;a<P;a++)out[a]=V(raw[a]-lo);}
 else {for(int a=0;a<P;a++)out[a]=V(unsigned(raw[a]-lo)/m.step);}
 assert(m.hi<=hi&&m.hi>=m.lo);
}
int pc(unsigned m){return __builtin_popcount(m);}int largest(unsigned m){assert(m);return 31-__builtin_clz(m);}
int threshold(int b,int k,int j){return j<k?b:min(b,O);}
unsigned hidden(int b,int k,int j,unsigned U){return U&~((1u<<threshold(b,k,j))-1);}
vector<C> pats[J][J];bool ready[J][J];
const vector<C>& patterns(int b,int k){if(ready[b][k])return pats[b][k];ready[b][k]=true;auto &v=pats[b][k];
 function<void(int,unsigned,C)> rec=[&](int j,unsigned U,C c){if(!U){v.push_back(c);return;}unsigned Q=hidden(b,k,j,U);for(unsigned A=U^Q;A;A&=A-1){int a=__builtin_ctz(A);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}if(Q){int a=largest(Q);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}};
 rec(0,(1u<<b)-1,0);sort(v.begin(),v.end());assert(adjacent_find(v.begin(),v.end())==v.end());return v;}
C canon(int b,int k,const int*q){unsigned U=(1u<<b)-1;C c=0;for(int j=0;j<b;j++){int a=q[j];if(a>=threshold(b,k,j)){unsigned Q=hidden(b,k,j,U);assert(Q);a=largest(Q);}assert(U>>a&1);c|=C(a)<<(4*j);U^=1u<<a;}return c;}
int rankcode(int b,int k,const int*q){C c=canon(b,k,q);auto&v=patterns(b,k);auto i=lower_bound(v.begin(),v.end(),c);assert(i!=v.end()&&*i==c);return i-v.begin();}
struct Pair{uint32_t newest,oldest;};map<tuple<int,int,int>,vector<Pair>> maps[J];
const Pair* getmap(int b,int k,int l,int h){assert(l-(h<l)<=k);auto &v=maps[b][{k,l,h}];if(v.empty()){auto&p=patterns(b,k);v.resize(p.size());for(size_t a=0;a<p.size();a++){int q[J],qq[J];for(int j=0;j<b;j++)q[j]=(p[a]>>(4*j))&15;
 for(int j=0;j<=b;j++) {qq[j]=j==h?b:q[j-(j>h)];}
 v[a].newest=rankcode(b+1,l,qq);
 for(int j=0;j<=b;j++) {qq[j]=j==h?0:q[j-(j>h)]+1;}
 v[a].oldest=rankcode(b+1,l,qq);
 }}return v.data();}
struct Row{int m,nh,gaps[J],target[J],rank[J];};
struct Plan{vector<uint8_t> k;vector<uint32_t> off;size_t cells=0;};
vector<Row> rows[J];vector<int> mrank;vector<Plan> plans[J];vector<Layer> layers[J];
const Pair* mp[J][J][J][J]{};vector<uint32_t> hm[J][J][J];
unsigned rot(unsigned S){return ((S<<1)&((1u<<t)-1))|(S>>(t-1));}
bool feasible(int p,int S){int b=pc(S);return b<=L&&p-b<=G;}
int demand(int p,int S,int m){int b=pc(m);bool extra=p==t&&B>0&&pc(m&((1u<<B)-1))>=K+1&&(m&((1u<<QLOW)-1))==((1u<<QLOW)-1)&&(S&((1u<<CHRONO)-1))==((1u<<CHRONO)-1);return min(b,K+extra);}
void prepare(){assert(G>=0&&n>t);mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++)r.target[j]=mrank[r.target[j]];
 size_t all=0,full=0,metas=0;for(int p=t;p>=0;p--){plans[p].resize(1u<<p);layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(feasible(p,S)){int b=pc(S),h=p-b;auto &P=plans[p][S];P.k.resize(rows[b].size());P.off.resize(rows[b].size()+1);
  for(size_t i=0;i<rows[b].size();i++){const auto&r=rows[b][i];int k=demand(p,S,r.m);
   if(p<t){if(h<G){k=max(k,int(plans[p+1][S].k[i]));if(p==t-1)k=max(k,int(plans[t][rot(S)].k[i]));}
    for(int j=0;j<r.nh;j++){int T=S|(1u<<p),a=r.target[j],rank=r.rank[j];int l=plans[p+1][T].k[a];k=max(k,l-(rank<l));if(p==t-1){l=plans[t][rot(T)].k[a];k=max(k,l-(rank<l));}}
   }
   assert(k>=min(b,K)&&k<=min(b,K+1));P.k[i]=k;P.off[i]=P.cells;P.cells+=patterns(b,k).size();assert(P.cells<INT32_MAX);
  }P.off.back()=P.cells;auto &v=layers[p][S];v.v.assign(P.cells,0);v.m.assign(rows[b].size(),Meta{sgn*CAP,sgn*CAP,1});all+=P.cells;metas+=v.m.size();if(p==t)full+=P.cells;
 }}
 for(int b=0;b<=min(t,L);b++)for(int k=min(b,K);k<=min(b,K+1);k++){
  const auto&v=patterns(b,k);for(int l=min(b,K);l<k;l++){auto &a=hm[b][k][l];a.resize(v.size());for(size_t i=0;i<v.size();i++){int q[J];for(int j=0;j<b;j++)q[j]=(v[i]>>(4*j))&15;a[i]=rankcode(b,l,q);}}
  if(b<t&&b<L)for(int l=min(b+1,K);l<=min(b+1,K+1);l++)for(int r=0;r<=b;r++)if(l-(r<l)<=k)mp[b][k][l][r]=getmap(b,k,l,r);
 }
 printf("n=%d t=%d L=%d K=%d old=%d count=1 sign=%d cap=%d full=%zu total=%zu B=%d QLOW=%d CHRONO=%d meta=%zu\n",n,t,L,K,O,sgn,CAP,full,all,B,QLOW,CHRONO,metas);fflush(stdout);
}
void setdiv(int d){divi=d;offset=uint64_t(CAP)*d;magic=d>1?UINT64_MAX/d+1:0;assert(2*(__uint128_t)CAP*d*d<(__uint128_t(1)<<64));}
inline int32_t down(I z){I zz=z+I(offset);assert(zz>=0);uint64_t q=divi>1?uint64_t((__uint128_t(zz)*magic)>>64):zz;I r=I(q)-CAP;assert(-CAP<=r&&r<=CAP);return int32_t(r);}
inline I rmin(int h,I slope){assert(0<=h&&h<=G);return h==G?G*slope:h*min(I(0),slope);}
struct Rate{I a=0,b=1;bool have=false;void add(I x,I y){x*=sgn;y*=sgn;assert(x>0&&y>0);if(!have||(sgn>0?__int128(x)*b<__int128(a)*y:__int128(x)*b>__int128(a)*y)){a=x;b=y;have=true;}}
 void merge(const Rate&r){if(r.have&&(!have||(sgn>0?__int128(r.a)*b<__int128(a)*r.b:__int128(r.a)*b>__int128(a)*r.b)))*this=r;}};
struct Scratch{vector<int32_t> f,l,c;};
void encode_layer(const vector<int32_t>& raw,const Plan& plan,Layer& layer){assert(raw.size()==plan.cells);layer.v.resize(plan.cells);layer.m.resize(plan.k.size());for(size_t i=0;i<plan.k.size();i++)encode_row(raw.data()+plan.off[i],plan.off[i+1]-plan.off[i],layer.v.data()+plan.off[i],layer.m[i]);}
// CheckRate=true: no writes to the layers or to their metadata. All old
// full denominators therefore remain available in the original mask layout.
// CheckRate=false: a pair of full successor fibers is exclusively owned by
// this job, and replaced only after their last read.
template<bool CheckRate> void job(int p,int S,Scratch &scratch,Rate &rr){int b=pc(S),h=p-b,T=S|(1u<<p);auto&cur=layers[p][S];auto&far=layers[p+1][S];auto&low=layers[p+1][T];auto&src=plans[p][S];auto&newf=plans[p+1][S];auto&newl=plans[p+1][T];bool full=p==t-1;
 const Plan *oldf=nullptr,*oldl=nullptr;const Layer *pf=nullptr,*pl=nullptr;
 if(full){oldf=&plans[t][rot(S)];oldl=&plans[t][rot(T)];if constexpr(CheckRate){pf=&layers[t][rot(S)];pl=&layers[t][rot(T)];}else{scratch.f.assign(oldf->cells,INF);if(b<L)scratch.l.assign(oldl->cells,INF);}}
 for(size_t i=0;i<rows[b].size();i++){const auto&r=rows[b][i];int k=r.nh,detail=src.k[i],P=src.off[i+1]-src.off[i];const V*in[J];const Meta*im[J];int32_t*out[J];const V*old[J];const Meta*ometa[J];const Pair* nm[J];const Pair* om[J];
  const V*fin=nullptr;const Meta*fm=nullptr;int32_t*fout=nullptr;const V*fold=nullptr;const Meta*fom=nullptr;const uint32_t*fnmap=nullptr,*fomap=nullptr;
  if(h<G){int l=newf.k[i];assert(l<=detail);fin=far.v.data()+newf.off[i];fm=&far.m[i];if(l<detail)fnmap=hm[b][detail][l].data();if(full){l=oldf->k[i];assert(l<=detail);if constexpr(CheckRate){fold=pf->v.data()+oldf->off[i];fom=&pf->m[i];}else fout=scratch.f.data()+oldf->off[i];if(l<detail)fomap=hm[b][detail][l].data();}}
  for(int j=0;j<k;j++){int target=r.target[j],l=newl.k[target];in[j]=low.v.data()+newl.off[target];im[j]=&low.m[target];nm[j]=mp[b][detail][l][r.rank[j]];assert(nm[j]);if(full){l=oldl->k[target];if constexpr(CheckRate){old[j]=pl->v.data()+oldl->off[target];ometa[j]=&pl->m[target];}else out[j]=scratch.l.data()+oldl->off[target];om[j]=mp[b][detail][l][r.rank[j]];assert(om[j]);}}
  if constexpr(!CheckRate)scratch.c.resize(P);
  for(int a=0;a<P;a++){I f=h<G?decode(fin,*fm,fnmap?fnmap[a]:a):0,z=G*f,w[J+1];w[0]=0;for(int j=0;j<k;j++){I v=decode(in[j],*im[j],nm[j][a].newest);w[j+1]=v;z+=r.gaps[j]*v;}I slope=w[k]-f,base=z+rmin(h,slope);
   if constexpr(!CheckRate)scratch.c[a]=down(base);
   if(full){if(h<G){I val=z+rmin(h+1,slope);int q=fomap?fomap[a]:a;if constexpr(CheckRate)rr.add(val,decode(fold,*fom,q));else fout[q]=min(fout[q],down(val));}
    for(int j=0;j<k;j++){I d=w[j]-w[j+1],vv=(j+1<k?base:z+rmin(h,slope+d))+r.gaps[j]*d;int q=om[j][a].oldest;if constexpr(CheckRate)rr.add(vv,decode(old[j],*ometa[j],q));else out[j][q]=min(out[j][q],down(vv));}}
  }
  if constexpr(!CheckRate)encode_row(scratch.c.data(),P,cur.v.data()+src.off[i],cur.m[i]);
 }
 if constexpr(!CheckRate)if(full){encode_layer(scratch.f,*oldf,far);if(b<L)encode_layer(scratch.l,*oldl,low);}
}
Rate rate(){Rate all;int p=t-1;
#pragma omp parallel
 {Scratch scratch;Rate rr;
#pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++)if(feasible(p,S))job<true>(p,S,scratch,rr);
#pragma omp critical
 all.merge(rr);}
 assert(all.have);return all;
}
void step(){for(int p=0;p<t;p++){
#pragma omp parallel
 {Scratch scratch;Rate rr;
#pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++)if(feasible(p,S))job<false>(p,S,scratch,rr);}}
 vector<Layer> rotated(1u<<t);for(unsigned S=0;S<(1u<<t);S++)swap(rotated[rot(S)],layers[t][S]);layers[t].swap(rotated);
}
pair<int,int> extrema(){int mn=CAP+1,mx=-CAP-1;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(const Meta &m:layers[p][S].m){mn=min(mn,m.lo);mx=max(mx,m.hi);}
 return {mn,mx};}
int main(int argc,char**argv){assert(argc==8||argc==11);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);sgn=atoi(argv[6]);H=atoi(argv[7]);B=argc==11?atoi(argv[8]):0;QLOW=argc==11?atoi(argv[9]):0;CHRONO=argc==11?atoi(argv[10]):0;assert(0<=QLOW&&QLOW<=B&&B<=L&&0<=CHRONO&&CHRONO<=t);G=n-L;assert(t>=1&&t<=12&&L>=1&&L<=18&&G>=0&&n>t&&0<=K&&K<=t&&0<=O&&O<=t&&H>=0&&abs(sgn)==1);prepare();puts("# mode fullonly=1 affine-row=1");Rate rr;auto start=chrono::steady_clock::now();
 for(int h=0;h<=H;h++){auto [mn,mx]=extrema();assert(mn>=-CAP&&mx<=CAP&&(sgn>0?mn>0:mx<0));printf("h %d div %d min %d max %d empty %lld rate %lld/%lld approx %.12f sec %.3f\n",h,h?divi:0,mn,mx,(long long)decode(layers[0][0].v.data(),layers[0][0].m[0],0),(long long)rr.a,(long long)rr.b,double(rr.a)/rr.b,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);if(h==H)break;needrate=h>=15&&(h%5==0||h==H-1);if(needrate)rr=rate();else rr=Rate{};setdiv(max(I(1),(n*I(max(abs(mn),abs(mx)))+CAP-1)/CAP));step();}return 0;}
