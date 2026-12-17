// Exact signed grouped transfer, one cyclically relabelled full score array.
// A91 row formula; Agent63 storage, cyclic rate, and exact partial-prefix fold.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <memory>
#include <numeric>
#include <vector>
#include <string>
#include <fcntl.h>
#include <unistd.h>
#include <omp.h>
using U=uint64_t; using S=uint16_t; using I=int32_t; using W=int64_t;
constexpr I CAP=65520; constexpr int GM=24, TM=16;
int G,t,n,H,sgn,NS,base,period,pre;
std::array<int,GM> cap,stride,start;
std::vector<std::array<uint8_t,GM>> rem;
std::vector<uint32_t> masks;
std::vector<std::vector<U>> C;
struct Task {int k,s; U off; std::array<int,TM> digits;};
std::vector<Task> tasks;
struct Divider { I d; U inv; Divider(I dd):d(dd),inv((U(1)<<32)/dd){} I operator()(I x) const {U z=x<0?U(-x)+d-1:U(x),q=(z*inv)>>32; if(z-q*d>=U(d))++q; return x<0?-I(q):I(q);}};
inline I negpart(I x){return std::min<I>(0,x);}
U rank_prefix(int len,int s,const int* digits,int k){ U r=0; for(int p=0;p<k;++p){int j=digits[p];assert(rem[s][j]>0);for(int h=0;h<j;++h)if(rem[s][h])r+=C[len-1-p][s-stride[h]];s-=stride[j];}return r;}
void task_rec(int len,int k,int s,Task q,int depth){
 if(k==depth){q.k=k;q.s=s;q.off=rank_prefix(len,base,q.digits.data(),k);tasks.push_back(q);return;}
 for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);q.digits[k]=j;task_rec(len,k+1,s-stride[j],q,depth);}
}
template<class F> void visit(int left,int s,F& f){if(left==0){f(s);return;}for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);visit(left-1,s-stride[j],f);}}
struct Row { int k; int j[GM],c[GM],gap[GM]; I w[GM],prev[GM],np[GM],sum;};
inline Row row(int s,const S* src){Row r;r.k=0;r.sum=0;I v=0;for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m),h=r.k++;r.j[h]=j;r.c[h]=cap[j]-rem[s][j];r.w[h]=sgn*I(src[h]);r.prev[h]=v;r.np[h]=negpart(v-r.w[h]);r.sum+=cap[j]*r.w[h]+r.c[h]*r.np[h];if(h){r.gap[h-1]=start[j]-start[r.j[h-1]]-cap[r.j[h-1]];r.sum+=r.gap[h-1]*v;}v=r.w[h];}assert(r.k>0);int h=r.k-1;r.gap[h]=n-start[r.j[h]]-cap[r.j[h]];r.sum+=r.gap[h]*v;return r;}
inline I with_oldest(const Row& r,int h){int j=r.j[h];if(r.c[h]+1<cap[j])return r.sum+r.np[h];I delta=(cap[j]+r.gap[h])*(r.prev[h]-r.w[h])-r.c[h]*r.np[h];if(h+1<r.k)delta+=r.c[h+1]*(negpart(r.prev[h]-r.w[h+1])-r.np[h+1]);return r.sum+delta;}
struct Ext {I lo=CAP,hi=0; U visited=0;};
void suffix_update(int left,int s,std::array<U,GM>& cur,const std::array<U,GM>& lim,S* f,const Divider& div,Ext& ex){
 auto fn=[&](int sr){S vals[GM];int k=0;for(uint32_t m=masks[sr];m;m&=m-1){int j=__builtin_ctz(m);assert(cur[j]<lim[j]);vals[k++]=f[cur[j]];}
   Row r=row(sr,vals);assert(k==r.k);for(int i=0;i<k;++i){int j=r.j[i];I z=sgn*div(with_oldest(r,i));assert(z>0&&z<=CAP);f[cur[j]++]=S(z);ex.lo=std::min(ex.lo,z);ex.hi=std::max(ex.hi,z);}ex.visited+=k;};
 visit(left,s,fn);assert(cur==lim);
}
void before_pivot(int depth,int pivot,int s,U off,S* f,const Divider& div,Ext& ex){
 if(depth==pivot){std::array<U,GM> cur{},lim{};U end=off;
   for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);cur[j]=end;end+=C[t-1-depth][s-stride[j]];lim[j]=end;}
   assert(end==off+C[t-depth][s]);suffix_update(t-1-depth,s,cur,lim,f,div,ex);return;}
 for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);before_pivot(depth+1,pivot,s-stride[j],off,f,div,ex);off+=C[t-depth-1][s-stride[j]];}
}
Ext update(int pivot,S* f,int divisor){Divider div(divisor);I lo=CAP,hi=0;U visited=0;
 #pragma omp parallel for schedule(dynamic,1) reduction(min:lo) reduction(max:hi) reduction(+:visited)
 for(size_t a=0;a<tasks.size();++a){auto &q=tasks[a];Ext ex;
   if(pivot>=q.k){U off=rank_prefix(t,base,q.digits.data(),q.k);before_pivot(q.k,pivot,q.s,off,f,div,ex);}
   else {std::array<U,GM> cur{},lim{};std::array<int,TM> p{};for(int z=0;z<q.k;++z)p[z+(z>=pivot)]=q.digits[z];
     for(uint32_t m=masks[q.s];m;m&=m-1){int j=__builtin_ctz(m);p[pivot]=j;cur[j]=rank_prefix(t,base,p.data(),q.k+1);lim[j]=cur[j]+C[t-q.k-1][q.s-stride[j]];}
     suffix_update(t-1-q.k,q.s,cur,lim,f,div,ex);}
   lo=std::min(lo,ex.lo);hi=std::max(hi,ex.hi);visited+=ex.visited;
 }
 assert(visited==C[t][base]);return {lo,hi,visited};
}
// Magnitude row for nonnegative scores. Opposite signed order for upper.
W magrow(int s,const W* vals){W prev=0,sum=0;int k=0;for(int j=0;j<G;++j){if(!rem[s][j])sum+=cap[j]*prev;else{W w=vals[k++],d=prev-w;sum+=cap[j]*w+(cap[j]-rem[s][j])*(sgn>0?std::min<W>(0,d):std::max<W>(0,d));prev=w;}}return sum;}
// Exact robust partial-prefix fold without an allocated lower-length board.
// For orientation p>0, logical order is Q=Pphys[p:t], then R=Pphys[0:p].
// Physical rank of RQ is its prefix-block offset plus rank(Q | capacity-R).
struct Folder {
 const S* f; int qlen,plen; std::array<int,TM> Q{};
 std::vector<U> cache;std::vector<uint32_t> stamp;uint32_t epoch=0;
 Folder(const S* ff,int o):f(ff),qlen(o?t-o:0),plen(o?o:t),cache(NS),stamp(NS){}
 W P(int depth,int s,int sr,U off){if(depth==plen){if(!qlen)return f[off];if(stamp[sr]!=epoch){cache[sr]=rank_prefix(qlen,sr,Q.data(),qlen);stamp[sr]=epoch;}return f[off+cache[sr]];}
   W v[GM];int k=0;for(uint32_t m=masks[sr];m;m&=m-1){int j=__builtin_ctz(m);if(rem[s][j])v[k++]=P(depth+1,s-stride[j],sr-stride[j],off);off+=C[t-depth-1][sr-stride[j]];}return magrow(s,v);}
 W q(int depth,int s){if(depth==qlen){++epoch;if(!epoch){std::fill(stamp.begin(),stamp.end(),0);epoch=1;}return P(0,s,base,0);}
   W v[GM];int k=0;for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);Q[depth]=j;v[k++]=q(depth+1,s-stride[j]);}return magrow(s,v);}
};
W prefix(const S* f,int o){W v[GM]{};
 // First chronological label branches are disjoint. At o=0 these are
 // ordinary physical prefix blocks; at o>0 they are the first Q label.
 std::array<U,GM> off{};U u=0;for(int j=0;j<G;++j){off[j]=u;u+=C[t-1][base-stride[j]];}assert(u==C[t][base]);
 #pragma omp parallel for schedule(dynamic,1)
 for(int j=0;j<G;++j){Folder F(f,o);if(o==0)v[j]=F.P(1,base-stride[j],base-stride[j],off[j]);else {F.Q[0]=j;v[j]=F.q(1,base-stride[j]);}}
 return magrow(base,v);
}
struct Ratio {U num,den;};
void rate_update(Ratio& r,U a,U b){assert(b>0);if(sgn>0?a*r.den<r.num*b:a*r.den>r.num*b)r={a,b};}
void exact_io(int fd,void* p,size_t bytes,off_t pos,bool write){char* q=(char*)p;while(bytes){ssize_t z=write?pwrite(fd,q,bytes,pos):pread(fd,q,bytes,pos);assert(z>0);q+=z;pos+=z;bytes-=z;}}
Ratio snapshot(int fd,const S* f,U count,bool first){constexpr U B=1<<20;std::vector<S> buf(B);Ratio r=sgn>0?Ratio{CAP+1,1}:Ratio{0,1};for(U off=0;off<count;off+=B){U k=std::min(B,count-off);if(!first){exact_io(fd,buf.data(),k*sizeof(S),off*sizeof(S),false);for(U j=0;j<k;++j)rate_update(r,f[off+j],buf[j]);}exact_io(fd,const_cast<S*>(f+off),k*sizeof(S),off*sizeof(S),true);}return r;}
int main(int argc,char** argv){ // t H sign prefix_every snapshot_path cap...
 assert(argc>=7);t=atoi(argv[1]);H=atoi(argv[2]);sgn=atoi(argv[3]);pre=atoi(argv[4]);G=argc-6;assert(G<=GM&&t>=1&&t<=TM&&H>=1&&(sgn==1||sgn==-1)&&pre>=0);n=0;NS=1;
 for(int j=0;j<G;++j){cap[j]=atoi(argv[j+6]);assert(cap[j]>0);start[j]=n;n+=cap[j];stride[j]=NS;assert(NS<=10000000/(cap[j]+1));NS*=cap[j]+1;}assert(n>t&&n<=40);base=NS-1;
 if(pre){U bound=CAP;for(int i=0;i<t;++i){assert(bound<=U(INT64_MAX)/n);bound*=n;}}
 rem.resize(NS);masks.assign(NS,0);for(int s=0;s<NS;++s)for(int j=0;j<G;++j){rem[s][j]=(s/stride[j])%(cap[j]+1);if(rem[s][j])masks[s]|=1u<<j;}
 C.assign(t+1,std::vector<U>(NS,0));for(int s=0;s<NS;++s)C[0][s]=1;for(int k=1;k<=t;++k)for(int s=0;s<NS;++s)for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);assert(C[k][s]<=UINT64_MAX-C[k-1][s-stride[j]]);C[k][s]+=C[k-1][s-stride[j]];}U count=C[t][base];assert(count<U(INT64_MAX)/sizeof(S));
 task_rec(t-1,0,base,Task{},std::min(3,t-1));U total=0;for(auto &q:tasks){assert(q.off==total);total+=C[t-1-q.k][q.s];}assert(total==C[t-1][base]);
 std::unique_ptr<S[]> f(new S[count]);
 #pragma omp parallel for schedule(static)
 for(U i=0;i<count;++i)f[i]=CAP;
 int fd=open(argv[5],O_CREAT|O_TRUNC|O_RDWR,0600);assert(fd>=0);snapshot(fd,f.get(),count,true);
 std::cout<<"n="<<n<<" t="<<t<<" sign="<<sgn<<" groups="<<G<<" state="<<count<<" tails="<<C[t-1][base]<<" cap="<<CAP<<" tasks="<<tasks.size()<<"\n";
 std::cout<<"h=0 min="<<CAP<<" max="<<CAP<<" divisor=1 orientation=0 prefix="<<(pre?prefix(f.get(),0):0)<<"\n"<<std::flush;
 int o=0;I mx=CAP;U scale=1;
 for(int h=1;h<=H;++h){I d=std::max<I>(1,(n*mx+CAP-1)/CAP);assert(scale<=UINT64_MAX/U(d));scale*=d;int pivot=(o+t-1)%t;Ext ex=update(pivot,f.get(),d);o=pivot;mx=ex.hi;
   std::cout<<"h="<<h<<" min="<<ex.lo<<" max="<<mx<<" divisor="<<d<<" orientation="<<o<<" prefix="<<((pre&&h%pre==0)?prefix(f.get(),o):0)<<"\n"<<std::flush;
   if(h%t==0){assert(o==0);Ratio r=snapshot(fd,f.get(),count,false);std::cout<<"cycle="<<h<<" scale="<<scale<<" ratio_num="<<r.num<<" ratio_den="<<r.den<<"\n"<<std::flush;scale=1;}
 }
 assert(close(fd)==0);return 0;
}
