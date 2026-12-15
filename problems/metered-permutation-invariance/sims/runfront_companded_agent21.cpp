// Agent21: run-front selective exact-age boards; adapted from Agent83's
// companded disk solver, base blob 6826809e6a455c2074b75b655b3ee051e71eb18f.
// Literal common-completion transfer and rank maps adapted from A118.
// Snapshot only on selected anchor steps; no full duplicate in RAM.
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
#include <unistd.h>
#include <fcntl.h>
#include <cerrno>
#include <cstring>
#include <random>
#include <iostream>
using namespace std;
using V=int16_t; using C=uint64_t;
int n,t,L,G,K0,B,K1,Rlim,sgn,A,D,H;
// Signed order-preserving 16-bit codes; 65535 is reserved as SENT.
// Magnitudes 0..8191 are exact, then seven 8192-point binary octaves.
// Code c=65534 represents CAP=1048448. All operations decode to exact ints.
constexpr int QGRID=8192, CAP=1048448, SENT=32767, J=19;
inline int magdecode(unsigned c){
 assert(c<=65534);
 if(c<QGRID)return int(c);
 return int(QGRID+(c&(QGRID-1)))<<(int(c>>13)-1);
}
inline unsigned magencode(int x,bool ceilgrid){
 assert(0<=x&&x<=CAP);
 if(x<QGRID)return unsigned(x);
 int e=31-__builtin_clz(unsigned(x))-13;
 unsigned c=(unsigned(e)<<13)+((unsigned(x)+(ceilgrid?((1u<<e)-1):0u)) >> e);
 assert(c<=65534);
 return c;
}
inline V encode(int x){
 assert(-CAP<=x&&x<=CAP&&sgn*x>=0);
 // Downward rounding in SIGNED score order, including negative values.
 unsigned c=magencode(abs(x),x<0);
 // x always has sgn, except exact zero (allowed in oracle auxiliaries).
 return V(sgn>0?int(c)-32768:32766-int(c));
}
inline int decode(V v){
 assert(v!=SENT);
 unsigned c=sgn>0?unsigned(int(v)+32768):unsigned(32766-int(v));
 return sgn*magdecode(c);
}
vector<int> board,young; int divi,offset; uint64_t magic;
bool needrate=false;int fd=-1;vector<uint64_t> fileoff;
struct Rate{
 int num=0,den=1;bool have=false;
 void add(int a,int b){if(!needrate)return;a*=sgn;b*=sgn;assert(a>0&&b>0);
  if(!have||(sgn>0?int64_t(a)*den<int64_t(num)*b:int64_t(a)*den>int64_t(num)*b)){num=a;den=b;have=true;}}
 void merge(const Rate &x){if(!x.have)return;if(!have||(sgn>0?int64_t(x.num)*den<int64_t(num)*x.den:int64_t(x.num)*den>int64_t(num)*x.den)){*this=x;}}
};
unsigned rotateMask(unsigned S){return ((S<<1)&((1u<<t)-1))|(S>>(t-1));}
void ioexact(bool writing,void *data,size_t bytes,uint64_t offset){
 char *p=static_cast<char*>(data);while(bytes){size_t chunk=min<size_t>(bytes,1u<<30);
  ssize_t z=writing?pwrite(fd,p,chunk,off_t(offset)):pread(fd,p,chunk,off_t(offset));
  if(z<0&&errno==EINTR)continue;if(z<=0){perror(writing?"pwrite":"pread");abort();}
  p+=z;bytes-=z;offset+=z;
 }
}
int pc(unsigned m){return __builtin_popcount(m);} int largest(unsigned m){assert(m);return 31-__builtin_clz(m);}
int threshold(int b,int k,int j){return j<k?b:min(b,board[min(j,(int)board.size()-1)]);}
int upper(int b,int j){return b-min(b,young[min(j,(int)young.size()-1)]);}
unsigned hidden(int b,int k,int j,unsigned U){int a=threshold(b,k,j),z=upper(b,j);return a<z?U&(((1u<<z)-1)^((1u<<a)-1)):0u;}
// A subset of occupied physical sites, stable under insertion:
// first K0 occupied, all occupied sites below B, first K1 sites of each
// occupied run below Rlim. Each component can only LOSE old members.
unsigned selected(unsigned m){
 unsigned first=m;
 while(pc(first)>K0)first^=1u<<largest(first);
 unsigned interior=m;
 for(int i=1;i<=K1;i++)interior&=m<<i;
 return first|(m&((1u<<B)-1))|((m^interior)&((1u<<Rlim)-1));
}
void physicalOrder(unsigned m,unsigned chosen,int *out){
 int j=0;
 for(unsigned U=chosen;U;U&=U-1)out[j++]=__builtin_ctz(U);
 for(unsigned U=m^chosen;U;U&=U-1)out[j++]=__builtin_ctz(U);
 assert(j==pc(m));
}
struct PList{vector<C> c;bool ready=false;}; PList pats[J][J];
const vector<C>& patterns(int b,int k){auto &p=pats[b][k];if(p.ready)return p.c;p.ready=true;
 function<void(int,unsigned,C)> rec=[&](int j,unsigned U,C c){if(!U){p.c.push_back(c);return;}unsigned Q=hidden(b,k,j,U);for(unsigned V=U^Q;V;V&=V-1){int a=__builtin_ctz(V);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}if(Q){int a=largest(Q);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}};
 rec(0,(1u<<b)-1,0);sort(p.c.begin(),p.c.end());assert(adjacent_find(p.c.begin(),p.c.end())==p.c.end());return p.c;}
