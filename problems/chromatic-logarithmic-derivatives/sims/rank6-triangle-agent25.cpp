#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <vector>
using I=__int128_t; using L=int64_t; using U=uint64_t;
constexpr int Q=4096, H=3796, WB=48; constexpr L W=1LL<<WB,T=1LL<<20;
struct R{L l,h;};
static inline L narrow(I a){assert(a>=std::numeric_limits<L>::min()&&a<=std::numeric_limits<L>::max());return (L)a;}
static inline R add(R a,R b){return {narrow((I)a.l+b.l),narrow((I)a.h+b.h)};}
static inline R neg(R a){return {narrow(-(I)a.h),narrow(-(I)a.l)};}
static inline R sub(R a,R b){return add(a,neg(b));}
static inline R scl(R a,L c){return c>=0?R{narrow((I)a.l*c),narrow((I)a.h*c)}:R{narrow((I)a.h*c),narrow((I)a.l*c)};}
static inline R mul(R a,R b){
 I x=(I)a.l*b.l,y=(I)a.l*b.h,z=(I)a.h*b.l,w=(I)a.h*b.h;
 I lo=std::min(std::min(x,y),std::min(z,w)),hi=std::max(std::max(x,y),std::max(z,w));
 return {narrow(lo>>WB),narrow((hi+W-1)>>WB)};
}
struct J{R v,d,e;};
static inline J add(J a,J b){return {add(a.v,b.v),add(a.d,b.d),add(a.e,b.e)};}
static inline J sub(J a,J b){return {sub(a.v,b.v),sub(a.d,b.d),sub(a.e,b.e)};}
static inline J mul(J a,J b){return {mul(a.v,b.v),add(mul(a.d,b.v),mul(a.v,b.d)),add(add(mul(a.e,b.v),scl(mul(a.d,b.d),2)),mul(a.v,b.e))};}
const J ONE={{W,W},{0,0},{0,0}};
struct G{std::array<uint8_t,5> l{};int n=0,s=0;};
struct AB{J a,b;}; struct XY{J x,y;};
std::vector<G> gen(int n){std::vector<G> out;G g;g.n=n;
 auto dfs=[&](auto&&self,int i,int lo,int s)->void{if(i==n){g.s=s;out.push_back(g);return;}for(int l=lo;l<=21 && s+l+(n-i-1)*l<=55;++l){g.l[i]=l;self(self,i+1,std::max(l,2),s+l);}};dfs(dfs,0,1,0);return out;}
struct Pow {J z,z2,onez; std::array<R,23> p; explicit Pow(int x){p[0]={W,W};R a={(L)x*(W/Q),(L)x*(W/Q)};for(int k=1;k<=22;k++)p[k]=mul(p[k-1],a);z={a,a,a};z2=mul(z,z);onez=add(ONE,z);} J fac(int l)const{R a=p[l];return {sub({W,W},a),scl(a,-l),scl(a,-l*l)};} AB group(const G&g)const{AB u{ONE,ONE};for(int i=0;i<g.n;i++){u.a=mul(u.a,fac(g.l[i]));u.b=mul(u.b,fac(g.l[i]-1));}return u;} XY prefix(const AB&a,const AB&b)const{J aa=mul(a.a,b.a),bb=mul(a.b,b.b);return {sub(mul(onez,aa),mul(z,add(mul(a.a,b.b),mul(a.b,b.a)))),sub(mul(z2,bb),mul(z,aa))};}};
static inline I fl(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}static inline I ce(I a,I b){return -fl(-a,b);}
struct E {L lo,hi; I upper; bool valid;};
E endpoint(const J&n,int p){if(n.v.l<=0)return {0,0,0,false};
 I a=fl((I)n.d.l*T,n.d.l>=0?n.v.h:n.v.l),b=ce((I)n.d.h*T,n.d.h>=0?n.v.l:n.v.h);
 I c=ce((I)n.e.h*T*T,n.e.h>=0?n.v.l:n.v.h);
 // The degree bound on the positive h law makes these guards conservative; invalid enclosures trigger exact fallback.
 if(a<-(I)200*T||b>(I)200*T||c<-(I)100000*T*T||c>(I)100000*T*T)return {0,0,0,false};
 I sq=(a<=0&&b>=0)?0:std::min(a*a,b*b); I g=ce((I)8*T*T*p*(2*Q-p),(I)(Q-p)*(Q-p));
 L lo=(L)(a+fl((I)8*T*p,Q-p)),hi=(L)(b+ce((I)8*T*p,Q-p));
 return {lo,hi,c+T*b-sq+g,true};}
