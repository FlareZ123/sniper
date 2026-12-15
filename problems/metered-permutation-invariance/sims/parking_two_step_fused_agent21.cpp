// Agent21: exact two-arrival common-completion transfer, one anonymous hidden tail.
// G=n-L>=t+1 permits one hidden hole using endpoint sentinel b=G.
// In-place two-bit chronological rotation; exact direct two-arrival prefix blocks.
// Additional insertion-closed demand for all occupied sites in the first CLOW positions.
// Prefix-only 16-bit directed grid with broader exponent range.
// Frozen t-2 survivors, two oldest insertions, two newest insertions; full-only raw rates.
// Quadratic coefficient construction: second vacancy set independent of oldest x.
// Signed shifted lattice follows A124; partial prefix anchors use integer directed floor / n per arrival.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <limits>
#include <map>
#include <random>
#include <string>
#include <tuple>
#include <type_traits>
#include <vector>
#include <omp.h>
#include <malloc.h>
#include <unistd.h>
#include <fcntl.h>
#include <cerrno>
using namespace std;
using V=int16_t;using I=int64_t;using W=__int128_t;using C=uint64_t;
constexpr int J=19,Q=13107,BS=10,CAP=(2*Q-1)<<(BS+4),SENT=32767,MAXP=J*J;
int n,t,L,G,K,O,sgn,H,B,QLOW,CLOW,divi;uint64_t magic,offset;
int pc(unsigned m){return __builtin_popcount(m);}int largest(unsigned m){assert(m);return 31-__builtin_clz(m);}
inline V encode(int x){assert(sgn*x>0&&abs(x)<=CAP);unsigned m=abs(x);assert(m>=unsigned(Q<<BS));int e=0;while(e<4&&m>=unsigned(Q<<(BS+e+1)))e++;unsigned step=1u<<(BS+e),a=(m+(sgn<0?step-1:0))>>(BS+e),c=e*Q+a-Q;assert(c<=65534);return V(sgn>0?int(c)-32768:32766-int(c));}
inline int decode(V v){assert(v!=SENT);unsigned c=sgn>0?unsigned(int(v)+32768):unsigned(32766-int(v));assert(c<=65534);return sgn*int((Q+c%Q)<<(BS+c/Q));}
void setdiv(int d){divi=d;offset=uint64_t(CAP)*d;magic=d>1?UINT64_MAX/d+1:0;assert(2*(__uint128_t)CAP*d*d<(__uint128_t(1)<<64));}
inline V down(I z){I zz=z+I(offset);assert(zz>=0);uint64_t q=divi>1?uint64_t((__uint128_t(zz)*magic)>>64):zz;I r=I(q)-CAP;assert(-CAP<=r&&r<=CAP);return encode(int(r));}
struct Rate{I a=0,b=1;bool have=false;void add(I x,I y){x*=sgn;y*=sgn;assert(x>0&&y>0);if(!have||(sgn>0?W(x)*b<W(a)*y:W(x)*b>W(a)*y)){a=x;b=y;have=true;}}
 void merge(const Rate &z){if(z.have&&(!have||(sgn>0?W(z.a)*b<W(a)*z.b:W(z.a)*b>W(a)*z.b)))*this=z;}};
inline I floorDiv(I a,I b){assert(b>0);return a/b-(a<0&&a%b!=0);}
inline I quad(I A,I B,I C,int lo,int hi){assert(lo<=hi);auto f=[&](I x){return (A*x+B)*x+C;};I ans=min(f(lo),f(hi));if(A>0){I q=floorDiv(-B,2*A);q=max(I(lo),min(I(hi),q));ans=min(ans,f(q));if(q<hi)ans=min(ans,f(q+1));}return ans;}
// All coefficients of Phi(a,z)=U0+U1*a+(V0+V1*a)*z. D is hidden row slope.
inline I geom_min(I U0,I U1,I V0,I V1,I D,int u,bool oldHidden){
 I A=V1,B=U1+V0;
 if(!oldHidden){if(D>=0&&u<G-1)return quad(A,B,U0+D,0,u);I v=u+1;return quad(A+D,B-2*D*v,U0+D*v*v,0,u);}
 assert(u>=1);I before=min(quad(0,U1,U0,1,u),quad(V1,U1+V0-V1,U0-V0,1,u));
 I after=D>=0?(u==G-1?quad(A,B-D,U0+D*G,0,u-1):quad(A,B,U0+D,0,u-1)):quad(A+D,B-D*(2*u+1),U0+D*u*(u+1),0,u-1);
 return min(before,after);
}
int detail(int m){int b=pc(m);return min(b,max(K+int(B>0&&pc(m&((1u<<B)-1))>=K+1&&(m&((1u<<QLOW)-1))==((1u<<QLOW)-1)),pc(m&((1u<<CLOW)-1))));}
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
 for(int j=0;j<=b;j++)qq[j]=j==h?b:q[j-(j>h)];v[a].newest=rankcode(b+1,l,qq);
 for(int j=0;j<=b;j++)qq[j]=j==h?0:q[j-(j>h)]+1;v[a].oldest=rankcode(b+1,l,qq);
 }}return v.data();}
