// Exact polynomial-state tensor elimination for small-cycle-rank graphs.
// Every state represents an attainable decoration, not a floating-point root.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <memory>
#include <numeric>
#include <unordered_set>
#include <vector>
#include <gmpxx.h>
using namespace std;
using I=int64_t;using W=__int128_t;using U=__uint128_t;
constexpr int MAX=18;
struct P{array<uint16_t,MAX+1> c{};uint16_t d=0;bool operator==(const P&)const=default;};
P one(){P p;p.c[0]=1;return p;}
bool z(const P&p){return !p.d&&!p.c[0];}bool unit(const P&p){return !p.d&&p.c[0]==1;}
P plusp(const P&a,const P&b){if(z(a))return b;if(z(b))return a;P p;p.d=max(a.d,b.d);for(int i=0;i<=p.d;i++){unsigned x=unsigned(a.c[i])+b.c[i];assert(x<=65535);p.c[i]=x;}return p;}
P mul(const P&a,const P&b){if(z(a)||z(b))return {};if(unit(a))return b;if(unit(b))return a;P p;p.d=a.d+b.d;assert(p.d<=MAX);if(a.d<b.d)return mul(b,a);if(b.d==1&&!b.c[0]&&b.c[1]==1){copy_n(a.c.begin(),a.d+1,p.c.begin()+1);return p;}for(int j=0;j<=b.d;j++)if(b.c[j])for(int i=0;i<=a.d;i++){uint64_t t=uint64_t(a.c[i])*b.c[j]+p.c[i+j];assert(t<=65535);p.c[i+j]=t;}return p;}
P shift(const P&a){P p;p.d=a.d+1;assert(p.d<=MAX);copy_n(a.c.begin(),a.d+1,p.c.begin()+1);return p;}
uint64_t mix(uint64_t a){a^=a>>30;a*=0xbf58476d1ce4e5b9ull;a^=a>>27;a*=0x94d049bb133111ebull;return a^(a>>31);}
uint64_t hashp(const P&p){uint64_t h=p.d+1;for(int i=0;i<=p.d;i++)h=(h^p.c[i])*0x9e3779b185ebca87ULL;return mix(h);}
// Open addressing stores only an exact-state index; collision resolution always
// compares the complete fixed-width array. Tables become immutable when built.
struct Set{int w=0;vector<P> flat;vector<uint32_t> slots;size_t count()const{return w?flat.size()/w:0;}const P* at(size_t i)const{return flat.data()+i*w;}
 uint64_t hash(const P*p)const{uint64_t h=0x9e3779b185ebca87ULL;for(int i=0;i<w;i++)h=mix(h^hashp(p[i]));return h;}
 void grow(){size_t n=slots.empty()?16:slots.size()*2;vector<uint32_t> t(n);for(size_t i=0;i<count();i++){size_t j=hash(at(i))&(n-1);while(t[j])j=(j+1)&(n-1);assert(i<UINT32_MAX);t[j]=i+1;}slots.swap(t);}
 bool insert(const P*p){assert(w);if(slots.empty()||count()*10>=slots.size()*7)grow();size_t j=hash(p)&(slots.size()-1);while(slots[j]){if(equal(p,p+w,at(slots[j]-1)))return false;j=(j+1)&(slots.size()-1);}assert(count()<UINT32_MAX);slots[j]=count()+1;flat.insert(flat.end(),p,p+w);return true;}
 void freeze(){vector<uint32_t>().swap(slots);flat.shrink_to_fit();}
};
struct Table{int w;array<Set,MAX+1> s;explicit Table(int width):w(width){for(auto& x:s)x.w=w;}size_t count()const{size_t n=0;for(auto&x:s)n+=x.count();return n;}void freeze(){for(auto&x:s)x.freeze();}};
using Tab=shared_ptr<Table>;
struct R{P a,b;bool operator==(const R&)const=default;};struct RH{size_t operator()(const R&r)const{return hashp(r.a)^mix(hashp(r.b));}};
struct Root{int n;R r;P total;};vector<Root> roots;array<int,MAX+2> off{};Tab rt;
void growroot(int rem,int lo,const P&a,const P&b,unordered_set<R,RH>&s){if(!rem){s.insert({a,shift(b)});return;}for(int i=lo;i<(int)roots.size()&&roots[i].n<=rem;i++){auto& r=roots[i];growroot(rem-r.n,i,mul(a,r.total),mul(b,r.r.a),s);}}
void buildroots(int mx){rt=make_shared<Table>(2);for(int n=1;n<=mx;n++){off[n]=roots.size();unordered_set<R,RH>s;growroot(n-1,0,one(),one(),s);vector<R> v(s.begin(),s.end());sort(v.begin(),v.end(),[](auto&a,auto&b){return a.a.c<b.a.c||(a.a.c==b.a.c&&a.b.c<b.b.c);});for(auto&r:v){roots.push_back({n,r,plusp(r.a,r.b)});P p[2]={r.a,r.b};rt->s[n].insert(p);}off[n+1]=roots.size();rt->s[n].freeze();cerr<<"root "<<n<<" "<<v.size()<<"\n";}}
// Path bit order (00,10,01,11): first endpoint is the low bit.
array<Tab,3> path;int N,rankk,loAlpha,hiAlpha,rmax;uint64_t generated=0,eligible=0,tested=0,fallback=0;bool dump=false;Set seen;
void buildpaths(int mx){for(auto& x:path)x=make_shared<Table>(4);P direct[4]={one(),one(),one(),P{}};path[0]->s[0].insert(direct);path[0]->s[0].freeze();for(int n=1;n<=mx;n++){for(int k=1;k<=min(n,rmax);k++)for(int i=off[k];i<off[k+1];i++){auto&r=roots[i].r;for(int cat=0;cat<=2;cat++){auto& t=path[cat]->s[n-k];for(size_t j=0;j<t.count();j++){auto m=t.at(j);P q[4];for(int a=0;a<2;a++){P v=mul(m[a],r.a);q[a]=plusp(v,mul(m[a+2],r.b));q[a+2]=v;}path[min(2,cat+1)]->s[n].insert(q);}}}for(int c=0;c<=2;c++)path[c]->s[n].freeze();cerr<<"path "<<n<<" "<<path[1]->s[n].count()<<" "<<path[2]->s[n].count()<<"\n";}}
// Combine loop diagonals or parallel paths by an exact pointwise-product DP.
// A nonloop group remembers whether its single allowable direct edge was used.
array<Tab,9> loopTables,edgeTables;
int minorder(int k){if(k<=0)return 1;int c=3;while(c*(c-1)/2<c+k-1)++c;return c;}
Tab loopgroup(int l){int cap=N-minorder(rankk-l);assert(l>=1&&l<=8);if(loopTables[l])return loopTables[l];Tab out=make_shared<Table>(2);if(l==1){for(int s=2;s<=cap;s++){auto&t=path[2]->s[s];for(size_t j=0;j<t.count();j++){auto m=t.at(j);P p[2]={m[0],m[3]};out->s[s].insert(p);}out->s[s].freeze();}}else{Tab prev=loopgroup(l-1);Tab one=loopgroup(1);for(int s=2*l;s<=cap;s++){for(int k=2;k<=s-2*(l-1);k++){auto&a=prev->s[s-k];auto&b=one->s[k];for(size_t i=0;i<a.count();i++)for(size_t j=0;j<b.count();j++){P p[2]={mul(a.at(i)[0],b.at(j)[0]),mul(a.at(i)[1],b.at(j)[1])};out->s[s].insert(p);}}out->s[s].freeze();}}loopTables[l]=out;return out;}
// All positive-size path choices, and exactly one size-zero direct edge.
array<array<Tab,2>,9> ep;
int edgeBuilt=0;
Tab edgegroup(int l){assert(l>=1&&l<=8);if(edgeTables[l])return edgeTables[l];for(int k=edgeBuilt+1;k<=l;k++){
 int cap=N-max(2,minorder(rankk-k));for(auto&t:ep[k])t=make_shared<Table>(4);
 if(k==1){for(int s=0;s<=cap;s++)for(int cat=0;cat<=2;cat++){auto&t=path[cat]->s[s];for(size_t j=0;j<t.count();j++)ep[1][s==0]->s[s].insert(t.at(j));}}
 else{for(int used=0;used<2;used++)for(int s=0;s<=cap;s++){auto&t=ep[k-1][used]->s[s];for(int h=0;h+s<=cap;h++){if(!h&&used)continue;for(int cat=0;cat<=2;cat++){auto&u=path[cat]->s[h];for(size_t i=0;i<t.count();i++)for(size_t j=0;j<u.count();j++){P p[4];for(int b=0;b<4;b++)p[b]=mul(t.at(i)[b],u.at(j)[b]);ep[k][used||!h]->s[s+h].insert(p);}}}}}
 for(auto&t:ep[k])t->freeze();
 // A complete parallel group can be replaced by one direct edge.  The
 // remaining connected simple graph then has cycle rank rankk-k+1.
 Tab out=make_shared<Table>(4);int fullcap=N-max(2,minorder(rankk-k+1));for(int s=k-1;s<=fullcap;s++){for(int u=0;u<2;u++){auto&t=ep[k][u]->s[s];for(size_t j=0;j<t.count();j++)out->s[s].insert(t.at(j));}out->s[s].freeze();}edgeTables[k]=out;
 if(k>1){for(auto&t:ep[k-1])t.reset();}edgeBuilt=k;
 }return edgeTables[l];}
