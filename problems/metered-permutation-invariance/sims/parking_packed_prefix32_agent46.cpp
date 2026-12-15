// Agent46: packed 12-bit selected-age tail, exact directed count transfer.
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
using V=uint16_t;using C=uint64_t;using I=int64_t;
// Seven shifted dyadic octaves (4095 codes) and an exact packed sentinel.
constexpr int J=19,Q=585,BS=12,E=7,CAP=(2*Q-1)<<(BS+E-1),SENT=4095;
int n,t,L,G,G1,G2,K,O,Y,TO,TY,sgn,H,B,QLOW;vector<int> detail;bool needrate;int divi;uint64_t magic,offset;
inline V encode(int x){assert(sgn*x>0&&abs(x)<=CAP);unsigned m=abs(x);assert(m>=unsigned(Q<<BS));int e=0;while(e<E-1&&m>=unsigned(Q<<(BS+e+1)))e++;unsigned step=1u<<(BS+e);unsigned a=(m+(sgn<0?step-1:0))>>(BS+e);unsigned c=e*Q+a-Q;assert(c<E*Q);return V(sgn>0?c:SENT-1-c);}
inline int decode(V v){assert(v!=SENT);unsigned c=sgn>0?unsigned(v):unsigned(SENT-1-v);assert(c<E*Q);return sgn*int((Q+c%Q)<<(BS+c/Q));}
int fd=-1;vector<uint64_t> fileoff;
void io(bool write,void *buf,size_t bytes,uint64_t off){char*p=(char*)buf;while(bytes){size_t chunk=min<size_t>(bytes,1u<<30);ssize_t z=write?pwrite(fd,p,chunk,off):pread(fd,p,chunk,off);if(z<0&&errno==EINTR)continue;if(z<=0){perror("snapshot");abort();}p+=z;bytes-=z;off+=z;}}
int pc(unsigned m){return __builtin_popcount(m);}int largest(unsigned m){assert(m);return 31-__builtin_clz(m);}
unsigned hidden(int b,int k,int j,unsigned U){int a=j<k?b:min(b,O),z=b-min(b,Y);return a<z?U&(((1u<<z)-1)^((1u<<a)-1)):0u;}
vector<C> pats[J][J];bool ready[J][J];
const vector<C>& patterns(int b,int k){if(ready[b][k])return pats[b][k];ready[b][k]=true;auto &v=pats[b][k];
 function<void(int,unsigned,C)> rec=[&](int j,unsigned U,C c){if(!U){v.push_back(c);return;}unsigned Q=hidden(b,k,j,U);for(unsigned A=U^Q;A;A&=A-1){int a=__builtin_ctz(A);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}if(Q){int a=largest(Q);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}};
 rec(0,(1u<<b)-1,0);sort(v.begin(),v.end());assert(adjacent_find(v.begin(),v.end())==v.end());return v;}
C canon(int b,int k,const int*q){unsigned U=(1u<<b)-1;C c=0;for(int j=0;j<b;j++){int a=q[j];if(j>=k&&a>=min(b,O)&&a<b-min(b,Y)){unsigned Q=hidden(b,k,j,U);assert(Q);a=largest(Q);}assert(U>>a&1);c|=C(a)<<(4*j);U^=1u<<a;}return c;}
int rankcode(int b,int k,const int*q){C c=canon(b,k,q);auto&v=patterns(b,k);auto i=lower_bound(v.begin(),v.end(),c);assert(i!=v.end()&&*i==c);return i-v.begin();}
struct Pair{uint32_t newest,oldest;};map<tuple<int,int,int>,vector<Pair>> maps[J];
const Pair* getmap(int b,int k,int l,int h){assert(l-(h<l)<=k);auto &v=maps[b][{k,l,h}];if(v.empty()){auto&p=patterns(b,k);v.resize(p.size());for(size_t a=0;a<p.size();a++){int q[J],qq[J];for(int j=0;j<b;j++)q[j]=(p[a]>>(4*j))&15;
 for(int j=0;j<=b;j++)qq[j]=j==h?b:q[j-(j>h)];v[a].newest=rankcode(b+1,l,qq);
 for(int j=0;j<=b;j++)qq[j]=j==h?0:q[j-(j>h)]+1;v[a].oldest=rankcode(b+1,l,qq);
 }}return v.data();}
