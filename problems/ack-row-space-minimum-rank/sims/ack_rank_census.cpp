#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using ll=long long; using u32=uint32_t; using mask_t=uint32_t;
const int N=30; const ll P=2147483647;
inline ll add(ll a,ll b){ll x=a+b;return x>=P?x-P:x;}
inline ll sub(ll a,ll b){ll x=a-b;return x<0?x+P:x;}
inline ll mul(ll a,ll b){return a*b%P;}
ll power(ll x,ll a){ll y=1;while(a){if(a&1)y=mul(x,y);x=mul(x,x);a>>=1;}return y;}
using Vec=array<ll,N>; using Mat=array<Vec,N>;
bool inv(int n, const Mat& a,Mat& b){Mat c=a; for(int i=0;i<n;i++)for(int j=0;j<n;j++)b[i][j]=(i==j);for(int i=0;i<n;i++){int j=i;while(j<n&&!c[j][i])++j;if(j==n)return 0;swap(c[j],c[i]);swap(b[j],b[i]);ll v=power(c[i][i],P-2);for(int k=0;k<n;k++){c[i][k]=mul(c[i][k],v);b[i][k]=mul(b[i][k],v);}for(j=0;j<n;j++)if(j!=i&&c[j][i]){v=c[j][i];for(int k=0;k<n;k++){c[j][k]=sub(c[j][k],mul(v,c[i][k]));b[j][k]=sub(b[j][k],mul(v,b[i][k]));}}}return 1;}
struct Search{
int n; Mat a,b;vector<mask_t> rows,extra;Vec y{};vector<ll> q;vector<ll> sums;
Search(int n_):n(n_),q(size_t(1)<<n),sums(size_t(1)<<n){}
void rowspace(){rows.clear();for(int i=0;i<n;i++){mask_t m=0;for(int j=0;j<n;j++)if(a[i][j])m|=1u<<j;rows.push_back(m);}}
void quadratics(){q[0]=0; // incremental by adding highest bit
for(int i=0;i<n;i++){mask_t t=1u<<i; ll d=b[i][i];sums[0]=0;q[t]=d;for(mask_t j=1;j<t;j++){auto l=j&-j;int k=__builtin_ctz(l);sums[j]=add(sums[j^l],add(b[i][k],b[i][k]));q[j+t]=add(add(q[j],d),sums[j]);}}
extra.clear();for(mask_t m=1;m<(1u<<n);m++)if(q[m]==0&&find(rows.begin(),rows.end(),m)==rows.end())extra.push_back(m);}
void coeff(mask_t m){y.fill(0);while(m){int i=__builtin_ctz(m);m&=m-1;for(int j=0;j<n;j++)y[j]=add(y[j],b[i][j]);}}
void get_sums(){sums[0]=0;for(mask_t m=1;m<(1u<<n);m++){int i=__builtin_ctz(m);sums[m]=add(sums[m&(m-1)],y[i]);}}
ll prod(mask_t m){ll r=0;while(m){int i=__builtin_ctz(m);m&=m-1;r=add(r,y[i]);}return r;}
// All possible binary row-space vectors of extension, with B^T H^-1 x binary.
void print(const vector<mask_t>& sel) { cerr<<"BASIS_ROWS "; for(auto m:rows)cerr<<m<<" ";cerr<<"\nSELECTED ";for(auto m:sel)cerr<<m<<" ";cerr<<"\n";}
};
#include <bit>
#include <fstream>
#include <thread>
#include <atomic>
#include <mutex>
using ull=unsigned long long;using BS=vector<ull>;
struct Instance{
 Search &s; vector<mask_t> I,A; vector<BS> block,allowed,keep; int ni,na,wi,wa; long long nodes=0;vector<int> select,sol;int universal=0;
 Instance(Search& s_):s(s_){I=s.extra;for(mask_t m=1;m<(1u<<s.n);m++)if(s.q[m]!=0)A.push_back(m);ni=I.size();na=A.size();wi=(ni+63)/64;wa=(na+63)/64;block.assign(na,BS(wi));allowed.assign(ni,BS(wi));keep.assign(ni,BS(wa));for(int i=0;i<ni;i++){s.coeff(I[i]);s.get_sums();for(int j=0;j<ni;j++)if(i!=j && s.sums[I[j]]<=1)allowed[i][j/64]|=1ull<<(j%64);for(int j=0;j<na;j++){if(s.sums[A[j]]<=1)keep[i][j/64]|=1ull<<(j%64);else block[j][i/64]|=1ull<<(i%64);}}for(auto& b:block){bool any=false;for(auto v:b)any|=v!=0;if(!any)universal++;}}
 BS full(int n){BS b((n+63)/64,~0ull);if(n%64)b.back()=(1ull<<(n%64))-1;return b;}
 BS inter(const BS&a,const BS&b){BS c(a.size());for(size_t i=0;i<a.size();i++)c[i]=a[i]&b[i];return c;}
 int intercount(const BS&a,const BS&b,int stop=1000000000){int r=0;for(size_t i=0;i<a.size();i++){r+=__builtin_popcountll(a[i]&b[i]);if(r>=stop)return r;}return r;}
 vector<int> ids(const BS&b){vector<int> o;for(int i=0;i<(int)b.size();i++){auto v=b[i];while(v){auto j=__builtin_ctzll(v);v&=v-1;o.push_back(i*64+j);}}return o;}
 bool dfs(BS avail, BS remaining,int remcount){++nodes;if(!remcount){sol=select;return true;}int minb=ni+1,chosen=-1;for(int j:ids(remaining)){int c=intercount(avail,block[j],minb);if(c<minb){if(c==0)return false;minb=c;chosen=j;if(c==1)break;}}
 auto candidates=ids(inter(avail,block[chosen])); vector<pair<int,int>> choices;for(int i:candidates){int left=intercount(remaining,keep[i]);choices.emplace_back(left,i);}sort(choices.begin(),choices.end());for(auto [left,i]:choices){select.push_back(i);if(dfs(inter(avail,allowed[i]),inter(remaining,keep[i]),left))return true;select.pop_back();avail[i/64]&=~(1ull<<(i%64));}return false;}
 bool solve(){if(universal)return false;return dfs(full(ni),full(na),na);}
};
// Simple canonical augmentation, using invariant equitable partitions and
// individualization/refinement. Identical-neighborhood-outside-pair vertices
// are interchangeable (their transposition is an actual automorphism).
const int GMAX=11;
struct Graph{int n=0;array<unsigned,GMAX> adj{};};
Graph decode(int n,ull key){Graph g;g.n=n;int k=0;for(int i=1;i<n;i++)for(int j=0;j<i;j++,k++)if((key>>k)&1){g.adj[i]|=1u<<j;g.adj[j]|=1u<<i;}return g;}
using Colors=array<int,GMAX>;
int refine(const Graph&g,Colors& c,int nc){for(;;){array<array<int,GMAX+1>,GMAX> sig{};array<int,GMAX> order{};for(int i=0;i<g.n;i++){order[i]=i;sig[i][0]=c[i];auto m=g.adj[i];while(m){int j=__builtin_ctz(m);m&=m-1;sig[i][1+c[j]]++;}}sort(order.begin(),order.begin()+g.n,[&](int i,int j){return sig[i]<sig[j];});Colors d{};int nn=0;for(int k=0;k<g.n;k++){if(k&&sig[order[k]]!=sig[order[k-1]])nn++;d[order[k]]=nn;}nn++;c=d;if(nn==nc)return nc;nc=nn;}}
ull canon_rec(const Graph&g,Colors c,int nc){nc=refine(g,c,nc);if(nc==g.n){array<int,GMAX> v{};for(int i=0;i<g.n;i++)v[c[i]]=i;ull key=0;int k=0;for(int i=1;i<g.n;i++)for(int j=0;j<i;j++,k++)if(g.adj[v[i]]&(1u<<v[j]))key|=1ull<<k;return key;}
 array<unsigned,GMAX> cells{};for(int i=0;i<g.n;i++)cells[c[i]]|=1u<<i;int choice=-1,sz=g.n+1;for(int j=0;j<nc;j++){int s=__builtin_popcount(cells[j]);if(s>1&&s<sz){choice=j;sz=s;}}ull best=~0ull;unsigned seen=0;for(auto m=cells[choice];m;m&=m-1){int i=__builtin_ctz(m);bool twin=false;for(unsigned q=seen;q;q&=q-1){int j=__builtin_ctz(q);if(((g.adj[i]^g.adj[j])&~((1u<<i)|(1u<<j)))==0){twin=true;break;}}if(twin)continue;seen|=1u<<i;Colors d=c;d[i]=nc;best=min(best,canon_rec(g,d,nc+1));}return best;}
