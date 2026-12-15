// Agent13: six-octave directed grid, refined chronology-conditioned n21 rate witnesses.
// Derived from Agent124's exact chronology-conditioned least insertion-closed visible prefix boards.
// Exact saturation and signed shifted grid as in parking_saturated_agent124.cpp.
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
#include <unistd.h>
#include <fcntl.h>
#include <cerrno>
#include <cstring>
using namespace std;
using V=int16_t;using C=uint64_t;using I=int64_t;
// 65,532 exact magnitude codes across six shifted dyadic octaves.
// Covers down to approximately CAP/64; spare codes are never valid.
constexpr int J=19,Q=10922,BS=9,E=5,CAP=(2*Q-1)<<(BS+E),SENT=32767;
int n,t,L,G,K,O,sgn,H,B,QLOW,CHRONO;bool needrate;int divi;uint64_t magic,offset;
inline V encode(int x){assert(sgn*x>0&&abs(x)<=CAP);unsigned m=abs(x);assert(m>=unsigned(Q<<BS));int e=0;while(e<E&&m>=unsigned(Q<<(BS+e+1)))e++;unsigned step=1u<<(BS+e);unsigned a=(m+(sgn<0?step-1:0))>>(BS+e);unsigned c=e*Q+a-Q;assert(c<=(E+1)*Q-1);return V(sgn>0?int(c)-32768:32766-int(c));}
inline int decode(V v){assert(v!=SENT);unsigned c=sgn>0?unsigned(int(v)+32768):unsigned(32766-int(v));assert(c<=(E+1)*Q-1);return sgn*int((Q+c%Q)<<(BS+c/Q));}
int fd=-1;vector<uint64_t> fileoff;
void io(bool write,void *buf,size_t bytes,uint64_t off){char*p=(char*)buf;while(bytes){size_t chunk=min<size_t>(bytes,1u<<30);ssize_t z=write?pwrite(fd,p,chunk,off):pread(fd,p,chunk,off);if(z<0&&errno==EINTR)continue;if(z<=0){perror("snapshot");abort();}p+=z;bytes-=z;off+=z;}}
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
 for(int j=0;j<=b;j++)qq[j]=j==h?b:q[j-(j>h)];v[a].newest=rankcode(b+1,l,qq);
 for(int j=0;j<=b;j++)qq[j]=j==h?0:q[j-(j>h)]+1;v[a].oldest=rankcode(b+1,l,qq);
 }}return v.data();}
