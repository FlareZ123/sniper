// Tail-run grouped signed transfer with precomputed whole-row support profiles.
// A38/A60 tail projection, A63 direct endpoint profiles and cyclic fiber lift.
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
#include <map>
#include <tuple>
#include <fcntl.h>
#include <unistd.h>
#include <omp.h>
#include <sys/mman.h>
#include <sys/stat.h>
using U=uint64_t;using S=int16_t;using I=int32_t;using W=int64_t;using Mask=uint32_t;
constexpr I CAP=32760;constexpr int GM=20,TM=16,MAXT=2048;
int n,t,L,G,K,H,sgn,A,D,pre,NS,base,NG; // G hidden capacity, NG=L+1
std::array<int,GM> cap,stride;
std::vector<std::array<uint8_t,GM>> rem;
std::vector<Mask> masks;
std::vector<std::vector<U>> C;
struct Type {int r,bits;};
std::vector<std::vector<Type>> types;
std::vector<std::vector<int>> type_id;
std::vector<int> width;
struct Profile {int p,v,first,other,lo,hi;};
std::vector<std::vector<Profile>> noRelease,release;
int lead(Mask occupied){Mask holes=((Mask(1)<<G)-1)^occupied;return holes?__builtin_ctz(holes):G;}
int id(Mask O,const int* tags,int u){int r=lead(O),bits=0;for(int a=0;a<std::min(K,u);++a)bits|=int(tags[a]<r)<<a;int i=type_id[u][r*(1<<K)+bits];assert(i>=0);return i;}
void build_types(){types.resize(G+1);type_id.resize(G+1);width.resize(G+1);
 for(int u=0;u<=G;++u){int k=std::min(K,u);type_id[u].assign((G+1)*(1<<K),-1);
 for(int r=0;r<=G;++r){if(u==G?r!=G:r>u)continue;for(int b=0;b<(1<<k);++b){int c=__builtin_popcount(unsigned(b));if(c>r||k-c>u-r)continue;type_id[u][r*(1<<K)+b]=types[u].size();types[u].push_back({r,b});}}
 width[u]=types[u].size();assert(width[u]>0&&width[u]<=MAXT);}
}
void build_profiles(int h,bool rel,std::vector<Profile>& out){int u=h+rel;if(u>G)return;std::map<std::tuple<int,int,int,int>,std::pair<int,int>> M;Mask all=(Mask(1)<<G)-1;int tags[TM]{};int k=std::min(K+int(rel),u);
 auto record=[&](Mask O){int p=id(O,tags,u);Mask R=O;const int* surv=tags;int hs[TM]{};if(rel){R^=Mask(1)<<tags[0];surv=tags+1;}
   for(int a=0;a<std::min(K,h);++a)hs[a]=surv[a];int v=id(R,hs,h);Mask holes=all^O;int r=lead(O),first=-1,other=-1,weight=0;
   if(holes){int y=__builtin_ctz(holes);if(h<K)hs[h]=y;first=id(R|(Mask(1)<<y),hs,h+1);Mask more=holes&(holes-1);weight=(more?__builtin_ctz(more):G)-r;other=first;
    if(more){bool init=true;for(Mask m=more;m;m&=m-1){int z=__builtin_ctz(m);if(h<K)hs[h]=z;int j=id(R|(Mask(1)<<z),hs,h+1);if(init){other=j;init=false;}else assert(j==other);}}}
   auto key=std::make_tuple(p,v,first,other);auto it=M.find(key);if(it==M.end())M.emplace(key,std::make_pair(weight,weight));else {it->second.first=std::min(it->second.first,weight);it->second.second=std::max(it->second.second,weight);}
 };
 auto enumerate=[&](auto&& self,int a,Mask O,Mask left)->void{if(a==k){record(O);return;}for(Mask m=left;m;m&=m-1){int j=__builtin_ctz(m);tags[a]=j;self(self,a+1,O,left^(Mask(1)<<j));}};
 for(Mask O=0;O<=all;++O)if(__builtin_popcount(O)==u)enumerate(enumerate,0,O,O);
 std::vector<bool> seen(width[u]);for(auto& x:M){auto [p,v,f,o]=x.first;auto [lo,hi]=x.second;out.push_back({p,v,f,o,lo,hi});seen[p]=true;}assert(std::all_of(seen.begin(),seen.end(),[](bool x){return x;}));
}
int hidden(int s){return G-rem[s][L];}
struct Task{int k,s;std::array<int,TM> digits;};std::vector<Task> tasks;
U rank_prefix(int len,int s,const int* digits,int k){U r=0;for(int p=0;p<k;++p){int j=digits[p];assert(rem[s][j]);for(int i=0;i<j;++i)if(rem[s][i])r+=C[len-1-p][s-stride[i]];s-=stride[j];}return r;}
void task_rec(int len,int k,int s,Task q,int depth){if(k==depth){q.k=k;q.s=s;tasks.push_back(q);return;}for(Mask m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);q.digits[k]=j;task_rec(len,k+1,s-stride[j],q,depth);}}
template<class F> void visit(int left,int s,F& f){if(left==0){f(s);return;}for(Mask m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);visit(left-1,s-stride[j],f);}}
struct Divider {I d;U inv;Divider(I x):d(x),inv((U(1)<<32)/x){}I operator()(I x)const{U z=x<0?U(-x)+d-1:U(x),q=(z*inv)>>32;if(z-q*d>=U(d))++q;return x<0?-I(q):I(q);}};
template<class R> inline R hidden_sum(const Profile& p,int r,const R* hv){if(p.first<0){assert(r==G);return 0;}R d=hv[p.first]-hv[p.other];return R(G-r)*hv[p.other]+R(d<0?p.hi:p.lo)*d;}
// All successors of a fixed frozen group tail have known hidden count h or h+1.
// The two profile lists describe one common hidden placement for the entire row.
template<class R> void row_parts(int s,const R* const* val,R* b,R* last,R* whole){int h=hidden(s),w=width[h];for(int k=0;k<w;++k){b[k]=0;last[k]=0;whole[k]=std::numeric_limits<R>::max();}
 Mask vis=masks[s]&((Mask(1)<<L)-1);for(Mask m=vis;m;m&=m-1){int j=__builtin_ctz(m),next=(m&(m-1))?__builtin_ctz(m&(m-1)):L;for(int k=0;k<w;++k)b[k]+=R(next-j)*val[j][k];if(next==L)for(int k=0;k<w;++k)last[k]=val[j][k];}
 for(auto& p:noRelease[h]){int k=p.p;assert(p.v==k);int r=types[h][k].r;R z=hidden_sum(p,r,val[L]);whole[k]=std::min(whole[k],z);}
 for(int k=0;k<w;++k){assert(whole[k]!=std::numeric_limits<R>::max());whole[k]+=b[k]+R(types[h][k].r)*last[k];}
}
struct Ext{I mn=CAP,mx=-CAP,ab=0;U visited=0;};
struct Ratio{U num,den;};
struct Rates {Ratio low{U(n)*CAP+1,1},high{0,1};U visited=0;
 void add(U a,U b){assert(a>0&&b>0);if(a*low.den<low.num*b)low={a,b};if(a*high.den>high.num*b)high={a,b};++visited;}
 void merge(const Rates& x){if(x.low.num*low.den<low.num*x.low.den)low=x.low;if(x.high.num*high.den>high.num*x.high.den)high=x.high;visited+=x.visited;}
};
template<bool SCAN=false> void suffix_update(int left,int s,std::array<U,GM>& cur,const std::array<U,GM>& lim,S* f,const Divider& div,Ext& ex,U post=0,U postlim=0,Rates* rates=nullptr){
 // Allocate scratch once per recursive block, not once per leaf.
 I val[GM][MAXT],b[MAXT],last[MAXT],whole[MAXT],out[MAXT];const I* ptr[GM];for(int j=0;j<NG;++j)ptr[j]=val[j];
 auto fn=[&](int sr){int h=hidden(sr),w=width[h];Mask av=masks[sr];for(Mask m=av;m;m&=m-1){int j=__builtin_ctz(m),ww=width[h+(j==L)];assert(cur[j]+ww<=lim[j]);if constexpr(SCAN){assert(post+ww<=postlim);for(int k=0;k<ww;++k)val[j][k]=f[post++];}
     else for(int k=0;k<ww;++k)val[j][k]=f[cur[j]+k];}
   row_parts<I>(sr,ptr,b,last,whole);Mask vis=av&((Mask(1)<<L)-1);int prev=-1;
   auto store=[&](int j,int ww){for(int k=0;k<ww;++k){if constexpr(SCAN){assert(sgn*out[k]>0&&sgn*I(f[cur[j]])>0);rates->add(sgn*out[k],sgn*I(f[cur[j]++]));continue;}I z=div(out[k]);assert(-CAP<=z&&z<=CAP);if(!D)assert(sgn*z>0);f[cur[j]++]=S(z);ex.mn=std::min(ex.mn,z);ex.mx=std::max(ex.mx,z);ex.ab=std::max(ex.ab,std::abs(z));}ex.visited+=ww;};
   for(Mask m=vis;m;m&=m-1){int j=__builtin_ctz(m),next=(m&(m-1))?__builtin_ctz(m&(m-1)):L;for(int k=0;k<w;++k){int gap=next-j+(next==L?types[h][k].r:0);out[k]=whole[k]+gap*((prev<0?0:val[prev][k])-val[j][k]);}store(j,w);prev=j;}
   if(h<G){int ww=width[h+1];std::fill(out,out+ww,std::numeric_limits<I>::max());for(auto& p:release[h]){int r=types[h+1][p.p].r;I z=b[p.v]+r*last[p.v]+hidden_sum(p,r,val[L]);out[p.p]=std::min(out[p.p],z);}for(int k=0;k<ww;++k)assert(out[k]!=std::numeric_limits<I>::max());store(L,ww);}
 };
 visit(left,s,fn);assert(cur==lim);if constexpr(SCAN)assert(post==postlim);
}
void before(int depth,int pivot,int s,U off,S* f,const Divider& div,Ext& ex){if(depth==pivot){std::array<U,GM> cur{},lim{};U end=off;for(Mask m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);cur[j]=end;end+=C[t-1-depth][s-stride[j]];lim[j]=end;}assert(end==off+C[t-depth][s]);suffix_update(t-1-depth,s,cur,lim,f,div,ex);return;}
 for(Mask m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);before(depth+1,pivot,s-stride[j],off,f,div,ex);off+=C[t-depth-1][s-stride[j]];}}
