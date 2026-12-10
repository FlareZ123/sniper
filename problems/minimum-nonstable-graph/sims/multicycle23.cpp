// Exact independent-polynomial enumeration by suppressed multigraph kernels.
// Agent 23. See accompanying proof for the complete coverage argument.
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <gmpxx.h>
using namespace std;
constexpr int N=18, BMAX=10, MAXD=12, SC=9;
using u64=uint64_t; using i64=int64_t;
// A kernel is an undirected multigraph; the diagonal counts loops once.
struct G {int b=0; array<array<int,BMAX>,BMAX>a{};};
int deg(const G&g,int i){int z=g.a[i][i];for(int j=0;j<g.b;j++)z+=g.a[i][j];return z;}
int edges(const G&g){int z=0;for(int i=0;i<g.b;i++)for(int j=i;j<g.b;j++)z+=g.a[i][j];return z;}
int minsize(const G&g){int z=g.b;for(int i=0;i<g.b;i++){z+=2*g.a[i][i];for(int j=i+1;j<g.b;j++)z+=max(0,g.a[i][j]-1);}return z;}
void addEdge(G&g,int i,int j,int d=1){g.a[i][j]+=d;if(i!=j)g.a[j][i]+=d;assert(g.a[i][j]>=0);}
G subdivide(G g,int i,int j){int k=g.b++;assert(g.b<=BMAX);addEdge(g,i,j,-1);addEdge(g,i,k);addEdge(g,k,j);return g;}
vector<pair<int,int>> epairs(const G&g){vector<pair<int,int>> r;for(int i=0;i<g.b;i++)for(int j=i;j<g.b;j++)if(g.a[i][j])r.push_back({i,j});return r;}
vector<int> compress(const vector<vector<int>>& sig){vector<vector<int>> s=sig;sort(s.begin(),s.end());s.erase(unique(s.begin(),s.end()),s.end());vector<int> c;for(auto& x:sig)c.push_back(lower_bound(s.begin(),s.end(),x)-s.begin());return c;}
vector<int> refine(const G&g,vector<int> c){while(true){int k=*max_element(c.begin(),c.end())+1;vector<vector<int>> ss(g.b);for(int i=0;i<g.b;i++){auto& s=ss[i];s.push_back(c[i]);for(int j=0;j<k;j++){vector<int> q;for(int u=0;u<g.b;u++)if(c[u]==j)q.push_back(g.a[i][u]);sort(q.begin(),q.end());s.insert(s.end(),q.begin(),q.end());}}auto d=compress(ss);if(d==c)return c;c=move(d);}}
string code(const G&g,const vector<int>&p){string s(1,char(g.b));for(int i=0;i<g.b;i++)for(int j=i;j<g.b;j++)s.push_back(char(g.a[p[i]][p[j]]));return s;}
void canonRec(const G&g,vector<int> c,string&best){c=refine(g,move(c));int k=*max_element(c.begin(),c.end())+1;if(k==g.b){vector<int> p(g.b);for(int i=0;i<g.b;i++)p[c[i]]=i;auto s=code(g,p);if(best.empty()||s<best)best=move(s);return;}int color=-1,sz=g.b+1;for(int h=0;h<k;h++){int z=count(c.begin(),c.end(),h);if(z>1&&z<sz){sz=z;color=h;}}for(int i=0;i<g.b;i++)if(c[i]==color){auto d=c;d[i]=k;canonRec(g,move(d),best);}}
string canonical(const G&g){vector<vector<int>> sig(g.b);for(int i=0;i<g.b;i++)sig[i]={deg(g,i),g.a[i][i]};string best;canonRec(g,compress(sig),best);return best;}
G decode(const string&s){G g;g.b=(unsigned char)s[0];int k=1;for(int i=0;i<g.b;i++)for(int j=i;j<g.b;j++)g.a[i][j]=g.a[j][i]=(unsigned char)s[k++];return g;}
vector<G> kernels(int rank,int n){G f;f.b=1;f.a[0][0]=2;G t;t.b=2;t.a[0][1]=t.a[1][0]=3;G d;d.b=2;d.a[0][0]=d.a[1][1]=d.a[0][1]=d.a[1][0]=1;set<string> S{canonical(f),canonical(t),canonical(d)};for(int r=3;r<=rank;r++){set<string>T;auto emit=[&](G h){assert(edges(h)-h.b+1==r);for(int i=0;i<h.b;i++)assert(deg(h,i)>=3);if(minsize(h)<=n)T.insert(canonical(h));};for(auto&s:S){G g=decode(s);auto pendant=[&](G h,int i){int k=h.b++;assert(h.b<=BMAX);addEdge(h,i,k);addEdge(h,k,k);emit(h);};for(int i=0;i<g.b;i++){pendant(g,i);for(int j=i;j<g.b;j++){G h=g;addEdge(h,i,j);emit(h);}}for(auto [i,j]:epairs(g)){G h=subdivide(g,i,j);int k=h.b-1;pendant(h,k);for(int x=0;x<=k;x++){G q=h;addEdge(q,x,k);emit(q);}for(auto [u,v]:epairs(h)){G q=subdivide(h,u,v);addEdge(q,k,q.b-1);emit(q);}}}S=move(T);cerr<<"rank "<<r<<" kernels "<<S.size()<<"\n";}vector<G> out;for(auto&s:S){G g=decode(s);if(minsize(g)<=n)out.push_back(g);}return out;}
void autRec(const G&g,int i,vector<int>&p,int used,vector<vector<int>>&out){if(i==g.b){out.push_back(p);return;}for(int j=0;j<g.b;j++)if(!(used>>j&1)&&deg(g,i)==deg(g,j)&&g.a[i][i]==g.a[j][j]){bool ok=true;for(int k=0;k<i;k++)if(g.a[i][k]!=g.a[j][p[k]])ok=false;if(ok){p[i]=j;autRec(g,i+1,p,used|1<<j,out);}}}
vector<vector<int>> automorphisms(const G&g){vector<vector<int>>a;vector<int>p(g.b);autRec(g,0,p,0,a);return a;}
// All coefficients are literal subset counts, with zero polynomial d=0,c[0]=0.
struct P{array<uint32_t,N+1>c{};int d=0;bool operator==(const P&)const=default;};
P one(){P p;p.c[0]=1;return p;}
bool zero(const P&p){return p.d==0&&p.c[0]==0;}
bool unit(const P&p){return p.d==0&&p.c[0]==1;}
P plusp(const P&a,const P&b){if(zero(a))return b;if(zero(b))return a;P p;p.d=max(a.d,b.d);for(int i=0;i<=p.d;i++){p.c[i]=a.c[i]+b.c[i];assert(p.c[i]<=(1u<<N));}return p;}
P shift(const P&a){if(zero(a))return a;P p;p.d=a.d+1;assert(p.d<=N);for(int i=0;i<=a.d;i++)p.c[i+1]=a.c[i];return p;}
P times(const P&a,const P&b){if(zero(a)||zero(b))return {};if(unit(a))return b;if(unit(b))return a;if(a.d==1&&a.c[0]==0&&a.c[1]==1)return shift(b);if(b.d==1&&b.c[0]==0&&b.c[1]==1)return shift(a);P p;p.d=a.d+b.d;assert(p.d<=N);for(int i=0;i<=a.d;i++)if(a.c[i])for(int j=0;j<=b.d;j++)if(b.c[j]){u64 t=u64(a.c[i])*b.c[j]+p.c[i+j];assert(t<=(1u<<N));p.c[i+j]=uint32_t(t);}return p;}
u64 ph(const P&p){u64 h=p.d+1;for(int i=0;i<=p.d;i++)h=(h^p.c[i])*0x9e3779b185ebca87ULL;return h;}
struct R{P a,b;bool operator==(const R&)const=default;};
struct RH{size_t operator()(const R&r)const{return ph(r.a)^(ph(r.b)*0xc2b2ae3d27d4eb4fULL);}};
struct M{array<P,4>p{};bool operator==(const M&)const=default;};
struct MH{size_t operator()(const M&m)const{u64 h=1;for(auto&p:m.p)h=h*0x9e3779b185ebca87ULL+ph(p);return h;}};
u64 mhash(const M&m,bool rev){if(!rev)return MH{}(m);M q=m;swap(q.p[1],q.p[2]);return MH{}(q);}
struct Root{int s;R r;P total;};vector<Root> roots;array<int,N+2> off{};
void rooted(int left,int start,const P&a,const P&b,unordered_set<R,RH>&s){if(!left){s.insert({a,shift(b)});return;}for(int i=start;i<(int)roots.size()&&roots[i].s<=left;i++){auto& x=roots[i];rooted(left-x.s,i,times(a,x.total),times(b,x.r.a),s);}}
void buildroots(int bound){for(int n=1;n<=bound;n++){off[n]=roots.size();unordered_set<R,RH>s;rooted(n-1,0,one(),one(),s);vector<R> v(s.begin(),s.end());sort(v.begin(),v.end(),[](auto&a,auto&b){return a.a.c<b.a.c||(a.a.c==b.a.c&&a.b.c<b.b.c);});for(auto&r:v)roots.push_back({n,r,plusp(r.a,r.b)});off[n+1]=roots.size();cerr<<"root "<<n<<" "<<v.size()<<"\n";}}
M emptyPath(){return {{one(),one(),one(),P{}}};}
M append(const M&m,const R&r){M b;for(int i=0;i<2;i++){P a=times(m.p[2*i],r.a);b.p[2*i]=plusp(a,times(m.p[2*i+1],r.b));b.p[2*i+1]=a;}return b;}
M pointwise(const M&a,const M&b){M r;for(int i=0;i<4;i++)r.p[i]=times(a.p[i],b.p[i]);return r;}
R rprod(const R&a,const R&b){return {times(a.a,b.a),times(a.b,b.b)};}
array<array<vector<M>,3>,SC+1> pathsSmall;
array<vector<R>,SC+1> loopsSmall;
void buildpaths(int bound){pathsSmall[0][0].push_back(emptyPath());for(int n=1;n<=min(bound,SC);n++){array<unordered_set<M,MH>,3> sets;for(int s=1;s<=n;s++)for(int i=off[s];i<off[s+1];i++)for(int cat=0;cat<=2;cat++)for(auto&m:pathsSmall[n-s][cat])sets[min(2,cat+1)].insert(append(m,roots[i].r));for(int c=0;c<=2;c++)pathsSmall[n][c].assign(sets[c].begin(),sets[c].end());unordered_set<R,RH> L;for(auto&m:pathsSmall[n][2])L.insert({m.p[0],m.p[3]});loopsSmall[n].assign(L.begin(),L.end());cerr<<"path "<<n<<" "<<pathsSmall[n][1].size()<<" "<<pathsSmall[n][2].size()<<" loops "<<loopsSmall[n].size()<<"\n";}}
// For large paths, stop at a cached tail and append in the chosen orientation.
// The simpler raw recursion enumerates every ordered sequence exactly as states.
void pathraw(int rem,int sites,const M&m,int mincat,const function<void(const M&)>&f){if(!rem){if(sites>=mincat)f(m);return;}for(int i=0;i<(int)roots.size()&&roots[i].s<=rem;i++)pathraw(rem-roots[i].s,min(2,sites+1),append(m,roots[i].r),mincat,f);}
void paths(int n,int mincat,const function<void(const M&)>&f){if(n<=SC){for(int c=mincat;c<=2;c++)for(auto&m:pathsSmall[n][c])f(m);}else pathraw(n,0,emptyPath(),mincat,f);}
void loops(int n,const function<void(const R&)>&f){if(n<=SC){for(auto&r:loopsSmall[n])f(r);}else paths(n,2,[&](const M&m){f({m.p[0],m.p[3]});});}
// Catalogs for a root with l loops, or k parallel paths. Size = number of
// represented graph vertices (root included for a vertex group, not for edge).
map<pair<int,int>,vector<R>> vc;map<pair<int,int>,vector<M>> ec;
void rawLoops(int count,int rem,int start,const R&v,const function<void(const R&)>&f){if(!count){if(!rem)f(v);return;}for(int s=start;s<=rem/count;s++){if(count==1&&s!=rem)continue;loops(s,[&](const R&q){rawLoops(count-1,rem-s,s,rprod(v,q),f);});}}
void rawVertex(int l,int size,const function<void(const R&)>&f){for(int s=1;s<=size-2*l;s++){if(l==0&&s!=size)continue;for(int i=off[s];i<off[s+1];i++)rawLoops(l,size-s,2,roots[i].r,f);}}
void rawEdges(int count,int rem,int minsz,const M&v,const function<void(const M&)>&f){if(!count){if(!rem)f(v);return;}for(int s=minsz;s<=rem/count;s++){if(count==1&&s!=rem)continue;int restmin=max(1,s);if(rem-s<(count-1)*restmin)continue;paths(s,0,[&](const M&q){rawEdges(count-1,rem-s,restmin,pointwise(v,q),f);});}}
M allone(){return {{one(),one(),one(),one()}};}
const vector<R>& vcat(int l,int s){auto key=make_pair(l,s);auto it=vc.find(key);if(it!=vc.end())return it->second;unordered_set<R,RH> u;rawVertex(l,s,[&](const R&q){u.insert(q);});vector<R> v(u.begin(),u.end());return vc.emplace(key,move(v)).first->second;}
const vector<M>& ecat(int k,int s){auto key=make_pair(k,s);auto it=ec.find(key);if(it!=ec.end())return it->second;unordered_set<M,MH> u;rawEdges(k,s,0,allone(),[&](const M&q){u.insert(q);});vector<M> v(u.begin(),u.end());return ec.emplace(key,move(v)).first->second;}
void vertices(int l,int s,const function<void(const R&)>&f){if(s<=SC){for(auto&q:vcat(l,s))f(q);}else rawVertex(l,s,f);}
void edgegroup(int k,int s,const function<void(const M&)>&f){if(s<=SC){for(auto&q:ecat(k,s))f(q);}else rawEdges(k,s,0,allone(),f);}
// Independent strict Schur test via exact Cayley coefficients and outward
// double intervals; any inconclusive interval is decided by integer GMP.
i64 T[MAXD+1][MAXD+1][MAXD+1];
void initT(){i64 C[MAXD+1][MAXD+1]{};for(int n=0;n<=MAXD;n++){C[n][0]=C[n][n]=1;for(int k=1;k<n;k++)C[n][k]=C[n-1][k-1]+C[n-1][k];}for(int d=0;d<=MAXD;d++)for(int i=0;i<=d;i++)for(int j=0;j<=i;j++)for(int k=0;k<=d-i;k++)T[d][i][j+k]+=((i-j)%2?-1:1)*C[i][j]*C[d-i][k];}
struct Intv{double l,h;};
inline double down(double x){return nextafter(x,-numeric_limits<double>::infinity());}
inline double up(double x){return nextafter(x,numeric_limits<double>::infinity());}
Intv prod(Intv a,Intv b){double x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;return {down(min(min(x,y),min(z,w))),up(max(max(x,y),max(z,w)))};}
Intv sub(Intv a,Intv b){return {down(a.l-b.h),up(a.h-b.l)};}
Intv quot(Intv a,Intv b){assert(b.l>0||b.h<0);double x=a.l/b.l,y=a.l/b.h,z=a.h/b.l,w=a.h/b.h;return {down(min(min(x,y),min(z,w))),up(max(max(x,y),max(z,w)))};}
double minabs(Intv a){if(a.l<=0&&a.h>=0)return 0;return min(abs(a.l),abs(a.h));}
double maxabs(Intv a){return max(abs(a.l),abs(a.h));}
uint64_t fallbacks=0,intervalPass=0;
bool schurExact(const array<i64,MAXD+1>&q0,int d){++fallbacks;vector<mpz_class>q;for(int i=0;i<=d;i++)q.emplace_back((long)q0[i]);while(q.size()>1){int h=q.size()-1;auto a=q.back(),b=q.front();if(abs(a)<=abs(b))return false;if(b==0){q.erase(q.begin());continue;}vector<mpz_class>r(h);mpz_class g=0;for(int i=0;i<h;i++){r[i]=a*q[i+1]-b*q[h-i-1];mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),r[i].get_mpz_t());}assert(g>0);for(auto&z:r)z/=g;q=move(r);}return q[0]!=0;}
bool stable(const P&p){int d=p.d;assert(d<=MAXD);array<i64,MAXD+1>q{};for(int j=0;j<=d;j++)for(int i=0;i<=d;i++)q[j]+=(i64)p.c[i]*T[d][i][j];int k=0;while(k<d&&q[k]==0)++k;array<Intv,MAXD+1>a{},b{};for(int i=k;i<=d;i++){assert(abs(q[i])<(1LL<<53));a[i-k]={(double)q[i],(double)q[i]};}int h=d-k;while(h>0){if(!(minabs(a[h])>maxabs(a[0])))return schurExact(q,d);Intv r=quot(a[0],a[h]);for(int i=0;i<h;i++)b[i]=sub(a[i+1],prod(r,a[h-i-1]));a=b;--h;}if(minabs(a[0])==0)return schurExact(q,d);++intervalPass;return true;}
// Integer-only dyadic enclosure of the normalized Schur recursion.
// A row interval represents an exact common positive scaling of the row.
using i128=__int128_t;
struct DInt{ i64 l,h; };
constexpr int RB=56;
constexpr i128 RS=i128(1)<<RB;
i128 floordiv(i128 a,i128 b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
i128 ceildiv(i128 a,i128 b){return -floordiv(-a,b);}
i128 floorshift(i128 a){return a>=0?a>>RB:-((-a+RS-1)>>RB);}
i128 ceilshift(i128 a){return -floorshift(-a);}
i64 dminabs(DInt a){if(a.l<=0&&a.h>=0)return 0;return min(llabs(a.l),llabs(a.h));}
i64 dmaxabs(DInt a){return max(llabs(a.l),llabs(a.h));}
DInt dratio(DInt b,DInt a){if(a.h<0){a={-a.h,-a.l};b={-b.h,-b.l};}assert(a.l>0);i128 l=floordiv(i128(b.l)*RS,b.l>=0?a.h:a.l),h=ceildiv(i128(b.h)*RS,b.h<=0?a.h:a.l);assert(-RS<=l&&l<=h&&h<=RS);return {i64(l),i64(h)};}
DInt dprod(DInt a,DInt b){i128 x=i128(a.l)*b.l,y=i128(a.l)*b.h,z=i128(a.h)*b.l,w=i128(a.h)*b.h;return {i64(floorshift(min(min(x,y),min(z,w)))),i64(ceilshift(max(max(x,y),max(z,w))))};}
void renorm(array<DInt,MAXD+1>&a,int h){i64 m=0;for(int i=0;i<=h;i++)m=max(m,dmaxabs(a[i]));if(m==0)return;while(m>=(1LL<<46)){for(int i=0;i<=h;i++){a[i].l=i64(floordiv(a[i].l,2));a[i].h=i64(ceildiv(a[i].h,2));}m=(m+1)/2;}int s=0;while(m<(1LL<<45)){m*=2;++s;}assert(m<(1LL<<46));i64 w=1LL<<s;for(int i=0;i<=h;i++){a[i].l*=w;a[i].h*=w;}}
bool stableDyadic(const P&p){int d=p.d;assert(d<=MAXD);array<i64,MAXD+1>q{};for(int j=0;j<=d;j++)for(int i=0;i<=d;i++)q[j]+=(i64)p.c[i]*T[d][i][j];int k=0;while(k<d&&q[k]==0)++k;array<DInt,MAXD+1>a{},b{};for(int i=k;i<=d;i++)a[i-k]={q[i],q[i]};int h=d-k;renorm(a,h);while(h>0){if(!(dminabs(a[h])>dmaxabs(a[0])))return schurExact(q,d);DInt r=dratio(a[0],a[h]);for(int i=0;i<h;i++){DInt t=dprod(r,a[h-i-1]);b[i]={a[i+1].l-t.h,a[i+1].h-t.l};assert(b[i].l<=b[i].h&&dmaxabs(b[i])<(1LL<<48));}a=b;--h;renorm(a,h);}if(dminabs(a[0])==0)return schurExact(q,d);++intervalPass;return true;}
bool dyadic=true, allpoly=false;
struct Key{array<uint32_t,MAXD-2>c{};bool operator==(const Key&)const=default;};
struct KH{size_t operator()(const Key&k)const{u64 h=0x5ab912e7;for(auto c:k.c)h=(h^c)*0x9e3779b185ebca87ULL;return h;}};
struct Count{int n,rank,m,lo=9,hi;u64 all=0,eligible=0,tested=0,allocs=0,canonAlloc=0,symSkip=0;array<u64,N+1>by{};unordered_set<Key,KH>seen;Count(int n_,int rank_):n(n_),rank(rank_),m(n_+rank_-1),hi(n_-6){if(allpoly){lo=0;hi=min(n,MAXD);}};
void submit(const P&p){assert(p.c[0]==1&&p.c[1]==(uint32_t)n&&p.c[2]==(uint32_t)(n*(n-1)/2-m));++eligible;Key k;for(int i=3;i<=p.d;i++)k.c[i-3]=p.c[i];if(!seen.insert(k).second)return;++tested;++by[p.d];if(allpoly){cout<<"POLY ";for(int i=0;i<=p.d;i++)cout<<p.c[i]<<",";cout<<"\n";}if(!(dyadic?stableDyadic(p):stable(p))){cerr<<"FAIL n="<<n<<" rank="<<rank<<" p=";for(int i=0;i<=p.d;i++)cerr<<p.c[i]<<",";cerr<<"\n";abort();}}
void report(int id){cout<<"PASS n="<<n<<" rank="<<rank<<" kernel="<<id<<" allocations="<<allocs<<" canonical_allocations="<<canonAlloc<<" sym_skip="<<symSkip<<" representatives="<<all<<" eligible="<<eligible<<" distinct="<<tested<<" interval="<<intervalPass<<" exact="<<fallbacks<<" by=";for(int d=lo;d<=hi;d++)cout<<d<<":"<<by[d]<<",";cout<<"\n"<<flush;}};
struct F{int i,j,k,min;}; // j=-1 root with k loops, else pair with k paths
struct Perm{vector<int>to;vector<bool>rev;};
struct Plan{G g;vector<F>f;vector<Perm> aut;vector<int>sizes;vector<u64>keys,revkeys;vector<bool>assigned;vector<int>ord;vector<Perm>stabilizer;vector<vector<P>> dp;vector<vector<int>> active;Count&out;bool symmetry;
Plan(const G&g_,Count&o,bool sym):g(g_),out(o),symmetry(sym){for(int i=0;i<g.b;i++)f.push_back({i,-1,g.a[i][i],1+2*g.a[i][i]});for(int i=0;i<g.b;i++)for(int j=i+1;j<g.b;j++)if(g.a[i][j])f.push_back({i,j,g.a[i][j],g.a[i][j]-1});for(auto&p:automorphisms(g)){Perm a;for(auto&s:f){int x=p[s.i],y=s.j<0?-1:p[s.j];bool rev=y>=0&&x>y;if(rev)swap(x,y);int k=0;for(;k<(int)f.size();k++)if(f[k].i==x&&f[k].j==y)break;assert(k<(int)f.size());a.to.push_back(k);a.rev.push_back(rev);}aut.push_back(move(a));}int z=f.size();sizes.resize(z);keys.resize(z);revkeys.resize(z);assigned.resize(z);ord.resize(z);dp.assign(z+1,vector<P>(1<<g.b));active.resize(z+1);}
bool canonSizes(){stabilizer.clear();for(auto&a:aut){int cmp=0;for(int k=0;k<(int)f.size();k++){if(sizes[k]!=sizes[a.to[k]]){cmp=sizes[k]<sizes[a.to[k]]?-1:1;break;}}if(cmp>0)return false;if(cmp==0)stabilizer.push_back(a);}return true;}
bool canonKeys(){if(!symmetry)return true;for(auto&a:stabilizer){for(int i=0;i<(int)f.size();i++){int j=a.to[i];if(!assigned[i]||!assigned[j])break;u64 x=keys[i],y=a.rev[i]?revkeys[j]:keys[j];if(x>y)return false;if(x<y)break;}}return true;}
void visit(int step,int id,const array<P,4>&w,u64 h,u64 hr){keys[id]=h;revkeys[id]=hr;assigned[id]=true;if(!canonKeys()){++out.symSkip;assigned[id]=false;return;}auto&s=f[id];auto& dest=active[step+1];dest.clear();for(int mask:active[step]){int j=(mask>>s.i)&1;if(s.j>=0)j=2*j+((mask>>s.j)&1);if(zero(w[j]))continue;dp[step+1][mask]=times(dp[step][mask],w[j]);dest.push_back(mask);}assert(!dest.empty());recurse(step+1);assigned[id]=false;}
void recurse(int step){if(step==(int)f.size()){++out.all;int d=0;for(int mask:active[step])d=max(d,dp[step][mask].d);if(d<out.lo||d>out.hi)return;P p;for(int mask:active[step])p=plusp(p,dp[step][mask]);assert(p.d==d);out.submit(p);return;}int id=ord[step];auto&s=f[id];int z=sizes[id];if(s.j<0){vertices(s.k,z,[&](const R&r){u64 h=RH{}(r);visit(step,id,{r.a,r.b,P{},P{}},h,h);});}else edgegroup(s.k,z,[&](const M&m){visit(step,id,m.p,mhash(m,false),mhash(m,true));});}
void allocation(){++out.allocs;if(symmetry&&!canonSizes())return;++out.canonAlloc;if(!symmetry)stabilizer.clear();iota(ord.begin(),ord.end(),0);auto weight=[&](int i)->u64{auto&s=f[i];int z=sizes[i];if(z>SC)return (1ULL<<60)+z;return s.j<0?vcat(s.k,z).size():ecat(s.k,z).size();};sort(ord.begin(),ord.end(),[&](int a,int b){auto x=weight(a),y=weight(b);if(x==1||y==1){if(x!=y)return x==1;return a<b;}if(x!=y)return x>y;return a<b;});active[0].clear();for(int mask=0;mask<(1<<g.b);mask++){dp[0][mask]=one();active[0].push_back(mask);}recurse(0);}
void allocRec(int i,int rem){if(i==(int)f.size()){if(!rem)allocation();return;}int minrest=0;for(int j=i+1;j<(int)f.size();j++)minrest+=f[j].min;for(int z=f[i].min;z<=rem-minrest;z++){if(i+1==(int)f.size()&&z!=rem)continue;sizes[i]=z;allocRec(i+1,rem-z);}}
void run(){allocRec(0,out.n);}};
P literal(initializer_list<uint32_t> v){P p;p.d=v.size()-1;copy(v.begin(),v.end(),p.c.begin());return p;}
void controls(){static_assert(numeric_limits<double>::is_iec559);assert(fegetround()==FE_TONEAREST);initT();for(auto test:{stable,stableDyadic}){assert(test(literal({1,1})));assert(test(literal({1,2,2})));assert(!test(literal({1,0,1})));assert(!test(literal({1,0,0,1})));assert(!test(literal({1,15,84,236,373,360,241,124,45,10,1})));}fallbacks=intervalPass=0;}
int main(int argc,char**argv){assert(argc>=3);int n=atoi(argv[1]),r=atoi(argv[2]);assert(n>=4&&n<=N&&r>=2&&r<=6&&n+r-1<=20);auto ks=kernels(r,n);if(argc==3||string(argv[3])=="list"){for(int i=0;i<(int)ks.size();i++){auto&g=ks[i];cout<<i<<" b="<<g.b<<" min="<<minsize(g)<<" aut="<<automorphisms(g).size()<<" adj=";for(int j=0;j<g.b;j++)for(int k=j;k<g.b;k++)cout<<g.a[j][k]<<",";cout<<"\n";}return 0;}int from=atoi(argv[3]),to=argc>4?atoi(argv[4]):from;bool sym=true;for(int k=5;k<argc;k++){string opt=argv[k];if(opt=="nosym")sym=false;else if(opt=="allpoly")allpoly=true;else if(opt=="float")dyadic=false;else abort();}assert(from>=0&&from<=to&&to<(int)ks.size());controls();buildroots(n-3);buildpaths(n-3);for(int i=from;i<=to;i++){Count out(n,r);fallbacks=intervalPass=0;Plan p(ks[i],out,sym);p.run();out.report(i);}}