ull canon(const Graph&g){return canon_rec(g,Colors{},1);}
struct Stat{ull invertible=0,universal=0,nodes=0,worst=0;bool bad=false;};
Stat census(const vector<ull>& graphs,int n,int jobs){atomic<size_t> cursor{0};vector<Stat> stats(jobs);vector<thread> threads;mutex out;atomic<bool> bad{false};for(int ti=0;ti<jobs;ti++)threads.emplace_back([&,ti]{auto& st=stats[ti];Search s(n);for(;;){size_t i=cursor.fetch_add(1);if(i>=graphs.size()||bad)break;auto g=decode(n,graphs[i]);for(int a=0;a<n;a++)for(int b=0;b<n;b++)s.a[a][b]=(g.adj[a]>>b)&1;if(!inv(n,s.a,s.b))continue;st.invertible++;s.rowspace();s.quadratics();Instance inst(s);if(inst.solve()){lock_guard<mutex> lock(out);cerr<<"ANISOTROPIC-FREE BASIS rank="<<n<<" key="<<graphs[i]<<"\n";vector<mask_t> sel;for(int j:inst.sol)sel.push_back(inst.I[j]);s.print(sel);bad=true;st.bad=true;break;}st.universal+=inst.universal>0;st.nodes+=inst.nodes;st.worst=max(st.worst,(ull)inst.nodes);}});for(auto& t:threads)t.join();Stat a;for(auto s:stats){a.invertible+=s.invertible;a.universal+=s.universal;a.nodes+=s.nodes;a.worst=max(a.worst,s.worst);a.bad|=s.bad;}return a;}