// A plan is specific to (queue length, chronological visibility mask).
// Different full masks can have different vector lengths; the output is built
// in scratch in the *rotated predecessor* layout, never the successor layout.
struct Row{int m,nh,gaps[J],target[J],rank[J];};
struct Plan{vector<uint8_t> k;vector<uint32_t> off;size_t cells=0;};
vector<Row> rows[J];vector<int> mrank;vector<Plan> plans[J];vector<vector<V>> layers[J];
const Pair* mp[J][J][J][J]{};vector<uint32_t> hm[J][J][J];
unsigned rot(unsigned S){return ((S<<1)&((1u<<t)-1))|(S>>(t-1));}
bool feasible(int p,int S){int b=pc(S);return b<=L&&p-b<=G;}
int demand(int p,int S,int m){int b=pc(m);bool extra=p==t&&B>0&&pc(m&((1u<<B)-1))>=K+1&&(m&((1u<<QLOW)-1))==((1u<<QLOW)-1)&&(S&((1u<<CHRONO)-1))==((1u<<CHRONO)-1);return min(b,K+extra);}
// All insertion edges increase p. At p=t-1 include newest insertion AND
// oldest insertion into the frozen survivor; the latter uses rot(S).
void prepare(){assert(G>=0&&n>t);mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++)r.target[j]=mrank[r.target[j]];
 size_t all=0,full=0;for(int p=t;p>=0;p--){plans[p].resize(1u<<p);layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(feasible(p,S)){int b=pc(S),h=p-b;auto &P=plans[p][S];P.k.resize(rows[b].size());P.off.resize(rows[b].size()+1);
  for(size_t i=0;i<rows[b].size();i++){const auto&r=rows[b][i];int k=demand(p,S,r.m);
   if(p<t){if(h<G){k=max(k,int(plans[p+1][S].k[i]));if(p==t-1)k=max(k,int(plans[t][rot(S)].k[i]));}
    for(int j=0;j<r.nh;j++){int T=S|(1u<<p),a=r.target[j],rank=r.rank[j];int l=plans[p+1][T].k[a];k=max(k,l-(rank<l));if(p==t-1){l=plans[t][rot(T)].k[a];k=max(k,l-(rank<l));}}
   }
   assert(k>=min(b,K)&&k<=min(b,K+1));P.k[i]=k;P.off[i]=P.cells;P.cells+=patterns(b,k).size();assert(P.cells<INT32_MAX);
  }P.off.back()=P.cells;layers[p][S].assign(P.cells,encode(sgn*CAP));all+=P.cells;if(p==t)full+=P.cells;
 }}
 // Precompute all admissible extreme-insertion and hidden coarsening maps.
 for(int b=0;b<=min(t,L);b++)for(int k=min(b,K);k<=min(b,K+1);k++){
  const auto&v=patterns(b,k);for(int l=min(b,K);l<k;l++){auto &a=hm[b][k][l];a.resize(v.size());for(size_t i=0;i<v.size();i++){int q[J];for(int j=0;j<b;j++)q[j]=(v[i]>>(4*j))&15;a[i]=rankcode(b,l,q);}}
  if(b<t&&b<L)for(int l=min(b+1,K);l<=min(b+1,K+1);l++)for(int r=0;r<=b;r++)if(l-(r<l)<=k)mp[b][k][l][r]=getmap(b,k,l,r);
 }
 printf("n=%d t=%d L=%d K=%d old=%d count=1 sign=%d cap=%d full=%zu total=%zu B=%d QLOW=%d CHRONO=%d gridQ=%d gridBS=%d gridE=%d\n",n,t,L,K,O,sgn,CAP,full,all,B,QLOW,CHRONO,Q,BS,E);fflush(stdout);
}
void setdiv(int d){divi=d;offset=uint64_t(CAP)*d;magic=d>1?UINT64_MAX/d+1:0;assert(2*(__uint128_t)CAP*d*d<(__uint128_t(1)<<64));}
inline V down(I z){I zz=z+I(offset);assert(zz>=0);uint64_t q=divi>1?uint64_t((__uint128_t(zz)*magic)>>64):zz;I r=I(q)-CAP;assert(-CAP<=r&&r<=CAP);return encode(int(r));}
inline I rmin(int h,I slope){assert(0<=h&&h<=G);return h==G?G*slope:h*min(I(0),slope);}
struct Rate{I a=0,b=1;bool have=false;void add(I x,I y){if(!needrate)return;x*=sgn;y*=sgn;assert(x>0&&y>0);if(!have||(sgn>0?__int128(x)*b<__int128(a)*y:__int128(x)*b>__int128(a)*y)){a=x;b=y;have=true;}}
 void merge(const Rate&r){if(r.have&&(!have||(sgn>0?__int128(r.a)*b<__int128(a)*r.b:__int128(r.a)*b>__int128(a)*r.b)))*this=r;}};
