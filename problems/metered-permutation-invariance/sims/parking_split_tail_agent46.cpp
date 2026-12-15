// Agent46: two hidden age groups + compressed visible Ferrers, exact count rows.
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
int n,t,L,G,G1,G2,K,O,Y,sgn,H,B,QLOW;int pow3[J];vector<uint8_t> h1,h2;vector<int> detail;bool needrate;int divi;uint64_t magic,offset;
inline V encode(int x){assert(sgn*x>0&&abs(x)<=CAP);unsigned m=abs(x);assert(m>=unsigned(Q<<BS));int e=0;while(e<E-1&&m>=unsigned(Q<<(BS+e+1)))e++;unsigned step=1u<<(BS+e);unsigned a=(m+(sgn<0?step-1:0))>>(BS+e);unsigned c=e*Q+a-Q;assert(c<E*Q);return V(sgn>0?int(c)-32768:32766-int(c));}
inline int decode(V v){assert(v!=SENT);unsigned c=sgn>0?unsigned(int(v)+32768):unsigned(32766-int(v));assert(c<E*Q);return sgn*int((Q+c%Q)<<(BS+c/Q));}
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
vector<Row> rows[J];vector<int> mrank;size_t nc[J];vector<vector<V>> layers[J];
unsigned rot(unsigned S){return (3*S)%pow3[t]+S/pow3[t-1];}
int visible(int p,int S){return p-h1[S]-h2[S];}
bool feasible(int p,int S){return visible(p,S)<=L&&h1[S]<=G1&&h2[S]<=G2;}
// Least backward insertion-closed extension of targeted prefix demands.
// B=0 yields the original constant-K board. Otherwise require K+1 when
// the first B sites have >=K+1 occupants and the first QLOW are occupied.
void make_detail(){int N=1<<L;detail.resize(N);deque<int> work;vector<bool> queued(N);
 for(int m=0;m<N;m++){int b=pc(m);if(b>t)continue;int demand=K+(B>0&&pc(m&((1u<<B)-1))>=K+1&&(m&((1u<<QLOW)-1))==((1u<<QLOW)-1));detail[m]=min(b,demand);work.push_back(m);queued[m]=true;}
 while(!work.empty()){int z=work.front();work.pop_front();queued[z]=false;for(unsigned A=z;A;A&=A-1){int y=__builtin_ctz(A),m=z^(1u<<y),r=pc(m&((1u<<y)-1));int v=detail[z]-(r<detail[z]);if(detail[m]<v){detail[m]=v;if(!queued[m]){queued[m]=true;work.push_back(m);}}}}
 for(int m=0;m<N;m++)if(pc(m)<t)for(int y=0;y<L;y++)if(!(m>>y&1)){int z=m|(1u<<y),r=pc(m&((1u<<y)-1));assert(detail[z]-(r<detail[z])<=detail[m]);}
}
void prepare(){assert(G1>=0&&G2>=0&&n>t);make_detail();pow3[0]=1;for(int p=1;p<=t;p++)pow3[p]=3*pow3[p-1];h1.resize(pow3[t]);h2.resize(pow3[t]);for(int S=1;S<pow3[t];S++){h1[S]=h1[S/3]+(S%3==1);h2[S]=h2[S/3]+(S%3==2);}mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.k=detail[m];r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++){r.target[j]=mrank[r.target[j]];r.mp[j]=getmap(b,r.k,rows[b+1][r.target[j]].k,r.rank[j]);}
 size_t all=0,full=0;for(int p=0;p<=t;p++){layers[p].resize(pow3[p]);for(int S=0;S<pow3[p];S++){auto &v=layers[p][S];if(!feasible(p,S))continue;v.assign(nc[visible(p,S)],encode(sgn*CAP));all+=v.size();if(p==t)full+=v.size();}}
 printf("n=%d t=%d L=%d G1=%d G2=%d K=%d old=%d young=%d count=1 sign=%d cap=%d full=%zu total=%zu B=%d QLOW=%d\n",n,t,L,G1,G2,K,O,Y,sgn,CAP,full,all,B,QLOW);fflush(stdout);
}
void setdiv(int d){divi=d;offset=uint64_t(CAP)*d;magic=d>1?UINT64_MAX/d+1:0;assert(2*(__uint128_t)CAP*d*d<(__uint128_t(1)<<64));}
inline V down(I z){I zz=z+I(offset);assert(zz>=0);uint64_t q=divi>1?uint64_t((__uint128_t(zz)*magic)>>64):zz;I r=I(q)-CAP;assert(-CAP<=r&&r<=CAP);return encode(int(r));}
// Each contiguous hidden group chooses one independently realizable leading run.
inline I tail_min(I z,int a,int b,I f,I g){assert(a<=G1&&b<=G2);I sum=0,prev=z;if(a==G1)sum+=G1*prev;else{sum+=G1*f+a*min(I(0),prev-f);prev=f;}if(b==G2)sum+=G2*prev;else sum+=G2*g+b*min(I(0),prev-g);return sum;}
struct Rate{I a=0,b=1;bool have=false;void add(I x,I y){if(!needrate)return;x*=sgn;y*=sgn;assert(x>0&&y>0);if(!have||(sgn>0?__int128(x)*b<__int128(a)*y:__int128(x)*b>__int128(a)*y)){a=x;b=y;have=true;}}
 void merge(const Rate&r){if(r.have&&(!have||(sgn>0?__int128(r.a)*b<__int128(a)*r.b:__int128(r.a)*b>__int128(a)*r.b)))*this=r;}};