struct Row{int m,k,off,P,nh,gaps[J],target[J],rank[J];const Pair* mp[J];};
vector<Row> rows[J];vector<int> mrank;size_t nc[J];struct Packed {size_t n=0;vector<uint8_t> data;
 size_t size()const{return n;}size_t bytes()const{return data.size();}
 void resize(size_t m){n=m;data.resize(3*(m/2)+(m%2?2:0));}
 V operator[](size_t i)const{size_t j=3*(i>>1);return i&1?V((data[j+1]>>4)|(unsigned(data[j+2])<<4)):V(data[j]|((unsigned(data[j+1])&15)<<8));}
 void assign(size_t m,V v){resize(m);for(size_t i=0;i+1<m;i+=2){size_t j=3*(i>>1);data[j]=v;data[j+1]=(v>>8)|(v<<4);data[j+2]=v>>4;}if(m&1){size_t j=3*(m>>1);data[j]=v;data[j+1]=v>>8;}}
 void pack(const vector<V>&v){assert(v.size()==n);for(size_t i=0;i+1<n;i+=2){size_t j=3*(i>>1);data[j]=v[i];data[j+1]=(v[i]>>8)|(v[i+1]<<4);data[j+2]=v[i+1]>>4;}if(n&1){size_t j=3*(n>>1);data[j]=v[n-1];data[j+1]=v[n-1]>>8;}}
 void swap(Packed&x){std::swap(n,x.n);data.swap(x.data);}
};
vector<Packed> layers[J];
unsigned rot(unsigned S){return ((S<<1)&((1u<<t)-1))|(S>>(t-1));}
bool feasible(int p,int S){return pc(S)<=L&&p-pc(S)<=G;}
struct Tail{int a,mask;};vector<Tail> tails[J];map<pair<int,int>,int> tailrank[J];
struct TMap{int newest[2],oldest[2];};vector<TMap> tmaps[J];
int selected(int h){int o=min(h,TO),y=min(h,TY);return ((1<<o)-1)|(((1<<h)-1)^((1<<(h-y))-1));}
void prepare_tails(){for(int h=0;h<=min(G,t);h++){int sel=selected(h),anon=h-pc(sel);for(int a=max(0,h-G2);a<=min(h,G1);a++)for(int m=sel;;m=(m-1)&sel){if(pc(m)<=a&&a-pc(m)<=anon){tailrank[h][{a,m}]=tails[h].size();tails[h].push_back({a,m});}if(!m)break;}}
 for(int h=0;h<min(G,t);h++)for(auto [a,m]:tails[h]){TMap z{};int mask=m,r=a-pc(m),anon=((1<<h)-1)^selected(h);for(int j=0;j<h&&r;j++)if(anon>>j&1){mask|=1<<j;r--;}assert(!r);for(int d=0;d<2;d++){int a2=a+(d==0);if(a2>G1||h+1-a2>G2){z.newest[d]=z.oldest[d]=-1;continue;}int nn=(mask|((d==0)<<h))&selected(h+1),oo=((mask<<1)|(d==0))&selected(h+1);z.newest[d]=tailrank[h+1].at({a2,nn});z.oldest[d]=tailrank[h+1].at({a2,oo});}tmaps[h].push_back(z);}}
