// Oldest-L exact-position quotient: one cyclic array, common hidden-age revelation.
// Reversed street coordinates, Agent62. Compile -DBYTE for uint8 rather than uint16.
#include <algorithm>
#include <array>
#include <cassert>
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
using U=uint32_t;using W=uint64_t;using I=int64_t;using Z=__int128_t;using D=__uint128_t;
#ifdef BYTE
using S=uint8_t;
#else
using S=uint16_t;
#endif
constexpr I CAP=std::numeric_limits<S>::max()-1;
int n,t,L,h,d,B,M,H,sgn,a,b,first;U full;W N,F[20];std::vector<U> sub,occ;std::vector<int> subrank;
struct Row {int oldindex,mask,x;std::vector<int> successors;};std::vector<std::vector<Row>> rows;
std::vector<W> weights; // indexed by known occupancy mask and compressed hidden subset rank
std::string str(Z x){if(!x)return "0";bool neg=x<0;D z=neg?D(-x):D(x);std::string s;while(z){s.push_back('0'+z%10);z/=10;}if(neg)s.push_back('-');std::reverse(s.begin(),s.end());return s;}
W fall(int n,int k){W z=1;for(int j=0;j<k;j++){assert(z<=UINT64_MAX/W(n-j));z*=n-j;}return z;}
inline U drop(U m,int x){return (m&((1u<<x)-1))|((m>>(x+1))<<x);}
inline U expand(U m,U avail){U out=0;for(U bits=avail;bits;bits&=bits-1,m>>=1)if(m&1)out|=bits&-bits;assert(m==0);return out;}
inline int nextgap(int y,U vacancies){U up=vacancies&~((1u<<(y+1))-1);return (up?__builtin_ctz(up):n)-y;}
inline I floor_div(I x,I d){return x/d-(x<0&&x%d!=0);}
struct Divider {I den;W inv;Divider(I d):den(d),inv(d==1?0:W((D(1)<<64)/d)){} I operator()(I x)const{I a=x*CAP;if(den==1)return a;W z=a<0?W(-a)+den-1:W(a),q=(D(z)*inv)>>64;if(z-q*den>=W(den))++q;return a<0?-I(q):I(q);}};
void build(){U all=(1u<<B)-1;subrank.assign(1u<<(B-1),-1);for(U q=0;q<(1u<<(B-1));++q)if(__builtin_popcount(q)==h){subrank[q]=sub.size();sub.push_back(q);}M=sub.size();for(U q=0;q<=all;++q)if(__builtin_popcount(q)==h+1)occ.push_back(q);rows.resize(occ.size());W total=0;
 for(size_t oi=0;oi<occ.size();++oi){U o=occ[oi],holes=all^o;for(U xs=o;xs;xs&=xs-1){int x=__builtin_ctz(xs);U u=o^(1u<<x);Row r;r.x=x;r.mask=holes;r.oldindex=x*M+subrank[drop(u,x)];for(U ws=u;ws;ws&=ws-1){int w=__builtin_ctz(ws);for(U ys=holes;ys;ys&=ys-1){int y=__builtin_ctz(ys);U nu=(u^(1u<<w))|(1u<<y);int j=subrank[drop(nu,w)];assert(j>=0);r.successors.push_back(w*M+j);}}assert((int)r.successors.size()==h*d);rows[oi].push_back(std::move(r));++total;}}assert(total==W(B)*M);
 weights.assign(W(1u<<n)*M,0);std::vector<W> dp(1u<<(B-1));for(U X=0;X<=full;++X)if(__builtin_popcount(X)==L){U av=full^X;dp[0]=1;for(U u=1;u<(1u<<(B-1));++u)if(__builtin_popcount(u)<=h){U phys=expand(u,av);W val=0;for(U bits=u;bits;bits&=bits-1){U z=bits&-bits;int y=__builtin_ctz(expand(z,av));W term=dp[u^z]*nextgap(y,av^(phys^(1u<<y)));assert(val<=UINT64_MAX-term);val+=term;}dp[u]=val;}for(int j=0;j<M;++j)weights[W(X)*M+j]=dp[sub[j]];}
}
struct Stats{I mn=std::numeric_limits<I>::max(),mx=std::numeric_limits<I>::min();W states=0,ws=0;Z dot=0;};
struct Pass{int p;S* f;I off,noff;Divider div;bool dot;int r[20]{};Stats st;std::vector<I> v,z;std::vector<W> ids;Pass(int pp,S* ff,I o,I no,Divider dd,bool dt):p(pp),f(ff),off(o),noff(no),div(dd),dot(dt),v(B*M),z(B*M),ids(B){}
 void leaf(U C,U pre,W base){int pos[20],c=0;for(U bits=C;bits;bits&=bits-1)pos[c++]=__builtin_ctz(bits);assert(c==B);W adj[21]{},sum=0;for(int j=p+1;j<L;++j){int k=__builtin_popcount(C&((1u<<r[j])-1));adj[k]+=F[j];sum+=F[j];}for(int x=0;x<B;++x){sum-=adj[x];W rank=base+W(__builtin_popcount(pre&((1u<<pos[x])-1)))*F[p]-sum;ids[x]=rank*M;assert(ids[x]+M<=N);for(int u=0;u<M;++u)v[x*M+u]=off+f[ids[x]+u];}
  for(size_t oi=0;oi<occ.size();++oi){U holes=((1u<<B)-1)^occ[oi];int gap[20],k=0,prev=-1;for(U bits=holes;bits;bits&=bits-1){int y=pos[__builtin_ctz(bits)];if(k)gap[k-1]=y-prev;prev=y;++k;}assert(k==d);gap[d-1]=n-prev;
   for(const auto& row:rows[oi]){I best=std::numeric_limits<I>::max();const int* q=row.successors.data();for(int w=0;w<h;++w){I s=0;for(int j=0;j<d;++j)s+=I(gap[j])*v[*q++];best=std::min(best,s);}if(h==0){assert(false);}I val=div(best);z[row.oldindex]=val;st.mn=std::min(st.mn,val);st.mx=std::max(st.mx,val);}}
  U T=full^C;for(int x=0;x<B;++x){W w0=1;U av=full;if(dot){r[p]=pos[x];for(int j=0;j<L;++j){int y=r[(p+j)%L];w0*=nextgap(y,av);av^=1u<<y;}assert(av==(C^(1u<<pos[x])));}W X=T|(1u<<pos[x]);for(int u=0;u<M;++u){I code=z[x*M+u]-noff;assert(code>=0&&code<=std::numeric_limits<S>::max());f[ids[x]+u]=S(code);if(dot){W w=w0*weights[W(X)*M+u];st.ws+=w;st.dot+=Z(w)*z[x*M+u];}}}st.states+=W(B)*M;
 }
 void walk(int j,U avail,U pre,W base){if(j==L){leaf(avail,pre,base);return;}if(j==p){walk(j+1,avail,avail,base);return;}for(U bits=avail;bits;bits&=bits-1){int y=__builtin_ctz(bits);U bit=1u<<y;r[j]=y;walk(j+1,avail^bit,pre,base+W(__builtin_popcount(avail&(bit-1)))*F[j]);}}
};
Stats pass(int p,S* f,I off,I noff,Divider div,bool dot){std::vector<Stats> v(n);
 #pragma omp parallel for schedule(dynamic,1)
 for(int y=0;y<n;++y){Pass q(p,f,off,noff,div,dot);int j=p==0?1:0;q.r[j]=y;q.walk(j+1,full^(1u<<y),p==0?full:0,W(y)*F[j]);v[y]=q.st;}
 Stats st;for(auto& x:v){st.states+=x.states;st.ws+=x.ws;st.dot+=x.dot;st.mn=std::min(st.mn,x.mn);st.mx=std::max(st.mx,x.mx);}assert(st.states==N);return st;
}
void initialize(int j,U av,W rank,S* f,I off,I den){if(j==L){for(int u=0;u<M;++u){U vac=av^expand(sub[u],av);int R=__builtin_ctz(vac);I z=floor_div(CAP*sgn*(a-I(b)*R),den);assert(z-off>=0&&z-off<=std::numeric_limits<S>::max());f[rank*M+u]=S(z-off);}return;}for(U bits=av;bits;bits&=bits-1){int y=__builtin_ctz(bits);U bit=1u<<y;initialize(j+1,av^bit,rank+W(__builtin_popcount(av&(bit-1)))*F[j],f,off,den);}}
int main(int argc,char**argv){assert(argc==9);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);H=atoi(argv[4]);sgn=atoi(argv[5]);a=atoi(argv[6]);b=atoi(argv[7]);first=atoi(argv[8]);assert(n>t&&n<=20&&L>=2&&L<t&&t<=16&&H>0&&a>0&&a<=100000&&b>0&&b<=100000&&(sgn==1||sgn==-1));h=t-L;d=n-t;B=n-L+1;full=(1u<<n)-1;assert(B<=19);build();N=fall(n,L)*M;assert(N<=SIZE_MAX/sizeof(S));for(int j=0;j<L;++j)F[j]=fall(n-j-1,L-j-1);W prefixmass=n+1-t;for(int j=1;j<t;++j){assert(prefixmass<=UINT64_MAX/W(n+1));prefixmass*=n+1;}
 I lo=std::min<I>(sgn*a,sgn*(a-I(b)*t)),hi=std::max<I>(sgn*a,sgn*(a-I(b)*t)),den=hi-lo;I mn=floor_div(lo*CAP,den),mx=floor_div(hi*CAP,den),off=mn;
 std::cerr<<"n="<<n<<" t="<<t<<" L="<<L<<" hidden="<<h<<" states="<<N<<" bytes="<<N*sizeof(S)<<" fibers="<<fall(n,L-1)<<" local="<<B*M<<" prefixmass="<<prefixmass<<" init="<<mn<<","<<mx<<"\n";
 std::unique_ptr<S[]> own;S* f=nullptr;int fd=-1;const char* path=std::getenv("MAPFILE");if(path){fd=open(path,O_RDWR|O_CREAT|O_TRUNC,0600);assert(fd>=0&&ftruncate(fd,N*sizeof(S))==0);void* p=mmap(nullptr,N*sizeof(S),PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);assert(p!=MAP_FAILED);f=(S*)p;}else{own.reset(new S[N]);f=own.get();}
 #pragma omp parallel for schedule(dynamic,1)
 for(int y=0;y<n;++y)initialize(1,full^(1u<<y),W(y)*F[0],f,off,den);
 int oldest=0;std::cout<<"# h min max denominator offset prefixdot\n";for(int k=1;k<=H;++k){int p=(oldest+L-1)%L;lo=mn<0?I(n)*mn:I(d)*mn;hi=mx>0?I(n)*mx:I(d)*mx;den=std::max<I>(1,hi-lo);I noff=floor_div(lo*CAP,den);assert(floor_div(hi*CAP,den)-noff<=std::numeric_limits<S>::max());bool dot=k+t>=first;Stats st=pass(p,f,off,noff,Divider(den),dot);if(dot)assert(st.ws==prefixmass);mn=st.mn;mx=st.mx;off=noff;oldest=p;std::cout<<k<<' '<<mn<<' '<<mx<<' '<<den<<' '<<off<<' '<<(dot?str(st.dot):"-")<<'\n'<<std::flush;if(mn>0)break;}
 if(fd>=0){munmap(f,N*sizeof(S));close(fd);unlink(path);}
}