void snapshot(){char p[]="/tmp/calib124-XXXXXX";fd=mkstemp(p);assert(fd>=0);assert(unlink(p)==0);fileoff.resize((1u<<t)+1);uint64_t tot=0;for(int S=0;S<(1<<t);S++){auto&v=layers[t][S];fileoff[S]=tot;io(true,v.data(),v.size()*sizeof(V),tot);tot+=v.size()*sizeof(V);}fileoff[1u<<t]=tot;assert(fdatasync(fd)==0);posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED);}
void readprev(unsigned S,vector<V>&v){size_t bytes=fileoff[S+1]-fileoff[S];v.resize(bytes/sizeof(V));io(false,v.data(),bytes,fileoff[S]);posix_fadvise(fd,fileoff[S],bytes,POSIX_FADV_DONTNEED);}
struct Scratch{vector<V> f,l,oldf,oldl;};
void job(int p,int S,Scratch &scratch,Rate &rr){int b=pc(S),h=p-b,T=S|(1u<<p);auto&cur=layers[p][S];auto&far=layers[p+1][S];auto&src=plans[p][S];auto&newf=plans[p+1][S];auto&newl=plans[p+1][T];const V*low=b<L?layers[p+1][T].data():nullptr;bool full=p==t-1;
 V*of=nullptr,*ol=nullptr;const V*pf=nullptr,*pl=nullptr;const Plan *oldf=nullptr,*oldl=nullptr;
 if(full){oldf=&plans[t][rot(S)];oldl=&plans[t][rot(T)];scratch.f.assign(oldf->cells,SENT);of=scratch.f.data();if(needrate){readprev(rot(S),scratch.oldf);pf=scratch.oldf.data();}if(b<L){scratch.l.assign(oldl->cells,SENT);ol=scratch.l.data();if(needrate){readprev(rot(T),scratch.oldl);pl=scratch.oldl.data();}}}
 for(size_t i=0;i<rows[b].size();i++){const auto&r=rows[b][i];int k=r.nh,detail=src.k[i],P=src.off[i+1]-src.off[i];const V*in[J];V*out[J];const V*old[J];const Pair* nm[J];const Pair* om[J];
  const V*fin=nullptr;V*fout=nullptr;const V*fold=nullptr;const uint32_t*fnmap=nullptr,*fomap=nullptr;
  if(h<G){int l=newf.k[i];assert(l<=detail);fin=far.data()+newf.off[i];if(l<detail)fnmap=hm[b][detail][l].data();if(full){l=oldf->k[i];assert(l<=detail);fout=of+oldf->off[i];if(needrate)fold=pf+oldf->off[i];if(l<detail)fomap=hm[b][detail][l].data();}}
  for(int j=0;j<k;j++){int target=r.target[j],l=newl.k[target];in[j]=low+newl.off[target];nm[j]=mp[b][detail][l][r.rank[j]];assert(nm[j]);if(full){l=oldl->k[target];out[j]=ol+oldl->off[target];if(needrate)old[j]=pl+oldl->off[target];om[j]=mp[b][detail][l][r.rank[j]];assert(om[j]);}}
  for(int a=0;a<P;a++){I f=h<G?decode(fin[fnmap?fnmap[a]:a]):0,z=G*f,w[J+1];w[0]=0;for(int j=0;j<k;j++){I v=decode(in[j][nm[j][a].newest]);w[j+1]=v;z+=r.gaps[j]*v;}I slope=w[k]-f,base=z+rmin(h,slope);cur[src.off[i]+a]=down(base);
   if(full){if(h<G){I val=z+rmin(h+1,slope);int q=fomap?fomap[a]:a;if(needrate)rr.add(val,decode(fold[q]));V a=down(val);if(a<fout[q])fout[q]=a;}
    for(int j=0;j<k;j++){I d=w[j]-w[j+1],vv=(j+1<k?base:z+rmin(h,slope+d))+r.gaps[j]*d;int q=om[j][a].oldest;if(needrate)rr.add(vv,decode(old[j][q]));V &v=out[j][q];V a=down(vv);if(a<v)v=a;}}
  }
 }if(full){far.swap(scratch.f);if(b<L)layers[t][T].swap(scratch.l);}}
Rate step(){Rate all;if(needrate)snapshot();for(int p=0;p<t;p++){
#pragma omp parallel
 {Scratch scratch;Rate rr;
#pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++)if(pc(S)<=L&&p-pc(S)<=G)job(p,S,scratch,rr);
#pragma omp critical
 all.merge(rr);}}
 vector<vector<V>> rotated(1u<<t);for(unsigned S=0;S<(1u<<t);S++)rotated[rot(S)].swap(layers[t][S]);layers[t].swap(rotated);if(needrate){assert(close(fd)==0);fd=-1;}return all;}
int main(int argc,char**argv){assert(argc==8||argc==11);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);sgn=atoi(argv[6]);H=atoi(argv[7]);B=argc==11?atoi(argv[8]):0;QLOW=argc==11?atoi(argv[9]):0;CHRONO=argc==11?atoi(argv[10]):0;assert(0<=QLOW&&QLOW<=B&&B<=L&&0<=CHRONO&&CHRONO<=t);G=n-L;assert(t>=1&&t<=12&&L>=1&&L<=18&&G>=0&&n>t&&0<=K&&K<=t&&0<=O&&O<=t&&H>=0&&abs(sgn)==1);prepare();puts("# mode fullonly=1 shifted-grid=1");Rate rr;int finish=H;
 for(int h=0;h<=H;h++){int mn=CAP+1,mx=-CAP-1;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(V x:layers[p][S]){mn=min(mn,decode(x));mx=max(mx,decode(x));}
 assert(mn>=-CAP&&mx<=CAP&&(sgn>0?mn>0:mx<0));printf("h %d div %d min %d max %d empty %d rate %lld/%lld approx %.12f\n",h,h?divi:0,mn,mx,decode(layers[0][0][0]),(long long)rr.a,(long long)rr.b,double(rr.a)/rr.b);fflush(stdout);if(h>0&&rr.have&&n==21&&((sgn>0&&__int128(rr.a)*467840>__int128(9364256)*rr.b)||(sgn<0&&__int128(rr.a)*2560<__int128(51229)*rr.b)))finish=min(finish,h-1+t);if(h>=finish)break;needrate=h>=15&&(h%5==0||h==finish-1);setdiv(max(I(1),(n*I(max(abs(mn),abs(mx)))+CAP-1)/CAP));rr=step();}return 0;}
