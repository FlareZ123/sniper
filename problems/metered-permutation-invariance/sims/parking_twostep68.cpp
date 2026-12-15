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
constexpr int K=16;
using Off=array<array<U,K>,K>;
struct Chunk{array<uint8_t,TMAX>word;array<int,KMAX>rem;int left,pre,code;U ip,op;Off pos{},oldpos{};};
// Two contiguous physical slots; t must be even. Fibres are lexicographic
// segments indexed by the two inserted categories.
void advance(Off&pos,const array<int,KMAX>&rem,int code,int left){for(int i=0;i<B;i++)if(rem[i])for(int j=0;j<B;j++)if(rem[j]>(i==j))pos[i][j]+=ways[code-stride[i]-stride[j]][left];}
void starts(Off&pos,U ip,const array<int,KMAX>&rem,int code,int left){U x=ip;for(int i=0;i<B;i++)if(rem[i])for(int j=0;j<B;j++)if(rem[j]>(i==j)){pos[i][j]=x;x+=ways[code-stride[i]-stride[j]][left];}assert(x==ip+ways[code][left+2]);}
struct Plan{int p,r;vector<Chunk>cs;Plan(int r_):p(t-2),r(r_){assert(0<=r&&r<=p);Chunk c{};c.rem=g;c.left=p;c.pre=r;c.code=fullcode;split(c);if(r==p){Off o{};starts(o,0,g,fullcode,p);for(auto&c:cs){c.oldpos=o;advance(o,c.rem,c.code,c.left);}}}
 void split(Chunk c){U z=ways[c.code][c.left];if(!z)return;if(c.pre==0){starts(c.pos,c.ip,c.rem,c.code,c.left);c.pre=-1;}if(z<=U(threshold)||c.left==0){cs.push_back(c);return;}
  for(int k=0;k<B;k++)if(c.rem[k]){Chunk a=c;a.word[p-c.left]=k;a.rem[k]--;a.code-=stride[k];a.left--;if(c.pre>0)a.pre--;split(a);c.op+=ways[a.code][a.left];if(c.pre>0)c.ip+=ways[a.code][a.left+2];else advance(c.pos,a.rem,a.code,a.left);}
 }
};
inline I qmin(I A,I Bc,I C,int lo,int hi){assert(lo<=hi);auto eval=[&](I x){return (A*x+Bc)*x+C;};I z=min(eval(lo),eval(hi));if(A>0){I x=-Bc/(2*A);x=max<I>(lo,min<I>(hi,x));z=min(z,eval(x));if(x<hi)z=min(z,eval(x+1));if(x>lo)z=min(z,eval(x-1));}return z;}
// Signed min of Phi(a,z)=U0+U1*a+V0*z+V1*a*z plus first-tail-hole correction.
inline I row2(I U0,I U1,I V0,I V1,I DH,int u,bool xhidden){
 int G=tailG;
 if(u==G){if(!xhidden)return U0+(U1+V0)*G+V1*G*G;return U0+U1*G+min<I>(0,(V0+V1*G)*(G-1));}
 if(!xhidden){if(u==G-1||DH<0){I k=u+1;return qmin(V1+DH,U1+V0-2*k*DH,U0+k*k*DH,0,u);}return qmin(V1,U1+V0,U0+DH,0,u);}
 assert(u>0);
 I a=qmin(0,U1,U0,1,u);a=min(a,qmin(V1,U1+V0-V1,U0-V0,1,u));
 if(DH<0){I k=u;return min(a,qmin(V1+DH,U1+V0-(2*k+1)*DH,U0+k*(k+1)*DH,0,u-1));}
 if(u==G-1)return min(a,qmin(V1,U1+V0-DH,U0+G*DH,0,u-1));
 return min(a,qmin(V1,U1+V0,U0+DH,0,u-1));
}
inline U lastmass(int i,unsigned holes,MassPair z){if(i==lowL)return checked(U128(tailG)*z.mass-z.run);unsigned high=holes&(~0u<<(i+1));int d=(high?__builtin_ctz(high):lowL)-i;return checked(U128(d)*z.mass+(!high?z.run:0));}
struct Worker{V*input;bool scan,dodot;int p,r;array<uint8_t,TMAX>word;U128 even=0,odd=0,mass=0,massodd=0;U D;array<int,KMAX>rem;Off pos,oldpos;U op;Rat rmin,rmax;V vmax=0,vmin=TOP;U cnt=0,outcnt=0;
 inline void leaf(){
  int av[K],k=0;for(int j=0;j<B;j++)if(rem[j])av[k++]=j;int L=lowL,G=tailG,uh=G-rem[L];
  I F[K][K]{},C0[K]{},D0[K]{},C[K][K]{},S[K][K]{}; // actual signed scores
  for(int a=0;a<k;a++){int i=av[a];for(int b=0;b<k;b++){int j=av[b];if(rem[j]>(i==j))F[i][j]=signDir*I(decode[input[pos[i][j]]]);}}
  unsigned Uholes=0;for(int j=0;j<L;j++)if(rem[j])Uholes|=1u<<j;
  // For first park y and second-oldest w, row on visible holes U minus y,w.
  for(int a=0;a<k;a++){int y=av[a];unsigned holes=Uholes&~(1u<<y);I base=G*F[y][L],last=0;unsigned v=holes;
   while(v){int j=__builtin_ctz(v);v&=v-1;int next=v?__builtin_ctz(v):L;base+=(next-j)*F[y][j];last=F[y][j];}
   C0[y]=base;D0[y]=last-F[y][L];
   for(int b=0;b<k;b++){int w=av[b];if(rem[w]<=(w==y))continue;I c=base,d=D0[y];if(w<L){unsigned below=holes&((1u<<w)-1),above=holes&(~0u<<(w+1));int next=above?__builtin_ctz(above):L;I delta=(below?F[y][31-__builtin_clz(below)]:0)-F[y][w];c+=(next-w)*delta;if(!above)d+=delta;}C[w][y]=c;S[w][y]=d;}
  }
  if(dodot){array<uint8_t,TMAX>chron{},q{};int rr=p?r%p:0;for(int j=0;j<p;j++)chron[j]=word[(rr+j)%p];
   for(int a=0;a<k;a++){int y=av[a];q=chron;q[p]=y;unsigned holes;auto z=prefixMass(q,0,holes);for(int b=0;b<k;b++){int j=av[b];if(rem[j]>(j==y)){U m=lastmass(j,holes,z);even+=U128(m)*(signDir*F[y][j]);mass+=m;}}}
   for(int a=0;a<k;a++){int w=av[a];q[0]=w;for(int j=0;j<p;j++)q[j+1]=chron[j];unsigned holes;auto z=prefixMass(q,0,holes);for(int b=0;b<k;b++){int y=av[b];if(rem[y]>(y==w)){int v=uh+(w==L)+(y==L);I raw=C[w][y]+(v==G?G*S[w][y]:min<I>(0,v*S[w][y]));assert(signDir*raw>0);U m=lastmass(y,holes,z);odd+=U128(m)*(signDir*raw);massodd+=m;}}}
  }
  // Fix second-oldest w; remove first-oldest x by one gap redirection.
  for(int a=0;a<k;a++){int w=av[a];unsigned holes=Uholes&~(1u<<w);I U0=G*C[w][L],V0=G*S[w][L],lastc=0,lastd=0;unsigned v=holes;
   while(v){int y=__builtin_ctz(v);v&=v-1;int d=(v?__builtin_ctz(v):L)-y;U0+=d*C[w][y];V0+=d*S[w][y];lastc=C[w][y];lastd=S[w][y];}
   I U1=lastc-C[w][L],V1=lastd-S[w][L];
   for(int b=0;b<k;b++){int x=av[b];if(rem[x]<=(x==w))continue;I A=U0,Bc=U1,Cc=V0,Dc=V1;if(x<L){unsigned below=holes&((1u<<x)-1),above=holes&(~0u<<(x+1));int next=above?__builtin_ctz(above):L;I c=(below?C[w][31-__builtin_clz(below)]:0)-C[w][x],d=(below?S[w][31-__builtin_clz(below)]:0)-S[w][x];A+=(next-x)*c;Cc+=(next-x)*d;if(!above){Bc+=c;Dc+=d;}}
    int u=uh+(x==L)+(w==L);I raw=signDir*row2(A,Bc,Cc,Dc,S[w][L],u,x==L);assert(raw>0);if(scan){U old=decode[input[oldpos[x][w]++]];rmin.take(raw,old,true);rmax.take(raw,old,false);pos[x][w]++;}else{V e=enc(raw,D);input[pos[x][w]++]=e;vmax=max(vmax,e);vmin=min(vmin,e);}cnt++;
   }
  }
  outcnt++;
 }
 void suffix(int left){if(!left){leaf();return;}for(int j=0;j<B;j++)if(rem[j]){word[p-left]=j;rem[j]--;suffix(left-1);rem[j]++;}}
 void prefix(int pre,int left,int code,U ip){if(pre==0){starts(pos,ip,rem,code,left);suffix(left);return;}for(int j=0;j<B;j++)if(rem[j]){word[p-left]=j;rem[j]--;int cc=code-stride[j];prefix(pre-1,left-1,cc,ip);ip+=ways[cc][left+1];rem[j]++;}}
 void run(const Chunk&c){word=c.word;rem=c.rem;op=c.op;pos=c.pos;oldpos=c.oldpos;U before=outcnt;if(c.pre>=0)prefix(c.pre,c.left,c.code,c.ip);else suffix(c.left);assert(outcnt-before==ways[c.code][c.left]);}
};
struct Stats{U128 even=0,odd=0,mass=0,massodd=0;Rat lo,hi;V vmax=0,vmin=TOP;U cnt=0,outcnt=0;};
Stats apply(const Plan&P,V*in,U D,bool scan=false,bool dodot=false){Stats s;assert(!scan||P.r==P.p);
 #pragma omp parallel
 {Worker w{};w.input=in;w.scan=scan;w.D=D;w.dodot=dodot;w.p=P.p;w.r=P.r;
 #pragma omp for schedule(dynamic,1)
 for(size_t i=0;i<P.cs.size();i++)w.run(P.cs[i]);
 #pragma omp critical
 {s.outcnt+=w.outcnt;s.cnt+=w.cnt;s.even+=w.even;s.odd+=w.odd;s.mass+=w.mass;s.massodd+=w.massodd;s.vmin=min(s.vmin,w.vmin);s.vmax=max(s.vmax,w.vmax);if(w.rmin.valid)s.lo.take(w.rmin.num,w.rmin.den,true);if(w.rmax.valid)s.hi.take(w.rmax.num,w.rmax.den,false);}}
 assert(s.outcnt==ways[fullcode][P.p]&&s.cnt==ways[fullcode][t]&&(!scan||(s.lo.valid&&s.hi.valid)));return s;
}
int main(int argc,char**argv){assert(argc==5);n=atoi(argv[1]);t=atoi(argv[2]);int L=atoi(argv[3]);signDir=atoi(argv[4]);B=L+1;assert(n<=24&&t>=2&&t<n&&t%2==0&&L>=0&&L<n&&B<=K&&abs(signDir)==1);for(int i=0;i<L;i++)g[i]=1;g[L]=n-L;H=getenv("H68")?atoi(getenv("H68")):31;if(const char*s=getenv("CHUNK68"))threshold=atoi(s);init();preparePrefix();
 cout<<"META n "<<n<<" t "<<t<<" sign "<<signDir<<" cap "<<CAP<<" full "<<ways[fullcode][t]<<" blocks";for(int j=0;j<B;j++)cout<<' '<<g[j];cout<<endl;
 vector<V>full(ways[fullcode][t],TOP);U vmax=CAP;int phase=0;double start=omp_get_wtime();U128 expected=n-t+1;for(int j=1;j<t;j++)expected*=n+1;
 int firstDot=getenv("FIRSTDOT68")?atoi(getenv("FIRSTDOT68")):1;
 for(int h=1;h<=H;h++){int r=(phase+t-2)%t;U D=(n*n*vmax+CAP-1)/CAP;Plan P(r);Stats rate;if(phase==0)rate=apply(P,full.data(),D,true);bool dd=h>=firstDot||phase==0;auto s=apply(P,full.data(),D,false,dd);vmax=decode[s.vmax];assert(!dd||(s.mass==expected&&s.massodd==expected));phase=r;
 cout<<"TWO "<<h<<' '<<D<<' '<<decode[s.vmin]<<' '<<decode[s.vmax]<<' '<<dec128(s.mass)<<' '<<dec128(s.even)<<' '<<dec128(s.odd)<<' '<<rate.lo.num<<' '<<rate.lo.den<<' '<<rate.hi.num<<' '<<rate.hi.den<<endl;
 fprintf(stderr,"h=%d sec=%.3f rate=[%.10f,%.10f] even=%s odd=%s\n",h,omp_get_wtime()-start,double(rate.lo.num)/rate.lo.den,double(rate.hi.num)/rate.hi.den,dec128(s.even).c_str(),dec128(s.odd).c_str());}
}