Ext update(int pivot,S* f,int d){Divider div(d);I mn=CAP,mx=-CAP,ab=0;U visited=0;
 #pragma omp parallel for schedule(dynamic,1) reduction(min:mn) reduction(max:mx,ab) reduction(+:visited)
 for(size_t a=0;a<tasks.size();++a){auto &q=tasks[a];Ext ex;if(pivot>=q.k)before(q.k,pivot,q.s,rank_prefix(t,base,q.digits.data(),q.k),f,div,ex);else {std::array<U,GM> cur{},lim{};std::array<int,TM> p{};for(int z=0;z<q.k;++z)p[z+(z>=pivot)]=q.digits[z];for(Mask m=masks[q.s];m;m&=m-1){int j=__builtin_ctz(m);p[pivot]=j;cur[j]=rank_prefix(t,base,p.data(),q.k+1);lim[j]=cur[j]+C[t-q.k-1][q.s-stride[j]];}suffix_update(t-1-q.k,q.s,cur,lim,f,div,ex);}mn=std::min(mn,ex.mn);mx=std::max(mx,ex.mx);ab=std::max(ab,ex.ab);visited+=ex.visited;}
 assert(visited==C[t][base]);return {mn,mx,ab,visited};}
// At phase zero input words S+j are contiguous in chronological order.
// Output words j+S form disjoint oldest-prefix cursors. No writes or snapshot.
Rates scan_rates(S* f){assert(!D);Rates total;
 #pragma omp parallel
 {Rates mine;
  #pragma omp for schedule(dynamic,1)
  for(size_t a=0;a<tasks.size();++a){auto &q=tasks[a];std::array<U,GM> cur{},lim{};std::array<int,TM> p{};for(int z=0;z<q.k;++z)p[z+1]=q.digits[z];for(Mask m=masks[q.s];m;m&=m-1){int j=__builtin_ctz(m);p[0]=j;cur[j]=rank_prefix(t,base,p.data(),q.k+1);lim[j]=cur[j]+C[t-q.k-1][q.s-stride[j]];}
   U post=rank_prefix(t,base,q.digits.data(),q.k),end=post+C[t-q.k][q.s];Ext ex;suffix_update<true>(t-1-q.k,q.s,cur,lim,f,Divider(1),ex,post,end,&mine);}
  #pragma omp critical
  total.merge(mine);
 }
 assert(total.visited==C[t][base]);return total;
}
// Exact partial prefix: recursive tree fold; variable-width physical rank.
struct Folder{const S* f;int qlen,plen;std::array<int,TM> Q{};std::vector<U> cache;std::vector<uint32_t> stamp;uint32_t epoch=0;
 // Per-depth scratch arrays avoid a large stack allocation per leaf.
 struct Layer{W val[GM][MAXT],b[MAXT],last[MAXT];const W* ptr[GM];Layer(){for(int j=0;j<GM;++j)ptr[j]=val[j];}};
 std::unique_ptr<Layer[]> scratch;
 Folder(const S* ff,int o):f(ff),qlen(o?t-o:0),plen(o?o:t),cache(NS),stamp(NS),scratch(new Layer[t]){}
 void P(int depth,int s,int sr,U off,W* out){if(depth==plen){U id=off;if(qlen){if(stamp[sr]!=epoch){cache[sr]=rank_prefix(qlen,sr,Q.data(),qlen);stamp[sr]=epoch;}id+=cache[sr];}for(int k=0;k<width[hidden(s)];++k)out[k]=f[id+k];return;}
   Layer& a=scratch[qlen+depth];for(Mask m=masks[sr];m;m&=m-1){int j=__builtin_ctz(m);if(rem[s][j])P(depth+1,s-stride[j],sr-stride[j],off,a.val[j]);off+=C[t-depth-1][sr-stride[j]];}row_parts<W>(s,a.ptr,a.b,a.last,out);}
 void q(int depth,int s,W* out){if(depth==qlen){++epoch;if(!epoch){std::fill(stamp.begin(),stamp.end(),0);epoch=1;}P(0,s,base,0,out);return;}Layer& a=scratch[depth];for(Mask m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);Q[depth]=j;q(depth+1,s-stride[j],a.val[j]);}row_parts<W>(s,a.ptr,a.b,a.last,out);}
};
W prefix(const S* f,int o){W vals[GM][MAXT],b[MAXT],last[MAXT],out[MAXT];const W* ptr[GM];std::array<U,GM> off{};U u=0;for(int j=0;j<NG;++j){off[j]=u;u+=C[t-1][base-stride[j]];ptr[j]=vals[j];}assert(u==C[t][base]);
 #pragma omp parallel for schedule(dynamic,1)
 for(int j=0;j<NG;++j){Folder F(f,o);if(o==0)F.P(1,base-stride[j],base-stride[j],off[j],vals[j]);else {F.Q[0]=j;F.q(1,base-stride[j],vals[j]);}}row_parts<W>(base,ptr,b,last,out);assert(width[0]==1);return out[0];}