// Integer Routh with positive row rescaling, stripping known stable factors.
U absw(W x){return x<0?U(-x):U(x);} U gcdw(U a,U b){while(b){U c=a%b;a=b;b=c;}return a;}
mpz_class big(W x){U u=absw(x);uint64_t limbs[2]={(uint64_t)u,(uint64_t)(u>>64)};mpz_class z;mpz_import(z.get_mpz_t(),2,-1,sizeof(uint64_t),0,0,limbs);if(x<0)z=-z;return z;}
bool routhBig(vector<mpz_class>a,vector<mpz_class>b,int left){++fallback;while(left--){if(b[0]<=0)return false;vector<mpz_class> c(a.size());mpz_class g=0;for(size_t j=0;j+1<a.size();j++){c[j]=b[0]*a[j+1]-a[0]*b[j+1];mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),c[j].get_mpz_t());}if(c[0]<=0)return false;assert(g>0);for(auto& x:c)x/=g;a=move(b);b=move(c);}return b[0]>0;}
bool stable(const P&p){array<I,MAX+1> q{};int d=p.d;for(int i=0;i<=d;i++)q[i]=p.c[i];while(d){I v=0;for(int i=0;i<=d;i++)v+=(i&1)?-q[i]:q[i];if(v)break;I top=q[d--];for(int i=1;i<=d;i++)q[i]-=q[i-1];assert(q[d]==top);}if(!d)return q[0]>0;int w=d/2+2;array<I,MAX+1>a{},b{};for(int j=0;2*j<=d;j++)a[j]=q[d-2*j];for(int j=0;2*j+1<=d;j++)b[j]=q[d-2*j-1];if(a[0]<=0||b[0]<=0)return false;for(int left=d-1;left>0;--left){array<W,MAX+1>c{};U g=0;for(int j=0;j+1<w;j++){c[j]=W(b[0])*a[j+1]-W(a[0])*b[j+1];g=gcdw(g,absw(c[j]));}if(c[0]<=0)return false;assert(g);bool fit=true;for(int j=0;j<w;j++){c[j]/=W(g);if(absw(c[j])>U(INT64_MAX))fit=false;}if(!fit){vector<mpz_class>x,y;for(int j=0;j<w;j++){x.push_back(big(b[j]));y.push_back(big(c[j]));}return routhBig(move(x),move(y),left-1);}a=b;for(int j=0;j<w;j++)b[j]=I(c[j]);}return true;}
void submit(const P&p){++generated;assert(p.c[0]==1&&p.c[1]==N&&p.c[2]==N*(N-1)/2-(N+rankk-1));if(p.d<loAlpha||p.d>hiAlpha)return;++eligible;if(!seen.insert(&p))return;++tested;if(dump){for(int i=0;i<=p.d;i++)cout<<p.c[i]<<",";cout<<"\n";}if(!stable(p)){cerr<<"FAIL ";for(int i=0;i<=p.d;i++)cerr<<p.c[i]<<",";cerr<<"\n";abort();}}
// All factors refer to disjoint underlying sites. A table keeps their union's
// exact possible conditional polynomials for every total vertex count.
struct F{unsigned scope;Tab t;int min;};
int compressed(unsigned bits,unsigned scope){int s=0,j=0;for(unsigned q=scope;q;q&=q-1,j++){int b=countr_zero(q);s|=((bits>>b)&1)<<j;}return s;}
int maxdeg(const P*p,int w){int d=0;for(int i=0;i<w;i++)d=max(d,int(p[i].d));return d;}
uint64_t leafComb=0;
void eliminate(vector<F> in,int v,int cap,bool final,const function<void(F)>&emit){unsigned sc=0;int mins=0;for(auto&f:in){sc|=f.scope;mins+=f.min;}unsigned os=sc^(1u<<v);int w=1<<popcount(sc),ow=w/2;assert(w<=256);vector<unsigned> assignments;for(unsigned b=sc;;b=(b-1)&sc){assignments.push_back(b);if(!b)break;}reverse(assignments.begin(),assignments.end());
 // The binary order of subsets is precisely compression into the sorted scope.
 for(int j=0;j<w;j++)assert(compressed(assignments[j],sc)==j);
 sort(in.begin(),in.end(),[](const F&a,const F&b){return a.t->count()>b.t->count();});
 vector<vector<int>> idx(in.size(),vector<int>(w));for(size_t i=0;i<in.size();i++)for(int j=0;j<w;j++)idx[i][j]=compressed(assignments[j],in[i].scope);
 vector<int> tail(in.size()+1);for(int i=int(in.size())-1;i>=0;i--)tail[i]=tail[i+1]+in[i].min;
 vector<array<P,256>> stack(in.size()+1);for(int j=0;j<w;j++)stack[0][j]=one();
 vector<pair<int,int>> pairidx;for(unsigned b=os;;b=(b-1)&os){pairidx.push_back({compressed(b,sc),compressed(b|(1u<<v),sc)});if(!b)break;}reverse(pairidx.begin(),pairidx.end());
 Tab out=make_shared<Table>(ow);array<P,128> result;size_t chunkCount=0;
 // A bounded chunk is a set of exact reachable states. Partitioning into
 // chunks only permits duplicate outputs between chunks; it cannot remove
 // an attainable state or change the vertex budgets of other factors.
 constexpr size_t chunkBytes=96ull<<20;
 auto flush=[&](){if(!chunkCount)return;out->freeze();emit({os,out,mins});out=make_shared<Table>(ow);chunkCount=0;};
 function<void(int,int)> rec=[&](int i,int size){if(i==(int)in.size()){
    ++leafComb;if(final&&size!=N)return;
    for(int j=0;j<ow;j++)result[j]=plusp(stack[i][pairidx[j].first],stack[i][pairidx[j].second]);
    if(size-maxdeg(result.data(),ow)>N-loAlpha)return;
    if(final){assert(ow==1);submit(result[0]);}else if(out->s[size].insert(result.data())){++chunkCount;if(chunkCount*ow*sizeof(P)>=chunkBytes)flush();}return;
  }
  auto&f=in[i];int mx=cap-size-tail[i+1];int mn=f.min;if(final&&i+1==(int)in.size())mn=mx;
  for(int s=mn;s<=mx;s++){if(s<0||s>MAX)continue;auto&t=f.t->s[s];for(size_t j=0;j<t.count();j++){const P*p=t.at(j);auto&cur=stack[i];auto&next=stack[i+1];for(int k=0;k<w;k++)next[k]=mul(cur[k],p[idx[i][k]]);if(size+s-maxdeg(next.data(),w)<=N-loAlpha)rec(i+1,size+s);}}
 };rec(0,0);if(!final)flush();}