size_t count(int p,int S){if(!feasible(p,S))return 0;int b=pc(S);return nc[b]*tails[p-b].size();}
// Least backward insertion-closed extension of targeted prefix demands.
// B=0 yields the original constant-K board. Otherwise require K+1 when
// the first B sites have >=K+1 occupants and the first QLOW are occupied.
void make_detail(){int N=1<<L;detail.resize(N);deque<int> work;vector<bool> queued(N);
 for(int m=0;m<N;m++){int b=pc(m);if(b>t)continue;int demand=K+(B>0&&pc(m&((1u<<B)-1))>=K+1&&(m&((1u<<QLOW)-1))==((1u<<QLOW)-1));detail[m]=min(b,demand);work.push_back(m);queued[m]=true;}
 while(!work.empty()){int z=work.front();work.pop_front();queued[z]=false;for(unsigned A=z;A;A&=A-1){int y=__builtin_ctz(A),m=z^(1u<<y),r=pc(m&((1u<<y)-1));int v=detail[z]-(r<detail[z]);if(detail[m]<v){detail[m]=v;if(!queued[m]){queued[m]=true;work.push_back(m);}}}}
 for(int m=0;m<N;m++)if(pc(m)<t)for(int y=0;y<L;y++)if(!(m>>y&1)){int z=m|(1u<<y),r=pc(m&((1u<<y)-1));assert(detail[z]-(r<detail[z])<=detail[m]);}
}
void prepare(){assert(G1>=0&&G2>=0&&n>t);make_detail();prepare_tails();mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.k=detail[m];r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++){r.target[j]=mrank[r.target[j]];r.mp[j]=getmap(b,r.k,rows[b+1][r.target[j]].k,r.rank[j]);}
 size_t all=0,full=0;for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++){size_t z=count(p,S);all+=z;if(p==t)full+=z;}
 printf("n=%d t=%d L=%d G1=%d G2=%d K=%d old=%d young=%d TO=%d TY=%d count=1 sign=%d cap=%d full=%zu total=%zu B=%d QLOW=%d\n",n,t,L,G1,G2,K,O,Y,TO,TY,sgn,CAP,full,all,B,QLOW);fflush(stdout);
 const char*maxcells=getenv("MAX_CELLS");if(maxcells)assert(full<=strtoull(maxcells,nullptr,10));layers[t].resize(1u<<t);for(int S=0;S<(1<<t);S++)layers[t][S].assign(count(t,S),encode(sgn*CAP));
}
void setdiv(int d){divi=d;offset=uint64_t(CAP)*d;magic=d>1?UINT64_MAX/d+1:0;assert(2*(__uint128_t)CAP*d*d<(__uint128_t(1)<<64));}
inline V down(I z){I zz=z+I(offset);assert(zz>=0);uint64_t q=divi>1?uint64_t((__uint128_t(zz)*magic)>>64):zz;I r=I(q)-CAP;assert(-CAP<=r&&r<=CAP);return encode(int(r));}
// Each contiguous hidden group chooses one independently realizable leading run.
template<class T> inline T tail_min(T z,int a,int b,T f,T g){assert(a<=G1&&b<=G2);T sum=0,prev=z;if(a==G1)sum+=G1*prev;else{sum+=G1*f+a*min(T(0),prev-f);prev=f;}if(b==G2)sum+=G2*prev;else sum+=G2*g+b*min(T(0),prev-g);return sum;}
struct Rate{I a=0,b=1;bool have=false;void add(I x,I y){if(!needrate)return;x*=sgn;y*=sgn;assert(x>0&&y>0);if(!have||(sgn>0?__int128(x)*b<__int128(a)*y:__int128(x)*b>__int128(a)*y)){a=x;b=y;have=true;}}
 void merge(const Rate&r){if(r.have&&(!have||(sgn>0?__int128(r.a)*b<__int128(a)*r.b:__int128(r.a)*b>__int128(a)*r.b)))*this=r;}};
