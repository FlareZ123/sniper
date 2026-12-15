// A19 cyclic in-place mixed spatial projection with oldest/newest positional tracks.
// A cap:1 group keeps its occupancy mask and first/last positions; cap:0 keeps count only.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
#include <omp.h>
using U=uint64_t; using I=int32_t;using J=uint32_t;using S=uint16_t;
constexpr int N=20,A=20;constexpr I CAP=65520,INF=std::numeric_limits<I>::max();
using V=std::array<int,A>;using R=std::array<J,A>;using UR=std::array<U,A>;
struct Board{
 int n,t,H,sign,ln,ld,first,rateEvery,anchorEvery,B=0,D=1,M=1;
 V cap{},visible{},ds{},ms{},start{};std::array<U,N+1> fact{};
 struct Edge{int a,next;R delta;J ordinary;};
 struct Node{J ways=0;std::vector<Edge> edges;R insert{};};std::vector<Node> cache;
 struct Profile{int p=0,code=0;unsigned parity=0;V mask{},c{};U tracks=1;};std::vector<Profile> prof;
 std::vector<std::vector<U>> off;
 std::vector<S> f;
 struct Stats{I mn=CAP,mx=0;U rn,rd=1,seen=0;Stats(int sig):rn(sig>0?U(CAP)*(N+1)+1:0){} };
 static unsigned lb(unsigned x){return x&(-x);}
 static int mod(int a,int b){int x=a%b;return x<0?x+b:x;}
 U fall(int u)const{return u<2?1:U(u)*(u-1);}
 U radix(int g,int c)const{return visible[g]?fall(c):1;}
 static I fd(I x,I d){return x>=0?x/d:-((-x+d-1)/d);}
 void init(int argc,char**argv){
  // n t H sign lambda_num lambda_den first_rate_anchor rate_every prefix_every blocks...
  assert(argc>=11);n=atoi(argv[1]);t=atoi(argv[2]);H=atoi(argv[3]);sign=atoi(argv[4]);ln=atoi(argv[5]);ld=atoi(argv[6]);first=atoi(argv[7]);rateEvery=atoi(argv[8]);anchorEvery=atoi(argv[9]);B=argc-10;
  assert(0<t&&t<n&&n<=N&&t<=12&&H>=1&&(sign==1||sign==-1)&&ln>0&&ld>0&&first>=0&&rateEvery>=1&&anchorEvery>=0&&B<=A);
  int x=0;for(int g=0;g<B;++g){char* e;int c=strtol(argv[g+10],&e,10);assert(*e==':');int v=atoi(e+1);assert(c>0&&x+c<=n&&(v==0||v==1));cap[g]=c;visible[g]=v;start[g]=x;x+=c;ds[g]=D;ms[g]=M;int m=v?(1<<c):c+1;assert(D<=2000000/(c+1)&&M<=2000000/m);D*=c+1;M*=m;}assert(x==n);
  fact[0]=1;for(int i=1;i<=t;++i)fact[i]=fact[i-1]*i;
  cache.resize(D);for(int s=0;s<D;++s){V c{};int p=0;for(int g=0;g<B;++g){c[g]=(s/ds[g])%(cap[g]+1);p+=c[g];}if(p>t)continue;U den=1;for(int g=0;g<B;++g)den*=fact[c[g]];U w=fact[p]/den;assert(w<=UINT32_MAX);cache[s].ways=J(w);if(p==t)continue;int before=0;for(int g=0;g<B;++g){U z=w*U(before);assert(z%U(c[g]+1)==0);cache[s].insert[g]=J(z/U(c[g]+1));if(c[g]){Edge e{};e.a=g;e.next=s-ds[g];U oo=w*U(before);assert(p>0&&oo%U(p)==0);e.ordinary=J(oo/U(p));for(int b=0;b<B;++b){U v=w*U(before+(b<g));assert(v%U(c[b]+1)==0);e.delta[b]=J(v/U(c[b]+1));}cache[s].edges.push_back(e);}before+=c[g];}}
  prof.resize(M);for(int u=0;u<M;++u){auto&P=prof[u];for(int g=0;g<B;++g){int a=(u/ms[g])%(visible[g]?(1<<cap[g]):cap[g]+1);int c=visible[g]?__builtin_popcount(unsigned(a)):a;P.mask[g]=a;P.c[g]=c;P.p+=c;P.code+=c*ds[g];P.parity|=unsigned(c&1)<<g;P.tracks*=radix(g,c);}}
  off.assign(t+1,std::vector<U>(M+1));for(int p=0;p<=t;++p){U z=0;for(int u=0;u<M;++u){off[p][u]=z;if(prof[u].p==p)z+=prof[u].tracks*cache[prof[u].code].ways;}off[p][M]=z;}
  std::cerr<<"n="<<n<<" t="<<t<<" groups="<<B<<" full="<<off[t][M]<<" partial="<<off[t-1][M]<<" profiles="<<M<<"\n";f.assign(off[t][M],CAP);
 }
 struct Cand{int g,site,occ,len,span,inc,u;U radix,tracks;};
 using Cs=std::vector<Cand>;
 Cs holes(int u)const{const auto&P=prof[u];Cs c;for(int g=0;g<B;++g){if(visible[g]){unsigned v=((1u<<cap[g])-1)^unsigned(P.mask[g]);for(;v;v-=lb(v)){unsigned b=lb(v);int y=__builtin_ctz(b);int inc=int(b)*ms[g];c.push_back({g,y,0,1,0,inc,u+inc,radix(g,P.c[g]+1),prof[u+inc].tracks});}}else if(P.c[g]<cap[g]){int inc=ms[g];c.push_back({g,0,P.c[g],cap[g],0,inc,u+inc,1,prof[u+inc].tracks});}}
  for(size_t i=0;i<c.size();++i){int x=start[c[i].g]+c[i].site,y=i+1<c.size()?start[c[i+1].g]+c[i+1].site:n;c[i].span=y-x;assert(c[i].span>=c[i].len);}return c;
 }
 struct Local{I old[2]{},newest[2]{};};
 struct Track{std::array<std::array<J,2>,A> r{};std::array<Local,N> loc{};};
 static J lr(unsigned m,int x,int y,bool sw){int c=__builtin_popcount(m);if(c<=1)return 0;if(sw)std::swap(x,y);assert(x!=y&&(m&(1u<<x))&&(m&(1u<<y)));unsigned z=m^(1u<<x);return J(__builtin_popcount(m&((1u<<x)-1))*(c-1)+__builtin_popcount(z&((1u<<y)-1)));}
 template<class F> void tracks(const Profile&P,const Cs&c,int g,V&old,V&young,F&fn)const{
  if(g==B){Track T;for(int a=0;a<B;++a)if(visible[a])for(int j=0;j<2;++j)T.r[a][j]=lr(P.mask[a],old[a],young[a],j);for(size_t i=0;i<c.size();++i){const auto&z=c[i];int a=z.g;if(!visible[a])continue;unsigned m=P.mask[a]|(1u<<z.site);int x=z.site,o=P.c[a]?old[a]:x,y=P.c[a]?young[a]:x;for(int j=0;j<2;++j){T.loc[i].old[j]=lr(m,x,y,j);T.loc[i].newest[j]=lr(m,o,x,!j);}}fn(T);return;}
  if(!visible[g]||P.c[g]==0){old[g]=young[g]=0;tracks(P,c,g+1,old,young,fn);return;}
  unsigned m=P.mask[g];for(unsigned v=m;v;v-=lb(v)){unsigned a=lb(v);old[g]=__builtin_ctz(a);if(P.c[g]==1){young[g]=old[g];tracks(P,c,g+1,old,young,fn);}else for(unsigned w=m^a;w;w-=lb(w)){young[g]=__builtin_ctz(lb(w));tracks(P,c,g+1,old,young,fn);}}
 }
 void gettracks(const Profile&P,const Cs&c,std::vector<Track>&out)const{V old{},young{};auto fn=[&](const Track&T){out.push_back(T);};out.reserve(P.tracks);tracks(P,c,0,old,young,fn);assert(out.size()==P.tracks);}
 // Stream insertion ranks at physical slot s. Track parity of occurrences before slot.
 template<class F> void words(int code,int d,int s,unsigned parity,R&r,V&w,F&fn)const{
  if(d==s){R q=r;for(int g=0;g<B;++g)q[g]+=cache[code].insert[g];suffix(code,d,0,parity,q,w,fn);return;}
  for(const Edge&e:cache[code].edges){R q;for(int g=0;g<B;++g)q[g]=r[g]+e.delta[g];w[d]=e.a;words(e.next,d+1,s,parity^(1u<<e.a),q,w,fn);}
 }
 template<class F> void suffix(int code,int d,J rank,unsigned parity,const R&r,V&w,F&fn)const{
  if(!code){R q;for(int g=0;g<B;++g)q[g]=r[g]+rank;fn(q,parity,w);return;}
  for(const Edge&e:cache[code].edges){w[d]=e.a;suffix(e.next,d+1,rank+e.ordinary,parity,r,w,fn);}
 }
 J wordrank(int code,const V&w,int len)const{J rank=0;for(int i=0;i<len;++i){bool ok=false;for(const Edge&e:cache[code].edges){if(e.a==w[i]){rank+=e.ordinary;code=e.next;ok=true;break;}}if(!ok){ // only the first step of a full-length word lacks cached edges
    assert(i==0&&len==t);int a=w[0],before=0;for(int b=0;b<a;++b)before+=(code/ds[b])%(cap[b]+1);int c=(code/ds[a])%(cap[a]+1);assert(c>0);U z=U(cache[code].ways)*before;assert(z%U(len)==0);rank+=J(z/U(len));code-=ds[a];}
  }assert(code==0);return rank;}
 void offsets(const Profile&P,const Track&T,unsigned parity,UR&pre,UR&suf,UR&mult)const{U z=0;for(int g=0;g<B;++g){pre[g]=z;z=z*radix(g,P.c[g])+T.r[g][(parity>>g)&1];}z=0;U m=1;for(int g=B-1;g>=0;--g){suf[g]=z;mult[g]=m;z+=U(T.r[g][(parity>>g)&1])*m;m*=radix(g,P.c[g]);}}
 static U index(const Cand&c,const UR&pre,const UR&suf,const UR&mult,J loc){return (pre[c.g]*c.radix+loc)*mult[c.g]+suf[c.g];}
 I base_row(const Cs&c,const std::array<I,N>&w,std::array<I,N>&e)const{I B0=0,a=0;for(size_t i=0;i<c.size();++i){e[i]=std::min<I>(0,a-w[i]);B0+=c[i].span*w[i]+c[i].occ*e[i];a=w[i];}return B0;}
 I predrow(const Cs&c,const std::array<I,N>&w,const std::array<I,N>&e,I base,int i)const{if(c[i].occ+1<c[i].len)return base+e[i];I a=i?w[i-1]:0;I z=base+c[i].span*(a-w[i])-c[i].occ*e[i];if(i+1<int(c.size()))z+=c[i+1].occ*(std::min<I>(0,a-w[i+1])-e[i+1]);return z;}
 void stat(Stats&z,I raw,S old,I div,bool rate)const{assert(sign*raw>0);if(rate){assert(old>0);U a=U(sign*raw),b=old;if(sign>0?a*z.rd<z.rn*b:a*z.rd>z.rn*b){z.rn=a;z.rd=b;}}I m=sign*fd(raw,div);assert(0<m&&m<=CAP);z.mn=std::min(z.mn,m);z.mx=std::max(z.mx,m);++z.seen;}
 void merge(Stats&z,const Stats&b,bool rate)const{z.mn=std::min(z.mn,b.mn);z.mx=std::max(z.mx,b.mx);z.seen+=b.seen;if(rate&&(sign>0?b.rn*z.rd<z.rn*b.rd:b.rn*z.rd>z.rn*b.rd)){z.rn=b.rn;z.rd=b.rd;}}
 // One full in-place pass, or read-only rate scan. For anchor, also fold t-1 layer.
 Stats full(int phase,I div,bool write,bool rate,std::vector<S>*part){assert(!write||!rate);int slot=mod(phase,t),cycle=(phase-slot)/t;bool odd=mod(cycle,2);Stats tot(sign);
 #pragma omp parallel
 {Stats z(sign);
 #pragma omp for schedule(dynamic,1)
 for(int u=0;u<M;++u){const auto&P=prof[u];if(P.p!=t-1)continue;auto c=holes(u);int K=c.size();assert(K>0&&K<=N);std::vector<Track> tr;gettracks(P,c,tr);UR scratchbase{};U sz=0;for(int i=0;i<K;++i){scratchbase[i]=sz;sz+=c[i].tracks;}std::vector<I> best(sz,INF);std::vector<U> denidx(rate?sz:0);std::vector<std::pair<int,U>> touched;touched.reserve(sz);R init{};V word{};U fibers=0;
  auto leaf=[&](const R&rr,unsigned prefixparity,const V&w){++fibers;unsigned par=prefixparity^(odd?P.parity:0);UR base{},denbase{};for(int i=0;i<K;++i){auto&x=c[i];base[i]=off[t][x.u]+U(rr[x.g])*x.tracks;}int last=slot==t-1?-1:w[t-2];
   if(rate){R rot{};unsigned seen=0;for(const auto&x:c)if(!(seen&(1u<<x.g))){seen|=1u<<x.g;V v{};int k=0;for(int i=0;i<t;++i){int j=(i+t-1)%t;v[k++]=j==slot?x.g:w[j-(j>slot)];}rot[x.g]=wordrank(P.code+ds[x.g],v,t);}for(int i=0;i<K;++i)denbase[i]=off[t][c[i].u]+U(rot[c[i].g])*c[i].tracks;}
   J partialrank=0;if(part){V v{};for(int i=0;i<t-1;++i)v[i]=w[(i+slot)%(t-1)];partialrank=wordrank(P.code,v,t-1);}
   touched.clear();U pt=0;
   for(const auto&T:tr){UR pre{},suf{},mult{};offsets(P,T,par,pre,suf,mult);std::array<I,N> ws{},e{};UR out{};
    for(int i=0;i<K;++i){auto&x=c[i];int a=((par>>x.g)&1)^odd;U ir=index(x,pre,suf,mult,T.loc[i].newest[a]);U orr=index(x,pre,suf,mult,T.loc[i].old[a]);assert(ir<x.tracks&&orr<x.tracks);ws[i]=sign*I(f[base[i]+ir]);out[i]=orr;}
    I b=base_row(c,ws,e);if(part){I v=sign*fd(b,div);assert(v>0&&v<=CAP);(*part)[off[t-1][u]+U(partialrank)*P.tracks+pt]=S(v);}++pt;
    for(int i=0;i<K;++i){auto&x=c[i];U k=scratchbase[i]+out[i];I raw=predrow(c,ws,e,b,i);if(best[k]==INF){touched.emplace_back(i,out[i]);if(rate){int flip=last<0?x.g:last;U ri=out[i];if(visible[flip]&&prof[x.u].c[flip]>=2){const auto&Q=prof[x.u];U m=1;for(int j=flip+1;j<B;++j)m*=radix(j,Q.c[j]);U rad=radix(flip,Q.c[flip]);U z=(ri/m)%rad;int cnt=Q.c[flip],a=z/(cnt-1),bb=z%(cnt-1),b0=bb+(bb>=a),sw=b0*(cnt-1)+a-(a>b0);ri=ri-z*m+U(sw)*m;}denidx[k]=denbase[i]+ri;}}best[k]=std::min(best[k],raw);}
   }
   // Each scratch segment has all and only source addresses with active site fixed.
   for(const auto& hit:touched){int i=hit.first;U j=hit.second,k=scratchbase[i]+j;assert(best[k]!=INF);U dst=base[i]+j;stat(z,best[k],rate?f[denidx[k]]:S(1),div,rate);if(write){f[dst]=S(sign*fd(best[k],div));
#ifdef CHECK_COVER
    assert(cover[dst]==0);cover[dst]=1;
#endif
   }best[k]=INF;}
  };words(P.code,0,slot,0,init,word,leaf);assert(fibers==cache[P.code].ways);
 }
 #pragma omp critical
 merge(tot,z,rate);
 }
 assert(tot.seen==f.size());return tot;}
 // Full part anchor in logical word order, track assignment lex oldest/newest.
 S fold(std::vector<S> v){for(int p=t-2;p>=0;--p){std::vector<S> dst(off[p][M]);
 #pragma omp parallel for schedule(dynamic,1)
 for(int u=0;u<M;++u){const auto&P=prof[u];if(P.p!=p)continue;auto c=holes(u);std::vector<Track>tr;gettracks(P,c,tr);R init{};V w{};U wr=0;auto leaf=[&](const R&rr,unsigned,const V&){UR base{};for(size_t i=0;i<c.size();++i)base[i]=off[p+1][c[i].u]+U(rr[c[i].g])*c[i].tracks;U trank=0;for(const auto&T:tr){UR pre{},suf{},mult{};offsets(P,T,0,pre,suf,mult);std::array<I,N> ws{},e{};for(size_t i=0;i<c.size();++i){U ir=index(c[i],pre,suf,mult,T.loc[i].newest[1]);ws[i]=sign*I(v[base[i]+ir]);}I z=sign*fd(base_row(c,ws,e),n);assert(z>0&&z<=CAP);dst[off[p][u]+wr*P.tracks+trank++]=S(z);}++wr;};words(P.code,0,p,0,init,w,leaf);assert(wr==cache[P.code].ways);
 }v.swap(dst);}assert(v.size()==1);return v[0];}
#ifdef CHECK_COVER
 std::vector<uint8_t>cover;
#endif
#ifdef DUMP
 // Dump full vector in logical order for oracle. Physical word rotate by phase and swap labels.
 void dump(int h,int phase)const{int slot=mod(phase,t),cycle=(phase-slot)/t;std::cout<<"D "<<h;for(int u=0;u<M;++u){const auto&P=prof[u];if(P.p!=t)continue;V w{};auto rec=[&](auto&&self,int code,int k)->void{if(k==t){V v{};for(int i=0;i<t;++i)v[(i+slot)%t]=w[i];J wr=wordrank(P.code,v,t);unsigned par=mod(cycle,2)?P.parity:0;for(int i=0;i<slot;++i)par^=1u<<v[i];for(U r=0;r<P.tracks;++r){U z=r,m=1,rank=0;for(int g=B-1;g>=0;--g){U rad=radix(g,P.c[g]),x=z%rad;z/=rad;if(visible[g]&&P.c[g]>=2&&((par>>g)&1)){int c=P.c[g],a=x/(c-1),b=x%(c-1),b0=b+(b>=a);x=b0*(c-1)+a-(a>b0);}rank+=x*m;m*=rad;}std::cout<<' '<<f[off[t][u]+U(wr)*P.tracks+rank];}return;}for(int g=0;g<B;++g)if((code/ds[g])%(cap[g]+1)>0){w[k]=g;self(self,code-ds[g],k+1);}};rec(rec,P.code,0);}std::cout<<'\n';}
#else
 void dump(int,int)const{}
#endif
 void run(){I mx=CAP;std::cout<<"h=0 min="<<CAP<<" max="<<CAP<<" divisor=1\n";dump(0,0);for(int h=1;h<=H;++h){I div=std::max<I>(1,(n*mx+CAP-1)/CAP);bool rate=h-1>=first&&((h-1-first)%rateEvery==0||h==H);bool anchor=anchorEvery>0&&((h-1)%anchorEvery==0||rate);std::vector<S>part;if(anchor)part.resize(off[t-1][M]);Stats z(sign);if(rate){z=full(-h,div,false,true,anchor?&part:nullptr);bool cert=sign>0?z.rn*U(ld)>=z.rd*U(ln):z.rn*U(ld)<=z.rd*U(ln);S emp=anchor?fold(std::move(part)):0;std::cout<<"rate h="<<h-1<<" ratio_num="<<z.rn<<" ratio_den="<<z.rd<<" anchor="<<emp<<" divisor="<<div<<" cert="<<cert<<'\n'<<std::flush;if(cert)break;anchor=false;}
#ifdef CHECK_COVER
 cover.assign(f.size(),0);
#endif
 z=full(-h,div,true,false,anchor?&part:nullptr);
#ifdef CHECK_COVER
 for(auto a:cover)assert(a==1);
#endif
 mx=z.mx;S emp=anchor?fold(std::move(part)):0;std::cout<<"h="<<h<<" min="<<z.mn<<" max="<<z.mx<<" divisor="<<div<<" anchor="<<emp<<'\n'<<std::flush;dump(h,-h);}}
};
int main(int argc,char**argv){Board a;a.init(argc,argv);a.run();}