void snapshot(){char p[]="/tmp/split46-XXXXXX";fd=mkstemp(p);assert(fd>=0);assert(unlink(p)==0);fileoff.resize(pow3[t]+1);uint64_t tot=0;for(int S=0;S<pow3[t];S++){auto&v=layers[t][S];fileoff[S]=tot;io(true,v.data(),v.size()*sizeof(V),tot);tot+=v.size()*sizeof(V);}fileoff[pow3[t]]=tot;assert(fdatasync(fd)==0);posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED);}
void readprev(unsigned S,vector<V>&v){size_t bytes=fileoff[S+1]-fileoff[S];v.resize(bytes/sizeof(V));io(false,v.data(),bytes,fileoff[S]);posix_fadvise(fd,fileoff[S],bytes,POSIX_FADV_DONTNEED);}
struct Scratch{vector<V> out[3],old[3];};
void job(int p,int S,Scratch &scratch,Rate &rr){int b=visible(p,S),a1=h1[S],a2=h2[S];auto&cur=layers[p][S];bool full=p==t-1;assert(feasible(p,S));bool ok[3]={b<L,a1<G1,a2<G2};V* in[3]={};V* out[3]={};V* old[3]={};
 for(int d=0;d<3;d++)if(ok[d]){auto&v=layers[p+1][S+d*pow3[p]];in[d]=v.data();if(full){scratch.out[d].resize(v.size());fill(scratch.out[d].begin(),scratch.out[d].end(),SENT);out[d]=scratch.out[d].data();if(needrate){readprev(rot(S+d*pow3[p]),scratch.old[d]);old[d]=scratch.old[d].data();}}}
 for(const auto&r:rows[b]){int k=r.nh;const V*vin[J];V*vout[J];const V*vold[J];for(int j=0;j<k;j++){int off=rows[b+1][r.target[j]].off;vin[j]=in[0]+off;if(full){vout[j]=out[0]+off;if(needrate)vold[j]=old[0]+off;}}
 for(int a=0;a<r.P;a++){int idx=r.off+a;I f=ok[1]?decode(in[1][idx]):0,g=ok[2]?decode(in[2][idx]):0,A=0,w[J+1];w[0]=0;for(int j=0;j<k;j++){I v=decode(vin[j][r.mp[j][a].newest]);w[j+1]=v;A+=r.gaps[j]*v;}I tail=tail_min(w[k],a1,a2,f,g);cur[idx]=down(A+tail);
  if(full){for(int d=1;d<3;d++)if(ok[d]){I val=A+tail_min(w[k],a1+(d==1),a2+(d==2),f,g);if(needrate)rr.add(val,decode(old[d][idx]));out[d][idx]=down(val);}for(int j=0;j<k;j++){I val=A+r.gaps[j]*(w[j]-w[j+1])+(j+1<k?tail:tail_min(w[j],a1,a2,f,g));int q=r.mp[j][a].oldest;if(needrate)rr.add(val,decode(vold[j][q]));V &v=vout[j][q];V enc=down(val);if(enc<v)v=enc;}}
 }}if(full)for(int d=0;d<3;d++)if(ok[d]){auto&v=layers[t][S+d*pow3[p]];assert(v.size()==scratch.out[d].size());for(V x:scratch.out[d])assert(x!=SENT);copy(scratch.out[d].begin(),scratch.out[d].end(),v.begin());}}
Rate step(){Rate all;if(needrate)snapshot();for(int p=0;p<t;p++){
#pragma omp parallel
 {Scratch scratch;Rate rr;
#pragma omp for schedule(dynamic,1)
 for(int S=0;S<pow3[p];S++)if(feasible(p,S))job(p,S,scratch,rr);
#pragma omp critical
 all.merge(rr);}}
 vector<vector<V>> rotated(pow3[t]);for(unsigned S=0;S<unsigned(pow3[t]);S++)rotated[rot(S)].swap(layers[t][S]);layers[t].swap(rotated);if(needrate){assert(close(fd)==0);fd=-1;}return all;}
int main(int argc,char**argv){assert(argc==10||argc==12);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);G1=atoi(argv[4]);K=atoi(argv[5]);O=atoi(argv[6]);Y=atoi(argv[7]);sgn=atoi(argv[8]);H=atoi(argv[9]);B=argc==12?atoi(argv[10]):0;QLOW=argc==12?atoi(argv[11]):0;assert(0<=QLOW&&QLOW<=B&&B<=L);G=n-L;G2=G-G1;assert(t>=1&&t<=12&&L>=1&&L<=18&&G1>=0&&G2>=0&&n>t&&0<=K&&K<=t&&0<=O&&O<=t&&0<=Y&&Y<=t&&H>=0&&abs(sgn)==1);prepare();puts("# mode fullonly=1 shifted-grid=1 split-tail=1");Rate rr;
 for(int h=0;h<=H;h++){int mn=CAP+1,mx=-CAP-1;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<pow3[t];S++)for(int p=0;p<=t;p++)if(S<pow3[p])for(V x:layers[p][S]){mn=min(mn,decode(x));mx=max(mx,decode(x));}
 assert(mn>=-CAP&&mx<=CAP&&(sgn>0?mn>0:mx<0));printf("h %d div %d min %d max %d empty %d rate %lld/%lld approx %.12f\n",h,h?divi:0,mn,mx,decode(layers[0][0][0]),(long long)rr.a,(long long)rr.b,double(rr.a)/rr.b);fflush(stdout);if(h==H)break;needrate=h>=15&&(h%5==0||h==H-1);setdiv(max(I(1),(n*I(max(abs(mn),abs(mx)))+CAP-1)/CAP));rr=step();}return 0;}
