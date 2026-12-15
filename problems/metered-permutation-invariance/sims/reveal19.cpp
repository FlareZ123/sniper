// Exact signed FIFO mask/group projection with a sliding prefix of exact ages.
// A19 2026-12-15. Reversed sites; arrival before departure.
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
using U=uint64_t; using I=int32_t; using S=uint16_t;
constexpr int MMAX=21,TMAX=16, GMAX=21; constexpr I CAP=65520;
using Arr=std::array<int,TMAX>; using Counts=std::array<int,GMAX>; using Ranks=std::array<U,GMAX>;
struct Board{
 int n,t,R,H,sign,ln,ld,first,L=0,G,B,M; // B visible groups, tail group B
 std::array<unsigned,GMAX> gm{}; std::array<int,MMAX> sg{};
 std::vector<int> pop;
 std::vector<U> C,off; std::array<U,TMAX+1> fact{};
 std::vector<std::vector<S>> f; std::vector<S> g;
 struct Stats{I mn=CAP,mx=0;U rn,rd=1,seen=0;Stats(int sig):rn(sig>0?U(CAP)*MMAX+1:0){} };
 size_t ix(int p,int k,unsigned u)const{return (size_t(p)*(R+1)+k)*M+u;}
 U ct(int p,int k,unsigned u)const{assert(0<=p&&p<=t&&0<=k&&k<=R&&k<=p&&u<unsigned(M));return C[ix(p,k,u)];}
 U offset(int p,unsigned u)const{return off[size_t(p)*(M+1)+u];}
 U size(int p)const{return offset(p,M);}
 static unsigned lb(unsigned u){return u&(-u);}
 bool valid(int p,unsigned u)const{return p>=pop[u]&&p-pop[u]<=G;}
 Counts counts(int p,unsigned u)const{Counts c{};for(int j=0;j<B;++j)c[j]=__builtin_popcount(u&gm[j]);c[B]=p-pop[u];return c;}
 void init(int argc,char**argv){
  assert(argc>=9);n=atoi(argv[1]);t=atoi(argv[2]);R=atoi(argv[3]);H=atoi(argv[4]);sign=atoi(argv[5]);ln=atoi(argv[6]);ld=atoi(argv[7]);first=atoi(argv[8]);B=argc-9;
  assert(0<t&&t<n&&n<=20&&t<=TMAX&&1<=R&&R<t&&H>=1&&(sign==1||sign==-1)&&ln>0&&ld>0&&B<GMAX);
  for(int j=0;j<B;++j){int k=atoi(argv[j+9]);assert(k>0&&L+k<=n);for(int y=L;y<L+k;++y){gm[j]|=1u<<y;sg[y]=j;}L+=k;}
  G=n-L;sg[L]=B;M=1u<<L;pop.resize(M);for(int u=0;u<M;++u)pop[u]=__builtin_popcount(unsigned(u));fact[0]=1;for(int p=1;p<=t;++p)fact[p]=fact[p-1]*p;
  C.assign(size_t(t+1)*(R+1)*M,0);off.assign(size_t(t+1)*(M+1),0);
  for(int p=0;p<=t;++p){for(unsigned u=0;u<unsigned(M);++u){if(!valid(p,u))continue;auto c=counts(p,u);U den=1;for(int j=0;j<=B;++j)den*=fact[c[j]];assert(fact[p]%den==0);C[ix(p,0,u)]=fact[p]/den;}
   for(int k=1;k<=std::min(p,R);++k)for(unsigned u=0;u<unsigned(M);++u){if(!valid(p,u))continue;U a=p>pop[u]?ct(p-1,k-1,u):0;for(unsigned v=u;v;v-=lb(v))a+=ct(p-1,k-1,u^lb(v));C[ix(p,k,u)]=a;}
   U a=0;for(unsigned u=0;u<unsigned(M);++u){off[size_t(p)*(M+1)+u]=a;a+=ct(p,std::min(p,R),u);}off[size_t(p)*(M+1)+M]=a;}
  std::cerr<<"n="<<n<<" t="<<t<<" R="<<R<<" L="<<L<<" full="<<size(t)<<" frozen=";U z=0;for(unsigned u=0;u<unsigned(M);++u)z+=ct(t-1,R-1,u);std::cerr<<z<<"\n";
  f.resize(t+1);for(int p=0;p<=t;++p)f[p].assign(size(p),CAP);g.resize(size(t));
 }
 // Absolute rank at start of all late words for a fixed exact prefix.
 U prefix(int p,unsigned u,const Arr&a)const{
  U z=offset(p,u);int k=std::min(p,R),K=k;
  for(int i=0;i<K;++i){int y=a[i];assert(0<=y&&y<=L);for(unsigned v=u&((1u<<y)-1);v;v-=lb(v))z+=ct(p-1,k-1,u^lb(v));if(y<L){assert(u&(1u<<y));u^=1u<<y;}else assert(p>pop[u]);--p;--k;}
  return z;
 }
 template<class F> void prefixes(int p,unsigned u,int k,Arr&a,int i,F&fn)const{
  if(k==0){fn(p,u,a);return;}
  for(unsigned v=u;v;v-=lb(v)){unsigned b=lb(v);a[i]=__builtin_ctz(b);prefixes(p-1,u^b,k-1,a,i+1,fn);}if(p>pop[u]){a[i]=L;prefixes(p-1,u,k-1,a,i+1,fn);}
 }
 // Lex enumeration of a multiset w, with ranks of w+g in its enlarged multiset.
 // M0 is the multinomial of the remaining base multiset. The sum of ranks
 // of all skipped first letters <a is M0*(sum_before+[g<a])/(d[g]+1).
 template<class F> void appended(Counts&d,int p,U M0,const Ranks&r,F&fn)const{
  if(!p){fn(r);return;}int before=0;
  for(int a=0;a<=B;++a){int da=d[a];if(!da)continue;Ranks q{};for(int j=0;j<=B;++j){U x=M0*U(before+(j<a));assert(x%U(d[j]+1)==0);q[j]=r[j]+x/U(d[j]+1);}U z=M0*U(da);assert(z%U(p)==0);--d[a];appended(d,p-1,z/U(p),q,fn);++d[a];before+=da;}
 }
 struct Holes{int k=0,h=0;std::array<int,MMAX> y{},gap{},group{};};
 Holes holes(int p,unsigned u)const{Holes q;q.h=p-pop[u];for(unsigned v=(M-1)^u;v;v-=lb(v)){int y=__builtin_ctz(v);q.y[q.k]=y;q.group[q.k]=sg[y];++q.k;}for(int i=0;i<q.k;++i)q.gap[i]=(i+1<q.k?q.y[i+1]:L)-q.y[i];return q;}
 I ext(int h,I s)const{assert(0<=h&&h<=G);return h==G?G*s:std::min<I>(0,h*s);}
 static I floor_div(I x,I d){return x>=0?x/d:-((-x+d-1)/d);}
 void upd(Stats&z,I raw,S old,S&out,I div)const{
  assert(old>0&&sign*raw>0);U a=U(sign*raw),b=old;if(sign>0?a*z.rd<z.rn*b:a*z.rd>z.rn*b){z.rn=a;z.rd=b;}
  I m=sign*floor_div(raw,div);assert(0<m&&m<=CAP);out=S(m);z.mn=std::min(z.mn,m);z.mx=std::max(z.mx,m);++z.seen;
 }
 void merge(Stats&z,const Stats&b)const{z.mn=std::min(z.mn,b.mn);z.mx=std::max(z.mx,b.mx);z.seen+=b.seen;if(sign>0?b.rn*z.rd<z.rn*b.rd:b.rn*z.rd>z.rn*b.rd){z.rn=b.rn;z.rd=b.rd;}}
 void partial(int p,I div,Stats&tot){
  #pragma omp parallel
  {Stats z(sign);
   #pragma omp for schedule(dynamic,1)
   for(int ui=0;ui<M;++ui){unsigned u=ui;if(!valid(p,u))continue;auto q=holes(p,u);Arr a{};U dst=offset(p,u),end=offset(p,u+1);
    auto onprefix=[&](int remp,unsigned remu,const Arr&a0){std::array<U,MMAX> base{};Arr b=a0;int K=std::min(p,R);bool tail=q.h<G;
      for(int i=0;i<q.k;++i){if(p<R)b[K]=q.y[i];base[i]=prefix(p+1,u|(1u<<q.y[i]),b);}
      if(tail){if(p<R)b[K]=L;base[q.k]=prefix(p+1,u,b);}
      auto leaf=[&](const Ranks&r){I s=0,last=0,wt=tail?sign*I(f[p+1][base[q.k]+(p<R?0:r[B])]):0;
        for(int i=0;i<q.k;++i){I w=sign*I(f[p+1][base[i]+(p<R?0:r[q.group[i]])]);s+=q.gap[i]*w;last=w;}s+=G*wt+ext(q.h,last-wt);assert(dst<end);S old=f[p][dst];upd(z,s,old,f[p][dst],div);++dst;};
      auto c=counts(remp,remu);appended(c,remp,ct(remp,0,remu),Ranks{},leaf);
    };prefixes(p,u,std::min(p,R),a,0,onprefix);assert(dst==end);
   }
   #pragma omp critical
   merge(tot,z);
  }
 }
 void full(I div,Stats&tot){
  #pragma omp parallel
  {Stats z(sign);
   #pragma omp for schedule(dynamic,1)
   for(int ui=0;ui<M;++ui){unsigned u=ui;if(!valid(t-1,u))continue;auto q=holes(t-1,u);bool tail=q.h<G;int K=q.k+int(tail);Arr a{};assert(K>0);
    auto onprefix=[&](int remp,unsigned remu,const Arr&a0){assert(remp==t-R);auto c=counts(remp,remu);U all=ct(remp,0,remu),preRank=0;Arr old{},nxt=a0;std::array<U,MMAX> outbase{};
      for(int i=0;i<R-1;++i)old[i+1]=a0[i];
      for(int i=0;i<K;++i){int y=i<q.k?q.y[i]:L;old[0]=y;outbase[i]=prefix(t,u|(y<L?1u<<y:0),old);}
      for(int j=0;j<=B;++j){int dj=c[j];if(!dj)continue;U block=all*U(dj)/U(remp);assert(block>0);--c[j];
        std::array<std::array<U,MMAX>,MMAX> inbase{};int nz=0;
        auto reveal=[&](int y){nxt[R-1]=y;for(int i=0;i<K;++i){int x=i<q.k?q.y[i]:L;inbase[nz][i]=prefix(t,u|(x<L?1u<<x:0),nxt);}++nz;};
        if(j==B)reveal(L);else for(unsigned v=remu&gm[j];v;v-=lb(v))reveal(__builtin_ctz(v));assert(nz>0);
        U before=preRank;
        auto leaf=[&](const Ranks&r){std::array<I,MMAX> best{};best.fill(std::numeric_limits<I>::max());
          for(int b=0;b<nz;++b){std::array<I,MMAX> w{};I base=0;for(int i=0;i<q.k;++i){w[i]=sign*I(f[t][inbase[b][i]+r[q.group[i]]]);base+=q.gap[i]*w[i];}I wt=tail?sign*I(f[t][inbase[b][q.k]+r[B]]):0;I last=q.k?w[q.k-1]:0;base+=G*wt;
            for(int i=0;i<q.k;++i){I prev=i?w[i-1]:0;I raw=base+q.gap[i]*(prev-w[i])+ext(q.h,(i+1==q.k?prev:last)-wt);best[i]=std::min(best[i],raw);}if(tail){I raw=base+ext(q.h+1,last-wt);best[q.k]=std::min(best[q.k],raw);}
          }
          for(int i=0;i<K;++i){U dst=outbase[i]+preRank;assert(dst<size(t));upd(z,best[i],f[t][dst],g[dst],div);
#ifdef CHECK_COVER
            assert(seen[dst]==0);seen[dst]=1;
#endif
          }++preRank;
        };appended(c,remp-1,block,Ranks{},leaf);assert(preRank-before==block);++c[j];
      }assert(preRank==all);
    };prefixes(t-1,u,R-1,a,0,onprefix);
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
   seen.assign(size(t),0);
#endif
   full(div,z);
#ifdef CHECK_COVER
   for(auto x:seen)assert(x==1);
#endif
   U total=0;for(int p=0;p<=t;++p)total+=size(p);assert(z.seen==total);f[t].swap(g);mx=z.mx;bool cert=h-1>=first&&(sign>0?z.rn*U(ld)>=z.rd*U(ln):z.rn*U(ld)<=z.rd*U(ln));std::cout<<"h="<<h<<" min="<<z.mn<<" max="<<z.mx<<" empty="<<f[0][0]<<" divisor="<<div<<" ratio_num="<<z.rn<<" ratio_den="<<z.rd<<" cert="<<cert<<'\n'<<std::flush;dump(h);if(cert)break;}
 }
};
int main(int argc,char**argv){Board a;a.init(argc,argv);a.run();}