Graph remove_vertex(const Graph& g,int v){Graph h;h.n=g.n-1;for(int i=0;i<g.n;i++)if(i!=v)for(int j=0;j<i;j++)if(j!=v&&(g.adj[i]&(1u<<j))){int a=i-(i>v),b=j-(j>v);h.adj[a]|=1u<<b;h.adj[b]|=1u<<a;}return h;}
// Canonical-parent augmentation: new vertex must have minimum degree.
// Among min-degree vertices of the canonical graph, remove the first.
vector<ull> children(ull key,int n){Graph base=decode(n-1,key);base.n=n;int minold=n;for(int i=0;i<n-1;i++)minold=min(minold,__builtin_popcount(base.adj[i]));unordered_set<ull> possible;for(unsigned m=0;m<(1u<<(n-1));m++){int d=__builtin_popcount(m);if(d>minold+1)continue;bool good=true;int mincount=1;for(int i=0;i<n-1;i++){int di=__builtin_popcount(base.adj[i])+((m>>i)&1);if(di<d){good=false;break;}if(di==d)mincount++;}if(!good)continue;Graph g=base;g.adj[n-1]=m;for(auto x=m;x;x&=x-1)g.adj[__builtin_ctz(x)]|=1u<<(n-1);ull k=canon(g);if(possible.count(k))continue;if(mincount>1){Graph h=decode(n,k);int v=0;while(__builtin_popcount(h.adj[v])!=d)v++;if(canon(remove_vertex(h,v))!=key)continue;}possible.insert(k);}return vector<ull>(possible.begin(),possible.end());}
vector<ull> extend(const vector<ull>& old,int n,int jobs,size_t first,size_t last){atomic<size_t> cursor{first};vector<vector<ull>> lists(jobs);vector<thread> threads;for(int ti=0;ti<jobs;ti++)threads.emplace_back([&,ti]{auto& keys=lists[ti];for(;;){size_t i=cursor.fetch_add(1);if(i>=last)break;auto xs=children(old[i],n);keys.insert(keys.end(),xs.begin(),xs.end());}});for(auto& t:threads)t.join();vector<ull> out;for(auto& s:lists)out.insert(out.end(),s.begin(),s.end());sort(out.begin(),out.end());assert(adjacent_find(out.begin(),out.end())==out.end());return out;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):9,jobs=argc>2?atoi(argv[2]):2;assert(maxn>=2&&maxn<=10&&jobs>=1);vector<ull> graphs{0};auto t0=chrono::steady_clock::now();int firstn=2;size_t first=0,last=0;if(argc>5){firstn=maxn;ifstream f(argv[3]);ull k;graphs.clear();while(f>>k)graphs.push_back(k);first=stoull(argv[4]);last=stoull(argv[5]);assert(first<last&&last<=graphs.size());}for(int n=firstn;n<=maxn;n++){size_t lo=argc>5?first:0,hi=argc>5?last:graphs.size();graphs=extend(graphs,n,jobs,lo,hi);auto t1=chrono::steady_clock::now();cerr<<"GENERATED "<<n<<" "<<graphs.size()<<" seconds "<<chrono::duration<double>(t1-t0).count()<<"\n";if((argc==4&&n==maxn)||argc>6){ofstream f(argc==4?argv[3]:argv[6]);for(auto g:graphs)f<<g<<"\n";}Stat s=census(graphs,n,jobs);cout<<"RANK "<<n<<" PARENTS "<<lo<<" "<<hi<<" GRAPHS "<<graphs.size()<<" INVERTIBLE "<<s.invertible<<" UNIVERSAL "<<s.universal<<" DFS_NODES "<<s.nodes<<" MAX_DFS "<<s.worst<<" "<<(s.bad?"FAIL":"PASS")<<endl;if(s.bad)return 1;cerr<<"FINISHED "<<n<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";}return 0;}