C canon(int b,int k,const int*q){unsigned U=(1u<<b)-1;C c=0;for(int j=0;j<b;j++){int T=threshold(b,k,j),Z=upper(b,j),a=q[j];if(T<=a&&a<Z){unsigned Q=hidden(b,k,j,U);assert(Q);a=largest(Q);}assert(U>>a&1);c|=C(a)<<(4*j);U^=1u<<a;}return c;}
int rankcode(int b,int k,const int*q){C c=canon(b,k,q);auto&v=patterns(b,k);auto i=lower_bound(v.begin(),v.end(),c);assert(i!=v.end()&&*i==c);return i-v.begin();}
struct Pair {uint32_t newest,oldest;}; using Maps=map<tuple<int,int,C>,vector<Pair>>;
Maps maps[J];
// perm encodes, in target selected-first order, the source code position
// of each surviving site; b denotes the inserted site. Unknown source
// ages can never be newly selected; exceptional relative ages are stable
// under either extreme insertion. Thus any canonical source completion works.
const Pair* getmap(int b,int k,int l,C perm){
 unsigned seen=0;
 for(int j=0;j<=b;j++){
  int i=(perm>>(4*j))&15;
  assert(i<=b&&!(seen>>i&1));seen|=1u<<i;
  assert(j>=l||i==b||i<k);
 }
 assert(seen==(1u<<(b+1))-1);
 auto [it,fresh]=maps[b].try_emplace({k,l,perm});auto&v=it->second;
 if(fresh){auto &p=patterns(b,k);v.resize(p.size());for(size_t a=0;a<p.size();a++){
  int q[J],qq[J];for(int j=0;j<b;j++)q[j]=(p[a]>>(4*j))&15;
  for(int j=0;j<=b;j++){int i=(perm>>(4*j))&15;qq[j]=i==b?b:q[i];}
  v[a].newest=rankcode(b+1,l,qq);
  for(int j=0;j<=b;j++){int i=(perm>>(4*j))&15;qq[j]=i==b?0:q[i]+1;}
  v[a].oldest=rankcode(b+1,l,qq);
 }}return v.data();}
