#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
#include <gmpxx.h>
using namespace std;
using I=int64_t; using W=__int128_t; using U=__uint128_t;
constexpr int N=19, K=13;
struct P{array<uint32_t,N+1> c{};int d=0;bool operator==(const P&)const=default;};
P one(){P p;p.c[0]=1;return p;}
P plusp(const P&a,const P&b){P p;p.d=max(a.d,b.d);for(int i=0;i<=p.d;i++)p.c[i]=a.c[i]+b.c[i];while(p.d&&!p.c[p.d])--p.d;return p;}
P times(const P&a,const P&b){P p;if((a.d==0&&!a.c[0])||(b.d==0&&!b.c[0]))return p;p.d=a.d+b.d;assert(p.d<=N);for(int i=0;i<=a.d;i++)for(int j=0;j<=b.d;j++){uint64_t t=uint64_t(a.c[i])*b.c[j]+p.c[i+j];assert(t<=1u<<N);p.c[i+j]=t;}return p;}
P shifted(const P&a){P p;p.d=a.d+1;assert(p.d<=N);for(int i=0;i<=a.d;i++)p.c[i+1]=a.c[i];return p;}
size_t ph(const P&p){size_t h=p.d;for(int i=0;i<=p.d;i++)h=(h^p.c[i])*0x9e3779b185ebca87ULL;return h;}
struct R{P a,b;bool operator==(const R&)const=default;};
struct RH{size_t operator()(const R&r)const{return ph(r.a)^(ph(r.b)*0xc2b2ae3d27d4eb4fULL);}};
struct State{int n;R r;P total;};vector<State> root;array<int,N+2> off{};
void rooted(int left,int start,const P&a,const P&b,unordered_set<R,RH>&s){if(!left){s.insert({a,shifted(b)});return;}for(int i=start;i<(int)root.size()&&root[i].n<=left;i++){auto& x=root[i];rooted(left-x.n,i,times(a,x.total),times(b,x.r.a),s);}}
void build(int bound){for(int n=1;n<=bound;n++){off[n]=root.size();unordered_set<R,RH>s;rooted(n-1,0,one(),one(),s);vector<R> v(s.begin(),s.end());sort(v.begin(),v.end(),[](auto&a,auto&b){return a.a.c<b.a.c||(a.a.c==b.a.c&&a.b.c<b.b.c);});for(auto&r:v)root.push_back({n,r,plusp(r.a,r.b)});off[n+1]=root.size();cerr<<"root "<<n<<" "<<v.size()<<"\n";}}
struct M{array<P,4> p{};bool operator==(const M&)const=default;};
struct MH{size_t operator()(const M&m)const{size_t h=0;for(auto&p:m.p)h=h*0x9e3779b185ebca87ULL+ph(p);return h;}};
M emptyPath(){return {{one(),one(),one(),P{}}};}
M append(const M&m,const R&r){M b;for(int i=0;i<2;i++){P a=times(m.p[2*i],r.a);b.p[2*i]=plusp(a,times(m.p[2*i+1],r.b));b.p[2*i+1]=a;}return b;}
constexpr int CACHE=10;
// category 0: empty, 1: exactly one internal site, 2: at least two.
array<array<vector<M>,3>,CACHE+1> small;
void pathraw(int rem,int sites,const M&m,const function<void(const M&,int)>&f){if(!rem){f(m,sites);return;}for(int i=0;i<(int)root.size()&&root[i].n<=rem;i++)pathraw(rem-root[i].n,min(2,sites+1),append(m,root[i].r),f);}
void buildpaths(int bound){small[0][0].push_back(emptyPath());for(int n=1;n<=min(bound,CACHE);n++){array<unordered_set<M,MH>,3> sets;for(int s=1;s<=n;s++)for(int i=off[s];i<off[s+1];i++)for(int cat=0;cat<=2;cat++)for(auto&m:small[n-s][cat])sets[min(2,cat+1)].insert(append(m,root[i].r));for(int c=0;c<=2;c++)small[n][c].assign(sets[c].begin(),sets[c].end());cerr<<"path "<<n<<" "<<small[n][1].size()<<" "<<small[n][2].size()<<"\n";}}
void paths(int n,int mincat,const function<void(const M&)>&f){if(n<=CACHE){for(int c=mincat;c<=2;c++)for(auto&m:small[n][c])f(m);}else pathraw(n,0,emptyPath(),[&](const M&m,int c){if(c>=mincat)f(m);});}
// All polynomial arithmetic is nonnegative counting on disjoint vertex sets.
M pointwise(const M&a,const M&b){M r;for(int i=0;i<4;i++)r.p[i]=times(a.p[i],b.p[i]);return r;}
M endpoints(const R&a,const R&b){return {{times(a.a,b.a),times(a.a,b.b),times(a.b,b.a),times(a.b,b.b)}};}
P collapse(const M&m){return plusp(plusp(m.p[0],m.p[1]),plusp(m.p[2],m.p[3]));}
R lobe(const R&r,const M&m){return {times(r.a,m.p[0]),times(r.b,m.p[3])};}
U absw(W x){return x<0?U(-x):U(x);} U gcdw(U a,U b){while(b){U c=a%b;a=b;b=c;}return a;}
mpz_class big(W x){U u=absw(x);uint64_t limbs[2]={(uint64_t)u,(uint64_t)(u>>64)};mpz_class z;mpz_import(z.get_mpz_t(),2,-1,sizeof(uint64_t),0,0,limbs);if(x<0)z=-z;return z;}
uint64_t fallback=0;
bool routhBig(vector<mpz_class>a,vector<mpz_class>b,int left){++fallback;while(left--){if(b[0]<=0)return false;vector<mpz_class> c(a.size());mpz_class g=0;for(size_t j=0;j+1<a.size();j++){c[j]=b[0]*a[j+1]-a[0]*b[j+1];mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),c[j].get_mpz_t());}if(c[0]<=0)return false;assert(g>0);for(auto& x:c)x/=g;a=move(b);b=move(c);}return b[0]>0;}
bool stable(const P&p){int d=p.d,w=d/2+2;array<I,N+1>a{},b{};for(int j=0;2*j<=d;j++)a[j]=p.c[d-2*j];for(int j=0;2*j+1<=d;j++)b[j]=p.c[d-2*j-1];if(a[0]<=0||b[0]<=0)return false;for(int left=d-1;left>0;--left){array<W,N+1>c{};U g=0;for(int j=0;j+1<w;j++){c[j]=W(b[0])*a[j+1]-W(a[0])*b[j+1];g=gcdw(g,absw(c[j]));}if(c[0]<=0)return false;assert(g);bool fit=true;for(int j=0;j<w;j++){c[j]/=W(g);if(absw(c[j])>U(INT64_MAX))fit=false;}if(!fit){vector<mpz_class>x,y;for(int j=0;j<w;j++){x.push_back(big(b[j]));y.push_back(big(c[j]));}return routhBig(move(x),move(y),left-1);}a=b;for(int j=0;j<w;j++)b[j]=I(c[j]);}return true;}
struct Key{array<uint32_t,K-2> c{};bool operator==(const Key&)const=default;};struct KH{size_t operator()(const Key&k)const{size_t h=0;for(auto c:k.c)h=(h^c)*0x9e3779b185ebca87ULL;return h;}};
struct Count{explicit Count(int n_):n(n_){} int n;uint64_t all=0,eligible=0,tested=0;array<uint64_t,N+1> by{};unordered_set<Key,KH> seen;
void submit(const P&p){++all;assert(p.c[0]==1&&p.c[1]==(uint32_t)n&&p.c[2]==(uint32_t)(n*(n-1)/2-(n+1)));if(p.d<9||p.d>n-6)return;++eligible;Key k;for(int i=3;i<=p.d;i++)k.c[i-3]=p.c[i];if(!seen.insert(k).second)return;++tested;++by[p.d];if(!stable(p)){cerr<<"FAIL ";for(int i=0;i<=p.d;i++)cerr<<p.c[i]<<",";cerr<<"\n";abort();}}
void report(const string&kind){cout<<kind<<" n="<<n<<" all="<<all<<" eligible="<<eligible<<" distinct="<<tested<<" big="<<fallback<<" by=";for(int d=9;d<=n-6;d++)cout<<d<<":"<<by[d]<<",";cout<<" PASS\n"<<flush;}};
void roots(int s,const function<void(const R&,int)>&f){assert(s>=1);for(int i=off[s];i<off[s+1];i++)f(root[i].r,i);}
// Generic sized-factor loop: larger factors outermost. No value-level symmetry
// assumed, only permutations of identical path slots and simultaneous endpoint reversal.
struct Factor{int size,cat;}; // cat=-1 root, >=0 path minimum category
struct Choice{array<const R*,2> r{};array<const M*,3> m{};};
struct Slot{int size,cat,id;};
void choices(vector<Slot> slots,const function<void(const Choice&)>&f){sort(slots.begin(),slots.end(),[](auto a,auto b){return a.size>b.size;});Choice c;function<void(int)>rec=[&](int i){if(i==(int)slots.size()){f(c);return;}auto s=slots[i];if(s.cat<0)roots(s.size,[&](const R&r,int){c.r[s.id]=&r;rec(i+1);});else paths(s.size,s.cat,[&](const M&m){c.m[s.id]=&m;rec(i+1);});};rec(0);}
// Three possible suppressed connected cores of cycle rank 2.
void figure(int n,Count&out){for(int a=2;a<=n-3;a++)for(int b=a;b<=n-a-1;b++){int s=n-a-b;choices({{s,-1,0},{a,2,0},{b,2,1}},[&](const Choice&c){R r=lobe(lobe(*c.r[0],*c.m[0]),*c.m[1]);out.submit(plusp(r.a,r.b));});}}
void dumbbell(int n,Count&out){for(int a=2;a<=n-4;a++)for(int b=a;b<=n-a-2;b++)for(int s=1;s<=n-a-b-1;s++)for(int t=1;t<=n-a-b-s;t++){int h=n-a-b-s-t;choices({{s,-1,0},{t,-1,1},{a,2,0},{b,2,1},{h,0,2}},[&](const Choice&c){auto r=lobe(*c.r[0],*c.m[0]),q=lobe(*c.r[1],*c.m[1]);out.submit(collapse(pointwise(endpoints(r,q),*c.m[2])));});}}
void theta(int n,Count&out){for(int a=0;a<=n-4;a++)for(int b=max(1,a);b<=n-a-3;b++)for(int c=b;c<=n-a-b-2;c++)for(int s=1;s<=(n-a-b-c)/2;s++){int t=n-a-b-c-s;choices({{s,-1,0},{t,-1,1},{a,0,0},{b,1,1},{c,1,2}},[&](const Choice&v){auto m=pointwise(pointwise(*v.m[0],*v.m[1]),*v.m[2]);out.submit(collapse(pointwise(endpoints(*v.r[0],*v.r[1]),m)));});}}
P literal(initializer_list<uint32_t> v){P p;p.d=v.size()-1;copy(v.begin(),v.end(),p.c.begin());return p;}
int main(int argc,char**argv){assert(argc==3);int n=atoi(argv[1]);string kind=argv[2];assert(6<=n&&n<=N);assert(stable(literal({1,1})));assert(stable(literal({1,2,2})));assert(!stable(literal({1,0,1})));assert(!stable(literal({1,15,84,236,373,360,241,124,45,10,1})));fallback=0;build(n-3);buildpaths(n-3);Count out{n};if(kind=="figure")figure(n,out);else if(kind=="dumbbell")dumbbell(n,out);else if(kind=="theta")theta(n,out);else abort();out.report(kind);}
