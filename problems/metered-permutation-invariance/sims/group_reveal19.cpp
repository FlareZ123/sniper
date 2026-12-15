// A19 group-specific oldest-position quotas and cached multiset append ranks.
// Signed exact common-completion transfer, full and partial layers.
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
using U=uint64_t;using I=int32_t;using S=uint16_t;using J=uint32_t;
constexpr int MAXG=21,MAXN=20,MAXQ=20;constexpr I CAP=65520;
using Ranks=std::array<J,MAXG>;using Counts=std::array<int,MAXG>;
struct Board{
 int n,t,H,sign,ln,ld,first,L=0,G,B,M,D=1;
 std::array<unsigned,MAXG> gm{};Counts cap{},quota{},stride{};std::array<int,MAXN> sg{};
 std::array<U,MAXQ+1> fact{};std::vector<int> pop;
 // A group-local prefix is a base-n digit sequence of known sites in order.
 using Tracks=std::array<std::array<int,MAXN>,MAXG>;
 std::vector<std::vector<U>> off;
 std::vector<std::vector<S>> f;std::vector<S> g;
 struct Edge{int a,next;Ranks delta;};
 struct Node{J ways=0;std::vector<Edge> edges;};std::vector<Node> cache;
 struct Stats{I mn=CAP,mx=0;U rn,rd=1,seen=0;Stats(int sig):rn(sig>0?U(CAP)*(MAXN+1)+1:0){} };
 static unsigned lb(unsigned u){return u&(-u);}
 bool valid(int p,unsigned u)const{return p>=pop[u]&&p-pop[u]<=G;}
 Counts counts(int p,unsigned u)const{Counts c{};for(int a=0;a<B;++a)c[a]=__builtin_popcount(u&gm[a]);c[B]=p-pop[u];return c;}
 int code(const Counts&c)const{int s=0;for(int a=0;a<=B;++a){assert(c[a]>=0&&c[a]<=cap[a]);s+=c[a]*stride[a];}return s;}
 U fall(int u,int k)const{assert(0<=k&&k<=u);return fact[u]/fact[u-k];}
 U trackcount(const Counts&c,const Counts&q)const{U s=1;for(int a=0;a<B;++a)s*=fall(c[a],std::min(c[a],q[a]));return s;}
 void init(int argc,char**argv){
  // each group argument is capacity:quota, 1<=quota<=capacity. Remaining sites hidden.
  assert(argc>=8);n=atoi(argv[1]);t=atoi(argv[2]);H=atoi(argv[3]);sign=atoi(argv[4]);ln=atoi(argv[5]);ld=atoi(argv[6]);first=atoi(argv[7]);B=argc-8;
  assert(0<t&&t<n&&n<=MAXN&&t<=12&&H>=1&&(sign==1||sign==-1)&&ln>0&&ld>0&&B<MAXG);
  for(int a=0;a<B;++a){char* end;int c=strtol(argv[a+8],&end,10);assert(*end==':');int k=atoi(end+1);assert(c>0&&1<=k&&k<=c&&L+c<=n);cap[a]=c;quota[a]=k;for(int y=L;y<L+c;++y){gm[a]|=1u<<y;sg[y]=a;}L+=c;}
  G=n-L;cap[B]=G;M=1u<<L;pop.resize(M);for(int u=0;u<M;++u)pop[u]=__builtin_popcount(unsigned(u));fact[0]=1;for(int p=1;p<=t;++p)fact[p]=fact[p-1]*p;
  for(int a=0;a<=B;++a){stride[a]=D;assert(D<=2000000/(cap[a]+1));D*=cap[a]+1;}cache.resize(D);
  for(int s=0;s<D;++s){Counts c{};int p=0;U den=1;for(int a=0;a<=B;++a){c[a]=(s/stride[a])%(cap[a]+1);p+=c[a];}if(p>t)continue;for(int a=0;a<=B;++a)den*=fact[c[a]];U w=fact[p]/den;assert(w<=UINT32_MAX);cache[s].ways=J(w);int before=0;
   if(p==t)continue; // only words of length <= t-1 are appended
   for(int a=0;a<=B;++a)if(c[a]){Edge e{};e.a=a;e.next=s-stride[a];for(int b=0;b<=B;++b){U v=w*U(before+(b<a));assert(v%U(c[b]+1)==0);e.delta[b]=J(v/U(c[b]+1));}cache[s].edges.push_back(e);before+=c[a];}
  }
  off.assign(t+1,std::vector<U>(M+1));for(int p=0;p<=t;++p){U z=0;for(int u=0;u<M;++u){off[p][u]=z;if(valid(p,u)){auto c=counts(p,u);z+=U(cache[code(c)].ways)*trackcount(c,quota);}}off[p][M]=z;}
  std::cerr<<"n="<<n<<" t="<<t<<" L="<<L<<" full="<<off[t][M]<<" profiles="<<D<<"\n";
  f.resize(t+1);for(int p=0;p<=t;++p)f[p].assign(off[p][M],CAP);g.resize(off[t][M]);
 }
 // Lex order by mask, group-local tracked permutation prefixes, then complete group word.
 U trackrank(unsigned u,const Counts&c,const Tracks&A)const{U z=0;for(int a=0;a<B;++a){int k=std::min(c[a],quota[a]);unsigned v=u&gm[a];U r=0;for(int i=0;i<k;++i){int y=A[a][i];assert(v&(1u<<y));r+=U(__builtin_popcount(v&((1u<<y)-1)))*fall(c[a]-i-1,k-i-1);v^=1u<<y;}z=z*fall(c[a],k)+r;}return z;}
 U offset(int p,unsigned u,const Tracks&A)const{auto c=counts(p,u);return off[p][u]+trackrank(u,c,A)*cache[code(c)].ways;}
 template<class F> void trackrec(unsigned u,const Counts&c,const Counts&q,Tracks&A,int a,int i,unsigned v,F&fn)const{
  if(a==B){fn(A);return;}
  if(i==std::min(q[a],c[a])){trackrec(u,c,q,A,a+1,0,a+1<B?(u&gm[a+1]):0,fn);return;}
  for(unsigned w=v;w;w-=lb(w)){unsigned bit=lb(w);A[a][i]=__builtin_ctz(bit);trackrec(u,c,q,A,a,i+1,v^bit,fn);}
 }
 template<class F> void tracks(unsigned u,const Counts&c,const Counts&q,Tracks&A,F&fn)const{trackrec(u,c,q,A,0,0,B?(u&gm[0]):0,fn);}
 template<class F> void appended(int s,const Ranks&r,F&fn)const{if(!s){fn(r);return;}for(const Edge&e:cache[s].edges){Ranks q;for(int b=0;b<=B;++b)q[b]=r[b]+e.delta[b];appended(e.next,q,fn);}}
 struct Holes{int k=0,h=0;std::array<int,MAXN+1> y{},gap{},group{};};
 Holes holes(int p,unsigned u)const{Holes q;q.h=p-pop[u];for(unsigned v=(M-1)^u;v;v-=lb(v)){int y=__builtin_ctz(v);q.y[q.k]=y;q.group[q.k]=sg[y];++q.k;}for(int i=0;i<q.k;++i)q.gap[i]=(i+1<q.k?q.y[i+1]:L)-q.y[i];return q;}
 I ext(int h,I s)const{assert(0<=h&&h<=G);return h==G?G*s:std::min<I>(0,h*s);}
 static I floor_div(I x,I d){return x>=0?x/d:-((-x+d-1)/d);}
 void upd(Stats&z,I raw,S old,S&out,I div)const{assert(old>0&&sign*raw>0);U a=U(sign*raw),b=old;if(sign>0?a*z.rd<z.rn*b:a*z.rd>z.rn*b){z.rn=a;z.rd=b;}I m=sign*floor_div(raw,div);assert(0<m&&m<=CAP);out=S(m);z.mn=std::min(z.mn,m);z.mx=std::max(z.mx,m);++z.seen;}
 void merge(Stats&z,const Stats&b)const{z.mn=std::min(z.mn,b.mn);z.mx=std::max(z.mx,b.mx);z.seen+=b.seen;if(sign>0?b.rn*z.rd<z.rn*b.rd:b.rn*z.rd>z.rn*b.rd){z.rn=b.rn;z.rd=b.rd;}}
 // Insert a new YOUNGEST site into a fully tracked surviving prefix (if needed).
 U newest(int p,unsigned u,const Counts&c,const Tracks&A,int y)const{if(y==L)return offset(p+1,u,A);int b=sg[y];if(c[b]>=quota[b])return offset(p+1,u|(1u<<y),A);Tracks V=A;V[b][c[b]]=y;return offset(p+1,u|(1u<<y),V);}
 void partial(int p,I div,Stats&tot){
 #pragma omp parallel
 {Stats z(sign);
 #pragma omp for schedule(dynamic,1)
 for(int ui=0;ui<M;++ui){unsigned u=ui;if(!valid(p,u))continue;auto q=holes(p,u);auto c=counts(p,u);int s=code(c);bool tail=q.h<G;Tracks A{};U dst=off[p][u],end=off[p][u+1];
  auto ontrack=[&](const Tracks&T){std::array<U,MAXN+1> base{};for(int i=0;i<q.k;++i)base[i]=newest(p,u,c,T,q.y[i]);if(tail)base[q.k]=newest(p,u,c,T,L);
   auto leaf=[&](const Ranks&r){I row=0,last=0,wt=tail?sign*I(f[p+1][base[q.k]+r[B]]):0;for(int i=0;i<q.k;++i){I w=sign*I(f[p+1][base[i]+r[q.group[i]]]);row+=q.gap[i]*w;last=w;}row+=G*wt+ext(q.h,last-wt);assert(dst<end);S old=f[p][dst];upd(z,row,old,f[p][dst],div);++dst;};appended(s,Ranks{},leaf);
  };tracks(u,c,quota,A,ontrack);assert(dst==end);
 }
 #pragma omp critical
 merge(tot,z);
 }
 }
 void full(I div,Stats&tot){
 #pragma omp parallel
 {Stats z(sign);
 #pragma omp for schedule(dynamic,1)
 for(int ui=0;ui<M;++ui){unsigned u=ui;if(!valid(t-1,u))continue;auto q=holes(t-1,u);auto c=counts(t-1,u);int s=code(c);U words=cache[s].ways;bool tail=q.h<G;int K=q.k+int(tail);assert(K>0);
  // Fix departing group; reduced quota for its surviving tracked positions.
  for(int a=0;a<=B;++a){std::array<int,MAXN+1> oldhole{};int nx=0;for(int i=0;i<q.k;++i)if(q.group[i]==a)oldhole[nx++]=i;if(a==B&&tail)oldhole[nx++]=q.k;if(!nx)continue;Counts reduced=quota;if(a<B)--reduced[a];Tracks A{};int firstoffset=0;for(int b=0;b<a;++b)firstoffset+=c[b];
   // Rank of a+w in c+e_a is sum of first-letter blocks b<a plus rank(w).
   U skip=words*U(firstoffset)/U(c[a]+1);assert(words*U(firstoffset)%U(c[a]+1)==0);
   auto ontrack=[&](const Tracks&T){std::array<U,MAXN+1> outbase{};Tracks P=T;
    if(a<B){for(int i=std::min(c[a],reduced[a]);i>0;--i)P[a][i]=T[a][i-1];}
    for(int j=0;j<nx;++j){int i=oldhole[j];if(i<q.k){int x=q.y[i];P[a][0]=x;outbase[j]=offset(t,u|(1u<<x),P)+skip;}else outbase[j]=offset(t,u,P)+skip;}
    std::array<std::array<U,MAXN+1>,MAXN+1> inbase{};int nz=0;Tracks V=T;
    auto reveal=[&](){for(int i=0;i<q.k;++i)inbase[nz][i]=newest(t-1,u,c,V,q.y[i]);if(tail)inbase[nz][q.k]=newest(t-1,u,c,V,L);++nz;};
    if(a<B&&c[a]>=quota[a]){unsigned v=u&gm[a];for(int i=0;i<reduced[a];++i)v^=1u<<T[a][i];for(;v;v-=lb(v)){V[a][reduced[a]]=__builtin_ctz(v);reveal();}}else reveal();assert(nz>0);
    U rank=0;auto leaf=[&](const Ranks&r){std::array<I,MAXN+1> best;for(int j=0;j<nx;++j)best[j]=std::numeric_limits<I>::max();for(int k=0;k<nz;++k){std::array<I,MAXN+1> w;I base=0;for(int i=0;i<q.k;++i){w[i]=sign*I(f[t][inbase[k][i]+r[q.group[i]]]);base+=q.gap[i]*w[i];}I wt=tail?sign*I(f[t][inbase[k][q.k]+r[B]]):0;I last=q.k?w[q.k-1]:0;base+=G*wt;
      for(int j=0;j<nx;++j){int i=oldhole[j];I raw;if(i<q.k){I prev=i?w[i-1]:0;raw=base+q.gap[i]*(prev-w[i])+ext(q.h,(i+1==q.k?prev:last)-wt);}else raw=base+ext(q.h+1,last-wt);best[j]=std::min(best[j],raw);}}
      for(int j=0;j<nx;++j){U dst=outbase[j]+rank;assert(dst<off[t][M]);upd(z,best[j],f[t][dst],g[dst],div);
#ifdef CHECK_COVER
      assert(seen[dst]==0);seen[dst]=1;
#endif
      }++rank;};appended(s,Ranks{},leaf);assert(rank==words);
   };tracks(u,c,reduced,A,ontrack);
  }
 }
 #pragma omp critical
 merge(tot,z);
 }
 }
#ifdef CHECK_COVER
 std::vector<uint8_t> seen;
#endif
 void dump(int h)const{
#ifdef DUMP
  for(int p=0;p<=t;++p){std::cout<<"D "<<h<<' '<<p;for(auto x:f[p])std::cout<<' '<<x;std::cout<<'\n';}
#endif
 }
 void run(){I mx=CAP;std::cout<<"h=0 min="<<CAP<<" max="<<CAP<<" empty="<<CAP<<" divisor=1 ratio_num=0 ratio_den=1 cert=0\n";dump(0);
 for(int h=1;h<=H;++h){I div=std::max<I>(1,(n*mx+CAP-1)/CAP);Stats z(sign);for(int p=0;p<t;++p)partial(p,div,z);
#ifdef CHECK_COVER
 seen.assign(off[t][M],0);
#endif
 full(div,z);
#ifdef CHECK_COVER
 for(auto x:seen)assert(x==1);
#endif
 U total=0;for(int p=0;p<=t;++p)total+=off[p][M];assert(z.seen==total);f[t].swap(g);mx=z.mx;bool cert=h-1>=first&&(sign>0?z.rn*U(ld)>=z.rd*U(ln):z.rn*U(ld)<=z.rd*U(ln));std::cout<<"h="<<h<<" min="<<z.mn<<" max="<<z.mx<<" empty="<<f[0][0]<<" divisor="<<div<<" ratio_num="<<z.rn<<" ratio_den="<<z.rd<<" cert="<<cert<<'\n'<<std::flush;dump(h);if(cert)break;}
 }
};
int main(int argc,char**argv){Board a;a.init(argc,argv);a.run();}