void rate_update(Ratio& r,U a,U b){assert(b>0);if(sgn>0?a*r.den<r.num*b:a*r.den>r.num*b)r={a,b};}
void exact_io(int fd,void* p,size_t bytes,off_t pos,bool write){char* q=(char*)p;while(bytes){ssize_t z=write?pwrite(fd,q,bytes,pos):pread(fd,q,bytes,pos);assert(z>0);q+=z;pos+=z;bytes-=z;}}
Ratio snapshot(int fd,const S* f,U count,bool first){constexpr U B=1<<20;std::vector<S> buf(B);Ratio r=sgn>0?Ratio{CAP+1,1}:Ratio{0,1};for(U off=0;off<count;off+=B){U k=std::min(B,count-off);if(!first){exact_io(fd,buf.data(),k*sizeof(S),off*sizeof(S),false);for(U j=0;j<k;++j)rate_update(r,sgn*I(f[off+j]),sgn*I(buf[j]));}exact_io(fd,const_cast<S*>(f+off),k*sizeof(S),off*sizeof(S),true);}return r;}
// Exact coarse-to-fine lift: every child type identifies a parent type.
struct Warm {
 int l,k,g,ns,root,age,fd;std::array<int,GM> st{};std::vector<std::array<uint8_t,GM>> rem0;std::vector<int> w;std::vector<std::vector<int>> ids;std::vector<std::vector<U>> c;const S* f;U bytes;
 Warm(int ll,int kk,int hh,const char* path):l(ll),k(kk),g(n-l),age(hh){assert(1<=l&&l<=L&&0<=k&&k<=K&&age>0&&age%t==0);ns=1;for(int j=0;j<=l;++j){st[j]=ns;ns*=j==l?g+1:2;}root=ns-1;rem0.resize(ns);for(int s=0;s<ns;++s)for(int j=0;j<=l;++j)rem0[s][j]=(s/st[j])%(j==l?g+1:2);
  ids.resize(g+1);w.resize(g+1);for(int u=0;u<=g;++u){int a=std::min(k,u),z=0;ids[u].assign((g+1)*(1<<k),-1);for(int r=0;r<=g;++r){if(u==g?r!=g:r>u)continue;for(int b=0;b<(1<<a);++b){int d=__builtin_popcount(unsigned(b));if(d<=r&&a-d<=u-r)ids[u][r*(1<<k)+b]=z++;}}w[u]=z;}
  c.assign(t+1,std::vector<U>(ns));for(int s=0;s<ns;++s)c[0][s]=w[g-rem0[s][l]];for(int m=1;m<=t;++m)for(int s=0;s<ns;++s)for(int j=0;j<=l;++j)if(rem0[s][j])c[m][s]+=c[m-1][s-st[j]];
  bytes=c[t][root]*sizeof(S);fd=open(path,O_RDONLY);assert(fd>=0);struct stat ss;assert(fstat(fd,&ss)==0&&U(ss.st_size)==bytes);void* p=mmap(nullptr,bytes,PROT_READ,MAP_PRIVATE,fd,0);assert(p!=MAP_FAILED);f=static_cast<const S*>(p);
 }
 ~Warm(){assert(munmap(const_cast<S*>(f),bytes)==0);assert(close(fd)==0);}
 void advance(int len,int j,int& s,U& off)const{j=std::min(j,l);for(int i=0;i<j;++i)if(rem0[s][i])off+=c[len-1][s-st[i]];assert(rem0[s][j]);s-=st[j];}
 void leaf(int s,int s0,U src,const int* word,S* out)const{int u=hidden(s),u0=g-rem0[s0][l],a=std::min(k,u0);int r0=l;while(r0<L&&!rem[s][r0])++r0;bool through=r0==L;int tag[TM]{},seen=0,jj=0;for(int i=0;i<t&&seen<a;++i)if(word[i]>=l){tag[seen++]=word[i]<L?word[i]-l:-(++jj);}assert(seen==a);
  int z=0;for(auto tp:types[u]){int r=r0-l+(through?tp.r:0),b=0;for(int i=0;i<a;++i)if(tag[i]>=0?tag[i]<r:(through&&(tp.bits&(1<<(-tag[i]-1)))))b|=1<<i;int id0=ids[u0][r*(1<<k)+b];assert(id0>=0&&id0<w[u0]);S value=f[src+id0];assert(sgn*I(value)>0&&std::abs(I(value))<=CAP);out[z++]=value;}assert(z==width[u]);}
};
int main(int argc,char** argv){ // n t L K H sign a b prefix_start snapshot
 assert(argc==11||argc==15);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);H=atoi(argv[5]);sgn=atoi(argv[6]);A=atoi(argv[7]);D=atoi(argv[8]);pre=atoi(argv[9]);G=n-L;NG=L+1;
 assert(n>t&&n<=30&&1<=t&&t<=TM-1&&L>=1&&L<GM&&1<=G&&G<=11&&K>=0&&K<=G&&H>=1&&(sgn==1||sgn==-1)&&A>=0&&A<=100000&&D>=0&&D<=100000&&pre>=-1);if(!D)assert(A>0);
 U bound=CAP;if(pre>=0)for(int i=0;i<t;++i){assert(bound<=U(INT64_MAX)/n);bound*=n;}
 build_types();noRelease.resize(G+1);release.resize(G+1);for(int h=0;h<=G;++h){build_profiles(h,false,noRelease[h]);if(h<G)build_profiles(h,true,release[h]);}
 NS=1;for(int j=0;j<NG;++j){cap[j]=j==L?G:1;stride[j]=NS;assert(NS<=10000000/(cap[j]+1));NS*=cap[j]+1;}base=NS-1;rem.resize(NS);masks.assign(NS,0);for(int s=0;s<NS;++s)for(int j=0;j<NG;++j){rem[s][j]=(s/stride[j])%(cap[j]+1);if(rem[s][j])masks[s]|=Mask(1)<<j;}
 C.assign(t+1,std::vector<U>(NS,0));for(int s=0;s<NS;++s)C[0][s]=width[hidden(s)];for(int k=1;k<=t;++k)for(int s=0;s<NS;++s)for(Mask m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);assert(C[k][s]<=UINT64_MAX-C[k-1][s-stride[j]]);C[k][s]+=C[k-1][s-stride[j]];}U count=C[t][base];assert(count<U(INT64_MAX)/sizeof(S));
 std::unique_ptr<Warm> warm;if(argc==15){assert(!D);warm.reset(new Warm(atoi(argv[11]),atoi(argv[12]),atoi(argv[13]),argv[14]));}
 task_rec(t-1,0,base,Task{},std::min(3,t-1));std::vector<Task> init;init.swap(tasks);task_rec(t,0,base,Task{},std::min(3,t));std::unique_ptr<S[]> f(new S[count]);I mn=CAP,mx=-CAP,ab=0;U checked=0;I initScale=CAP/std::max<I>(1,std::max<I>(A,std::abs(A-D*t)));assert(initScale>0);
 #pragma omp parallel for schedule(dynamic,1) reduction(min:mn) reduction(max:mx,ab) reduction(+:checked)
 for(size_t i=0;i<tasks.size();++i){auto& q=tasks[i];U off=rank_prefix(t,base,q.digits.data(),q.k),lim=off+C[t-q.k][q.s];
  if(warm){std::array<int,TM> word=q.digits;int p=warm->root;U src=0;for(int j=0;j<q.k;++j)warm->advance(t-j,word[j],p,src);
   auto visit0=[&](auto&& self,int depth,int s,int s0,U src0)->void{if(depth==t){int u=hidden(s),z=width[u];warm->leaf(s,s0,src0,word.data(),f.get()+off);for(int k=0;k<z;++k){I x=f[off++];mn=std::min(mn,x);mx=std::max(mx,x);ab=std::max(ab,std::abs(x));++checked;}return;}for(Mask m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);word[depth]=j;int s1=s0;U src1=src0;warm->advance(t-depth,j,s1,src1);self(self,depth+1,s-stride[j],s1,src1);}};visit0(visit0,q.k,q.s,p,src);
  }else{auto fn=[&](int s){int h=hidden(s);Mask vis=masks[s]&((Mask(1)<<L)-1);for(auto tp:types[h]){int r=vis?__builtin_ctz(vis):L+tp.r;I z=D?initScale*sgn*(A-D*r):sgn*CAP;assert(-CAP<=z&&z<=CAP);f[off++]=S(z);mn=std::min(mn,z);mx=std::max(mx,z);ab=std::max(ab,std::abs(z));++checked;}};visit(t-q.k,q.s,fn);}assert(off==lim);}assert(checked==count);tasks.swap(init);
 int fd=-1;if(!D){fd=open(argv[10],O_CREAT|O_TRUNC|O_RDWR,0600);assert(fd>=0);snapshot(fd,f.get(),count,true);}std::cout<<"n="<<n<<" t="<<t<<" L="<<L<<" K="<<K<<" sign="<<sgn<<" a="<<A<<" b="<<D<<" init_scale="<<(D?initScale:CAP)<<" state="<<count<<" cap="<<CAP<<" tasks="<<tasks.size();if(warm)std::cout<<" warm_L="<<warm->l<<" warm_K="<<warm->k<<" warm_seed="<<warm->age;std::cout<<"\n";
 for(int h=0;h<=G;++h)std::cerr<<"hidden="<<h<<" types="<<width[h]<<" profiles="<<noRelease[h].size()<<" release="<<release[h].size()<<"\n";
 std::cout<<"h=0 min="<<mn<<" max="<<mx<<" absmax="<<ab<<" divisor=1 orientation=0 prefix="<<(pre==0?prefix(f.get(),0):0)<<"\n"<<std::flush;
 int every=getenv("PREFIX_EVERY")?atoi(getenv("PREFIX_EVERY")):1,scanfrom=getenv("SCAN_FROM")?atoi(getenv("SCAN_FROM")):H+1;assert(every>0&&scanfrom>=0);
 if(warm&&scanfrom==0){Rates x=scan_rates(f.get());std::cout<<"rate_seed=0 rate_min_num="<<x.low.num<<" rate_min_den="<<x.low.den<<" rate_max_num="<<x.high.num<<" rate_max_den="<<x.high.den<<"\n"<<std::flush;}warm.reset();
 int o=0;U scale=1;for(int h=1;h<=H;++h){I d=std::max<I>(1,(n*ab+CAP-1)/CAP);if(!D){assert(scale<=UINT64_MAX/U(d));scale*=d;}int pivot=(o+t-1)%t;Ext ex=update(pivot,f.get(),d);o=pivot;ab=ex.ab;W p=pre>=0&&h>=pre&&(h-pre)%every==0?prefix(f.get(),o):0;std::cout<<"h="<<h<<" min="<<ex.mn<<" max="<<ex.mx<<" absmax="<<ab<<" divisor="<<d<<" orientation="<<o<<" prefix="<<p<<"\n"<<std::flush;
   if(!D&&h%t==0){assert(o==0);Ratio r=snapshot(fd,f.get(),count,false);std::cout<<"cycle="<<h<<" scale="<<scale<<" ratio_num="<<r.num<<" ratio_den="<<r.den<<"\n"<<std::flush;scale=1;if(h>=scanfrom){Rates x=scan_rates(f.get());std::cout<<"rate_seed="<<h<<" rate_min_num="<<x.low.num<<" rate_min_den="<<x.low.den<<" rate_max_num="<<x.high.num<<" rate_max_den="<<x.high.den<<"\n"<<std::flush;}}
   if(D&&ex.mn>0){std::cout<<"ALL_STATE_POSITIVE h="<<h<<"\n";break;}}
 if(fd>=0)assert(close(fd)==0);return 0;}
