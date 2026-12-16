// Exact cyclic FORWARD signed-ratio transfer with local fixed-prefix packed encoding.
// Agent 68. PACKBITS=1..8. F=sign*(b*wT-(bn-a)*w), w classical t-prefix.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <memory>
#include <string>
#include <vector>
#include <omp.h>
#include <sys/mman.h>
#include <fcntl.h>
#include <unistd.h>
using namespace std;using I=int64_t;using U=uint64_t;using W=__int128_t;using Mask=uint32_t;
#ifndef PACKBITS
#define PACKBITS 7
#endif
static_assert(PACKBITS>=1 && PACKBITS<=8);
using Code=uint8_t;
static constexpr I CAP=(I(1)<<PACKBITS)-1,BOUND=(I(1)<<30)-1;
static inline I getcode(const Code* data,U k){
 if constexpr(PACKBITS==8)return data[k];
 U pos=k*PACKBITS;unsigned shift=pos%8;U byte=pos/8;
 unsigned val=data[byte];if(shift+PACKBITS>8)val|=unsigned(data[byte+1])<<8;
 return (val>>shift)&CAP;
}
static Mask bit(int x){return Mask(1)<<x;}static int low(Mask x){assert(x);return __builtin_ctz(x);}static int pop(Mask x){return __builtin_popcount(x);}
static U fall(int n,int t){U z=1;for(int j=0;j<t;j++){assert(z<=UINT64_MAX/U(n-j));z*=n-j;}return z;}
static I floorDiv(I x,I d){assert(d>0);return x/d-(x<0&&x%d!=0);}
static string out(W x){if(!x)return"0";bool neg=x<0;if(neg)x=-x;string s;while(x){s+=char('0'+x%10);x/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
struct Meta{int32_t off=0;uint32_t step=1;};
struct Stat{I mn=numeric_limits<I>::max(),mx=numeric_limits<I>::min(),qmn=numeric_limits<I>::max(),qmx=numeric_limits<I>::min(),maxStep=0;U states=0,blocks=0;W dot=0,mass=0,massNew=0,initialSum=0;};
struct Pass{
 int n,t,r,p,h,sign,a,c;I scale,divisor;bool dot;Mask full;U N,M,B,stride;const U*F;const U*G;Code*codes;Meta*meta;Stat st;int slots[17]{},grp[25]{};U mids[25]{};I mn[25],mx[25];Meta old[25];vector<int32_t>tmp;
 void leaf(Mask C,Mask pre,U base){
   U adj[25]{},total=0;if(p<r){for(int j=r;j<t;j++){int k=pop(C&(bit(slots[j])-1));adj[k]+=F[j];total+=F[j];}}else{for(int j=p+1;j<t;j++){int k=pop(C&(bit(slots[j])-1));adj[k]+=F[j];total+=F[j];}}
   int x[25],g[25],b=0;for(Mask s=C;s;s&=s-1)x[b++]=low(s);assert(b==n-t+1);for(int i=0;i<b;i++)g[i]=(i+1<b?x[i+1]:n)-x[i];
   U idx[25];int gg[25];I v[25],z[25],sum=0;U w0=1,w[25]{};
   if(h==0){U num[25],den[25];for(int i=0;i<b;i++)num[i]=den[i]=1;Mask free=full;for(int j=1;j<t;j++){int y=slots[(p+j)%t];Mask above=free&~(bit(y+1)-1);int v0=above?low(above):n;I gap=v0-y;assert(gap>0);w0*=gap;if(v0<n&&(C&bit(v0))){int i=pop(C&(bit(v0)-1));Mask a2=above&(above-1);int v1=a2?low(a2):n;num[i]*=v1-y;den[i]*=gap;}free^=bit(y);}assert(free==C);for(int i=0;i<b;i++){U u=w0*num[i];assert(u%den[i]==0);w[i]=u/den[i];st.mass+=w[i];st.massNew+=W(w0)*g[i];}}
   for(int i=0;i<b;i++){total-=adj[i];int x0=x[i],j=p<r?grp[x0]:0;U q=base-total+(p<r?0:U(pop(pre&(bit(x0)-1)))*F[p]);assert(q<B);idx[i]=U(j)*B+q;gg[i]=j;I val=h==0?I(w[i]):I(old[j].off)+I(old[j].step)*getcode(codes+mids[j]*stride,q);v[i]=val;sum+=val;}
   for(int i=0;i<b;i++){I forward=I(g[i])*(sum-v[i])+(i+1<b?I(g[i+1])*v[i+1]:0);I raw=forward;if(h==0){raw=I(sign)*(I(c)*forward-(I(c)*n-a)*I(w0)*g[i]);st.initialSum+=raw;}z[i]=floorDiv(scale*raw,divisor);assert(z[i]>=-BOUND&&z[i]<=BOUND);tmp[idx[i]]=int32_t(z[i]);int j=gg[i];mn[j]=min(mn[j],z[i]);mx[j]=max(mx[j],z[i]);st.dot+=z[i];}
   st.states+=b;
 }
 void suffix(int j,Mask avail,Mask pre,U base){if(j==t){leaf(avail,pre,base);return;}if(j==p){suffix(j+1,avail,avail,base);return;}for(Mask s=avail;s;s&=s-1){int y=low(s);slots[j]=y;suffix(j+1,avail^bit(y),pre,base+U(pop(avail&(bit(y)-1)))*F[j]);}}
 void finish(int groups){for(int j=0;j<groups;j++){assert(mn[j]<=mx[j]);I step=max(I(1),(mx[j]-mn[j]+CAP-1)/CAP);assert(step<=UINT32_MAX);meta[mids[j]]={int32_t(mn[j]),uint32_t(step)};st.maxStep=max(st.maxStep,step);st.mn=min(st.mn,mn[j]);st.mx=max(st.mx,mx[j]);st.qmn=min(st.qmn,mn[j]);st.blocks++;Code*dest=codes+mids[j]*stride;const int32_t*src=tmp.data()+U(j)*B;U inv=(U(1)<<32)/step;I qmx=numeric_limits<I>::min();unsigned buf=0,bits=0;U wr=0;for(U k=0;k<B;k++){U delta=U(I(src[k])-mn[j]);U code=(delta*inv)>>32;if(delta-code*step>=U(step))++code;assert(code<=U(CAP));if constexpr(PACKBITS==8)dest[k]=Code(code);else{buf|=unsigned(code)<<bits;bits+=PACKBITS;if(bits>=8){dest[wr++]=Code(buf&255);buf>>=8;bits-=8;}}I q=mn[j]+I(code)*step;assert(q<=src[k]);qmx=max(qmx,q);}if constexpr(PACKBITS!=8){if(bits)dest[wr++]=Code(buf);assert(wr==stride);}st.qmx=max(st.qmx,qmx);}}
 void block(Mask avail,U prefixRank){int groups=0;if(p<r){for(Mask z=avail;z;z&=z-1){int x=low(z);slots[p]=x;Mask A=full;U k=0;for(int j=0;j<r;j++){Mask y=bit(slots[j]);k+=U(pop(A&(y-1)))*G[j];A^=y;}assert(k<M);grp[x]=groups;mids[groups++]=k;}}else{mids[groups++]=prefixRank;}
   for(int j=0;j<groups;j++){old[j]=meta[mids[j]];mn[j]=numeric_limits<I>::max();mx[j]=numeric_limits<I>::min();}assert(U(groups)*B<=tmp.size());suffix(r,avail,0,0);finish(groups);
 }
 void prefix(int j,Mask avail,U k){if(j==r){block(avail,k);return;}if(j==p){prefix(j+1,avail,k);return;}for(Mask z=avail;z;z&=z-1){int x=low(z);slots[j]=x;prefix(j+1,avail^bit(x),k+U(pop(avail&(bit(x)-1)))*G[j]);}}
};
int main(int argc,char**argv){if(argc!=9){cerr<<"usage: n t prefixLength sign a b maxH dotStart\n";return 2;}int n=atoi(argv[1]),t=atoi(argv[2]),r=atoi(argv[3]),sign=atoi(argv[4]),a=atoi(argv[5]),c=atoi(argv[6]),H=atoi(argv[7]),dotStart=atoi(argv[8]);assert(n>t&&n<=24&&t>=2&&t<=12&&r>=2&&r<t&&H>=1&&abs(sign)==1&&a>=0&&a<=100000&&c>=0&&c<=100000);
 U N=fall(n,t),M=fall(n,r),B=fall(n-r,t-r),F[17],G[17];assert(M*B==N);for(int i=0;i<t;i++)F[i]=fall(n-i-1,t-i-1);for(int i=0;i<r;i++)G[i]=fall(n-i-1,r-i-1);assert(B<=UINT64_MAX/8);U stride=(B*PACKBITS+7)/8;assert(M<=numeric_limits<size_t>::max()/stride);U bytes=M*stride;assert(W(fall(t,t))*fall(t,t)<=UINT64_MAX);W expected=n+1-t;for(int j=1;j<t;j++)expected*=n+1;Mask full=bit(n)-1;cerr<<"n="<<n<<" t="<<t<<" r="<<r<<" states="<<N<<" meta="<<M<<" bytes="<<bytes+M*sizeof(Meta)<<" mass="<<out(expected)<<"\n";
 unique_ptr<Code[]>own;Code*codes;int fd=-1;const char*path=getenv("MAPFILE");if(path){fd=open(path,O_RDWR|O_CREAT|O_TRUNC,0600);assert(fd>=0&&ftruncate(fd,bytes)==0);void*v=mmap(nullptr,bytes,PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);assert(v!=MAP_FAILED);codes=(Code*)v;}else{own.reset(new Code[bytes]);codes=own.get();}vector<Meta>meta(M);I absmax=1;int oldest=0;I D=n*(n-t+1);I bound0=(I(c)*D+abs(I(c)*n-a))*I(fall(t,t));I D0=max<I>(1,(bound0+BOUND-1)/BOUND);
 for(int h=0;h<=H;h++){auto tic=chrono::steady_clock::now();int p=oldest;I scale=1,divisor=h==0?D0:D;if(h==0){while(scale<=I(W(BOUND)*D0/(2*max<I>(1,bound0))))scale*=2;}else{while(scale<=BOUND/(2*max(I(1),absmax)))scale*=2;assert(scale*absmax<=BOUND);}bool dot=h>=dotStart;vector<Stat>stats(n);
 #pragma omp parallel for schedule(dynamic,1)
 for(int x=0;x<n;x++){Pass q{n,t,r,p,h,sign,a,c,scale,divisor,dot,full,N,M,B,stride,F,G,codes,meta.data()};q.tmp.resize((p<r?n-r+1:1)*B);int j=p==0?1:0;q.slots[j]=x;q.prefix(j+1,full^bit(x),U(x)*G[j]);stats[x]=q.st;}
 Stat s;for(auto&z:stats){s.mn=min(s.mn,z.mn);s.mx=max(s.mx,z.mx);s.qmn=min(s.qmn,z.qmn);s.qmx=max(s.qmx,z.qmx);s.maxStep=max(s.maxStep,z.maxStep);s.dot+=z.dot;s.mass+=z.mass;s.massNew+=z.massNew;s.initialSum+=z.initialSum;s.states+=z.states;s.blocks+=z.blocks;}assert(s.states==N&&s.blocks==M);if(h==0){assert(s.mass==expected&&s.massNew==expected);W nextExpected=n-t;for(int j=0;j<t;j++)nextExpected*=n+1;assert(s.initialSum==W(sign)*(W(c)*nextExpected-(W(c)*n-a)*expected));}cout<<"h="<<h<<" p="<<p<<" min="<<s.mn<<" max="<<s.mx<<" qmin="<<s.qmn<<" qmax="<<s.qmx<<" scale="<<scale<<" divisor="<<divisor<<" maxstep="<<s.maxStep<<" dot="<<out(s.dot)<<" mass="<<out(s.mass)<<" massNew="<<out(s.massNew)<<" initialSum="<<out(s.initialSum)<<" states="<<s.states<<" blocks="<<s.blocks<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-tic).count()<<"\n"<<flush;oldest=(p+1)%t;absmax=max(abs(s.qmn),abs(s.qmx));if(s.mn>0){cout<<"POSITIVE H="<<h<<"\n";break;}if(h==H)cout<<"NO_CERTIFICATE H="<<h<<"\n";}
 if(fd>=0){munmap(codes,bytes);close(fd);unlink(path);}
}