void snapshot(){char p[]="/tmp/selected46-XXXXXX";fd=mkstemp(p);assert(fd>=0);assert(unlink(p)==0);fileoff.resize((1u<<t)+1);uint64_t tot=0;for(int S=0;S<(1<<t);S++){auto&v=layers[t][S];fileoff[S]=tot;io(true,v.data.data(),v.bytes(),tot);tot+=v.bytes();}fileoff[1u<<t]=tot;assert(fdatasync(fd)==0);posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED);}
void readprev(unsigned S,Packed&v){size_t bytes=fileoff[S+1]-fileoff[S];v.resize(count(t,S));assert(v.bytes()==bytes);io(false,v.data.data(),bytes,fileoff[S]);posix_fadvise(fd,fileoff[S],bytes,POSIX_FADV_DONTNEED);}
struct Scratch{vector<V> out[2];Packed old[2];};
void job(int S,Scratch &scratch,Rate &rr){int p=t-1,b=pc(S),h=p-b;assert(feasible(p,S));bool ok[2]={h<G,b<L};const Packed* in[2]={};V* out[2]={};const Packed* old[2]={};
 for(int d=0;d<2;d++)if(ok[d]){auto&v=layers[t][S|(d<<p)];in[d]=&v;scratch.out[d].resize(v.size());fill(scratch.out[d].begin(),scratch.out[d].end(),SENT);out[d]=scratch.out[d].data();if(needrate){readprev(rot(S|(d<<p)),scratch.old[d]);old[d]=&scratch.old[d];}}
 for(int z=0;z<int(tails[h].size());z++){auto [a1,mask]=tails[h][z];int a2=h-a1;TMap tm{};if(h<G)tm=tmaps[h][z];size_t lo=z*nc[b],hi=ok[1]?z*nc[b+1]:0;
  for(const auto&r:rows[b]){int k=r.nh;size_t voff[J];V*vout[J];for(int j=0;j<k;j++){size_t off=hi+rows[b+1][r.target[j]].off;voff[j]=off;vout[j]=out[1]+off;}
   for(int a=0;a<r.P;a++){int idx=r.off+a;I f=a1<G1?decode((*in[0])[size_t(tm.newest[0])*nc[b]+idx]):0,g=a2<G2?decode((*in[0])[size_t(tm.newest[1])*nc[b]+idx]):0,A=0,w[J+1];w[0]=0;for(int j=0;j<k;j++){I v=decode((*in[1])[voff[j]+r.mp[j][a].newest]);w[j+1]=v;A+=r.gaps[j]*v;}I tail=tail_min(w[k],a1,a2,f,g);
    for(int d=0;d<2;d++)if((d==0?a1<G1:a2<G2)){I val=A+tail_min(w[k],a1+(d==0),a2+(d==1),f,g);size_t i=size_t(tm.oldest[d])*nc[b]+idx;if(needrate)rr.add(val,decode((*old[0])[i]));out[0][i]=min(out[0][i],down(val));}
    for(int j=0;j<k;j++){I val=A+r.gaps[j]*(w[j]-w[j+1])+(j+1<k?tail:tail_min(w[j],a1,a2,f,g));int q=r.mp[j][a].oldest;if(needrate)rr.add(val,decode((*old[1])[voff[j]+q]));V &v=vout[j][q];V enc=down(val);if(enc<v)v=enc;}
   }
  }
 }
 for(int d=0;d<2;d++)if(ok[d]){auto&v=layers[t][S|(d<<p)];assert(v.size()==scratch.out[d].size());for(V x:scratch.out[d])assert(x!=SENT);v.pack(scratch.out[d]);}}
Rate step(){Rate all;if(needrate)snapshot();int p=t-1;
#pragma omp parallel
 {Scratch scratch;Rate rr;
#pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++)if(feasible(p,S))job(S,scratch,rr);
#pragma omp critical
 all.merge(rr);}
 vector<Packed> rotated(1u<<t);for(unsigned S=0;S<(1u<<t);S++)rotated[rot(S)].swap(layers[t][S]);layers[t].swap(rotated);if(needrate){assert(close(fd)==0);fd=-1;}return all;}
using Z=__int128_t;using UZ=__uint128_t;
// Compute prefix at a terminal mask without allocating huge 128-bit copies of full fibers.
// This overload represents a child by either its exact prefix vector or its terminal int16 array.
uint64_t pmagic,poffset;
inline int32_t pdown(I z){I zz=z+I(poffset);assert(zz>=0);uint64_t q=uint64_t((__uint128_t(zz)*pmagic)>>64);I r=I(q)-CAP;assert(-CAP<=r&&r<=CAP);return int32_t(r);}
struct Child {vector<int32_t> x;const Packed*v=nullptr;I at(size_t i)const{return v?I(decode((*v)[i])):x[i];}};
Child prefix_stream(int p,int S){assert(feasible(p,S));if(p==t){Child a;a.v=&layers[t][S];return a;}int b=pc(S),h=p-b;Child far,low;
 if(p<2){
#pragma omp taskgroup
  {
   if(h<G){
#pragma omp task shared(far) firstprivate(p,S)
    far=prefix_stream(p+1,S);
   }
   if(b<L){
#pragma omp task shared(low) firstprivate(p,S)
    low=prefix_stream(p+1,S|(1u<<p));
   }
  }
 }else{if(h<G)far=prefix_stream(p+1,S);if(b<L)low=prefix_stream(p+1,S|(1u<<p));}Child result;result.x.resize(count(p,S));
 for(int z=0;z<int(tails[h].size());z++){auto [a1,mask]=tails[h][z];int a2=h-a1;TMap tm{};if(h<G)tm=tmaps[h][z];size_t lo=z*nc[b],hi=b<L?z*nc[b+1]:0;
  for(auto&r:rows[b]){int k=r.nh;size_t off[J];for(int j=0;j<k;j++)off[j]=hi+rows[b+1][r.target[j]].off;
   for(int a=0;a<r.P;a++){int idx=r.off+a;I f=a1<G1?far.at(size_t(tm.newest[0])*nc[b]+idx):0,g=a2<G2?far.at(size_t(tm.newest[1])*nc[b]+idx):0,A=0,last=0;for(int j=0;j<k;j++){last=low.at(off[j]+r.mp[j][a].newest);A+=r.gaps[j]*last;}result.x[lo+idx]=pdown(A+tail_min(last,a1,a2,f,g));}}
 }return result;}
