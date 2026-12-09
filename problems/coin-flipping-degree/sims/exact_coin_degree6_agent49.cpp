// Exact degree-six enumeration, Agent 49, 2026-12-01.
// g++ -O3 -std=c++17 exact_coin_degree6_agent49.cpp -o coin6
// ./coin6 SHARD SHARDS LOWER_BOUND EPS
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using boost::multiprecision::uint256_t;
using i64=long long; using u64=unsigned long long; using i128=__int128_t;
constexpr int M=6,L=13,Q=4826809;
constexpr i64 T[5][5]={{0,1,-5,8,-4},{0,0,1,-3,2},{0,-1,6,-10,5},{0,-1,8,-18,12},{1,-9,26,-30,12}};
constexpr i64 B[5][12]={{17424,39204,44100,32400,14400,1764,1764,14400,32400,44100,39204,17424},{1584,8712,18900,25920,24000,10584,-12348,-38400,-58320,-63000,-47916,-19008},{-15696,-28556,-17100,14256,49600,72324,72324,49600,14256,-17100,-28556,-15696},{-12804,-14652,6930,33840,42600,20916,-24402,-68160,-76140,-23100,80586,153648},{153648,80586,-23100,-76140,-68160,-24402,20916,42600,33840,6930,-14652,-12804}};
constexpr i64 D[2][5]={{280310616,138158,2984245808,8148180708660,383640},{140155308,276316,1492122904,8148180708660,5760}};
constexpr i64 C0[2][5]={{20016776923,0,78908930581,50158697304937,4296487},{0,9110959,0,-93964388210407,45799}};
constexpr i64 MU[2][5][5]={{{0,-140155308,-46855144,71697558,71697558},{0,0,0,68617,-68617},{0,0,0,-902488350,-902488350},{0,0,0,0,-3669432691020},{0,0,0,0,0}},{{0,-70077654,-23427572,35848779,35848779},{0,0,0,137234,-137234},{0,0,0,-451244175,-451244175},{0,0,0,0,-3669432691020},{0,0,0,0,0}}};
const uint256_t W[2][5]={{0,uint256_t("24934820999942487106410074326915596"),uint256_t("89085050096927526046149992"),uint256_t("26554129494846413798"),uint256_t("9549281842796341697685462474593376")},{0,uint256_t("46796661244809171923196886444008"),uint256_t("2675059371068202220966656"),uint256_t("199342855138040016"),uint256_t("318010979702290670911462745117448157")}};
const uint256_t REM[2]={uint256_t("3039089078067014210289185453769750655572600181929"),uint256_t("22719582763039296871691127190676781555255381637")};
constexpr i64 dir[7]={0,0,1,-6,13,-12,4};
struct Poly{array<i64,7>a{};int d=6;void trim(){while(d>=0&&a[d]==0)--d;}};
struct Factor{Poly q;int r=0;};
using Coeff=array<i128,7>;
int comb[7][7],mat[7][7][7];
u64 positivity_tests=0,sturm_tests=0,margin_tests=0,exact_bern_tests=0;
u64 nodes[5],lines,boxes,valids,nonempty;
void init(){for(int d=0;d<=6;d++){comb[d][0]=comb[d][d]=1;for(int i=1;i<d;i++)comb[d][i]=comb[d-1][i-1]+comb[d-1][i];int lcmv=1;for(int i=0;i<=d;i++)lcmv=lcm(lcmv,comb[d][i]);for(int j=0;j<=d;j++)for(int i=0;i<=j;i++)mat[d][j][i]=comb[j][i]*(lcmv/comb[d][i]);}}
i64 floord(i64 a,i64 b){assert(b>0);i64 q=a/b,r=a%b;return q-(r<0);}
i64 ceild(i64 a,i64 b){return -floord(-a,b);}
Poly shift(const Poly&base,i64 v,bool comp=false){Poly p=base;for(int j=0;j<=6;j++)p.a[j]+=v*dir[j];if(comp){for(auto &a:p.a)a=-a;p.a[0]+=1;}p.trim();return p;}
Factor factor(Poly p){p.trim();int r=0;if(p.d<0)return {p,r};while(p.d>0&&p.a[0]==0){for(int i=0;i<p.d;i++)p.a[i]=p.a[i+1];p.a[p.d--]=0;r++;}while(p.d>0){i64 sum=0;for(int i=0;i<=p.d;i++)sum+=p.a[i];if(sum)break;i64 v=0;for(int i=0;i<p.d;i++){v+=p.a[i];p.a[i]=v;}p.a[p.d--]=0;r++;}return {p,r};}
Coeff control(const Coeff&a,int d){Coeff c{};for(int j=0;j<=d;j++)for(int i=0;i<=j;i++)c[j]+=a[i]*mat[d][j][i];return c;}
void split(Coeff c,int d,Coeff&l,Coeff&r){for(int i=0;i<=d;i++){i128 scale=i128(1)<<(d-i);l[i]=c[0]*scale;r[d-i]=c[d-i]*scale;for(int j=0;j<d-i;j++)c[j]+=c[j+1];}}
// 1 certified strictly positive, -1 witnessed nonpositive, 0 undecided.
int pos_control(const Coeff&c,int d,int depth){if(c[0]<=0||c[d]<=0)return -1;bool all=true;for(int i=1;i<d;i++)if(c[i]<=0){all=false;break;}if(all)return 1;if(depth==0)return 0;Coeff l{},r{};split(c,d,l,r);int a=pos_control(l,d,depth-1);if(a==-1)return -1;int b=pos_control(r,d,depth-1);if(b==-1)return -1;return min(a,b);}
using BigPoly=vector<cpp_int>;
void trim(BigPoly&a){while(!a.empty()&&a.back()==0)a.pop_back();}
cpp_int gcd_big(cpp_int a,cpp_int b){if(a<0)a=-a;if(b<0)b=-b;while(b!=0){cpp_int r=a%b;a=b;b=r;}return a;}
void primitive(BigPoly&a){cpp_int g=0;for(auto &v:a)g=gcd_big(g,v);if(g>1)for(auto &v:a)v/=g;}
BigPoly sturm_next(BigPoly a,const BigPoly&b){assert(!b.empty());cpp_int lc=b.back();int sign=1;while(a.size()>=b.size()&&!a.empty()){int k=int(a.size()-b.size());cpp_int v=a.back();for(auto&u:a)u*=lc;for(size_t j=0;j<b.size();j++)a[j+k]-=v*b[j];trim(a);if(lc<0)sign=-sign;primitive(a);}if(sign>0)for(auto&v:a)v=-v;return a;}
int sg(const cpp_int&a){return a>0?1:a<0?-1:0;}
bool sturm_no_root(const Poly&q){sturm_tests++;BigPoly a,b;for(int i=0;i<=q.d;i++)a.emplace_back(q.a[i]);for(int i=1;i<=q.d;i++)b.emplace_back(q.a[i]*i);int prev0=0,prev1=0,V0=0,V1=0;auto add=[&](const BigPoly&v){int s0=sg(v[0]);cpp_int sm=0;for(auto&x:v)sm+=x;int s1=sg(sm);if(s0){if(prev0&&prev0!=s0)V0++;prev0=s0;}if(s1){if(prev1&&prev1!=s1)V1++;prev1=s1;}};add(a);while(!b.empty()){add(b);BigPoly c=sturm_next(a,b);a=move(b);b=move(c);}return V0==V1;}
bool positive(Poly p){positivity_tests++;auto f=factor(p);auto q=f.q;for(auto v:q.a)assert(llabs(v)<(1LL<<31));if(q.d<0||q.a[0]<=0)return false;i64 sum=0;for(int i=0;i<=q.d;i++)sum+=q.a[i];if(sum<=0)return false;if(q.d<=1)return true;Coeff a{};for(int i=0;i<=q.d;i++)a[i]=q.a[i];int z=pos_control(control(a,q.d),q.d,10);return z==1||(z==0&&sturm_no_root(q));}
bool margin_pass(const Poly&q,u64 n){if(q.d<=1)return q.a[0]>=0&&q.a[0]+(q.d==1?q.a[1]:0)>=0;margin_tests++;if(n>(1ULL<<40))return false;for(auto v:q.a)assert(llabs(v)<(1LL<<31));i64 H=0;for(int i=0;i<=q.d;i++)H+=llabs(q.a[i]);Coeff a{};for(int i=0;i<=q.d;i++)a[i]=i128(2)*n*q.a[i];a[0]-=i128(H)*q.d*(q.d-1);return pos_control(control(a,q.d),q.d,6)==1;}
using BC=array<cpp_int,7>;
cpp_int falling(u64 n,int k){if(n<(u64)k)return 0;cpp_int p=1;for(int i=0;i<k;i++)p*=n-i;return p;}
BC bcontrol(const BC&a,int d){BC c{};for(int j=0;j<=d;j++)for(int i=0;i<=j;i++)c[j]+=a[i]*mat[d][j][i];return c;}
void bsplit(BC c,int d,BC&l,BC&r){for(int i=0;i<=d;i++){l[i]=c[0]<<(d-i);r[d-i]=c[d-i]<<(d-i);for(int j=0;j<d-i;j++)c[j]+=c[j+1];}}
// For an interval [a/den,(a+1)/den], the Bernstein controls have a common positive scale.
bool disc_walk(const BC&c,int d,u64 n,const BC&h,u64 a,u64 den){bool allpos=true,allneg=true;for(int i=0;i<=d;i++){if(c[i]<0)allpos=false;else allneg=false;}if(allpos)return true;using U=__uint128_t;u64 lo=(U(a)*n+den-1)/den,hi=U(a+1)*n/den;if(lo>hi)return true;if(allneg)return false;if(hi-lo<=2){for(u64 j=lo;j<=hi;j++){cpp_int v=0;for(int i=0;i<=d;i++)v+=h[i]*falling(j,i);if(v<0)return false;}return true;}assert(den<=numeric_limits<u64>::max()/2);BC l{},r{};bsplit(c,d,l,r);return disc_walk(l,d,n,h,2*a,2*den)&&disc_walk(r,d,n,h,2*a+1,2*den);}
bool bern_q(const Poly&q,u64 n){if(q.d<0||n<(u64)q.d)return false;if(q.d<=1)return margin_pass(q,n);if(margin_pass(q,n))return true;exact_bern_tests++;int d=q.d;BC h{},coef{},P{};P[0]=1;for(int i=0;i<=d;i++){h[i]=q.a[i]*falling(n-i,d-i);for(int j=0;j<=i;j++)coef[j]+=h[i]*P[j];if(i<d){BC next{};for(int j=0;j<=i;j++){next[j]-=i*P[j];next[j+1]+=n*P[j];}P=move(next);}}return disc_walk(bcontrol(coef,d),d,n,h,0,1);}
struct Fs{Factor p,q;};
Fs factors(Poly p){Poly c=p;for(auto&v:c.a)v=-v;c.a[0]+=1;c.d=6;c.trim();return {factor(p),factor(c)};}
bool bern_ok(const Fs&f,u64 n){return n>=(u64)f.p.r&&n>=(u64)f.q.r&&bern_q(f.p.q,n-f.p.r)&&bern_q(f.q.q,n-f.q.r);}
u64 maxN=0;vector<Poly> extremal;struct Line{Poly base; i64 lo,hi;};vector<Line> ties;
u64 degree(const Fs&f,u64 lower){u64 lo=max<u64>(6,lower)-1,hi=lo+1;while(!bern_ok(f,hi)){lo=hi;assert(hi<numeric_limits<u64>::max()/2);hi*=2;}while(hi-lo>1){u64 mid=lo+(hi-lo)/2;if(bern_ok(f,mid))hi=mid;else lo=mid;}return hi;}
void printp(const Poly&p){cout<<"[";for(int i=0;i<=6;i++)cout<<(i?",":"")<<p.a[i];cout<<"]";}
i64 z[5];int eps=0;int shard=-1,shards=1;u64 step_counter=0;
void process_line(){lines++;i64 lo=0,hi=0;for(int j=0;j<12;j++){i64 v=eps*(j+1)*(Q/L);for(int i=1;i<5;i++)v+=z[i]*B[i][j];i64 w=B[0][j];assert(w>0);if(j==0){lo=ceild(-v,w);hi=floord(Q-v,w);}else{lo=max(lo,ceild(-v,w));hi=min(hi,floord(Q-v,w));}if(lo>hi)return;}nonempty++;boxes+=hi-lo+1;Poly base;array<i64,5> g{};for(int i=1;i<5;i++)for(int j=0;j<5;j++)g[j]+=z[i]*T[i][j];base.a[1]=eps;for(int i=0;i<5;i++){base.a[i+1]+=g[i];base.a[i+2]-=g[i];}
// p(z) increases pointwise because dir=t^2(2x-1)^2>=0.
if(!positive(shift(base,hi))||!positive(shift(base,lo,true)))return;
i64 low=lo,high=hi;
if(!positive(shift(base,lo))){i64 a=lo,b=hi;while(b-a>1){i64 c=a+(b-a)/2;if(positive(shift(base,c)))b=c;else a=c;}low=b;}
if(!positive(shift(base,hi,true))){i64 a=lo,b=hi;while(b-a>1){i64 c=a+(b-a)/2;if(positive(shift(base,c,true)))a=c;else b=c;}high=a;}
if(low>high)return;valids+=high-low+1;
bool hit=false;for(i64 v:{low,high}){Poly p=shift(base,v);auto f=factors(p);if(maxN&&bern_ok(f,maxN-1))continue;u64 n=degree(f,maxN);if(n>maxN){maxN=n;ties.clear();hit=false;cout<<"NEW "<<eps<<" "<<maxN<<" ";printp(p);cout<<" lines="<<lines<<endl;}if(n==maxN)hit=true;if(low==high)break;}if(hit)ties.push_back({base,low,high});
}
void walk(int i,uint256_t R){nodes[i]++;i64 c=C0[eps][i];for(int j=i+1;j<5;j++)c-=MU[eps][i][j]*z[j];uint256_t rr=R/W[eps][i];auto s=boost::multiprecision::sqrt(rr);assert(s<=numeric_limits<i64>::max());i64 a=s.convert_to<i64>();i64 lo=ceild(c-a,D[eps][i]),hi=floord(c+a,D[eps][i]);for(i64 v=lo;v<=hi;v++){if(i==4&&shard>=0&&((v%shards+shards)%shards!=shard))continue;assert(llabs(v)<1000);z[i]=v;if(i==1){process_line();}else{i64 diff=D[eps][i]*v-c;uint256_t t=llabs(diff);uint256_t used=W[eps][i]*t*t;assert(used<=R);walk(i-1,R-used);}if(i==4){cout<<"TOP "<<eps<<" z4="<<v<<" lines="<<lines<<" box="<<boxes<<" valid="<<valids<<" max="<<maxN<<endl;}}}
int main(int argc,char**argv){init();if(argc>=3){shard=atoi(argv[1]);shards=atoi(argv[2]);assert(shard>=0&&shard<shards);}if(argc>=4)maxN=strtoull(argv[3],nullptr,10);int first=0,last=1;if(argc>=5)first=last=atoi(argv[4]);auto start=chrono::steady_clock::now();for(eps=first;eps<=last;eps++){fill(begin(nodes),end(nodes),0);lines=boxes=valids=nonempty=0;walk(4,REM[eps]);cout<<"EPS "<<eps<<" shard "<<shard<<"/"<<shards<<" lines="<<lines<<" nonempty="<<nonempty<<" boxes="<<boxes<<" valid="<<valids<<" nodes=";for(int i=1;i<=4;i++)cout<<nodes[i]<<",";cout<<" max="<<maxN<<" pos="<<positivity_tests<<" sturm="<<sturm_tests<<" margin="<<margin_tests<<" exactbern="<<exact_bern_tests<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}for(auto&line:ties)for(i64 v=line.lo;v<=line.hi;v++){Poly p=shift(line.base,v);if(!bern_ok(factors(p),maxN-1)){assert(bern_ok(factors(p),maxN));cout<<"MAXIMIZER "<<maxN<<" ";printp(p);cout<<endl;}}cout<<"RESULT max="<<maxN<<" tie_lines="<<ties.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
