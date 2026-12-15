// Agent46: correlated two-successor mask-weighted spectral certificate.
// A124 source blob d62dfc7337462adebb013307b5ea7d23936d38d6; original authorship retained.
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
// Eight shifted dyadic octaves (65528 codes), with no clipping.
constexpr int J=19,Q=8191,BS=7,E=8,CAP=(2*Q-1)<<(BS+E-1),SENT=32767;
int n,t,L,G,K,O,sgn,H,B,QLOW;vector<int> detail;bool needrate;int divi;uint64_t magic,offset;
inline V encode(int x){assert(sgn*x>0&&abs(x)<=CAP);unsigned m=abs(x);assert(m>=unsigned(Q<<BS));int e=0;while(e<E-1&&m>=unsigned(Q<<(BS+e+1)))e++;unsigned step=1u<<(BS+e);unsigned a=(m+(sgn<0?step-1:0))>>(BS+e);unsigned c=e*Q+a-Q;assert(c<E*Q);return V(sgn>0?int(c)-32768:32766-int(c));}
inline int decode(V v){assert(v!=SENT);unsigned c=sgn>0?unsigned(int(v)+32768):unsigned(32766-int(v));assert(c<E*Q);return sgn*int((Q+c%Q)<<(BS+c/Q));}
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
struct Row{int m,k,off,P,nh,gaps[J],target[J],rank[J];const Pair* mp[J];};
vector<Row> rows[J];vector<int> mrank;size_t nc[J];vector<vector<V>> layers[J];
unsigned rot(unsigned S){return ((S<<1)&((1u<<t)-1))|(S>>(t-1));}
// Least backward insertion-closed extension of targeted prefix demands.
// B=0 yields the original constant-K board. Otherwise require K+1 when
// the first B sites have >=K+1 occupants and the first QLOW are occupied.
void make_detail(){int N=1<<L;detail.resize(N);deque<int> work;vector<bool> queued(N);
 for(int m=0;m<N;m++){int b=pc(m);if(b>t)continue;int demand=K+(B>0&&pc(m&((1u<<B)-1))>=K+1&&(m&((1u<<QLOW)-1))==((1u<<QLOW)-1));detail[m]=min(b,demand);work.push_back(m);queued[m]=true;}
 while(!work.empty()){int z=work.front();work.pop_front();queued[z]=false;for(unsigned A=z;A;A&=A-1){int y=__builtin_ctz(A),m=z^(1u<<y),r=pc(m&((1u<<y)-1));int v=detail[z]-(r<detail[z]);if(detail[m]<v){detail[m]=v;if(!queued[m]){queued[m]=true;work.push_back(m);}}}}
 for(int m=0;m<N;m++)if(pc(m)<t)for(int y=0;y<L;y++)if(!(m>>y&1)){int z=m|(1u<<y),r=pc(m&((1u<<y)-1));assert(detail[z]-(r<detail[z])<=detail[m]);}
}
void prepare(){assert(G>=0&&n>t);make_detail();mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.k=detail[m];r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++){r.target[j]=mrank[r.target[j]];r.mp[j]=getmap(b,r.k,rows[b+1][r.target[j]].k,r.rank[j]);}
 size_t all=0,full=0;for(int p=0;p<=t;p++){layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++){auto &v=layers[p][S];if(p-pc(S)>G||pc(S)>L)continue;v.assign(nc[pc(S)],encode(sgn*CAP));all+=v.size();if(p==t)full+=v.size();}}
 printf("n=%d t=%d L=%d K=%d old=%d count=1 sign=%d cap=%d full=%zu total=%zu B=%d QLOW=%d\n",n,t,L,K,O,sgn,CAP,full,all,B,QLOW);fflush(stdout);
}
void setdiv(int d){divi=d;offset=uint64_t(CAP)*d;magic=d>1?UINT64_MAX/d+1:0;assert(2*(__uint128_t)CAP*d*d<(__uint128_t(1)<<64));}
inline V down(I z){I zz=z+I(offset);assert(zz>=0);uint64_t q=divi>1?uint64_t((__uint128_t(zz)*magic)>>64):zz;I r=I(q)-CAP;assert(-CAP<=r&&r<=CAP);return encode(int(r));}
// First hidden hole is L+r, or r=G when no hidden hole exists.
inline I rmin(int h,I slope){assert(0<=h&&h<=G);return h==G?I(h)*slope:I(h)*min(I(0),slope);}
struct Rate{I a=0,b=1;bool have=false;void add(I x,I y){if(!needrate)return;x*=sgn;y*=sgn;assert(x>0&&y>0);if(!have||(sgn>0?__int128(x)*b<__int128(a)*y:__int128(x)*b>__int128(a)*y)){a=x;b=y;have=true;}}
 void merge(const Rate&r){if(r.have&&(!have||(sgn>0?__int128(r.a)*b<__int128(a)*r.b:__int128(r.a)*b>__int128(a)*r.b)))*this=r;}};