string dec(Z x){bool neg=x<0;UZ v=neg?UZ(-x):UZ(x);string s;do{s.push_back(char('0'+v%10));v/=10;}while(v);if(neg)s.push_back('-');reverse(s.begin(),s.end());return s;}
int main(int argc,char**argv){assert(argc==12||argc==14);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);G1=atoi(argv[4]);K=atoi(argv[5]);O=atoi(argv[6]);Y=atoi(argv[7]);TO=atoi(argv[8]);TY=atoi(argv[9]);sgn=atoi(argv[10]);H=atoi(argv[11]);B=argc==14?atoi(argv[12]):0;QLOW=argc==14?atoi(argv[13]):0;assert(0<=QLOW&&QLOW<=B&&B<=L);G=n-L;G2=G-G1;assert(t>=1&&t<=12&&L>=1&&L<=18&&G1>=0&&G2>=0&&n>t&&0<=K&&K<=t&&0<=O&&O<=t&&0<=Y&&Y<=t&&0<=TO&&TO<=t&&0<=TY&&TY<=t&&H>=0&&abs(sgn)==1);UZ bound=UZ(CAP)*4,lim=(UZ(1)<<127)-1;for(int j=0;j<t;j++){assert(bound<=lim/n);bound*=n;}
 prepare();pmagic=UINT64_MAX/n+1;poffset=uint64_t(CAP)*n;assert(2*(__uint128_t)CAP*n*n<(__uint128_t(1)<<64));puts("# mode fullonly=1 packed12=1 selected-split-tail=1 directed-prefix32=1");Rate rr;int prefstart=0,preflast=H,prefstride=1;const char*ss=getenv("PREFIX_START"),*ee=getenv("PREFIX_LAST"),*pp=getenv("PREFIX_STRIDE");if(ss)prefstart=atoi(ss);if(ee)preflast=atoi(ee);if(pp)prefstride=atoi(pp);assert(prefstart>=0&&prefstride>0);
 for(int h=0;h<=H;h++){int mn=CAP+1,mx=-CAP-1;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(size_t i=0;i<layers[t][S].size();i++){V x=layers[t][S][i];mn=min(mn,decode(x));mx=max(mx,decode(x));}
 assert(mn>=-CAP&&mx<=CAP&&(sgn>0?mn>0:mx<0));printf("h %d div %d min %d max %d rate %lld/%lld approx %.12f\n",h,h?divi:0,mn,mx,(long long)rr.a,(long long)rr.b,double(rr.a)/rr.b);fflush(stdout);
 if((h>=prefstart&&h<=preflast&&(h-prefstart)%prefstride==0)||(h>preflast&&h>=10&&(h%5==0||h==H-1))){Child pref;
#pragma omp parallel
 {
#pragma omp single
  pref=prefix_stream(0,0);
 }
 assert(pref.x.size()==1&&sgn*pref.x[0]>0);Z scaled=pref.x[0];for(int j=0;j<t;j++)scaled*=n;printf("prefix h %d length %d signed %s\n",h,h+t,dec(scaled).c_str());fflush(stdout);}if(h==H)break;needrate=h>=10&&(h%5==0||h==H-1);setdiv(max(I(1),(n*I(max(abs(mn),abs(mx)))+CAP-1)/CAP));rr=step();}return 0;}