struct Row;
struct PairMap{int i,j,newBits,oldBits;const Row* target;const Pair *a,*b;
 inline uint32_t newest(uint32_t x)const{if(a)x=a[x].newest;if(b)x=b[x].newest;return x;}
 inline uint32_t oldest(uint32_t x)const{if(a)x=a[x].oldest;if(b)x=b[x].oldest;return x;}};
struct Term{int16_t idx,u0,u1,v0,v1,d;};
struct Pred{bool oldHidden;int extraHidden;vector<Term> terms;
 inline I minrow(const I*f,int h)const{I U0=0,U1=0,V0=0,V1=0,D=0;for(const Term&e:terms){I z=f[e.idx];U0+=z*e.u0;U1+=z*e.u1;V0+=z*e.v0;V1+=z*e.v1;D+=z*e.d;}return geom_min(U0,U1,V0,V1,D,h+extraHidden,oldHidden);}};
struct Row{int m,k,b,P;size_t off;vector<int> vac;const Row* next[J]{};const Pair* mp[J]{};vector<PairMap> pairs;vector<Pred> pred;};
vector<Row> rows[J];vector<int> mrank;size_t nc[J];
void prepare(){mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.b=b;r.k=detail(m);r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();for(int y=0;y<L;y++)if(!(m>>y&1))r.vac.push_back(y);r.vac.push_back(L);rows[b].push_back(move(r));}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int y:r.vac)if(y<L){const Row &z=rows[b+1][mrank[r.m|(1<<y)]];r.next[y]=&z;r.mp[y]=getmap(b,r.k,z.k,pc(r.m&((1<<y)-1)));}
 for(int b=0;b<=min(L,t-2);b++)for(auto&r:rows[b]){
  int q=r.vac.size();int id[J][J];for(auto&line:id)fill(begin(line),end(line),-1);
  for(int i:r.vac)for(int j:r.vac)if(i!=j||i==L){const Row*a=i<L?r.next[i]:&r;assert(a);const Row*z=j<L?a->next[j]:a;assert(z);id[i][j]=r.pairs.size();r.pairs.push_back({i,j,(i<L)+2*(j<L),2*(i<L)+(j<L),z,i<L?r.mp[i]:nullptr,j<L?a->mp[j]:nullptr});}
  #ifdef ORACLE
  for(const PairMap&old:r.pairs){int w=old.i,x=old.j;Pred p{x==L,int(w==L)+int(x==L),{}};vector<int> holes;
   for(int y:r.vac)if(y<L&&y!=w&&y!=x)holes.push_back(y);holes.push_back(L);
   for(size_t a=0;a<holes.size();a++){int y=holes[a];int g=y==L?G:holes[a+1]-y;int e=y==L?-1:(a+2==holes.size()?1:0);
    vector<int> second;for(int z:holes)if(z<L&&z!=y)second.push_back(z);if(x<L)second.push_back(x);sort(second.begin(),second.end());second.push_back(L);
    for(size_t j=0;j<second.size();j++){int z=second[j],c=z==L?G:second[j+1]-z,d=z==L?-1:(j+2==second.size()?1:0);int k=id[y][z];assert(k>=0);p.terms.push_back({int16_t(k),int16_t(g*c),int16_t(e*c),int16_t(g*d),int16_t(e*d),int16_t(y==L?d:0)});}
   }r.pred.push_back(move(p));
  }assert(r.pairs.size()==r.pred.size());
  #endif
  assert(r.pairs.size()<MAXP&&q<=J);
 }
}
template<class T>using Layers=vector<vector<T>>;
template<class T>Layers<T> alloc(int p,T fill){Layers<T> out(1u<<p);for(unsigned S=0;S<(1u<<p);S++)if(pc(S)<=L)out[S].assign(nc[pc(S)],fill);return out;}
size_t size_of(int p){size_t z=0;for(unsigned S=0;S<(1u<<p);S++)if(pc(S)<=L)z+=nc[pc(S)];return z;}
// For each first-arrival category y, compute second-row C,D with w hidden;
// deleting visible second-oldest w changes only its preceding gap and possibly last slope.
template<int Mode=0>inline void fast_rows(const Row&r,const I F[J][J],int h,I*raw){
 int q=int(r.vac.size()),Hidx=q-1;const int*holes=r.vac.data();
 I C0[J],D0[J],C[J],D[J];
 for(int iy=0;iy<q;iy++){
  int y=holes[iy];I c=G*F[y][L],last=0;
  for(int iz=0;iz<Hidx;iz++)if(iz!=iy){int nx=iz+1;if(nx==iy&&iy<Hidx)nx++;int z=holes[iz];last=F[y][z];c+=(holes[nx]-z)*last;}
  C0[iy]=c;D0[iy]=last-F[y][L];
 }
 int j=0;
 for(int iw=0;iw<q;iw++){
  if constexpr(Mode==2){if(iw!=Hidx)continue;}
  int w=holes[iw];
  for(int iy=0;iy<q;iy++)if(iw!=iy||iw==Hidx){
   I c=C0[iy],d=D0[iy];
   if(iw<Hidx){int pr=iw-1,nx=iw+1;if(pr==iy)pr--;if(nx==iy&&iy<Hidx)nx++;int y=holes[iy];I delta=(pr>=0?F[y][holes[pr]]:0)-F[y][w];c+=(holes[nx]-w)*delta;if(nx==Hidx)d+=delta;}
   C[iy]=c;D[iy]=d;
  }
  I U0=G*C[Hidx],V0=G*D[Hidx],U1=-C[Hidx],V1=-D[Hidx];
  for(int iy=0;iy<Hidx;iy++)if(iy!=iw){int nx=iy+1;if(nx==iw&&iw<Hidx)nx++;int gap=holes[nx]-holes[iy];U0+=gap*C[iy];V0+=gap*D[iy];if(nx==Hidx){U1+=C[iy];V1+=D[iy];}}
  if constexpr(Mode==1){raw[iw]=geom_min(U0,U1,V0,V1,D[Hidx],h+(iw==Hidx),false);continue;}
  if constexpr(Mode==2){raw[0]=geom_min(U0,U1,V0,V1,D[Hidx],h,false);continue;}
  for(int ix=0;ix<q;ix++)if(ix!=iw||iw==Hidx){
   I a=U0,b=U1,c=V0,d=V1;
   if(ix<Hidx){int pr=ix-1,nx=ix+1;if(pr==iw)pr--;if(nx==iw&&iw<Hidx)nx++;I dc=(pr>=0?C[pr]:0)-C[ix],dd=(pr>=0?D[pr]:0)-D[ix];int gap=holes[nx]-holes[ix];a+=gap*dc;c+=gap*dd;if(nx==Hidx){b+=dc;d+=dd;}}
   raw[j++]=geom_min(a,b,c,d,D[Hidx],h+(iw==Hidx)+(ix==Hidx),ix==Hidx);
  }
 }
 if constexpr(Mode==0)assert(j==int(r.pairs.size()));
}
template<class Out>pair<Layers<Out>,Rate> step2(const Layers<V>&v){auto out=alloc<Out>(t,numeric_limits<Out>::max());Rate all;
 #pragma omp parallel
 {Rate rr;
 #pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<(t-2));S++){int b=pc(S);if(b>L)continue;int h=t-2-b;
  for(const Row&r:rows[b]){size_t q=r.pairs.size();const V*vin[MAXP],*den[MAXP];Out*vout[MAXP];I F[J][J],raws[MAXP];
   #ifdef ORACLE
   I Fref[MAXP];
   #endif
   for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];int U=S|(e.newBits<<(t-2)),P=(S<<2)|e.oldBits;vin[j]=v[U].data()+e.target->off;den[j]=v[P].data()+e.target->off;vout[j]=out[P].data()+e.target->off;}
   for(int a=0;a<r.P;a++){for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];F[e.i][e.j]=decode(vin[j][e.newest(a)]);
      #ifdef ORACLE
      Fref[j]=F[e.i][e.j];
      #endif
    }fast_rows(r,F,h,raws);
    for(size_t j=0;j<q;j++){I raw=raws[j];
     #ifdef ORACLE
     assert(raw==r.pred[j].minrow(Fref,h));
     #endif
     uint32_t k=r.pairs[j].oldest(a);rr.add(raw,decode(den[j][k]));Out z;if constexpr(is_same<Out,V>::value)z=down(raw);else z=raw;vout[j][k]=min(vout[j][k],z);}
   }
  }
 }
 #pragma omp critical
 all.merge(rr);}
 for(const auto&v:out)assert(find(v.begin(),v.end(),numeric_limits<Out>::max())==v.end());return {move(out),all};}