struct Row{int m,k,off,P,nh,R;unsigned sel;int ord[J],gaps[J],target[J],rank[J];const Pair* mp[J];};
vector<Row> rows[J];vector<int> mrank;size_t nc[J];vector<vector<V>> layers[J];
void snapshot(){
 char path[]="/tmp/agent83-rate-XXXXXX";fd=mkstemp(path);assert(fd>=0);assert(unlink(path)==0);fileoff.resize((1u<<t)+1);uint64_t total=0;
 for(unsigned S=0;S<(1u<<t);S++){auto &v=layers[t][S];fileoff[S]=total;size_t bytes=v.size()*sizeof(V);ioexact(true,v.data(),bytes,total);total+=bytes;}
 fileoff[1u<<t]=total;assert(fdatasync(fd)==0);posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED);posix_fadvise(fd,0,0,POSIX_FADV_RANDOM);
 printf("# snapshot bytes=%llu\n",(unsigned long long)total);fflush(stdout);
}
void readprev(unsigned S,vector<V>&v){
 uint64_t bytes=fileoff[S+1]-fileoff[S];assert(bytes%sizeof(V)==0);v.resize(bytes/sizeof(V));ioexact(false,v.data(),bytes,fileoff[S]);
 posix_fadvise(fd,off_t(fileoff[S]),off_t(bytes),POSIX_FADV_DONTNEED);
}
void prepare(){mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.sel=selected(m);r.k=pc(r.sel);physicalOrder(m,r.sel,r.ord);r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;else r.R=y;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;else r.R=L;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++){r.target[j]=mrank[r.target[j]];
 const Row &next=rows[b+1][r.target[j]];
 assert((next.sel&r.m&~r.sel)==0);
 int pos[J];fill(pos,pos+J,b);
 for(int i=0;i<b;i++)pos[r.ord[i]]=i;
 C perm=0;
 for(int i=0;i<=b;i++)perm|=C(pos[next.ord[i]])<<(4*i);
 r.mp[j]=getmap(b,r.k,next.k,perm);}
 for(int p=0;p<=t;p++){layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(p-pc(S)<=G)layers[p][S].resize(nc[pc(S)]);}}
inline V down(int z){int v=z+offset;assert(v>=0);uint32_t q=(uint64_t(v)*magic)>>32;int r=int(q)-CAP;assert(-CAP<=r&&r<=CAP);return encode(r);}
void setdiv(int d){divi=d;offset=CAP*d;magic=((UINT64_C(1)<<32)+d-1)/d;assert(2ull*CAP*d*d<(1ull<<32));}
inline int runmin(int h,int slope){return h==G?h*slope:h*min(0,slope);} // saturated tail has exactly G leading occupied sites
struct Scratch {vector<V> f,l,oldf,oldl;};
void job(int p,int S,Scratch &scratch,Rate &rr){
 int b=pc(S),h=p-b;auto&cur=layers[p][S];auto&far=layers[p+1][S];const V* low=b<L?layers[p+1][S|(1u<<p)].data():nullptr;bool full=p==t-1;
 V* of=nullptr,*ol=nullptr;const V*pf=nullptr,*pl=nullptr;
 if(full){
  if(h<G){scratch.f.resize(far.size());of=scratch.f.data();if(needrate){readprev(rotateMask(S),scratch.oldf);assert(scratch.oldf.size()==far.size());pf=scratch.oldf.data();}}
  if(b<L){auto&old=layers[t][S|(1u<<p)];scratch.l.resize(old.size());fill(scratch.l.begin(),scratch.l.end(),SENT);ol=scratch.l.data();
   if(needrate){readprev(rotateMask(S|(1u<<p)),scratch.oldl);assert(scratch.oldl.size()==old.size());pl=scratch.oldl.data();}}
 }
 for(const auto&r:rows[b]){
  int k=r.nh;const V*in[J];V*out[J];const V*old[J];
  for(int j=0;j<k;j++){int off=rows[b+1][r.target[j]].off;in[j]=low+off;if(full){out[j]=ol+off;if(needrate)old[j]=pl+off;}}
  for(int a=0;a<r.P;a++){
   int idx=r.off+a,f=h<G?decode(far[idx]):0,z=G*f,w[J+1];w[0]=0;
   for(int j=0;j<k;j++){int v=decode(in[j][r.mp[j][a].newest]);w[j+1]=v;z+=r.gaps[j]*v;}
   int slope=w[k]-f,base=z+runmin(h,slope);if(needrate)rr.add(base,decode(cur[idx]));cur[idx]=down(base);
   if(full){
    if(of){int val=z+runmin(h+1,slope);if(needrate)rr.add(val,decode(pf[idx]));of[idx]=down(val);}
    for(int j=0;j<k;j++){int d=w[j]-w[j+1],val=(j+1<k?base:z+runmin(h,slope+d))+r.gaps[j]*d;
     int q=r.mp[j][a].oldest;if(needrate)rr.add(val,decode(old[j][q]));V &v=out[j][q];V a=down(val);if(a<v)v=a;}
   }
  }
 }
 if(full){if(of)copy(scratch.f.begin(),scratch.f.end(),far.begin());if(b<L)copy(scratch.l.begin(),scratch.l.end(),layers[t][S|(1u<<p)].begin());}
}
Rate step(){
 Rate all;if(needrate)snapshot();
 for(int p=0;p<t;p++){
#pragma omp parallel
 {Scratch scratch;Rate rr;
#pragma omp for schedule(dynamic,1)
  for(int S=0;S<(1<<p);S++)if(pc(S)<=L&&p-pc(S)<=G)job(p,S,scratch,rr);
#pragma omp critical
  all.merge(rr);
 }
 }
 vector<vector<V>> rotated(1u<<t);for(unsigned S=0;S<(1u<<t);S++)rotated[rotateMask(S)].swap(layers[t][S]);layers[t].swap(rotated);
 if(needrate){assert(close(fd)==0);fd=-1;}return all;
}
int floorDiv(int64_t x,int64_t d){return x/d-(x<0&&x%d);}
void init(){int scale=1;size_t total=0,full=0;for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++){int b=pc(S);auto&v=layers[p][S];if(v.empty())continue;total+=v.size();if(p==t)full+=v.size();for(auto&r:rows[b]){int R=r.R;if(R==L&&sgn>0)R+=p-b; // hidden tail min sign; R=L requires all L occupied
 int f=CAP*sgn;assert(abs(f)<=CAP);fill(v.begin()+r.off,v.begin()+r.off+r.P,encode(f));}}
 printf("n=%d t=%d L=%d K=%d B=%d R=%d Rlim=%d board=",n,t,L,K0,B,K1,Rlim);for(int a:board)printf("%d,",a);printf(" young=");for(int a:young)printf("%d,",a);printf(" count=1 sign=%d A=%d D=%d cap=%d full=%zu total=%zu\n",sgn,A,D,CAP,full,total);fflush(stdout);}
