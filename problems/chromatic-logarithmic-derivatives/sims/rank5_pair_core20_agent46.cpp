// Exact grouped rank-five curvature certificate for core 20 (three doubled-path pairs).
// Agent 46, 2026-12-03. No floating-point sign tests. See proof.md.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <memory>
#include <vector>
using i64=long long; using I=__int128_t;
constexpr i64 W=1LL<<43; constexpr int N=4096,T=256,END=3796,D=55;
struct J {i64 a,b,c; i64 operator[](int i)const{return i==0?a:i==1?b:c;}};
inline J operator+(J a,J b){return {a.a+b.a,a.b+b.b,a.c+b.c};}
inline J operator-(J a,J b){return {a.a-b.a,a.b-b.b,a.c-b.c};}
inline J operator-(J a){return {-a.a,-a.b,-a.c};}
inline i64 cv(I a){assert(a>=std::numeric_limits<i64>::min()&&a<=std::numeric_limits<i64>::max());return (i64)a;}
inline i64 divW(I a){return cv(a/W);}
inline J mul(J a,J b){return {divW(I(a.a)*b.a),divW(I(a.a)*b.b+I(a.b)*b.a),divW(I(a.a)*b.c+2*I(a.b)*b.b+I(a.c)*b.a)};}
// Linear functional on product jets, with one rounding per coordinate.
inline J form(J l,J p){return {divW(I(l.a)*p.a+I(l.b)*p.b+I(l.c)*p.c),divW(I(l.b)*p.a+2*I(l.c)*p.b),divW(I(l.c)*p.a)};}
inline I dot(J a,J b){return I(a.a)*b.a+I(a.b)*b.b+I(a.c)*b.c;}
inline I ab(I a){return a<0?-a:a;}
inline I support(J a,J lo,J hi){return I(a.a)*(a.a<0?lo.a:hi.a)+I(a.b)*(a.b<0?lo.b:hi.b)+I(a.c)*(a.c<0?lo.c:hi.c);}
struct Data {
 J ref,lo,hi; std::vector<J> vals,delta;
 void finish(){assert(!vals.empty());ref=vals.back();lo=hi={0,0,0};for(auto x:vals){J d=x-ref;delta.push_back(d);lo={std::min(lo.a,d.a),std::min(lo.b,d.b),std::min(lo.c,d.c)};hi={std::max(hi.a,d.a),std::max(hi.b,d.b),std::max(hi.c,d.c)};}}
};
struct Ept {
 int p; std::array<J,D+1> pow; std::array<Data,25> pairs;
 std::array<std::array<std::unique_ptr<Data>,25>,25> xs;
 Ept(int pp):p(pp){i64 a=W;for(int k=0;k<=D;k++){pow[k]={a,a*k,a*k*k};a=(I(a)*p)/N;}
  for(int s=3;s<=24;s++){for(int k=std::max(1,s-12);k<=s/2;k++)pairs[s].vals.push_back(pow[k]+pow[s-k]-pow[s-1]-pow[s]);pairs[s].finish();}}
 // Compute X=N_A N_B from the 16 expanded monomials, not rounded product jets.
 Data& getx(int A,int B){auto &ptr=xs[A][B];if(ptr)return *ptr;ptr=std::make_unique<Data>();for(int a=std::max(1,A-12);a<=A/2;a++)for(int b=std::max(1,B-12);b<=B/2;b++){
   if(A==B && a>b)continue;int i[4]={a,A-a,A-1,A},j[4]={b,B-b,B-1,B};J x{0,0,0};for(int m=0;m<4;m++)for(int n=0;n<4;n++){J q=pow[i[m]+j[n]];x=((m<2)==(n<2))?x+q:x-q;}ptr->vals.push_back(x);}
  ptr->finish();return *ptr;}
};
std::array<std::unique_ptr<Ept>,N+1> cache;
Ept& ep(int p){if(!cache[p])cache[p]=std::make_unique<Ept>(p);return *cache[p];}
struct Profile {int A,B,C,u,v,w,M;};
struct F {J c0,c1,c2,c3;Data *X,*Y;};
F makeF(Ept& e,const Profile& g){auto &p=e.pow;int A=g.A-1,B=g.B-1,C=g.C-1,u=g.u,v=g.v,w=g.w;
 // All component jets are sums of exact signed power enclosures; degrees <= M.
 J c0=p[0]-p[A]-p[B]-p[C]+p[A+B]+p[A+C]+p[B+C]-p[A+B+C];
 J c1=p[u+w-1+C]-p[u+w-1];
 J c2=-p[v+w-1]+p[v+w-1+A]+p[v+w-1+B]-p[v+w-1+A+B];
 J c3=p[u+v+w-2]+p[u+v+w-1]-p[u+v-1];
 return {c0,c1,c2,c3,&e.getx(g.A,g.B),&e.pairs[g.C]};}