// Exact raw rate can be evaluated read-only; non-rate updates scatter into
// four scratch vectors per survivor chronology, swap into the disjoint input group,
// then rotate the two high bits to the low end. No full-size second board.
// A checked old-board file supplies the denominator during a fused rate/update
// pass. Only four denominator vectors per thread are resident; all row maps,
// exact minima, rounding and scatter semantics are unchanged.
void read_exact(int fd,void*ptr,size_t bytes,uint64_t off){char*p=(char*)ptr;while(bytes){ssize_t z=pread(fd,p,bytes,off_t(off));if(z<0&&errno==EINTR)continue;if(z<=0){perror("old-board pread");abort();}p+=z;off+=z;bytes-=z;}}
template<bool RateOnly,bool SnapshotRate=false>Rate stream_step(Layers<V>&v){static_assert(!(RateOnly&&SnapshotRate));Rate all;FILE*snap=nullptr;int fd=-1;vector<uint64_t> offsets;
 if constexpr(SnapshotRate){snap=tmpfile();if(!snap){perror("old-board tmpfile");abort();}fd=fileno(snap);offsets.resize(v.size());uint64_t off=0;for(size_t i=0;i<v.size();i++){offsets[i]=off;size_t len=v[i].size();if(len&&fwrite(v[i].data(),sizeof(V),len,snap)!=len){perror("old-board fwrite");abort();}off+=len*sizeof(V);}if(fflush(snap)!=0||fdatasync(fd)!=0){perror("old-board sync");abort();}posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED);posix_fadvise(fd,0,0,POSIX_FADV_RANDOM);}
 #pragma omp parallel
 {Rate rr;
 #pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<(t-2));S++){
  int b=pc(S);if(b>L)continue;int h=t-2-b;
  vector<V> scratch[4],denom[4]; // exact group sizes; no propagated capacity
  if constexpr(!RateOnly)for(int j=0;j<4;j++){int U=S|(j<<(t-2));scratch[j].assign(v[U].size(),SENT);}
  if constexpr(SnapshotRate)for(int j=0;j<4;j++){int P=(S<<2)|j;size_t len=pc(P)<=L?nc[pc(P)]:0;denom[j].resize(len);if(len)read_exact(fd,denom[j].data(),len*sizeof(V),offsets[P]);}
  for(const Row&r:rows[b]){size_t q=r.pairs.size();const V*vin[MAXP],*den[MAXP];V*vout[MAXP];I F[J][J],raws[MAXP];
   for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];int U=S|(e.newBits<<(t-2));vin[j]=v[U].data()+e.target->off;if constexpr(RateOnly){int P=(S<<2)|e.oldBits;den[j]=v[P].data()+e.target->off;}else {vout[j]=scratch[e.oldBits].data()+e.target->off;if constexpr(SnapshotRate)den[j]=denom[e.oldBits].data()+e.target->off;}}
   for(int a=0;a<r.P;a++){for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];F[e.i][e.j]=decode(vin[j][e.newest(a)]);}fast_rows(r,F,h,raws);
    for(size_t j=0;j<q;j++){uint32_t k=r.pairs[j].oldest(a);I raw=raws[j];if constexpr(RateOnly||SnapshotRate)rr.add(raw,decode(den[j][k]));if constexpr(!RateOnly){V z=down(raw);vout[j][k]=min(vout[j][k],z);}}
   }
  }
  if constexpr(!RateOnly)for(int j=0;j<4;j++){assert(find(scratch[j].begin(),scratch[j].end(),SENT)==scratch[j].end());v[S|(j<<(t-2))].swap(scratch[j]);}
 }
 if constexpr(RateOnly||SnapshotRate){
 #pragma omp critical
 all.merge(rr);}
 }
 if constexpr(SnapshotRate){if(fclose(snap)!=0){perror("old-board close");abort();}}
 if constexpr(!RateOnly){Layers<V> rotated(1u<<t);unsigned mask=(1u<<t)-1;for(unsigned S=0;S<(1u<<t);S++)rotated[((S<<2)&mask)|(S>>(t-2))].swap(v[S]);v.swap(rotated);}
 return all;
}
// One-arrival full transfer: raw for oracle, divide by n with directed floor for production.
template<class R=I>Layers<R> step1(const Layers<V>&v){auto out=alloc<R>(t,numeric_limits<R>::max());int p=t-1;auto cv=[](I x)->R{if constexpr(is_same<R,I>::value)return x;else return R(floorDiv(x,n));};
 #pragma omp parallel for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++){int b=pc(S);if(b>L)continue;int h=p-b;
  for(const Row&r:rows[b]){int k=r.vac.size()-1;const V*vh=v[S].data()+r.off;R*oh=out[S<<1].data()+r.off;const V*in[J];R*old[J];int gaps[J];
   for(int j=0;j<k;j++){int y=r.vac[j];in[j]=v[S|(1<<p)].data()+r.next[y]->off;old[j]=out[(S<<1)|1].data()+r.next[y]->off;gaps[j]=r.vac[j+1]-y;}
   for(int a=0;a<r.P;a++){I f=decode(vh[a]),Z=G*f,w[J];w[0]=0;for(int j=0;j<k;j++){int y=r.vac[j];w[j+1]=decode(in[j][r.mp[y][a].newest]);Z+=gaps[j]*w[j+1];}
    I slope=w[k]-f;oh[a]=min(oh[a],cv(Z+(h+1)*min(I(0),slope)));
    for(int j=0;j<k;j++){int y=r.vac[j];I d=w[j]-w[j+1],raw=Z+gaps[j]*d+h*min(I(0),slope+(j+1==k?d:0));uint32_t z=r.mp[y][a].oldest;old[j][z]=min(old[j][z],cv(raw));}
   }
  }
 }
 for(const auto&v:out)assert(find(v.begin(),v.end(),numeric_limits<R>::max())==v.end());return out;}