// Canonical degree-ordered multigraph enumeration, loops count twice.
int V;array<array<int,8>,8> adj{};vector<int> deg,remd;uint64_t kernels=0;int wantMin=0,wantMax=1000000000;int currentKernel=0;
using Cells=vector<vector<int>>;
bool canonical(int row,const Cells&cells){if(row==V)return true;for(int u:cells.front()){
  if(adj[u][u]<adj[row][row])return false;
  if(adj[u][u]>adj[row][row])continue;
  Cells next;vector<int> values;for(auto&cell:cells){vector<pair<int,int>> v;for(int j:cell)if(j!=u)v.emplace_back(adj[u][j],j);sort(v.begin(),v.end());int prev=-1;for(auto [x,j]:v){if(x!=prev)next.emplace_back();next.back().push_back(j);prev=x;values.push_back(x);}}
  assert(values.size()==size_t(V-row-1));int cmp=0;for(int j=row+1;j<V&&!cmp;j++)if(values[j-row-1]!=adj[row][j])cmp=values[j-row-1]<adj[row][j]?-1:1;
  if(cmp<0)return false;
  if(!cmp&&!canonical(row+1,next))return false;
 }return true;}
bool iscanon(){Cells cells;for(int i=0;i<V;i++){if(!i||deg[i]!=deg[i-1])cells.emplace_back();cells.back().push_back(i);}return canonical(0,cells);}
bool connected(){unsigned s=1;for(int z=0;z<V;z++)for(int i=0;i<V;i++)if(s>>i&1)for(int j=0;j<V;j++)if(adj[i][j])s|=1u<<j;return s==((1u<<V)-1);}
void process(){if(!connected()||!iscanon())return;int minsize=V;for(int i=0;i<V;i++)for(int j=i;j<V;j++)if(adj[i][j])minsize+=i==j?2*adj[i][j]:adj[i][j]-1;if(minsize>N)return;++kernels;int kid=currentKernel++;if(kid<wantMin||kid>wantMax)return;
 cerr<<"kernel "<<kid<<" V="<<V<<" min="<<minsize<<" adj=";for(int i=0;i<V;i++)for(int j=i;j<V;j++)cerr<<adj[i][j]<<",";cerr<<"\n";
 vector<F> fs;for(int i=0;i<V;i++)fs.push_back({1u<<i,rt,1});for(int i=0;i<V;i++)for(int j=i;j<V;j++)if(adj[i][j]){int l=adj[i][j];fs.push_back({(1u<<i)|(1u<<j),i==j?loopgroup(l):edgegroup(l),i==j?2*l:l-1});}
 uint64_t old=tested;uint64_t chunks=0;
 function<void(vector<F>,unsigned)> run=[&](vector<F> fs,unsigned alive){int bv=-1,bw=1000;for(int v=0;v<V;v++)if(alive>>v&1){unsigned sc=0;for(auto&f:fs)if(f.scope>>v&1)sc|=f.scope;int w=popcount(sc);if(w<bw){bv=v;bw=w;}}
  vector<F> in,out;int outside=0;for(auto&f:fs){if(f.scope>>bv&1)in.push_back(f);else{out.push_back(f);outside+=f.min;}}assert(!in.empty());bool last=(alive==(1u<<bv));if(last)assert(out.empty());
  eliminate(move(in),bv,N-outside,last,[&](F res){assert(!last&&res.scope);++chunks;auto next=out;next.push_back(move(res));run(move(next),alive^(1u<<bv));});
 };run(move(fs),(1u<<V)-1);cerr<<"kernel "<<kid<<" PASS distinct_added="<<tested-old<<" cumulative="<<tested<<" chunks="<<chunks<<" combos="<<leafComb<<"\n";
}
void genrow(int i,int cost);
void rowentry(int i,int j,int left,int cost){if(cost>N-V)return;if(j==V){if(!left)genrow(i+1,cost);return;}int lower=0;if(j>i+1&&deg[j]==deg[j-1]){bool same=true;for(int k=0;k<i;k++)if(adj[k][j]!=adj[k][j-1]){same=false;break;}if(same)lower=adj[i][j-1];}for(int m=lower;m<=min(left,remd[j]);m++){adj[i][j]=adj[j][i]=m;remd[j]-=m;rowentry(i,j+1,left-m,cost+max(0,m-1));remd[j]+=m;}adj[i][j]=adj[j][i]=0;}
void genrow(int i,int cost){if(cost>N-V)return;if(i==V){process();return;}for(int l=0;l<=remd[i]/2;l++){adj[i][i]=l;rowentry(i,i+1,remd[i]-2*l,cost+2*l);}adj[i][i]=0;}
void degrees(int i,int left,int low){if(i==V){if(!left){remd=deg;genrow(0,0);}return;}for(int d=low;d*(V-i)<=left;d++){deg[i]=d;degrees(i+1,left-d,d);}}
int main(int argc,char**argv){assert(argc>=3);N=atoi(argv[1]);rankk=atoi(argv[2]);assert(4<=N&&N<=MAX&&2<=rankk&&rankk<=5&&N+rankk-1<=20);loAlpha=argc>3?atoi(argv[3]):9;hiAlpha=argc>4?atoi(argv[4]):N-6;assert(0<=loAlpha&&loAlpha<=hiAlpha&&hiAlpha<=N);if(argc>5)wantMin=atoi(argv[5]);if(argc>6)wantMax=atoi(argv[6]);if(argc>7)dump=atoi(argv[7]);seen.w=1;int c=3;while(c*(c-1)/2<c+rankk-1)++c;rmax=N-c+1;int cp=3;while(cp*(cp-1)/2<cp+rankk-2)++cp;buildroots(rmax);buildpaths(N-cp);vector<Root>().swap(roots);for(V=1;V<=min(N,2*(rankk-1));V++){deg.assign(V,0);degrees(0,2*(V+rankk-1),3);}cout<<"RESULT n="<<N<<" rank="<<rankk<<" kernels="<<kernels<<" selected="<<max(0,min(currentKernel-1,wantMax)-wantMin+1)<<" generated="<<generated<<" eligible="<<eligible<<" distinct="<<tested<<" fallback="<<fallback<<" combos="<<leafComb<<" PASS\n";}
