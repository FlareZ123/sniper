// Rank-five grouped pair-split tangent verifier, Agent46.
// C++17, GNU __int128. Floating point only proposes a rational pivot.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <limits>
#include <memory>
#include <set>
#include <vector>
using i64=long long; using I=__int128_t;
constexpr i64 W=1LL<<42;constexpr int N=4096,T=256,D=55,END=3796;
struct J {i64 a,b,c;};
inline J operator+(J a,J b){return {a.a+b.a,a.b+b.b,a.c+b.c};}
inline J operator-(J a,J b){return {a.a-b.a,a.b-b.b,a.c-b.c};}
inline i64 cv(I a){assert(a>=std::numeric_limits<i64>::min()&&a<=std::numeric_limits<i64>::max());return (i64)a;}
inline i64 divW(I a){return cv(a/W);}
inline J mul(J a,J b){return {divW(I(a.a)*b.a),divW(I(a.a)*b.b+I(a.b)*b.a),divW(I(a.a)*b.c+2*I(a.b)*b.b+I(a.c)*b.a)};}
inline J form(J l,J p){return {divW(I(l.a)*p.a+I(l.b)*p.b+I(l.c)*p.c),divW(I(l.b)*p.a+2*I(l.c)*p.b),divW(I(l.c)*p.a)};}
inline I dot(J a,J b){return I(a.a)*b.a+I(a.b)*b.b+I(a.c)*b.c;}
inline I ab(I a){return a<0?-a:a;}
inline I support(J a,J lo,J hi){return I(a.a)*(a.a<0?lo.a:hi.a)+I(a.b)*(a.b<0?lo.b:hi.b)+I(a.c)*(a.c<0?lo.c:hi.c);}
struct Data {J ref,lo,hi;int n;std::array<J,12> vals,delta;
 void finish(){assert(n>0);ref=vals[n-1];lo=hi={0,0,0};for(int i=0;i<n;i++){J d=vals[i]-ref;delta[i]=d;lo={std::min(lo.a,d.a),std::min(lo.b,d.b),std::min(lo.c,d.c)};hi={std::max(hi.a,d.a),std::max(hi.b,d.b),std::max(hi.c,d.c)};}}
};
struct Ept {std::array<J,D+1> power;std::array<Data,25> pairs;
 Ept(int p){i64 a=W;for(int k=0;k<=D;k++){power[k]={a,a*k,a*k*k};a=(I(a)*p)/N;}for(int s=3;s<=24;s++){auto &v=pairs[s];v.n=0;for(int k=std::max(1,s-12);k<=s/2;k++)v.vals[v.n++]=power[k]+power[s-k];v.finish();}}
};
std::array<std::unique_ptr<Ept>,N+1> cache;
Ept& ep(int p){if(!cache[p])cache[p]=std::make_unique<Ept>(p);return *cache[p];}
struct Term {int mask,k,c,typ;};
struct Core {int id,p,m,q,nt;std::array<int,4> norm{};std::vector<Term> terms;std::vector<std::vector<int>> aut;std::vector<int> lo,hi,group,mask;
 Core(const char*path,int wanted){std::ifstream f(path);assert(f);int nc;f>>nc;for(int z=0;z<nc;z++){int id_,p_,nt_,na;f>>id_>>p_>>nt_>>na;std::vector<int>S(p_),code(32);for(int &x:S)f>>x;for(int &x:code)f>>x;std::vector<Term> raw(nt_);for(auto&t:raw)f>>t.mask>>t.k>>t.c;std::vector<std::vector<int>> aus(na,std::vector<int>(p_));for(auto&v:aus)for(int &x:v)f>>x;
  if(id_!=wanted)continue;id=id_;p=p_;q=0;std::vector<std::vector<int>> groups;std::set<int> used;for(int c:code)if(__builtin_popcount((unsigned)c)==2){int a=__builtin_ctz((unsigned)c),b=__builtin_ctz((unsigned)(c&(c-1)));assert(!used.count(a)&&!used.count(b));used.insert(a);used.insert(b);groups.push_back({a,b});q++;}assert(q==1||q==2);for(int i=0;i<p;i++)if(!used.count(i))groups.push_back({i});m=groups.size();group.resize(p);lo.resize(m);hi.resize(m);for(int j=0;j<m;j++){lo[j]=j<q?3:1;hi[j]=j<q?24:12;for(int k:groups[j])group[k]=j;if(j>=q&&std::find(code.begin(),code.end(),1<<groups[j][0])!=code.end())lo[j]=3;}
  std::set<std::vector<int>> ga;for(auto&a:aus){std::vector<int>b(m);for(int j=0;j<m;j++){b[j]=group[a[groups[j][0]]];for(int k:groups[j])assert(group[a[k]]==b[j]);}ga.insert(b);}for(auto&v:ga)aut.push_back(v);
  for(auto t:raw){int mt=0,typ=0;bool skip=false;for(int j=0;j<q;j++){int a=t.mask>>groups[j][0]&1,b=t.mask>>groups[j][1]&1;if(a&&b)mt|=1<<j;else if(a)typ|=1<<j;else if(b){skip=true;break;}}if(skip)continue;for(int j=q;j<m;j++)if(t.mask>>groups[j][0]&1)mt|=1<<j;t.mask=mt;t.typ=typ;int e=-t.k;for(int j=0;j<m;j++)if(mt>>j&1)e+=lo[j];assert(e>=0);terms.push_back(t);norm[typ]+=std::abs(t.c);}
  nt=1<<q;int nr=0;for(int j=0;j<nt;j++)nr+=norm[j]*(1<<__builtin_popcount((unsigned)j));assert(nr<=500);return;}
  std::abort();}
};
// For fixed first m-2 grouped lengths, cache the coefficient-polynomial jets
// at last two minima, separated by whether each final singleton occurs.
struct Mono {int e,c;};
struct Prefix {const Core& c;std::array<std::vector<Mono>,16> poly;std::array<int,16> pn{};uint32_t serial=0;
 struct PC {uint32_t stamp=0;std::array<J,16> base;std::array<std::array<J,23>,16> vals;std::array<uint32_t,16> seen;};
 std::vector<PC> memo;Prefix(const Core&cc):c(cc),memo(N+1){}
 void init(const std::vector<int>&l){serial++;assert(serial!=0);int pfx=c.m-2;std::array<std::array<int,D+1>,16> a{};std::array<int,1<<10> ss{};for(int m=1;m<(1<<c.m);m++){int j=__builtin_ctz((unsigned)m);ss[m]=ss[m&(m-1)]+(j<pfx?l[j]:c.lo[j]);}for(auto t:c.terms){int e=ss[t.mask]-t.k;assert(e>=0&&e<=D);int k=4*t.typ+(t.mask>>pfx);a[k][e]+=t.c;}for(int i=0;i<4*c.nt;i++){poly[i].clear();pn[i]=0;for(int e=0;e<=D;e++)if(a[i][e]){poly[i].push_back({e,a[i][e]});pn[i]+=std::abs(a[i][e]);}}}
 PC& get(int p){PC&v=memo[p];if(v.stamp==serial)return v;v.stamp=serial;v.seen.fill(0);auto&P=ep(p).power;for(int i=0;i<4*c.nt;i++){I a=0,b=0,d=0;for(auto t:poly[i]){auto j=P[t.e];a+=I(t.c)*j.a;b+=I(t.c)*j.b;d+=I(t.c)*j.c;}v.base[i]={cv(a),cv(b),cv(d)};}return v;}
 J shifted(PC&v,int p,int i,int s){if(s==0)return v.base[i];assert(s<=22);if(v.seen[i]>>s&1)return v.vals[i][s];v.seen[i]|=1u<<s;auto b=v.base[i];i64 z=ep(p).power[s].a;return v.vals[i][s]={divW(I(b.a)*z),divW((I(b.b)+I(s)*b.a)*z),divW((I(b.c)+2*I(s)*b.b+I(s)*s*b.a)*z)};}
 std::array<J,4> jets(int p,int s,int t){auto&v=get(p);std::array<J,4> out{};for(int i=0;i<c.nt;i++)out[i]=v.base[4*i]+shifted(v,p,4*i+1,s)+shifted(v,p,4*i+2,t)+shifted(v,p,4*i+3,s+t);return out;}
};
struct F {std::array<J,4> C;const Data *X,*Y;};
J coeff(int p,int a,int t,int M){I k=N-p,q=N-a,dn=k*t-5*I(p)*T,nt=I(N)*N*T*T;I c0num=(5*nt+dn*dn-M*k*k*T*T)*q*q-k*k*nt;return {cv(W*c0num/(nt*q*q)),cv(W*(k*k*T-2*k*dn)/(I(N)*N*T)),cv(W*k*k/(I(N)*N))};}
I error(J c,int norm,int rounds,int shifts){return I(norm)*(55*(ab(c.a)+55*ab(c.b)+3025*ab(c.c)+3081)+I(3081)*W)+I(rounds)*3081*W+I(3*shifts)*(ab(c.a)+56*ab(c.b)+3136*ab(c.c));}
struct Solver {const Core& c;Prefix pref;std::vector<int> l;long long profiles=0,pass=0,fail=0,skips=0,nodes=0,endpointTests=0,boxPass=0,fbTests=0,fbPass=0,prefixes=0;int depthmax=0,alo,ahi;long long stop;int nr,nc;std::chrono::steady_clock::time_point start;bool abort=false;
 Solver(const Core&cc,int al,int ah,long long st):c(cc),pref(cc),l(c.m),alo(al),ahi(ah),stop(st){nr=c.norm[0]+2*c.norm[1]+(c.q==2?2*c.norm[2]+4*c.norm[3]:0);nc=c.norm[0]+6*(c.norm[1]+c.norm[2])+36*c.norm[3];start=std::chrono::steady_clock::now();}
 F makeF(int p){auto &e=ep(p);return {pref.jets(p,l[c.m-2]-c.lo[c.m-2],l[c.m-1]-c.lo[c.m-1]),&e.pairs[l[0]],c.q==2?&e.pairs[l[1]]:nullptr};}
 long double mean(const F&f,int p,int d){J X=f.X->ref,r=f.C[0]+mul(f.C[1],X);if(c.q==2){J Y=f.Y->ref;r=r+mul(f.C[2],Y)+mul(mul(f.C[3],X),Y);}if(r.a<=0)return d*.5L;return std::clamp((long double)r.b/r.a+5.L*p/(N-p),0.L,(long double)d);}
 bool safe(const F&f,int p,int a,int t,int M){endpointTests++;J co=coeff(p,a,t,M),l1=form(co,f.C[1]);const Data&X=*f.X;I b0=dot(co,f.C[0]);
  if(c.q==1){I m=dot(l1,X.vals[0]);for(int i=1;i<X.n;i++)m=std::max(m,dot(l1,X.vals[i]));if(b0+m+error(co,nr,2,3)<0){boxPass++;return true;}return false;}
  J l2=form(co,f.C[2]),l3=form(co,f.C[3]);const Data&Y=*f.Y;J A=l1+form(l3,Y.ref),B=l2+form(l3,X.ref);I base=b0+dot(A,X.ref)+dot(l2,Y.ref),ux=0,uy=0,uc=0;for(int i=0;i<X.n;i++)ux=std::max(ux,dot(A,X.delta[i]));for(int j=0;j<Y.n;j++){J y=Y.delta[j];uy=std::max(uy,dot(B,y));uc=std::max(uc,support(form(l3,y),X.lo,X.hi));}
  if(base+ux+uy+uc+error(co,nc,60,49)<0){boxPass++;return true;}
  fbTests++;I e=error(co,nr,10,9);for(int j=0;j<Y.n;j++){auto y=Y.vals[j];J L=l1+form(l3,y);I b=b0+dot(l2,y);for(int i=0;i<X.n;i++)if(b+dot(L,X.vals[i])+e>=0)return false;}fbPass++;return true;
 }
 bool cert(int M,int a,int b,int depth=0){nodes++;depthmax=std::max(depthmax,depth);F fa=makeF(a),fb=makeF(b);int t=(int)std::llround(T*(mean(fa,a,M-5)+mean(fb,b,M-5))*.5L);if(safe(fa,a,a,t,M)&&safe(fb,b,a,t,M))return true;if(b-a<=1){std::printf("FAIL core=%d M=%d a=%d b=%d t=%d lengths=",c.id,M,a,b,t);for(int v:l)std::printf(" %d",v);std::puts("");std::fflush(stdout);return false;}int m=(a+b)/2;return cert(M,a,m,depth+1)&&cert(M,m,b,depth+1);}
 bool certify(int M){ // fixed initial intervals avoid redundant tests of very wide ranges
  return cert(M,0,2048)&&cert(M,2048,3072)&&cert(M,3072,3328)&&cert(M,3328,3584)&&cert(M,3584,END);
 }
 bool canonical(int d){for(auto&a:c.aut){for(int j=0;j<d;j++){int k=a[j];if(k>=d)break;if(l[j]<l[k])break;if(l[j]>l[k])return false;}}return true;}
 bool prior(){// Skip only profiles with ALL splits covered by previously proved regimes.
  int mx=0,mn=99;for(int i=0;i<c.m;i++){int a=i<c.q?std::max(1,l[i]-12):l[i],b=i<c.q?std::min(12,l[i]-1):l[i];mn=std::min(mn,a);mx=std::max(mx,b);}return mx<=5||mn>=5||mx-mn<=2;}
 void progress(const char*s){double dt=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::printf("%s core=%d A=%d..%d profiles=%lld pass=%lld skips=%lld fail=%lld prefixes=%lld nodes=%lld endpoints=%lld box=%lld fallback=%lld fbpass=%lld depth=%d seconds=%.3f\n",s,c.id,alo,ahi,profiles,pass,skips,fail,prefixes,nodes,endpointTests,boxPass,fbTests,fbPass,depthmax,dt);std::fflush(stdout);}
 void go(int d,int M){if(abort)return;if(d==c.m){profiles++;if(prior())skips++;else if(certify(M))pass++;else fail++;if(profiles%1000000==0||(stop&&profiles>=stop))progress("PROGRESS");if(stop&&profiles>=stop)abort=true;return;}if(d==c.m-2){pref.init(l);prefixes++;}
  int cap=55-M;for(int j=d+1;j<c.m;j++)cap-=c.lo[j];int low=c.lo[d],high=std::min(c.hi[d],cap);if(d==0){low=std::max(low,alo);high=std::min(high,ahi);}for(int a=low;a<=high&&!abort;a++){l[d]=a;if(canonical(d+1))go(d+1,M+a);}
 }
};
int main(int argc,char**argv){assert(argc>=3);int id=std::atoi(argv[2]),lo=argc>3?std::atoi(argv[3]):3,hi=argc>4?std::atoi(argv[4]):24;long long stop=argc>5?std::atoll(argv[5]):0;Core c(argv[1],id);std::printf("CORE id=%d p=%d groups=%d q=%d groupaut=%zu terms=%zu norm=%d,%d,%d,%d\n",c.id,c.p,c.m,c.q,c.aut.size(),c.terms.size(),c.norm[0],c.norm[1],c.norm[2],c.norm[3]);Solver s(c,lo,hi,stop);s.go(0,0);s.progress("DONE");return s.fail?1:0;}