// Prefix grid: linear magnitudes 4*c for c<4096, then 15 dyadic tiers.
// Code 65535 is reserved as sentinel. Negative order reverses magnitude.
constexpr int PCAP=(8190<<16);
inline uint16_t pencode(I x){assert(sgn*x>=0&&abs(x)<=PCAP);unsigned m=unsigned(abs(x)),c;
 if(m<16384)c=(m+(sgn<0?3:0))/4;
 else {unsigned sh=2;while(sh<16&&m>=(8192u<<sh))sh++;unsigned a=(m+(sgn<0?(1u<<sh)-1:0))>>sh;c=(sh-1)*4096+a-4096;}
 assert(c<=65534);return uint16_t(sgn>0?c:65534-c);
}
inline I pdecode(uint16_t x){assert(x!=65535);unsigned c=sgn>0?x:65534-x;return sgn*I(c<4096?4*c:(4096+(c-4096)%4096)<<(2+(c-4096)/4096));}
template<class R>inline R prefix_floor(I raw,int d){I x=floorDiv(raw,d);if constexpr(is_same<R,uint16_t>::value)return pencode(x);else return R(x);}
template<class T>inline W wide(T x){if constexpr(is_same<T,V>::value)return decode(x);else if constexpr(is_same<T,uint16_t>::value)return pdecode(x);else return W(x);}
// Exact partial-layer common-completion minimum; no 16-bit rounding or scalar loss.
template<class T,class R=W>Layers<R> partial(const Layers<T>&next,int p){auto out=alloc<R>(p,0);
 #pragma omp parallel for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++){int b=pc(S);if(b>L)continue;int h=p-b;
  for(const Row&r:rows[b]){int k=r.vac.size()-1;const T*vh=next[S].data()+r.off;R*dst=out[S].data()+r.off;const T*in[J];int gaps[J];
   for(int j=0;j<k;j++){int y=r.vac[j];in[j]=next[S|(1<<p)].data()+r.next[y]->off;gaps[j]=r.vac[j+1]-y;}
   for(int a=0;a<r.P;a++){W f=wide(vh[a]),Z=G*f,last=0;for(int j=0;j<k;j++){int y=r.vac[j];last=wide(in[j][r.mp[y][a].newest]);Z+=gaps[j]*last;}W raw=Z+h*min(W(0),last-f);if constexpr(is_same<R,W>::value)dst[a]=raw;else {assert(-W(n)*PCAP<=raw&&raw<=W(n)*PCAP);dst[a]=prefix_floor<R>(I(raw),n);}}
  }
 }return out;}