static inline bool cert(E a,E b,int p,int d){if(!a.valid||!b.valid)return false;I dx=(I)b.hi-a.lo;assert(dx>=0);I top=4*std::max(a.upper,b.upper)+dx*dx-4*(I)T*T*d;return top*(Q-p)*(Q-p)<4*(I)T*T*Q*Q;}
// Exact polynomial fallback, no cancellation in moments.
using Poly=std::array<L,58>;
Poly multiply(const Poly&a,const Poly&b,int M){Poly c{};for(int i=0;i<=M;i++)if(a[i])for(int j=0;j<=M-i;j++)if(b[j])c[i+j]+=a[i]*b[j];return c;}
Poly polygroup(const G&g,int shift,int M){Poly a{};a[0]=1;for(int i=0;i<g.n;i++){int ell=g.l[i]-shift;Poly c{};if(ell==0)return c;for(int j=0;j<=M;j++)if(a[j])for(int k=0;k<ell&&j+k<=M;k++)c[j+k]+=a[j];a=c;}return a;}
Poly hpoly(const G&a,const G&b,const G&c,int M){auto aa=polygroup(a,0,M),ab=polygroup(a,1,M),ba=polygroup(b,0,M),bb=polygroup(b,1,M),ca=polygroup(c,0,M),cb=polygroup(c,1,M);auto p=multiply(multiply(aa,ba,M),ca,M),q=multiply(multiply(ab,ba,M),ca,M),r=multiply(multiply(aa,bb,M),ca,M),s=multiply(multiply(aa,ba,M),cb,M),t=multiply(multiply(ab,bb,M),cb,M);Poly h{};for(int j=0;j<=M;j++){h[j]=p[j]+(j?p[j-1]-q[j-1]-r[j-1]-s[j-1]:0)+(j>=2?t[j-2]:0);assert(h[j]>=0);if(j>=M-6)assert(!h[j]);}assert(h[0]==1);return h;}
E exactep(const Poly&h,int d,int p){I l0=0,u0=0,l1=0,u1=0,u2=0;R z={(L)p*(W/Q),(L)p*(W/Q)},r={W,W};for(int j=0;j<d;j++){l0+=(I)h[j]*r.l;u0+=(I)h[j]*r.h;l1+=(I)j*h[j]*r.l;u1+=(I)j*h[j]*r.h;u2+=(I)j*(j+1)*h[j]*r.h;r=mul(r,z);}I a=fl(l1*T,u0),b=ce(u1*T,l0),s=ce(u2*T*T,l0);return {(L)a,(L)b,s-a*a,true};}
int low(int d){int p=0;for(int z=32;z<H;z+=32)if(20LL*z*(Q-z)+45LL*z*z<4LL*d*(Q-z)*(Q-z))p=z;else break;return p;}
struct Count{U profiles=0,intervals=0,fallback=0,finenodes=0;};
int main(int argc,char**argv){assert((-I(1)>>1)==-1);assert(argc==2);int k=atoi(argv[1]);assert(k>=0&&k<4);int sizes[4][3]={{1,2,5},{1,3,4},{2,2,4},{2,3,3}};auto A=gen(sizes[k][0]),B=gen(sizes[k][1]),C=gen(sizes[k][2]);
 // Precompute group jets at all coarse-grid endpoints. Fine endpoints are calculated on demand.
 std::vector<int> pts;for(int p=0;p<=H;p+=32)pts.push_back(p);pts.push_back(H);int N=pts.size();std::vector<Pow> P;for(int p:pts)P.emplace_back(p);
 std::vector<AB> ca(C.size()*N);for(size_t i=0;i<C.size();i++)for(int t=0;t<N;t++)ca[i*N+t]=P[t].group(C[i]);
 std::array<Count,56> counts{};int lows[56];for(int M=8;M<=55;M++)lows[M]=low(M-6);
 std::vector<XY> pref(N);std::vector<uint8_t> ready(N);std::vector<AB> ag(N);std::vector<uint8_t> ar(N);
 for(size_t ia=0;ia<A.size();ia++){auto&a=A[ia];std::fill(ar.begin(),ar.end(),0);for(size_t ib=0;ib<B.size();ib++){auto&b=B[ib];if(a.n==b.n&&b.l<a.l)continue;if(a.s+b.s+C[0].s>55)continue;std::fill(ready.begin(),ready.end(),0);
 for(size_t ic=0;ic<C.size();ic++){auto&c=C[ic];if(b.n==c.n&&c.l<b.l)continue;int M=a.s+b.s+c.s;if(M>55)continue;int d=M-6;auto&cnt=counts[M];cnt.profiles++;
 bool made=false;Poly h{};std::array<E,121> ec{};std::array<uint8_t,121> er{};
 auto eval=[&](int p)->E{int t=p==H?N-1:p/32;bool coarse=p==H||p%32==0;if(coarse){assert(t<N&&pts[t]==p);if(er[t])return ec[t];if(!ready[t]){if(!ar[t]){ag[t]=P[t].group(a);ar[t]=1;}pref[t]=P[t].prefix(ag[t],P[t].group(b));ready[t]=1;}auto f=ca[ic*N+t];auto z=endpoint(add(mul(pref[t].x,f.a),mul(pref[t].y,f.b)),p);if(!z.valid){if(!made){h=hpoly(a,b,c,M);made=true;cnt.fallback++;}z=exactep(h,d,p);}er[t]=1;return ec[t]=z;}
 Pow pw(p);auto xy=pw.prefix(pw.group(a),pw.group(b));auto f=pw.group(c);auto z=endpoint(add(mul(xy.x,f.a),mul(xy.y,f.b)),p);if(!z.valid){if(!made){h=hpoly(a,b,c,M);made=true;cnt.fallback++;}z=exactep(h,d,p);}return z;};
 auto solve=[&](auto&&self,int p,int q,E e1,E e2)->bool{cnt.intervals++;if(cert(e1,e2,p,d))return true;if(q-p<=1){if(!made){h=hpoly(a,b,c,M);made=true;cnt.fallback++;}return cert(exactep(h,d,p),exactep(h,d,q),p,d);}int r=((p+q)/64)*32;if(r<=p||r>=q)r=(p+q)/2;if(r%32)cnt.finenodes++;auto e=eval(r);return self(self,p,r,e1,e)&&self(self,r,q,e,e2);};
 int p=lows[M];if(!solve(solve,p,H,eval(p),eval(H))){printf("FAIL k%d M%d",k,M);for(auto*g:{&a,&b,&c}){printf(" / ");for(int i=0;i<g->n;i++)printf("%d,",g->l[i]);}puts("");return 2;}
 }
 }if(ia%20==0){U n=0;for(auto&c:counts)n+=c.profiles;fprintf(stderr,"core %d a %zu/%zu profiles %llu\n",k,ia,A.size(),(unsigned long long)n);}}
 for(int M=8;M<=55;M++){auto c=counts[M];printf("%d %d %llu %llu %llu %llu\n",k,M,(unsigned long long)c.profiles,(unsigned long long)c.intervals,(unsigned long long)c.fallback,(unsigned long long)c.finenodes);}return 0;}
