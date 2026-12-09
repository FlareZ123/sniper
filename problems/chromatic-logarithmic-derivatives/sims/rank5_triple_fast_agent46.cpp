// Rank-five fixed-total triple verifier, Agent46. Exact max-plus tangent.
// C++17, GNU __int128; floating point only proposes a rational pivot.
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
using i64=long long;using I=__int128_t;
constexpr i64 W=1LL<<43;constexpr int N=4096,T=256,D=55,END=3796;
// Independently certified O-sequence intervals; see rank5_osequence_agent46.py.
constexpr int LOW[51]={0,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,2410,2319,2295,2293,2302,2316,2334,2353,2374,2395,2416,2437,2457,2477,2497,2516,2535,2553,2570,2587,2604,2620,2635,2650,2665,2679,2693,2706,2719,2732,2744,2756,2767,2779,2790,2800,2811,2821,2831,2840};
constexpr int HIGH[51]={3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,2744,2961,3095,3195,3275,3340,3395,3442,3483,3519,3551,3580,3605,3628,3649,3669,3686,3702,3717,3731,3744,3756,3767,3778,3787,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796,3796};
struct J{i64 a,b,c;};
inline J operator+(J a,J b){return {a.a+b.a,a.b+b.b,a.c+b.c};}
inline i64 cv(I a){assert(a>=std::numeric_limits<i64>::min()&&a<=std::numeric_limits<i64>::max());return (i64)a;}
inline i64 divW(I a){return cv(a/W);}
inline J mul(J a,J b){return {divW(I(a.a)*b.a),divW(I(a.a)*b.b+I(a.b)*b.a),divW(I(a.a)*b.c+2*I(a.b)*b.b+I(a.c)*b.a)};}
inline J form(J l,J p){return {divW(I(l.a)*p.a+I(l.b)*p.b+I(l.c)*p.c),divW(I(l.b)*p.a+2*I(l.c)*p.b),divW(I(l.c)*p.a)};}
inline I dot(J a,J b){return I(a.a)*b.a+I(a.b)*b.b+I(a.c)*b.c;}
inline I dotpoly(J a,J b,int s){return I(cv(I(a.a)+I(a.b)*s+I(a.c)*s*s))*b.a;}
inline I ab(I a){return a<0?-a:a;}
inline I ceildiv(I a,I b){assert(b>0);return a/b+(a%b>0);}
struct Data{int n=0;std::array<J,12>v;};
struct Ept{std::array<J,D+1>P;std::array<Data,25>pair;Ept(int p){i64 a=W;for(int k=0;k<=D;k++){P[k]={a,a*k,a*k*k};a=I(a)*p/N;}for(int s=3;s<=24;s++){auto&v=pair[s];for(int k=std::max(1,s-12);k<=s/2;k++)v.v[v.n++]=P[k]+P[s-k];}}};
std::array<std::unique_ptr<Ept>,N+1>cache;Ept&ep(int p){if(!cache[p])cache[p]=std::make_unique<Ept>(p);return *cache[p];}
J coeff(int p,int a,int t,int M){I k=N-p,q=N-a,dn=k*t-5*I(p)*T,nt=I(N)*N*T*T;I c0num=(5*nt+dn*dn-M*k*k*T*T)*q*q-k*k*nt;return {cv(W*c0num/(nt*q*q)),cv(W*(k*k*T-2*k*dn)/(I(N)*N*T)),cv(W*k*k/(I(N)*N))};}
struct Term{int mask,k,c,typ;};
struct Core{int id,p,m,n,q,norm=0;std::vector<Term>terms;std::vector<int>lo,hi;std::vector<std::vector<int>>aut;
 Core(const char*f,int wanted,int pairMode,int suffixMask){std::ifstream in(f);assert(in);int nc;in>>nc;for(int z=0;z<nc;z++){int id_,p_,nt,na;in>>id_>>p_>>nt>>na;std::vector<int>S(p_),code(32);for(int&x:S)in>>x;for(int&x:code)in>>x;std::vector<Term>r(nt);for(auto&t:r)in>>t.mask>>t.k>>t.c;std::vector<std::vector<int>>aus(na,std::vector<int>(p_));for(auto&v:aus)for(int&x:v)in>>x;if(id_!=wanted)continue;id=id_;p=p_;q=0;std::vector<std::vector<int>>groups;std::set<int>used;
 if(pairMode)for(int c:code)if(__builtin_popcount((unsigned)c)==2){int a=__builtin_ctz((unsigned)c),b=__builtin_ctz((unsigned)(c&(c-1)));assert(!used.count(a)&&!used.count(b));used.insert(a);used.insert(b);groups.push_back({a,b});q++;}assert(q<=1);
 if(!suffixMask){int nn=0;for(int i=p-1;i>=0&&nn<3;i--)if(!used.count(i)){suffixMask|=1<<i;nn++;}}
 assert(__builtin_popcount((unsigned)suffixMask)==3);for(int i=0;i<p;i++)if(!used.count(i)&&!(suffixMask>>i&1))groups.push_back({i});for(int i=0;i<p;i++)if(!used.count(i)&&(suffixMask>>i&1))groups.push_back({i});m=groups.size();n=m-3;assert(n>=q&&m==p-q);
 std::vector<int>group(p);lo.resize(m);hi.resize(m);for(int j=0;j<m;j++){lo[j]=j<q?3:1;hi[j]=j<q?24:12;for(int k:groups[j])group[k]=j;if(j>=q&&std::find(code.begin(),code.end(),1<<groups[j][0])!=code.end())lo[j]=3;}
 std::set<std::vector<int>>ga;for(auto&a:aus){std::vector<int>b(m);bool ok=true;for(int j=0;j<m;j++){b[j]=group[a[groups[j][0]]];for(int k:groups[j])assert(group[a[k]]==b[j]);if(j<n&&b[j]>=n)ok=false;}if(ok)ga.insert(b);}for(auto&v:ga)aut.push_back(v);
 for(auto t:r){int mt=0,typ=0;if(q){int a=t.mask>>groups[0][0]&1,b=t.mask>>groups[0][1]&1;if(a&&b)mt|=1;else if(a)typ=1;else if(b)continue;}for(int j=q;j<m;j++)if(t.mask>>groups[j][0]&1)mt|=1<<j;t.mask=mt;t.typ=typ;int e=-t.k;for(int j=0;j<m;j++)if(mt>>j&1)e+=lo[j];assert(e>=0);terms.push_back(t);norm+=std::abs(t.c)*(typ?2:1);}assert(norm<=1000);return;}std::abort();}
};
struct Mon{int e,c;};
struct Prefix{const Core&c;std::array<std::vector<Mon>,16>poly;uint32_t serial=0;struct PC{uint32_t stamp=0;std::array<J,16>base;};std::vector<PC>memo;Prefix(const Core&cc):c(cc),memo(N+1){}
 void init(const std::vector<int>&l){serial++;assert(serial!=0);std::array<std::array<int,D+1>,16>a{};std::array<int,1<<12>ss{};for(int m=1;m<(1<<c.m);m++){int j=__builtin_ctz((unsigned)m);ss[m]=ss[m&(m-1)]+(j<c.n?l[j]:c.lo[j]);}for(auto t:c.terms){int e=ss[t.mask]-t.k;assert(e>=0&&e<=D);a[8*t.typ+(t.mask>>c.n)][e]+=t.c;}for(int i=0;i<(8<<c.q);i++){poly[i].clear();for(int e=0;e<=D;e++)if(a[i][e])poly[i].push_back({e,a[i][e]});}}
 std::array<J,16>&get(int p){auto&v=memo[p];if(v.stamp==serial)return v.base;v.stamp=serial;auto&P=ep(p).P;for(int i=0;i<(8<<c.q);i++){I a=0,b=0,d=0;for(auto t:poly[i]){auto j=P[t.e];a+=I(t.c)*j.a;b+=I(t.c)*j.b;d+=I(t.c)*j.c;}v.base[i]={cv(a),cv(b),cv(d)};}return v.base;}
};
struct Solver{const Core&c;Prefix pref;std::vector<int>l;int S,M,L[3],H[3],x[3],alo,ahi;long long stop;bool abort=false;long long profiles=0,pass=0,skip=0,fail=0,nodes=0,ends=0,fast=0,exact=0,prefixes=0;int depthmax=0;uint32_t serial=0;std::array<uint32_t,N+1>muStamp{};std::array<double,N+1>muCache;std::chrono::steady_clock::time_point start;
 Solver(const Core&cc,int al,int ah,long long st):c(cc),pref(cc),l(c.m),alo(al),ahi(ah),stop(st),start(std::chrono::steady_clock::now()){}
 void ranges(){int Hsum=0;for(int i=0;i<3;i++)Hsum+=c.hi[c.n+i]-c.lo[c.n+i];for(int i=0;i<3;i++){int h=c.hi[c.n+i]-c.lo[c.n+i];L[i]=std::max(0,S-Hsum+h);H[i]=std::min(S,h);x[i]=L[i];}int t=x[0]+x[1]+x[2];while(t<S){int j=-1;for(int i=0;i<3;i++)if(x[i]<H[i]&&(j<0||x[i]+c.lo[c.n+i]<x[j]+c.lo[c.n+j]))j=i;assert(j>=0);x[j]++;t++;}}
 double mean(int p){if(muStamp[p]==serial)return muCache[p];muStamp[p]=serial;auto&v=pref.get(p);auto&e=ep(p);double ra=0,rb=0,xa=1,xb=0;if(c.q){auto X=e.pair[l[0]].v[e.pair[l[0]].n-1];xa=double(X.a)/W;xb=double(X.b)/W;}for(int m=0;m<8;m++){int s=0;for(int i=0;i<3;i++)if(m>>i&1)s+=x[i];double va=v[m].a,vb=v[m].b;if(c.q){va+=v[m+8].a*xa;vb+=v[m+8].b*xa+v[m+8].a*xb;}double f=double(e.P[s].a)/W;ra+=va*f;rb+=(vb+va*s)*f;}return muCache[p]=ra<=0?(M-5)*.5:std::clamp(rb/ra+5.*p/(N-p),0.,double(M-5));}
 bool safe(int p,int a,int t){ends++;auto&v=pref.get(p);auto&e=ep(p);J co=coeff(p,a,t,M);std::array<J,16>F;for(int m=0;m<(8<<c.q);m++)F[m]=form(co,v[m]);I err=ceildiv(I(c.norm)*(55*(ab(co.a)+55*ab(co.b)+3025*ab(co.c)+3081)+I(3081)*W),W)+I(c.q?32:8)*3081+4;
  int count=c.q?e.pair[l[0]].n:1;for(int j=0;j<count;j++){std::array<J,8>A;for(int m=0;m<8;m++)A[m]=c.q?F[m]+form(F[m+8],e.pair[l[0]].v[j]):F[m];i64 g[3][12],mx[3];i64 base=divW(dotpoly(A[0],e.P[0],0)+dotpoly(A[7],e.P[S],S));for(int i=0;i<3;i++){int m=1<<i;mx[i]=std::numeric_limits<i64>::min();for(int s=L[i];s<=H[i];s++){i64 f=divW(dotpoly(A[m],e.P[s],s)+dotpoly(A[7^m],e.P[S-s],S-s));g[i][s]=f;mx[i]=std::max(mx[i],f);}}
   if(base+I(mx[0])+mx[1]+mx[2]+err<0){fast++;continue;}
   i64 best=std::numeric_limits<i64>::min();for(int s=L[0];s<=H[0];s++){int lo=std::max(L[1],S-s-H[2]),hi=std::min(H[1],S-s-L[2]);for(int u=lo;u<=hi;u++)best=std::max(best,g[0][s]+g[1][u]+g[2][S-s-u]);}if(I(base)+best+err>=0)return false;exact++;
  }return true;
 }
 bool cert(int a,int b,int depth=0){nodes++;depthmax=std::max(depthmax,depth);int t=(int)std::llround(T*(mean(a)+mean(b))*.5L);if(safe(a,a,t)&&safe(b,a,t))return true;if(b-a<=1){std::printf("FAIL core=%d M=%d a=%d b=%d t=%d prefix=",c.id,M,a,b,t);for(int i=0;i<c.n;i++)std::printf(" %d",l[i]);std::printf(" S=%d\n",S);std::fflush(stdout);return false;}int m=(a+b)/2;return cert(a,m,depth+1)&&cert(m,b,depth+1);}
 bool certify(){int a=LOW[M-5],b=HIGH[M-5];if(a>=b)return true;for(int cut:{3072,3328,3584,END}){if(cut<=a)continue;int z=std::min(cut,b);if(!cert(a,z))return false;a=z;if(a==b)break;}return true;}
 bool canonical(int d){for(auto&a:c.aut)for(int j=0;j<d;j++){int k=a[j];if(k>=d)break;if(l[j]<l[k])break;if(l[j]>l[k])return false;}return true;}
 bool prior(){int mn=99,mx=0;for(int i=0;i<c.n;i++){mn=std::min(mn,i<c.q?std::max(1,l[i]-12):l[i]);mx=std::max(mx,i<c.q?std::min(12,l[i]-1):l[i]);}for(int i=0;i<3;i++){mn=std::min(mn,c.lo[c.n+i]+L[i]);mx=std::max(mx,c.lo[c.n+i]+H[i]);}return mx<=5||mn>=5||mx-mn<=2;}
 void progress(const char*s){double dt=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::printf("%s core=%d first=%d..%d profiles=%lld pass=%lld skip=%lld fail=%lld prefixes=%lld nodes=%lld ends=%lld fast=%lld exact=%lld depth=%d seconds=%.3f\n",s,c.id,alo,ahi,profiles,pass,skip,fail,prefixes,nodes,ends,fast,exact,depthmax,dt);std::fflush(stdout);}
 void go(int d,int sum){if(abort)return;if(d==c.n){pref.init(l);prefixes++;int L0=0,U=0;for(int i=0;i<3;i++){L0+=c.lo[d+i];U+=c.hi[d+i]-c.lo[d+i];}for(S=0;S<=U&&sum+L0+S<=55&&!abort;S++){M=sum+L0+S;ranges();serial++;assert(serial!=0);profiles++;if(prior())skip++;else if(certify())pass++;else fail++;if(profiles%100000==0||(stop&&profiles>=stop))progress("PROGRESS");if(stop&&profiles>=stop)abort=true;}return;}
  int cap=55-sum;for(int j=d+1;j<c.m;j++)cap-=c.lo[j];int low=c.lo[d],high=std::min(c.hi[d],cap);if(d==0){low=std::max(low,alo);high=std::min(high,ahi);}for(int a=low;a<=high&&!abort;a++){l[d]=a;if(canonical(d+1))go(d+1,sum+a);}}
};
int main(int argc,char**argv){assert(argc>=3);int id=std::atoi(argv[2]),lo=argc>3?std::atoi(argv[3]):1,hi=argc>4?std::atoi(argv[4]):24;long long stop=argc>5?std::atoll(argv[5]):0;int pairMode=argc>6?std::atoi(argv[6]):1,suffixMask=argc>7?std::atoi(argv[7]):0;Core c(argv[1],id,pairMode,suffixMask);std::printf("CORE id=%d p=%d m=%d q=%d prefixaut=%zu norm=%d\n",id,c.p,c.m,c.q,c.aut.size(),c.norm);Solver s(c,lo,hi,stop);s.go(0,0);s.progress("DONE");return s.fail?1:0;}