// Exact two-arrival partial transfer: p<=t-2, no departure before either parking.
// Direct odd final prefix: p=t-1; oldest w stays through both parking attempts,
// then leaves. It occupies the second-oldest role in the full row formula,
// but no oldest is released after arrival one.
template<class T,class R=int32_t>Layers<R> partial2(const Layers<T>&next,int p){assert(p<=t-2);auto out=alloc<R>(p,0);
 #pragma omp parallel for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++){int b=pc(S);if(b>L)continue;int h=p-b;
  for(const Row&r:rows[b]){size_t q=r.pairs.size();const T*vin[MAXP];I F[J][J],raw[1];R*dst=out[S].data()+r.off;
   for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];vin[j]=next[S|(e.newBits<<p)].data()+e.target->off;}
   for(int a=0;a<r.P;a++){for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];F[e.i][e.j]=I(wide(vin[j][e.newest(a)]));}fast_rows<2>(r,F,h,raw);if constexpr(is_same<R,I>::value)dst[a]=raw[0];else dst[a]=prefix_floor<R>(raw[0],n*n);}
  }
 }return out;}
template<class R=int32_t>Layers<R> odd_partial(const Layers<V>&v){int p=t-2;auto out=alloc<R>(p+1,numeric_limits<R>::max());
 #pragma omp parallel for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++){int b=pc(S);if(b>L)continue;int h=p-b;
  for(const Row&r:rows[b]){size_t q=r.pairs.size();const V*vin[MAXP];I F[J][J],raw[J];R*dst[J];
   for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];vin[j]=v[S|(e.newBits<<p)].data()+e.target->off;}
   for(size_t j=0;j<r.vac.size();j++){int w=r.vac[j];dst[j]=out[(S<<1)|(w<L)].data()+(w<L?r.next[w]->off:r.off);}
   for(int a=0;a<r.P;a++){for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];F[e.i][e.j]=decode(vin[j][e.newest(a)]);}fast_rows<1>(r,F,h,raw);
    for(size_t j=0;j<r.vac.size();j++){int w=r.vac[j];uint32_t k=w<L?r.mp[w][a].oldest:a;R z;if constexpr(is_same<R,I>::value)z=raw[j];else z=prefix_floor<R>(raw[j],n*n);dst[j][k]=min(dst[j][k],z);}
   }
  }
 }for(const auto&a:out)assert(find(a.begin(),a.end(),numeric_limits<R>::max())==a.end());return out;}