long double mean(const F& f,int p,int d){J X=f.X->ref,Y=f.Y->ref;J r=f.c0+mul(f.c1,X)+mul(f.c2,Y)+mul(mul(f.c3,X),Y);if(r.a<=0)return d*.5L;return std::clamp((long double)r.b/r.a+5.L*p/(N-p),0.L,(long double)d);}
J coeff(int p,int a,int t,int M){I k=N-p, q=N-a, dn=k*t-5*I(p)*T, nt=I(N)*N*T*T;
 I c0num=(5*nt+dn*dn-M*k*k*T*T)*q*q-k*k*nt;
 return {cv(W*c0num/(nt*q*q)),cv(W*(k*k*T-2*k*dn)/(I(N)*N*T)),cv(W*k*k/(I(N)*N))};}
// Error in W^2 units. Power truncation, coefficient rounding and at most two rounded linear forms.
I error(J c,int norm=1880,int rounds=624){return I(norm)*(55*(ab(c.a)+55*ab(c.b)+3025*ab(c.c)+3081)+I(3081)*W)+I(rounds)*3081*W;}
long long nodes=0, endpointTests=0, fallbackTests=0, boxTests=0, fallbackPass=0, allPass=0, unresolved=0, profileCount=0;int maxDepth=0;
// Centered support bound over an entire Cartesian product of pair splits.
bool safe(const F& f,int p,int a,int t,int M){endpointTests++;J c=coeff(p,a,t,M),l1=form(c,f.c1),l2=form(c,f.c2),l3=form(c,f.c3);const Data& X=*f.X;const Data& Y=*f.Y;
 J A=l1+form(l3,Y.ref),B=l2+form(l3,X.ref);I base=dot(c,f.c0)+dot(A,X.ref)+dot(l2,Y.ref);
 I ux=0,uy=0,uc=0;for(auto x:X.delta)ux=std::max(ux,dot(A,x));for(auto y:Y.delta){uy=std::max(uy,dot(B,y));uc=std::max(uc,support(form(l3,y),X.lo,X.hi));}
 if(base+ux+uy+uc+error(c)<0){boxTests++;return true;}
 // Exact maximization of the rounded multilinear functional; no split vectors omitted.
 fallbackTests++;I e=error(c,248,100),c0=dot(c,f.c0);for(auto y:Y.vals){J L=l1+form(l3,y);I b=c0+dot(l2,y);for(auto x:X.vals)if(b+dot(L,x)+e>=0)return false;}
 fallbackPass++;return true;
}
// Same pivot t at both endpoints: convex-order comparison for the quadratic test
// on h = R/(1-z)^5. The threshold is evaluated at the left endpoint.
bool cert(const Profile& g,int a,int b,int depth=0){nodes++;maxDepth=std::max(maxDepth,depth);auto &ea=ep(a),&eb=ep(b);F fa=makeF(ea,g),fb=makeF(eb,g);int t=(int)std::llround(T*(mean(fa,a,g.M-5)+mean(fb,b,g.M-5))*.5L);
 if(safe(fa,a,a,t,g.M)&&safe(fb,b,a,t,g.M))return true;
 if(b-a<=1){std::printf("FAIL A=%d B=%d C=%d u=%d v=%d w=%d M=%d a=%d b=%d t=%d\n",g.A,g.B,g.C,g.u,g.v,g.w,g.M,a,b,t);std::fflush(stdout);return false;}
 int m=(a+b)/2;return cert(g,a,m,depth+1)&&cert(g,m,b,depth+1);
}
long long splitcount(int A,int B,int C){auto f=[](int s){return s/2-std::max(1,s-12)+1;};return (A==B?f(A)*(f(A)+1)/2:f(A)*f(B))*f(C);}
int main(int argc,char**argv){int alo=argc>1?std::atoi(argv[1]):3,ahi=argc>2?std::atoi(argv[2]):24;long long stop=argc>3?std::atoll(argv[3]):0;long long splits=0,covered=0;auto start=std::chrono::steady_clock::now();
 for(int A=alo;A<=ahi;A++)for(int B=A;B<=24;B++)for(int C=3;C<=24;C++)for(int u=1;u<=12;u++)for(int v=1;v<=12;v++)for(int w=1;w<=12;w++){
  int M=A+B+C+u+v+w;if(M>55)break;Profile g{A,B,C,u,v,w,M};profileCount++;splits+=splitcount(A,B,C);
  if(cert(g,0,END)){allPass++;covered+=splitcount(A,B,C);}else unresolved++;
  if(profileCount%100000==0||(stop&&profileCount>=stop)){double dt=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::printf("PROGRESS profiles=%lld pass=%lld fail=%lld splits=%lld covered=%lld nodes=%lld endpoints=%lld box=%lld fallback=%lld fbpass=%lld depth=%d seconds=%.3f\n",profileCount,allPass,unresolved,splits,covered,nodes,endpointTests,boxTests,fallbackTests,fallbackPass,maxDepth,dt);std::fflush(stdout);}
  if(stop&&profileCount>=stop)goto done;
 }
 done:std::printf("DONE A=%d..%d profiles=%lld pass=%lld fail=%lld splits=%lld covered=%lld nodes=%lld endpoints=%lld box=%lld fallback=%lld fbpass=%lld depth=%d\n",alo,ahi,profileCount,allPass,unresolved,splits,covered,nodes,endpointTests,boxTests,fallbackTests,fallbackPass,maxDepth);return unresolved?1:0;
}