void snapshot(){char p[]="/tmp/calib124-XXXXXX";fd=mkstemp(p);assert(fd>=0);assert(unlink(p)==0);fileoff.resize((1u<<t)+1);uint64_t tot=0;for(int S=0;S<(1<<t);S++){auto&v=layers[t][S];fileoff[S]=tot;io(true,v.data(),v.size()*sizeof(V),tot);tot+=v.size()*sizeof(V);}fileoff[1u<<t]=tot;assert(fdatasync(fd)==0);posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED);}
void readprev(unsigned S,vector<V>&v){size_t bytes=fileoff[S+1]-fileoff[S];v.resize(bytes/sizeof(V));io(false,v.data(),bytes,fileoff[S]);posix_fadvise(fd,fileoff[S],bytes,POSIX_FADV_DONTNEED);}
// Directed, mask-indexed two-coefficient envelopes. All actual rows are affine
// in the common hidden leading-run length. Endpoint rounding + convex pruning
// yields a lower/upper support bound for every positive mask potential.
constexpr int HD=4096, HB=64*HD;
bool needhull=false;int hullseed=-1;
using Pt=pair<int,int>;
vector<vector<Pt>> hulls;
struct BinHull{
 vector<int> bins,touched;map<int,int> overflow;
 int empty() const{return sgn>0?INT_MAX:-1;}
 void reset(){if(bins.empty())bins.assign(HB+1,empty());else for(int a:touched)bins[a]=empty();touched.clear();overflow.clear();}
 void add(I A,I B,I den){
  A*=sgn;B*=sgn;den*=sgn;assert(A>=0&&B>=0&&den>0);
  I aa=(HD*A+(sgn<0?den-1:0))/den,bb=(HD*B+(sgn<0?den-1:0))/den;
  assert(aa>=0&&aa<INT_MAX&&bb>=0&&bb<INT_MAX);
  int a=int(aa),b=int(bb);
  if(a<=HB){int&v=bins[a];if(v==empty()){touched.push_back(a);v=b;}else v=sgn>0?min(v,b):max(v,b);}
  else{auto [it,fresh]=overflow.emplace(a,b);if(!fresh)it->second=sgn>0?min(it->second,b):max(it->second,b);}
 }
 vector<Pt> finish(){
  vector<Pt> all;all.reserve(touched.size()+overflow.size());
  for(int a:touched)all.emplace_back(sgn*a,sgn*bins[a]);for(auto [a,b]:overflow)all.emplace_back(sgn*a,sgn*b);
  sort(all.begin(),all.end());vector<Pt> p;int best=INT_MAX;
  for(auto [x,y]:all){if(y>=best)continue;best=y;
   while(p.size()>1){auto [a,b]=p[p.size()-2];auto [c,d]=p.back();
    if(__int128(c-a)*(y-d)-__int128(d-b)*(x-c)>0)break;p.pop_back();}
   p.emplace_back(x,y);}
  for(auto&v:p){v.first*=sgn;v.second*=sgn;}return p;
 }
};
void add_ends(BinHull& acc,int h,I A0,I visible_slope,I f,I old){
 assert(0<=h&&h<=G);
 auto put=[&](int r){acc.add(A0+I(r)*visible_slope,I(G-r)*f,old);};
 if(h==G)put(G);else{put(0);if(h)put(h);}
}
void write_hulls(const char*path,int seed){
 FILE*out=fopen(path,"w");assert(out);fprintf(out,"mask-hull-v1 %d %d %d %d %d %d %d %d\n",n,t,L,K,O,sgn,seed,HD);
 for(unsigned m=0;m<hulls.size();m++){bool valid=pc(m)<=L&&t-pc(m)<=G;assert(valid==!hulls[m].empty());
  if(valid){fprintf(out,"m %u",m);for(auto [a,b]:hulls[m])fprintf(out," %d %d",a,b);fputc('\n',out);}}
 assert(fclose(out)==0);
}

