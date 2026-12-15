// Exact signed common-completion two-step board with refinement warm start and
// monotone fixed-rate repair. Local arithmetic integer; no approximate proof gates.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <functional>
#include <limits>
#include <map>
#include <numeric>
#include <random>
#include <string>
#include <tuple>
#include <vector>
#include <omp.h>
#include <unistd.h>
#include <fcntl.h>
#include <cerrno>
using namespace std;
using I=int64_t;using W=__int128_t;using C=uint64_t;using V=uint16_t;
constexpr int J=19,MAXP=J*J,Q=9362,E=6,SHIFT=10,CAP=(2*Q-1)*(1<<(E+SHIFT)),SENT=65535;
int n,t,L,G,K,O,B,QLOW,CLOW,sgn;
I divnum=1,divden=1;
int pc(unsigned m){return __builtin_popcount(m);} int low(unsigned m){assert(m);return __builtin_ctz(m);}int high(unsigned m){assert(m);return 31-__builtin_clz(m);}
I fl(I x,I d){assert(d>0);return x/d-(x<0&&x%d!=0);}W flw(W x,W d){assert(d>0);return x/d-(x<0&&x%d!=0);}
V encode(I x){assert(sgn*x>0&&abs(x)<=CAP);unsigned m=abs(x);assert(m>=unsigned(Q<<SHIFT));int e=0;while(e<E&&m>=unsigned(Q<<(SHIFT+e+1)))e++;unsigned step=1u<<(SHIFT+e),a=(m+(sgn<0?step-1:0))>>(SHIFT+e);unsigned c=e*Q+a-Q;assert(c<65534);return sgn>0?c:65533-c;}
I decode(V v){assert(v<65534);unsigned c=sgn>0?v:65533-v;return sgn*I((Q+c%Q)<<(SHIFT+c/Q));}
V encfloor(I raw){I x=I(flw(W(raw)*divden,divnum));if(sgn*x<=0||abs(x)>CAP){fprintf(stderr,"grid failure raw %lld scale %lld/%lld value %lld\n",(long long)raw,(long long)divnum,(long long)divden,(long long)x);abort();}return encode(x);}
struct Rate{I a=0,b=1;bool have=false;void add(I x,I y){x*=sgn;y*=sgn;assert(x>0&&y>0);if(!have||(sgn>0?W(x)*b<W(a)*y:W(x)*b>W(a)*y)){a=x;b=y;have=true;}}void merge(const Rate&r){if(r.have)add(sgn*r.a,sgn*r.b);}};
I quad(I A,I B,I C,int lo,int hi){assert(lo<=hi);auto f=[&](I x){return (A*x+B)*x+C;};I ans=min(f(lo),f(hi));if(A>0){I q=clamp(fl(-B,2*A),I(lo),I(hi));ans=min(ans,f(q));if(q<hi)ans=min(ans,f(q+1));}return ans;}
I geom(I U0,I U1,I V0,I V1,I D,int u,bool oh){assert(0<=u&&u<=G);I A=V1,B=U1+V0;
 if(u==G){I base=U0+U1*G,s=V0+V1*G;return base+(oh?min(I(0),s*(G-1)):s*G);}
 if(!oh){if(D>=0&&u<G-1)return quad(A,B,U0+D,0,u);I v=u+1;return quad(A+D,B-2*D*v,U0+D*v*v,0,u);}
 assert(u>=1);I before=min(quad(0,U1,U0,1,u),quad(V1,U1+V0-V1,U0-V0,1,u));
 I after=D>=0?(u==G-1?quad(A,B-D,U0+D*G,0,u-1):quad(A,B,U0+D,0,u-1)):quad(A+D,B-D*(2*u+1),U0+D*u*(u+1),0,u-1);return min(before,after);
}
int detail(int m){return min(pc(m),max(K+int(B>0&&pc(m&((1u<<B)-1))>=K+1&&(m&((1u<<QLOW)-1))==((1u<<QLOW)-1)),pc(m&((1u<<CLOW)-1))));}
int threshold(int b,int k,int j){return j<k?b:min(b,O);}unsigned anonymous(int b,int k,int j,unsigned U){return U&~((1u<<threshold(b,k,j))-1);}
vector<C> pats[J][J];bool ready[J][J];
const vector<C>&patterns(int b,int k){if(ready[b][k])return pats[b][k];ready[b][k]=1;auto&v=pats[b][k];function<void(int,unsigned,C)> rec=[&](int j,unsigned U,C c){if(!U){v.push_back(c);return;}unsigned Q=anonymous(b,k,j,U);for(unsigned A=U^Q;A;A&=A-1){int a=low(A);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}if(Q){int a=high(Q);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}};rec(0,(1u<<b)-1,0);sort(v.begin(),v.end());assert(adjacent_find(v.begin(),v.end())==v.end());return v;}
C canon(int b,int k,const int*q){unsigned U=(1u<<b)-1;C c=0;for(int j=0;j<b;j++){int a=q[j];if(a>=threshold(b,k,j)){unsigned Q=anonymous(b,k,j,U);assert(Q);a=high(Q);}assert(U>>a&1);c|=C(a)<<(4*j);U^=1u<<a;}return c;}
int rankcode(int b,int k,const int*q){C c=canon(b,k,q);auto&v=patterns(b,k);auto i=lower_bound(v.begin(),v.end(),c);assert(i!=v.end()&&*i==c);return i-v.begin();}
struct Pair{uint32_t newest,oldest;};map<tuple<int,int,int>,vector<Pair>> maps[J];
const Pair* getmap(int b,int k,int l,int h){assert(l-(h<l)<=k);auto&v=maps[b][{k,l,h}];if(v.empty()){auto&p=patterns(b,k);v.resize(p.size());for(size_t a=0;a<p.size();a++){int q[J],qq[J];for(int j=0;j<b;j++)q[j]=(p[a]>>(4*j))&15;for(int j=0;j<=b;j++)qq[j]=j==h?b:q[j-(j>h)];v[a].newest=rankcode(b+1,l,qq);for(int j=0;j<=b;j++)qq[j]=j==h?0:q[j-(j>h)]+1;v[a].oldest=rankcode(b+1,l,qq);}}return v.data();}
struct Row;struct PairMap{int i,j,newBits,oldBits;const Row*target;const Pair*a,*b;uint32_t newest(uint32_t x)const{if(a)x=a[x].newest;if(b)x=b[x].newest;return x;}uint32_t oldest(uint32_t x)const{if(a)x=a[x].oldest;if(b)x=b[x].oldest;return x;}};
struct Row{int m,k,b,P;size_t off;vector<int>vac;const Row*next[J]{};const Pair*mp[J]{};vector<PairMap>pairs;};vector<Row>rows[J];vector<int>mrank;size_t nc[J];
void clearboard(){for(int b=0;b<J;b++){rows[b].clear();maps[b].clear();nc[b]=0;for(int k=0;k<J;k++){pats[b][k].clear();ready[b][k]=false;}}mrank.clear();}
void prepare(){assert(t>=2&&t<=12&&L<=16&&G>=1&&K>=0&&O>=0&&CLOW<=L&&B<=L&&QLOW<=min(B,K+1));mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.b=b;r.k=detail(m);r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();for(int y=0;y<L;y++)if(!(m>>y&1))r.vac.push_back(y);r.vac.push_back(L);rows[b].push_back(move(r));}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int y:r.vac)if(y<L){const Row&z=rows[b+1][mrank[r.m|(1<<y)]];r.next[y]=&z;r.mp[y]=getmap(b,r.k,z.k,pc(r.m&((1u<<y)-1)));}
 for(int b=0;b<=min(L,t-2);b++)for(auto&r:rows[b])for(int i:r.vac)for(int j:r.vac)if(i!=j||i==L){const Row*a=i<L?r.next[i]:&r;assert(a);const Row*z=j<L?a->next[j]:a;assert(z);r.pairs.push_back({i,j,(i<L)+2*(j<L),2*(i<L)+(j<L),z,i<L?r.mp[i]:nullptr,j<L?a->mp[j]:nullptr});}
}
bool legal(int p,int b){return b<=L&&p-b<=G;}
template<class T>using Layers=vector<vector<T>>;
template<class T>Layers<T> alloc(int p,T fill){Layers<T>out(1u<<p);for(unsigned S=0;S<(1u<<p);S++)if(legal(p,pc(S)))out[S].assign(nc[pc(S)],fill);return out;}
size_t size_of(int p){size_t z=0;for(unsigned S=0;S<(1u<<p);S++)if(legal(p,pc(S)))z+=nc[pc(S)];return z;}
struct Geom{I U0,U1,V0,V1,D;int u;bool oh;};
// Mode=0 full predecessor pair, 1 odd prefix (w remains through both parks), 2 no departures.
template<int Mode=0>void fast_rows(const Row&r,const I F[J][J],int h,I*raw,Geom*pars=nullptr){int q=int(r.vac.size()),Hidx=q-1;const int*holes=r.vac.data();I C0[J],D0[J],C[J],D[J];
 for(int iy=0;iy<q;iy++){int y=holes[iy];I c=G*F[y][L],last=0;for(int iz=0;iz<Hidx;iz++)if(iz!=iy){int nx=iz+1;if(nx==iy&&iy<Hidx)nx++;int z=holes[iz];last=F[y][z];c+=(holes[nx]-z)*last;}C0[iy]=c;D0[iy]=last-F[y][L];}
 int j=0;for(int iw=0;iw<q;iw++){if constexpr(Mode==2){if(iw!=Hidx)continue;}int w=holes[iw];
  for(int iy=0;iy<q;iy++)if(iw!=iy||iw==Hidx){I c=C0[iy],d=D0[iy];if(iw<Hidx){int pr=iw-1,nx=iw+1;if(pr==iy)pr--;if(nx==iy&&iy<Hidx)nx++;int y=holes[iy];I delta=(pr>=0?F[y][holes[pr]]:0)-F[y][w];c+=(holes[nx]-w)*delta;if(nx==Hidx)d+=delta;}C[iy]=c;D[iy]=d;}
  I U0=G*C[Hidx],V0=G*D[Hidx],U1=-C[Hidx],V1=-D[Hidx];for(int iy=0;iy<Hidx;iy++)if(iy!=iw){int nx=iy+1;if(nx==iw&&iw<Hidx)nx++;int gap=holes[nx]-holes[iy];U0+=gap*C[iy];V0+=gap*D[iy];if(nx==Hidx){U1+=C[iy];V1+=D[iy];}}
  if constexpr(Mode==1){int u=h+(iw==Hidx);raw[iw]=u<=G?geom(U0,U1,V0,V1,D[Hidx],u,false):0;continue;}
  if constexpr(Mode==2){raw[0]=geom(U0,U1,V0,V1,D[Hidx],h,false);continue;}
  for(int ix=0;ix<q;ix++)if(ix!=iw||iw==Hidx){I a=U0,b=U1,c=V0,d=V1;if(ix<Hidx){int pr=ix-1,nx=ix+1;if(pr==iw)pr--;if(nx==iw&&iw<Hidx)nx++;I dc=(pr>=0?C[pr]:0)-C[ix],dd=(pr>=0?D[pr]:0)-D[ix];int gap=holes[nx]-holes[ix];a+=gap*dc;c+=gap*dd;if(nx==Hidx){b+=dc;d+=dd;}}int u=h+(iw==Hidx)+(ix==Hidx);if(pars)pars[j]={a,b,c,d,D[Hidx],u,ix==Hidx};raw[j++]=u<=G?geom(a,b,c,d,D[Hidx],u,ix==Hidx):0;}
 }if constexpr(Mode==0)assert(j==int(r.pairs.size()));}