template<class R=uint16_t>W pair_prefix(const Layers<V>&v,bool odd){int p;Layers<R> cur;if(odd){cur=odd_partial<R>(v);p=t-1;}else{cur=partial2<V,R>(v,t-2);p=t-2;}while(p>=2){cur=partial2<R,R>(cur,p-2);p-=2;}if(p==1)cur=partial<R,R>(cur,0);W z=wide(cur[0][0]);for(int i=0;i<t+int(odd);i++)z*=n;return z;}
template<class T>W prefix(const Layers<T>&v){auto cur=partial(v,t-1);for(int p=t-2;p>=0;p--)cur=partial(cur,p);return cur[0][0];}
template<class T>W prefix_scaled(const Layers<T>&v){auto cur=partial<T,int32_t>(v,t-1);for(int p=t-2;p>=0;p--)cur=partial<int32_t,int32_t>(cur,p);W z=cur[0][0];for(int p=0;p<t;p++)z*=n;return z;}
string dec(W x){if(x==0)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back('0'+int(x%10));x/=10;}if(neg)s.push_back('-');reverse(s.begin(),s.end());return s;}
struct Proj{int p,S;size_t idx;};
Proj project(const vector<int>&q){int p=q.size(),S=0,b=0,m=0,age[J],a[J],j=0;for(int i=0;i<p;i++)if(q[i]<L){S|=1u<<i;m|=1u<<q[i];age[q[i]]=b++;}for(unsigned u=m;u;u&=u-1)a[j++]=age[__builtin_ctz(u)];const Row&r=rows[b][mrank[m]];return {p,S,r.off+rankcode(b,r.k,a)};}
int park(unsigned occ,int a){unsigned free=((1u<<(a+1))-1)&~occ;return free?largest(free):-1;}
void oracle(){assert(n<=9&&t<=5);mt19937 rng(210512);auto v=alloc<V>(t,0);for(auto&z:v)for(V&x:z)x=encode(sgn*int((Q+int(rng()%Q))<<(BS+4)));auto [got2,rate]=step2<I>(v);auto got1=step1(v);auto want1=alloc<I>(t,numeric_limits<I>::max()),want2=want1;vector<Layers<W>> pp(t),bp(t);pp[t-1]=partial(v,t-1);for(int p=t-2;p>=0;p--)pp[p]=partial(pp[p+1],p);for(int p=0;p<t;p++)bp[p]=alloc<W>(p,W(1)<<120);auto gotOdd=odd_partial<I>(v);auto wantOdd=alloc<I>(t-1,numeric_limits<I>::max());auto gotP2=partial2<V,I>(v,t-2);auto wantP2=alloc<I>(t-2,numeric_limits<I>::max());vector<int>q;size_t full=0,partialq=0;
 function<void(unsigned)> walk=[&](unsigned occ){Proj P=project(q);if(P.p==t){full++;I r1=0,r2=0;
   for(int a=0;a<n;a++){int y=park(occ,a);if(y<0)continue;vector<int>q1(q.begin()+1,q.end());q1.push_back(y);auto R=project(q1);r1+=decode(v[R.S][R.idx]);unsigned occ1=(occ^(1u<<q[0]))|(1u<<y);
    for(int b=0;b<n;b++){int z=park(occ1,b);if(z<0)continue;vector<int>q2(q1.begin()+1,q1.end());q2.push_back(z);auto T=project(q2);r2+=decode(v[T.S][T.idx]);}}
   want1[P.S][P.idx]=min(want1[P.S][P.idx],r1);want2[P.S][P.idx]=min(want2[P.S][P.idx],r2);
  }else{partialq++;if(P.p==t-1||P.p==t-2){I pair=0;for(int a=0;a<n;a++){int y=park(occ,a);if(y<0)continue;unsigned occ1=occ|(1u<<y);for(int b=0;b<n;b++){int z=park(occ1,b);if(z<0)continue;vector<int>qq(q.begin()+(P.p==t-1),q.end());qq.push_back(y);qq.push_back(z);auto R=project(qq);pair+=decode(v[R.S][R.idx]);}}auto&dest=P.p==t-1?wantOdd[P.S][P.idx]:wantP2[P.S][P.idx];dest=min(dest,pair);}W r=0;for(int a=0;a<n;a++){int y=park(occ,a);if(y<0)continue;q.push_back(y);auto R=project(q);r+=R.p==t?W(decode(v[R.S][R.idx])):pp[R.p][R.S][R.idx];q.pop_back();}bp[P.p][P.S][P.idx]=min(bp[P.p][P.S][P.idx],r);
   for(int y=0;y<n;y++)if(!(occ>>y&1)){q.push_back(y);walk(occ|(1u<<y));q.pop_back();}}
 };walk(0);assert(want1==got1&&want2==got2&&pp==bp&&gotOdd==wantOdd&&gotP2==wantP2);Rate want;for(unsigned S=0;S<(1u<<t);S++)for(size_t a=0;a<v[S].size();a++)want.add(want2[S][a],decode(v[S][a]));assert(rate.have&&want.have&&W(rate.a)*want.b==W(want.a)*rate.b);
 assert(prefix_scaled(v)<=prefix(v));auto scaled1=step1<int32_t>(v);for(unsigned S=0;S<(1u<<t);S++)for(size_t a=0;a<scaled1[S].size();a++)assert(scaled1[S][a]==floorDiv(got1[S][a],n));assert(n*prefix_scaled(scaled1)<=prefix(got1));setdiv(n*n);auto [rounded,r0]=step2<V>(v);auto stream=v;auto r1=stream_step<true>(stream);stream_step<false>(stream);assert(stream==rounded&&W(r0.a)*r1.b==W(r1.a)*r0.b);auto fused=v;auto rf=stream_step<false,true>(fused);assert(fused==rounded&&W(r0.a)*rf.b==W(rf.a)*r0.b);assert(sgn*pair_prefix(v,false)>0&&sgn*pair_prefix(v,true)>0);for(bool odd:{false,true})assert(pair_prefix(v,odd)<=pair_prefix<int32_t>(v,odd));for(int i=0;i<100000;i++){I x=sgn*I(rng()%CAP);I y=pdecode(pencode(x));assert(y<=x&&abs(y)<=PCAP);}
 printf("LITERAL TWO-STEP/PREFIX PASS full=%zu partial=%zu rate=%lld/%lld\n",full,partialq,(long long)rate.a,(long long)rate.b);
}
int main(int argc,char**argv){assert(argc==8||argc==10||argc==11);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);sgn=atoi(argv[6]);H=atoi(argv[7]);B=argc>=10?atoi(argv[8]):0;QLOW=argc>=10?atoi(argv[9]):0;CLOW=argc==11?atoi(argv[10]):0;G=n-L;assert(t>=2&&t<=12&&n<=30&&L>=1&&L<=18&&G>=t+1&&0<=K&&K<=t&&0<=O&&O<=t&&0<=QLOW&&QLOW<=min(B,K+1)&&B<=L&&0<=CLOW&&CLOW<=L&&abs(sgn)==1&&H>=0);prepare();printf("n=%d t=%d L=%d K=%d old=%d B=%d QLOW=%d CLOW=%d sign=%d cap=%d full=%zu frozen=%zu count=2\n",n,t,L,K,O,B,QLOW,CLOW,sgn,CAP,size_of(t),size_of(t-2));fflush(stdout);
#ifdef ORACLE
 oracle();return 0;