struct Proj{int p,S,b,idx;};
Proj project(const vector<int>&q){
 int p=q.size(),S=0,b=0,m=0,age[J],a[J],j=0;for(int i=0;i<p;i++)if(q[i]<L){S|=1u<<i;m|=1u<<q[i];age[q[i]]=b++;}
 const auto&r=rows[b][mrank[m]];
 for(int j=0;j<b;j++)a[j]=age[r.ord[j]];
 return {p,S,b,r.off+rankcode(b,r.k,a)};
}
void oracle(){
 assert(n<=8&&t<=5);
 // Exhaust all representable magnitudes and both rounding directions for current sign.
 V prev=encode(0);
 for(int m=0;m<=CAP;m++){
  V v=encode(sgn*m);int y=decode(v);assert(y<=sgn*m);
  assert(sgn>0?v>=prev:v<=prev);prev=v;
  unsigned e=m<QGRID?0:unsigned(31-__builtin_clz(unsigned(m))-13);
  assert(sgn*m-y<int(1u<<e));
 }
 mt19937 rng(830221);vector<vector<V>> orig[J],brute[J];vector<vector<int>> raw[J];
 for(int p=0;p<=t;p++){
  for(auto &v:layers[p])for(auto &x:v)x=encode(sgn*(1+int(rng()%CAP)));
  orig[p]=layers[p];brute[p]=layers[p];raw[p].resize(1u<<p);
  for(unsigned S=0;S<(1u<<p);S++){fill(brute[p][S].begin(),brute[p][S].end(),SENT);raw[p][S].assign(layers[p][S].size(),INT32_MAX);}
 }
 needrate=true;setdiv(n);Rate got=step();unsigned full=(1u<<n)-1;size_t count=0;vector<int>q;
 // Independent direct semantic keys, not using the selected-first rank code.
 // A two-way map catches either unintended collisions or artificial splitting.
 map<vector<int>,tuple<int,int,int>> semantic;
 map<tuple<int,int,int>,vector<int>> back;
 function<void(unsigned)> walk=[&](unsigned O){
  count++;Proj P=project(q);
  unsigned m=O&((1u<<L)-1);int b=pc(m),ord=0;
  vector<int> key{P.p,P.S,int(m)};
  int ages[J];fill(ages,ages+J,-1);
  int visible=0;for(int x:q)if(x<L)ages[x]=visible++;
  assert(visible==b);
  for(int x=0;x<L;x++)if(m>>x&1){
   int r=0;for(int y=x-1;y>=0&&(m>>y&1);y--)r++;
   bool exact=ord<K0||x<B||(x<Rlim&&r<K1);
   int a=ages[x];
   key.push_back(exact||a<board[0]||a>=b-young[0]?a:-1);ord++;
  }
  auto idx=make_tuple(P.p,P.S,P.idx);
  auto [si,snew]=semantic.emplace(key,idx);assert(snew||si->second==idx);
  auto [bi,bnew]=back.emplace(idx,key);assert(bnew||bi->second==key);
  vector<int> surv=q;if(P.p==t)surv.erase(surv.begin());int row=0;
  for(int a=0;a<n;a++){unsigned vac=(full^O)&((1u<<(a+1))-1);if(!vac)continue;int y=largest(vac);auto qq=surv;qq.push_back(y);Proj T=project(qq);row+=decode(orig[T.p][T.S][T.idx]);}
  auto &z=brute[P.p][P.S][P.idx];z=min(z,encode(floorDiv(row,n)));raw[P.p][P.S][P.idx]=min(raw[P.p][P.S][P.idx],row);
  if(P.p<t)for(unsigned u=full^O;u;u&=u-1){int x=__builtin_ctz(u);q.push_back(x);walk(O|(1u<<x));q.pop_back();}
 };
 walk(0);Rate want;for(int p=0;p<=t;p++){assert(layers[p]==brute[p]);for(unsigned S=0;S<(1u<<p);S++)for(size_t i=0;i<raw[p][S].size();i++)want.add(raw[p][S][i],decode(orig[p][S][i]));}
 assert(got.have&&want.have&&int64_t(got.num)*want.den==int64_t(want.num)*got.den);
 size_t states=0;for(int p=0;p<=t;p++)for(const auto&v:layers[p])states+=v.size();
 assert(states==semantic.size()&&states==back.size());
 cout<<"SELFTEST PASS literal_queues="<<count<<" semantic_classes="<<states<<" raw_rate="<<got.num<<"/"<<got.den<<" disk=1"<<endl;
}
int main(int argc,char**argv){
 // n t L K F R Rlim old young sign target_num target_den H
 assert(argc==14);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K0=atoi(argv[4]);B=atoi(argv[5]);K1=atoi(argv[6]);Rlim=atoi(argv[7]);
 board={atoi(argv[8])};young={atoi(argv[9])};
 sgn=atoi(argv[10]);A=atoi(argv[11]);D=atoi(argv[12]);H=atoi(argv[13]);G=n-L;
 assert(t>=1&&t<=12&&L>=1&&L<=18&&G>=0&&t<n&&K0>=0&&K0<=t&&B>=0&&B<=L&&K1>=0&&K1<=L&&Rlim>=0&&Rlim<=L&&board[0]>=0&&board[0]<=t&&young[0]>=0&&young[0]<=t&&abs(sgn)==1&&A>=0&&D>0);
 prepare();init();
#ifdef ORACLE
 oracle();return 0;
#endif
 Rate rr;
 for(int h=0;h<=H;h++){
  int mn=CAP+1,mx=-CAP-1;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
  for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(V x:layers[p][S]){mn=min(mn,decode(x));mx=max(mx,decode(x));}
  assert(mn>=-CAP&&mx<=CAP&&(sgn>0?mn>0:mx<0));
  int rn=rr.have?rr.num:0,rd=rr.have?rr.den:1;
  printf("h %d div %d min %d max %d empty %d rate %d/%d approx %.12f\n",h,h?divi:0,mn,mx,decode(layers[0][0][0]),rn,rd,double(rn)/rd);fflush(stdout);
  if(h==H||(rr.have&&sgn*(int64_t(D)*rn-int64_t(A)*rd)>=0&&h>=24))break;
  needrate=h>=25&&(h%5==0||h==H-1);
  setdiv(max(1,(n*max(abs(mn),abs(mx))+CAP-1)/CAP));rr=step();
 }
}
