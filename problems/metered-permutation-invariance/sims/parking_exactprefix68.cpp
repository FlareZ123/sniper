// Agent 68: in-place phase-aligned exact chronological-category transfer.
// A single full array, no full Cartesian rank map or second score array.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
#include <omp.h>
using namespace std;
using U=uint64_t;using I=int64_t;using V=uint16_t;
constexpr int KMAX=24,TMAX=24,Q=4096,E=16;constexpr U CAP=U(2*Q-1)<<(E-1);constexpr V TOP=65535;
int n,t,B,signDir,H,threshold=100000,ncode,fullcode;array<int,KMAX>g{},stride{};array<int,KMAX+1>edge{};
vector<array<U,TMAX+1>>ways;array<U,65536>decode{};
struct Rat{U num=0,den=1;bool valid=false;void take(U x,U y,bool lower){assert(y);if(!valid||(lower?(__uint128_t)x*den<(__uint128_t)num*y:(__uint128_t)x*den>(__uint128_t)num*y)){num=x;den=y;valid=true;}}};
void init(){ncode=1;for(int j=0;j<B;j++){stride[j]=ncode;assert(ncode<=INT32_MAX/(g[j]+1));ncode*=g[j]+1;edge[j+1]=edge[j]+g[j];}fullcode=ncode-1;ways.resize(ncode);for(int c=0;c<ncode;c++){ways[c][0]=1;for(int j=0;j<B;j++)if((c/stride[j])%(g[j]+1))for(int l=1;l<=t;l++){U v=ways[c-stride[j]][l-1];assert(ways[c][l]<=UINT64_MAX-v);ways[c][l]+=v;}}for(int k=0;k<65536;k++)decode[k]=U(Q+k%Q)<<(k/Q);assert(decode[TOP]==CAP);}
inline I ext(I x){return signDir>0?min<I>(0,x):max<I>(0,x);}
inline V enc(I raw,U D){assert(raw>0);U v=signDir>0?U(raw)/D:(U(raw)+D-1)/D;assert(v>=Q&&v<=CAP);int e=max(0,63-__builtin_clzll(v)-12);U m=signDir>0?v>>e:(v+((U(1)<<e)-1))>>e;if(m==2*Q){m=Q;e++;}assert(e<E&&m>=Q&&m<2*Q);V a=e*Q+m-Q;assert(signDir>0?decode[a]*D<=U(raw):decode[a]*D>=U(raw));return a;}
#include "parking_exactprefix68_header.hpp"
struct Chunk{array<uint8_t,TMAX>word;array<int,KMAX>rem;int left,pre,code;U ip,op;array<U,KMAX>pos,oldpos;};
struct Plan{int p,r;vector<Chunk>cs;Plan(int p_,int r_):p(p_),r(r_){assert(0<=r&&r<=p);Chunk c{};c.rem=g;c.left=p;c.pre=r;c.code=fullcode;split(c);if(r==p){array<U,KMAX>o{};for(int j=1;j<B;j++)o[j]=o[j-1]+ways[fullcode-stride[j-1]][p];for(auto&c:cs){c.oldpos=o;for(int j=0;j<B;j++)if(c.rem[j])o[j]+=ways[c.code-stride[j]][c.left];}U z=0;for(int j=0;j<B;j++){z+=ways[fullcode-stride[j]][p];assert(o[j]==z);}}}
 void starts(Chunk&c){U x=c.ip;for(int j=0;j<B;j++)if(c.rem[j]){c.pos[j]=x;x+=ways[c.code-stride[j]][c.left];}assert(x==c.ip+ways[c.code][c.left+1]);}
 void split(Chunk c){U z=ways[c.code][c.left];if(!z)return;if(c.pre==0){starts(c);c.pre=-1;}if(z<=U(threshold)||c.left==0){cs.push_back(c);return;}
  if(c.pre>0){for(int k=0;k<B;k++)if(c.rem[k]){Chunk a=c;a.word[p-c.left]=k;a.rem[k]--;a.code-=stride[k];a.left--;a.pre--;split(a);c.ip+=ways[a.code][c.left];c.op+=ways[a.code][a.left];}}
  else{for(int k=0;k<B;k++)if(c.rem[k]){Chunk a=c;a.word[p-c.left]=k;a.rem[k]--;a.code-=stride[k];a.left--;split(a);c.op+=ways[a.code][a.left];for(int j=0;j<B;j++)if(a.rem[j])c.pos[j]+=ways[a.code-stride[j]][a.left];}}
 }
};
struct Worker{V*input;V*output;bool full,scan,dodot;int p,r;array<uint8_t,TMAX>word;U128 dot=0,mass=0;U D;array<int,KMAX>rem;array<U,KMAX>pos,oldpos;U op;Rat rmin,rmax;V vmax=0,vmin=TOP;U cnt=0,outcnt=0;
 inline void leaf(){I w[KMAX],pr[KMAX],base=0,prev=0;int av[KMAX],k=0;for(int j=0;j<B;j++)if(rem[j]){w[j]=decode[input[pos[j]]];pr[j]=prev;av[k++]=j;base+=I(g[j])*w[j]+I(g[j]-rem[j])*ext(prev-w[j]);prev=w[j];}else base+=I(g[j])*prev;
  if(dodot){unsigned holes;auto z=prefixMass(word,r,holes);for(int j=0;j<k;j++){int i=av[j];U m;if(i==lowL)m=checked(U128(tailG)*z.mass-z.run);else{unsigned high=holes&(~0u<<(i+1));int d=(high?__builtin_ctz(high):lowL)-i;m=checked(U128(d)*z.mass+(!high?z.run:0));}dot+=U128(m)*w[i];mass+=m;}}
  if(output)output[op]=enc(base,D);op++;outcnt++;
  if(full)for(int z=0;z<k;z++){int i=av[z];I raw=base;if(rem[i]>1)raw+=ext(pr[i]-w[i]);else{int j=z+1<k?av[z+1]:B;raw+=I(edge[j]-edge[i])*(pr[i]-w[i])-I(g[i]-1)*ext(pr[i]-w[i]);if(j<B)raw+=I(g[j]-rem[j])*(ext(pr[i]-w[j])-ext(w[i]-w[j]));}assert(raw>0);if(scan){U old=decode[input[oldpos[i]++]];rmin.take(raw,old,true);rmax.take(raw,old,false);pos[i]++;}else{V v=enc(raw,D);input[pos[i]++]=v;vmax=max(vmax,v);vmin=min(vmin,v);}cnt++;}
  else for(int z=0;z<k;z++)pos[av[z]]++;
 }
 void suffix(int left){if(!left){leaf();return;}for(int j=0;j<B;j++)if(rem[j]){word[p-left]=j;rem[j]--;suffix(left-1);rem[j]++;}}
 void prefix(int pre,int left,int code,U ip){if(pre==0){U x=ip;for(int j=0;j<B;j++)if(rem[j]){pos[j]=x;x+=ways[code-stride[j]][left];}assert(x==ip+ways[code][left+1]);suffix(left);return;}for(int j=0;j<B;j++)if(rem[j]){word[p-left]=j;rem[j]--;int cc=code-stride[j];prefix(pre-1,left-1,cc,ip);ip+=ways[cc][left];rem[j]++;}}
 void run(const Chunk&c){word=c.word;rem=c.rem;op=c.op;pos=c.pos;oldpos=c.oldpos;if(c.pre>=0)prefix(c.pre,c.left,c.code,c.ip);else suffix(c.left);assert(op==c.op+ways[c.code][c.left]);}
};
struct Stats{U128 dot=0,mass=0;Rat lo,hi;V vmax=0,vmin=TOP;U cnt=0,outcnt=0;};
Stats apply(const Plan&P,V*in,V*out,U D,bool full,bool scan=false,bool dodot=false){Stats s;assert(!scan||(full&&P.r==P.p));
 #pragma omp parallel
 {Worker w{};w.input=in;w.output=out;w.full=full;w.scan=scan;w.D=D;w.dodot=dodot;w.p=P.p;w.r=P.r;
 #pragma omp for schedule(dynamic,1)
 for(size_t i=0;i<P.cs.size();i++)w.run(P.cs[i]);
 #pragma omp critical
 {s.outcnt+=w.outcnt;s.cnt+=w.cnt;s.dot+=w.dot;s.mass+=w.mass;if(full){s.vmin=min(s.vmin,w.vmin);s.vmax=max(s.vmax,w.vmax);if(w.rmin.valid)s.lo.take(w.rmin.num,w.rmin.den,true);if(w.rmax.valid)s.hi.take(w.rmax.num,w.rmax.den,false);}}}
 assert(s.outcnt==ways[fullcode][P.p]);if(full)assert(s.cnt==ways[fullcode][P.p+1]&&(!scan||(s.lo.valid&&s.hi.valid)));return s;
}
int main(int argc,char**argv){if(argc<5){cerr<<"usage: t sign H block1 block2 ...\n";return 2;}t=atoi(argv[1]);signDir=atoi(argv[2]);H=atoi(argv[3]);assert(t>0&&t<TMAX&&abs(signDir)==1&&H>=1);B=argc-4;assert(B<KMAX);for(int j=0;j<B;j++){g[j]=atoi(argv[j+4]);assert(g[j]>0);n+=g[j];}assert(t<n&&n<=24);if(const char*s=getenv("CHUNK68"))threshold=atoi(s);assert(threshold>0);init();preparePrefix();
 cout<<"META n "<<n<<" t "<<t<<" sign "<<signDir<<" cap "<<CAP<<" full "<<ways[fullcode][t]<<" blocks";for(int j=0;j<B;j++)cout<<' '<<g[j];cout<<endl;
 vector<V>full(ways[fullcode][t],TOP);U vmax=CAP;int phase=0;double start=omp_get_wtime();
 int firstDot=getenv("FIRSTDOT68")?atoi(getenv("FIRSTDOT68")):1;
 int lastDot=getenv("LASTDOT68")?atoi(getenv("LASTDOT68")):H;
 U128 expected=n-t+1;for(int j=1;j<t;j++)expected*=n+1;
 for(int h=1;h<=H;h++){int r=(phase+t-1)%t;U D=(n*vmax+CAP-1)/CAP;assert(D&&D<=U(n));Plan P(t-1,r);Stats rate;if(phase==0)rate=apply(P,full.data(),nullptr,D,true,true);
  bool dd=(h>=firstDot&&h<=lastDot)||phase==0;auto s=apply(P,full.data(),nullptr,D,true,false,dd);vmax=decode[s.vmax];
  if(dd)assert(s.mass==expected);else assert(!s.dot&&!s.mass);phase=r;
  cout<<"DOT "<<h<<' '<<D<<' '<<decode[s.vmin]<<' '<<decode[s.vmax]<<' '<<dec128(s.mass)<<' '<<dec128(s.dot)<<' '<<rate.lo.num<<' '<<rate.lo.den<<' '<<rate.hi.num<<' '<<rate.hi.den<<endl;
  fprintf(stderr,"h=%d sec=%.3f rate=[%.10f,%.10f] dot=%s\n",h,omp_get_wtime()-start,double(rate.lo.num)/rate.lo.den,double(rate.hi.num)/rate.hi.den,dec128(s.dot).c_str());
 }
}