void read_exact(int fd,void*ptr,size_t bytes,uint64_t off){char*p=(char*)ptr;while(bytes){ssize_t z=pread(fd,p,bytes,off_t(off));if(z<0&&errno==EINTR)continue;if(z<=0){perror("pread");abort();}p+=z;off+=z;bytes-=z;}}
struct Snapshot{FILE*f;int fd;vector<uint64_t>off;Snapshot(const Layers<V>&v){f=tmpfile();assert(f);fd=fileno(f);off.resize(v.size());uint64_t p=0;for(size_t i=0;i<v.size();i++){off[i]=p;size_t z=v[i].size();assert(!z||fwrite(v[i].data(),sizeof(V),z,f)==z);p+=z*sizeof(V);}assert(fflush(f)==0&&fdatasync(fd)==0);posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED);posix_fadvise(fd,0,0,POSIX_FADV_RANDOM);}~Snapshot(){assert(fclose(f)==0);}void get(int S,vector<V>&v){if(!v.empty())read_exact(fd,v.data(),v.size()*sizeof(V),off[S]);}};
struct Stat{Rate r;uint64_t viol=0,changed=0,seen=0;};
// mode 0 = ordinary update with optional exact old rate, 1 = read-only rate, 2 = target repair.
Stat step(Layers<V>&v,int mode,bool rate){assert(mode>=0&&mode<=2);bool snap=(mode==2)||(mode==0&&rate);Snapshot*ss=snap?new Snapshot(v):nullptr;Stat all;
 #pragma omp parallel
 {Stat st;
 #pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<(t-2));S++){int b=pc(S);if(!legal(t-2,b))continue;int h=t-2-b;vector<V>scratch[4],denom[4];
  if(mode!=1)for(int j=0;j<4;j++){int U=S|(j<<(t-2));scratch[j].assign(v[U].size(),SENT);}
  if(snap)for(int j=0;j<4;j++){int P=(S<<2)|j;size_t len=legal(t,pc(P))?nc[pc(P)]:0;denom[j].resize(len);ss->get(P,denom[j]);}
  if(mode==2)for(int j=0;j<4;j++)scratch[j]=denom[j];
  for(const Row&r:rows[b]){size_t q=r.pairs.size();const V*vin[MAXP],*den[MAXP];V*vout[MAXP];I F[J][J],raws[MAXP];
   for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];int U=S|(e.newBits<<(t-2)),P=(S<<2)|e.oldBits;vin[j]=v[U].empty()?nullptr:v[U].data()+e.target->off;den[j]=mode==1?(v[P].empty()?nullptr:v[P].data()+e.target->off):(snap?(denom[e.oldBits].empty()?nullptr:denom[e.oldBits].data()+e.target->off):nullptr);vout[j]=mode==1||scratch[e.oldBits].empty()?nullptr:scratch[e.oldBits].data()+e.target->off;}
   for(int a=0;a<r.P;a++){for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];F[e.i][e.j]=vin[j]?decode(vin[j][e.newest(a)]):0;}fast_rows(r,F,h,raws);
    for(size_t j=0;j<q;j++){
     if(mode==1?!den[j]:!vout[j])continue;
     uint32_t k=r.pairs[j].oldest(a);I raw=raws[j];assert(sgn*raw>0);st.seen++;
     if(rate||mode==1||mode==2){
      I f=decode(den[j][k]);st.r.add(raw,f);
      if(mode==2){if(W(raw)*divden<W(f)*divnum){st.viol++;V z=encfloor(raw);if(z<vout[j][k]){vout[j][k]=z;st.changed++;}}continue;}
     }
     if(mode==0){V z=encfloor(raw);vout[j][k]=min(vout[j][k],z);}
    }
   }
  }
  if(mode!=1)for(int j=0;j<4;j++){assert(find(scratch[j].begin(),scratch[j].end(),SENT)==scratch[j].end());v[S|(j<<(t-2))].swap(scratch[j]);}
 }
 #pragma omp critical
 {all.r.merge(st.r);all.viol+=st.viol;all.changed+=st.changed;all.seen+=st.seen;}}
 delete ss;if(mode!=1){Layers<V>rot(1u<<t);unsigned mask=(1u<<t)-1;for(unsigned S=0;S<(1u<<t);S++)rot[((S<<2)&mask)|(S>>(t-2))].swap(v[S]);v.swap(rot);}return all;
}
#include "stopping21.hpp"
// Prefix score stores directed int32 values, normalized by n or n^2 per step.
template<class T>I val(T x){if constexpr(is_same<T,V>::value)return decode(x);else return x;}
template<class T>Layers<V> partial1(const Layers<T>&next,int p){auto out=alloc<V>(p,0);
 #pragma omp parallel for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++){int b=pc(S);if(!legal(p,b))continue;int h=p-b;for(const Row&r:rows[b]){int k=r.vac.size()-1;const T*vh=next[S].empty()?nullptr:next[S].data()+r.off;V*dst=out[S].data()+r.off;const T*in[J];int gaps[J];for(int j=0;j<k;j++){int y=r.vac[j];in[j]=next[S|(1<<p)].data()+r.next[y]->off;gaps[j]=r.vac[j+1]-y;}for(int a=0;a<r.P;a++){I f=vh?val(vh[a]):0,Z=G*f,last=0;for(int j=0;j<k;j++){int y=r.vac[j];last=val(in[j][r.mp[y][a].newest]);Z+=gaps[j]*last;}I sl=last-f,raw=Z+(h==G?h*sl:h*min(I(0),sl));dst[a]=encode(fl(raw,n));}}}return out;}
template<class T>Layers<V> partial2(const Layers<T>&next,int p){auto out=alloc<V>(p,0);
 #pragma omp parallel for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++){int b=pc(S);if(!legal(p,b))continue;int h=p-b;for(const Row&r:rows[b]){const T*vin[MAXP];I F[J][J],raw[1];V*dst=out[S].data()+r.off;for(size_t j=0;j<r.pairs.size();j++){const auto&e=r.pairs[j];const auto&u=next[S|(e.newBits<<p)];vin[j]=u.empty()?nullptr:u.data()+e.target->off;}for(int a=0;a<r.P;a++){for(size_t j=0;j<r.pairs.size();j++){const auto&e=r.pairs[j];F[e.i][e.j]=vin[j]?val(vin[j][e.newest(a)]):0;}fast_rows<2>(r,F,h,raw);dst[a]=encode(fl(raw[0],n*n));}}}return out;}
Layers<V> oddpartial(const Layers<V>&v){int p=t-2;auto out=alloc<V>(p+1,SENT);
 #pragma omp parallel for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++){int b=pc(S);if(!legal(p,b))continue;int h=p-b;for(const Row&r:rows[b]){const V*vin[MAXP];I F[J][J],raw[J];V*dst[J];for(size_t j=0;j<r.pairs.size();j++){const auto&e=r.pairs[j];const auto&u=v[S|(e.newBits<<p)];vin[j]=u.empty()?nullptr:u.data()+e.target->off;}for(size_t j=0;j<r.vac.size();j++){int w=r.vac[j];auto&u=out[(S<<1)|(w<L)];dst[j]=u.empty()?nullptr:u.data()+(w<L?r.next[w]->off:r.off);}for(int a=0;a<r.P;a++){for(size_t j=0;j<r.pairs.size();j++){const auto&e=r.pairs[j];F[e.i][e.j]=vin[j]?decode(vin[j][e.newest(a)]):0;}fast_rows<1>(r,F,h,raw);for(size_t j=0;j<r.vac.size();j++)if(dst[j]){int w=r.vac[j];uint32_t k=w<L?r.mp[w][a].oldest:a;dst[j][k]=min(dst[j][k],encode(fl(raw[j],n*n)));}}}}
 for(const auto&u:out)assert(find(u.begin(),u.end(),SENT)==u.end());return out;}
W prefix(const Layers<V>&v,bool odd){int p=odd?t-1:t-2;auto cur=odd?oddpartial(v):partial2(v,p);while(p>=2){cur=partial2(cur,p-2);p-=2;}if(p==1)cur=partial1(cur,0);W z=decode(cur[0][0]);for(int j=0;j<t+int(odd);j++)z*=n;return z;}
string dec(W x){if(!x)return"0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back('0'+int(x%10));x/=10;}if(neg)s.push_back('-');reverse(s.begin(),s.end());return s;}
pair<I,I> extrema(const Layers<V>&v){I mn=CAP,mx=-CAP;
 #pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(size_t S=0;S<v.size();S++)for(V z:v[S]){I x=decode(z);mn=min(mn,x);mx=max(mx,x);}return {mn,mx};}
#include "boundary_schedule21.hpp"
struct Coarse{int L;Layers<V>v;vector<size_t>off;vector<C>pat[J];};
Coarse detach(Layers<V>&v){Coarse c;c.L=L;c.v=move(v);c.off.resize(1u<<L);for(int b=0;b<=min(t,L);b++){c.pat[b]=patterns(b,b);for(const Row&r:rows[b]){assert(r.k==b);c.off[r.m]=r.off;}}clearboard();return c;}
struct LiftCode{uint16_t R;uint32_t rank;};
Layers<V> lift(const Coarse&c){assert(CLOW>=c.L&&L>=c.L);auto v=alloc<V>(t,SENT);vector<vector<LiftCode>>lm[J][J];for(int b=0;b<=min(t,L);b++)for(const Row&r:rows[b]){int k=r.k,bc=pc(r.m&((1u<<c.L)-1));assert(bc<=k);auto&v=lm[b][k];if(v.empty())v.resize(min(c.L,b)+1);auto&a=v[bc];if(!a.empty())continue;const auto&pat=patterns(b,k);a.resize(pat.size());for(size_t i=0;i<pat.size();i++){unsigned R=0;for(int j=0;j<bc;j++)R|=1u<<((pat[i]>>(4*j))&15);C code=0;for(int j=0;j<bc;j++){int x=(pat[i]>>(4*j))&15;code|=C(pc(R&((1u<<x)-1)))<<(4*j);}const auto&p=c.pat[bc];auto it=lower_bound(p.begin(),p.end(),code);assert(it!=p.end()&&*it==code);a[i]={uint16_t(R),uint32_t(it-p.begin())};}}
 #pragma omp parallel for schedule(dynamic,1)
 for(unsigned S=0;S<(1u<<t);S++){int b=pc(S);if(v[S].empty())continue;vector<unsigned>unrank(1u<<b);int spots[J],j=0;for(unsigned A=S;A;A&=A-1)spots[j++]=low(A);for(unsigned R=1;R<unrank.size();R++)unrank[R]=unrank[R&(R-1)]|(1u<<spots[low(R)]);for(const Row&r:rows[b]){unsigned mc=r.m&((1u<<c.L)-1);const auto&a=lm[b][r.k][pc(mc)];V*dst=v[S].data()+r.off;size_t off=c.off[mc];for(size_t i=0;i<a.size();i++){unsigned Sc=unrank[a[i].R];assert(!c.v[Sc].empty());dst[i]=c.v[Sc][off+a[i].rank];}}}
 return v;}
struct PIndex{int S;size_t i;};
PIndex proj(const vector<int>&q){int S=0,b=0,m=0,age[J],a[J],j=0;for(int i=0;i<int(q.size());i++)if(q[i]<L){S|=1u<<i;m|=1u<<q[i];age[q[i]]=b++;}for(unsigned A=m;A;A&=A-1)a[j++]=age[low(A)];const Row&r=rows[b][mrank[m]];return {S,r.off+rankcode(b,r.k,a)};}
I lit2(const vector<int>&q,const Layers<V>&v){I z=0;unsigned occ=0;for(int x:q)occ|=1u<<x;unsigned vac=((1u<<n)-1)^occ;for(unsigned A=vac;A;A&=A-1){int y=low(A),g=(A&(A-1)?low(A&(A-1)):n)-y;unsigned o1=(occ^(1u<<q[0]))|(1u<<y),V1=((1u<<n)-1)^o1;vector<int>r(q.begin()+2,q.end());r.push_back(y);r.push_back(-1);for(unsigned D=V1;D;D&=D-1){int x=low(D),d=(D&(D-1)?low(D&(D-1)):n)-x;r.back()=x;auto p=proj(r);z+=I(g)*d*decode(v[p.S][p.i]);}}return z;}
void oracle(){assert(n<=9&&t<=5);mt19937 rng(210715);auto v=alloc<V>(t,0);for(auto&x:v)for(V&y:x)y=encode(sgn*(CAP/2+int(rng()%(CAP/3))));auto raw=alloc<I>(t,INT64_MAX);uint64_t queues=0;vector<int>q;
 function<void(unsigned)>rec=[&](unsigned m){if(int(q.size())==t){auto p=proj(q);raw[p.S][p.i]=min(raw[p.S][p.i],lit2(q,v));queues++;return;}for(int y=0;y<n;y++)if(!(m>>y&1)){q.push_back(y);rec(m|(1u<<y));q.pop_back();}};rec(0);
 Rate r;for(size_t S=0;S<v.size();S++)for(size_t i=0;i<v[S].size();i++){assert(raw[S][i]!=INT64_MAX);r.add(raw[S][i],decode(v[S][i]));}
 auto out=v;divnum=n*n;divden=1;auto st=step(out,0,true);assert(W(st.r.a)*r.b==W(r.a)*st.r.b);for(size_t S=0;S<v.size();S++)for(size_t i=0;i<v[S].size();i++)assert(out[S][i]==encfloor(raw[S][i]));
 divnum=n*n;divden=1; if(sgn<0){divnum=n*n;divden=1;}else{divnum=n*n;divden=1;}auto rp=v;auto sr=step(rp,2,true);for(size_t S=0;S<v.size();S++)for(size_t i=0;i<v[S].size();i++){V z=v[S][i];if(W(raw[S][i])*divden<W(decode(z))*divnum)z=min(z,encfloor(raw[S][i]));assert(rp[S][i]==z);}


 I P=n*3-1,Q0=3;auto want=alloc<W>(t,(W(1)<<126));auto raw1=alloc<I>(t,INT64_MAX);function<void(unsigned)> stoplit=[&](unsigned m){if(int(q.size())==t){auto z=proj(q);I r1=0;unsigned vac=((1u<<n)-1)^m;vector<int>r(q.begin()+1,q.end());r.push_back(-1);for(unsigned A=vac;A;A&=A-1){int y=low(A),g=(A&(A-1)?low(A&(A-1)):n)-y;r.back()=y;auto d=proj(r);r1+=I(g)*decode(v[d.S][d.i]);}I r2=lit2(q,v);raw1[z.S][z.i]=min(raw1[z.S][z.i],r1);want[z.S][z.i]=min(want[z.S][z.i],max(W(r1)*P*Q0,W(r2)*Q0*Q0));return;}for(int y=0;y<n;y++)if(!(m>>y&1)){q.push_back(y);stoplit(m|(1u<<y));q.pop_back();}};stoplit(0);auto stopv=v;auto stop=stopstep(stopv,P,Q0,true);Rate mr;uint64_t viol=0;for(size_t S=0;S<v.size();S++)for(size_t i=0;i<v[S].size();i++){I f=decode(v[S][i]);mr.add(raw1[S][i],f);V z=v[S][i];if(want[S][i]<W(f)*P*P){z=min(z,encode(I(flw(want[S][i],W(P)*P))));viol++;}assert(stopv[S][i]==z);}assert(W(mr.a)*stop.r1.b==W(stop.r1.a)*mr.b);assert((viol==0)==(stop.viol==0));printf("PASS correlated stop repair: rows %llu violating preimages %llu, literal cells %llu\n",(unsigned long long)stop.seen,(unsigned long long)stop.viol,(unsigned long long)viol);
 W even=0,odd=0;function<void(unsigned,W)> prefixlit=[&](unsigned m,W w){if(int(q.size())==t){auto z=proj(q);even+=w*decode(v[z.S][z.i]);}if(int(q.size())==t+1){vector<int>r(q.begin()+1,q.end());auto z=proj(r);odd+=w*decode(v[z.S][z.i]);return;}unsigned A=((1u<<n)-1)^m;for(unsigned V=A;V;V&=V-1){int y=low(V),g=(V&(V-1)?low(V&(V-1)):n)-y;q.push_back(y);prefixlit(m|(1u<<y),w*g);q.pop_back();}};prefixlit(0,1);auto pe=exact_even(v),po=exact_odd(v);assert(pe.dot==even&&po.dot==odd);printf("PASS exact prefix even %s odd %s schedules %llu/%llu pairs %llu/%llu\n",dec(even).c_str(),dec(odd).c_str(),(unsigned long long)pe.nodes,(unsigned long long)po.nodes,(unsigned long long)pe.pairs,(unsigned long long)po.pairs);
 // Test exact warm lift from an independently enumerated literal queue.
 const int fL=L,fK=K,fO=O,fB=B,fQ=QLOW,fC=CLOW;int cL=min(CLOW,max(1,L-1));if(cL>0){clearboard();L=cL;G=n-L;K=L;O=B=QLOW=0;CLOW=L;prepare();auto seed=alloc<V>(t,0);for(auto&u:seed)for(V&x:u)x=encode(sgn*(CAP/2+int(rng()%(CAP/3))));vector<I> values;function<void(unsigned)>a=[&](unsigned m){if(int(q.size())==t){auto p=proj(q);values.push_back(decode(seed[p.S][p.i]));return;}for(int y=0;y<n;y++)if(!(m>>y&1)){q.push_back(y);a(m|(1u<<y));q.pop_back();}};a(0);auto c=detach(seed);L=fL;G=n-L;K=fK;O=fO;B=fB;QLOW=fQ;CLOW=fC;prepare();auto f=lift(c);size_t pos=0;function<void(unsigned)>b=[&](unsigned m){if(int(q.size())==t){auto p=proj(q);assert(decode(f[p.S][p.i])==values[pos++]);return;}for(int y=0;y<n;y++)if(!(m>>y&1)){q.push_back(y);b(m|(1u<<y));q.pop_back();}};b(0);assert(pos==values.size());}
 printf("PASS literal queues %llu signed rate %lld/%lld and repair/lift\n",(unsigned long long)queues,(long long)r.a,(long long)r.b);
}
void logline(const char*phase,int h,I d,const pair<I,I>&mm,const Stat&st,W E0=0,W O0=0){printf("%s h %d div %lld min %lld max %lld even %s odd %s rate %lld/%lld viol %llu changed %llu preimages %llu\n",phase,h,(long long)d,(long long)mm.first,(long long)mm.second,dec(E0).c_str(),dec(O0).c_str(),(long long)st.r.a,(long long)st.r.b,(unsigned long long)st.viol,(unsigned long long)st.changed,(unsigned long long)st.seen);fflush(stdout);}
int main(int argc,char**argv){if(argc!=15&&argc!=16){fprintf(stderr,"n t L K O B QLOW CLOW sign coarse_L warm_steps fine_steps repair_steps target_rate_num [target_rate_den]\n");return 2;}n=atoi(argv[1]);t=atoi(argv[2]);int fL=atoi(argv[3]),fK=atoi(argv[4]),fO=atoi(argv[5]),fB=atoi(argv[6]),fQ=atoi(argv[7]),fC=atoi(argv[8]);sgn=atoi(argv[9]);int cL=atoi(argv[10]),warm=atoi(argv[11]),fine=atoi(argv[12]),repair=atoi(argv[13]);I targetNum=atoll(argv[14]),targetDen=argc==16?atoll(argv[15]):1;assert(abs(sgn)==1&&targetNum>0&&targetDen>0&&warm>=0&&fine>=0&&repair>=0);L=fL;G=n-L;K=fK;O=fO;B=fB;QLOW=fQ;CLOW=fC;
 if(getenv("ORACLE")){prepare();oracle();return 0;}
 assert(cL>=1&&cL<=fC&&fC<=fL&&fL<n);L=cL;G=n-L;K=L;O=B=QLOW=0;CLOW=L;prepare();auto v=alloc<V>(t,encode(sgn*CAP));printf("n=%d t=%d sign=%d cap=%d coarseL=%d coarse=%zu fineL=%d K=%d O=%d B=%d QLOW=%d CLOW=%d target=%lld/%lld\n",n,t,sgn,CAP,cL,size_of(t),fL,fK,fO,fB,fQ,fC,(long long)targetNum,(long long)targetDen);fflush(stdout);
 int h=0;for(;h<warm;h++){auto mm=extrema(v);I d=max(I(1),(I(n)*n*max(abs(mm.first),abs(mm.second))+CAP-1)/CAP);divnum=d;divden=1;bool rate=(h%5==0||h+1==warm);auto st=step(v,0,rate);logline("warm",h,d,mm,st);}
 auto c=detach(v);L=fL;G=n-L;K=fK;O=fO;B=fB;QLOW=fQ;CLOW=fC;prepare();printf("fine cells=%zu frozen=%zu\n",size_of(t),size_of(t-2));fflush(stdout);v=lift(c);c=Coarse();
 for(int j=0;j<fine;j++,h++){auto mm=extrema(v);bool anchor=(j>=6);W pe=0,po=0;if(anchor){pe=prefix(v,false);po=prefix(v,true);if(getenv("MASS")&&(j==8||j==10||j==12||j==14||j+1==fine)){auto ee=exact_even(v);printf("exact h %d even %s mass %s nodes %llu pairs %llu\n",h,dec(ee.dot).c_str(),dec(ee.mass).c_str(),(unsigned long long)ee.nodes,(unsigned long long)ee.pairs);fflush(stdout);if(getenv("ODD")){auto oo=exact_odd(v);printf("exact h %d odd %s mass %s nodes %llu pairs %llu\n",h,dec(oo.dot).c_str(),dec(oo.mass).c_str(),(unsigned long long)oo.nodes,(unsigned long long)oo.pairs);fflush(stdout);}}}I d=max(I(1),(I(n)*n*max(abs(mm.first),abs(mm.second))+CAP-1)/CAP);divnum=d;divden=1;auto st=step(v,0,anchor);logline("fine",h,d,mm,st,pe,po);if(!getenv("STOP")&&st.r.have&&W(st.r.a)*targetDen*sgn>=W(targetNum)*st.r.b*sgn){printf("TARGET BEFORE UPDATE h=%d\n",h);fflush(stdout);}}
 if(getenv("STOP")){I P=targetNum,Q0=targetDen;for(int j=0;j<repair;j++){auto mm=extrema(v);auto z=stopstep(v,P,Q0,true);printf("stop h %d iter %d min %lld max %lld r1 %lld/%lld r2 %lld/%lld one %llu two %llu cor %llu viol %llu changed %llu seen %llu\n",h,j,(long long)mm.first,(long long)mm.second,(long long)z.r1.a,(long long)z.r1.b,(long long)z.r2.a,(long long)z.r2.b,(unsigned long long)z.one,(unsigned long long)z.two,(unsigned long long)z.cor,(unsigned long long)z.viol,(unsigned long long)z.changed,(unsigned long long)z.seen);fflush(stdout);if(z.viol==0){auto pe=exact_even(v);printf("STOP CERT h %d rate %lld/%lld exact-even %s mass %s nodes %llu pairs %llu\n",h,(long long)P,(long long)Q0,dec(pe.dot).c_str(),dec(pe.mass).c_str(),(unsigned long long)pe.nodes,(unsigned long long)pe.pairs);fflush(stdout);return 0;}}return 0;}
 for(int j=0;j<repair;j++){auto mm=extrema(v);divnum=targetNum;divden=targetDen;auto st=step(v,2,true);logline("repair",h,0,mm,st);if(st.viol==0){W pe=prefix(v,false),po=prefix(v,true);logline("certificate",h,0,mm,st,pe,po);return 0;}}
 auto mm=extrema(v);auto st=step(v,1,true);logline("final",h,0,mm,st,prefix(v,false),prefix(v,true));return 0;}