#endif
 auto v=alloc<V>(t,encode(sgn*CAP));int prevdiv=0;
 for(int h=0;h<=H;h++){int mn=CAP+1,mx=-CAP-1;
 #pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(V z:v[S]){int x=decode(z);mn=min(mn,x);mx=max(mx,x);}assert(sgn*mn>0&&sgn*mx>0);
 W even=0,odd=0;bool needrate=h==0||(h>=6&&(h<=12||h%3==0||h==H));bool anchor=h>=6&&(h<=12||h%6==0||h==H);Rate rate;
 if(anchor){even=pair_prefix(v,false);malloc_trim(0);odd=pair_prefix(v,true);malloc_trim(0);assert(sgn*even>0&&sgn*odd>0);}
 int d=max(I(1),(I(n)*n*max(abs(mn),abs(mx))+CAP-1)/CAP);setdiv(d);
 if(h==H){if(needrate)rate=stream_step<true>(v);}else{if(needrate)rate=stream_step<false,true>(v);else stream_step<false>(v);malloc_trim(0);}
 if(needrate)assert(rate.have);
 printf("h %d div %d min %d max %d even %s odd %s rate %lld/%lld approx %.12f\n",h,prevdiv,mn,mx,dec(even).c_str(),dec(odd).c_str(),(long long)rate.a,(long long)rate.b,double(rate.a)/rate.b);fflush(stdout);if(h==H)break;prevdiv=d;
 }
}