struct Scratch{vector<V> f,l,oldf,oldl;BinHull hf,hl;};
void job(int p,int S,Scratch &scratch,Rate &rr){int b=pc(S),h=p-b;auto&cur=layers[p][S];auto&far=layers[p+1][S];const V*low=b<L?layers[p+1][S|(1u<<p)].data():nullptr;bool full=p==t-1, hidden_possible=h<G;assert(h<=G);
 V*of=nullptr,*ol=nullptr;const V*pf=nullptr,*pl=nullptr;
 if(full){if(needhull){scratch.hf.reset();scratch.hl.reset();}scratch.f.resize(far.size());of=scratch.f.data();if(needrate&&hidden_possible){readprev(rot(S),scratch.oldf);pf=scratch.oldf.data();}if(b<L){auto&old=layers[t][S|(1u<<p)];scratch.l.resize(old.size());fill(scratch.l.begin(),scratch.l.end(),SENT);ol=scratch.l.data();if(needrate){readprev(rot(S|(1u<<p)),scratch.oldl);pl=scratch.oldl.data();}}}
 for(const auto&r:rows[b]){int k=r.nh;const V*in[J];V*out[J];const V*old[J];for(int j=0;j<k;j++){int off=rows[b+1][r.target[j]].off;in[j]=low+off;if(full){out[j]=ol+off;if(needrate)old[j]=pl+off;}}
 for(int a=0;a<r.P;a++){int idx=r.off+a;I f=hidden_possible?decode(far[idx]):0,z=G*f,w[J+1];w[0]=0;for(int j=0;j<k;j++){I v=decode(in[j][r.mp[j][a].newest]);w[j+1]=v;z+=r.gaps[j]*v;}I slope=w[k]-f,base=z+rmin(h,slope);cur[idx]=down(base);
  if(full){if(hidden_possible){I val=z+rmin(h+1,slope);if(needrate)rr.add(val,decode(pf[idx]));if(needhull)add_ends(scratch.hf,h+1,z-G*f,w[k],f,decode(pf[idx]));of[idx]=down(val);}for(int j=0;j<k;j++){I d=w[j]-w[j+1],vv=(j+1<k?base:z+rmin(h,slope+d))+r.gaps[j]*d;int q=r.mp[j][a].oldest;if(needrate)rr.add(vv,decode(old[j][q]));if(needhull)add_ends(scratch.hl,h,z-G*f+r.gaps[j]*d,w[k]+(j+1==k?d:0),f,decode(old[j][q]));V &v=out[j][q];V a=down(vv);if(a<v)v=a;}}
 }}if(full){if(needhull){if(hidden_possible)hulls[rot(S)]=scratch.hf.finish();if(b<L)hulls[rot(S|(1u<<p))]=scratch.hl.finish();}if(hidden_possible)copy(scratch.f.begin(),scratch.f.end(),far.begin());if(b<L)copy(scratch.l.begin(),scratch.l.end(),layers[t][S|(1u<<p)].begin());}}
Rate step(){Rate all;if(needhull){assert(needrate);hulls.clear();hulls.resize(1u<<t);}if(needrate)snapshot();for(int p=0;p<t;p++){
#pragma omp parallel
 {Scratch scratch;Rate rr;
#pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++)if(pc(S)<=L&&p-pc(S)<=G)job(p,S,scratch,rr);
#pragma omp critical
 all.merge(rr);}}
 vector<vector<V>> rotated(1u<<t);for(unsigned S=0;S<(1u<<t);S++)rotated[rot(S)].swap(layers[t][S]);layers[t].swap(rotated);if(needrate){assert(close(fd)==0);fd=-1;}return all;}
int main(int argc,char**argv){assert(argc==8||argc==10);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);sgn=atoi(argv[6]);H=atoi(argv[7]);B=argc==10?atoi(argv[8]):0;QLOW=argc==10?atoi(argv[9]):0;assert(0<=QLOW&&QLOW<=B&&B<=L);G=n-L;assert(t>=1&&t<=12&&L>=1&&L<=18&&G>=0&&n>t&&0<=K&&K<=t&&0<=O&&O<=t&&H>=0&&abs(sgn)==1);const char*hs=getenv("HULL_SEED"),*hp=getenv("HULL_PATH");if(hs){assert(hp);hullseed=atoi(hs);assert(0<=hullseed&&hullseed<H);}prepare();puts("# mode fullonly=1 shifted-grid=1 saturated-tail=1");Rate rr;
 for(int h=0;h<=H;h++){int mn=CAP+1,mx=-CAP-1;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(V x:layers[p][S]){mn=min(mn,decode(x));mx=max(mx,decode(x));}
 assert(mn>=-CAP&&mx<=CAP&&(sgn>0?mn>0:mx<0));printf("h %d div %d min %d max %d empty %d rate %lld/%lld approx %.12f\n",h,h?divi:0,mn,mx,decode(layers[0][0][0]),(long long)rr.a,(long long)rr.b,double(rr.a)/rr.b);fflush(stdout);if(h==H)break;needhull=h==hullseed;needrate=needhull||(h>=15&&(h%5==0||h==H-1));setdiv(max(I(1),(n*I(max(abs(mn),abs(mx)))+CAP-1)/CAP));rr=step();if(needhull)write_hulls(hp,h);}return 0;}
