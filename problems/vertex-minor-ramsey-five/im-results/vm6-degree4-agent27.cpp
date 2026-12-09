// Order-19 E6-free graphs cannot have local minimum degree four,
// conditional on the seven-class order-14 E5-free classification.
// g++ -O3 -std=c++17 vm6-degree4-agent27.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
using U=uint32_t;using W=uint64_t;
constexpr int h=14,N=1<<h,L=N/64,k=4,n=19,KM=1<<k,NB=1<<(k*(k-1)/2-1);
using Basis=array<U,n>;using Graph=array<U,n>;using Bits=array<W,L>;using Tuple=array<U,k>;using Lin=array<U,h>;
const vector<string> graphs={"M_Chb}}~w?O@OMoN_","MAgrCnM?B_saRuu~?","MAgrCnM?B_gqzScm?","MKCiSK?oHp\\tN^u}?","MKCiSK?oHTEs}[t]_","MGaPqw?gIHZM{zJ~?","M@UeF{?KITKsc~b|_"};
Graph A{};vector<Bits> bad(N);set<Basis>spaces;vector<pair<U,int>> low;set<Tuple> tuples;
int wt(U x){return __builtin_popcount(x);}int par(U x){return __builtin_parity(x);}
U reduce(const Basis&b,U x){while(x){int i=31-__builtin_clz(x);if(b[i])x^=b[i];else return x;}return 0;}
int insert(Basis&b,U x){x=reduce(b,x);if(!x)return 0;b[31-__builtin_clz(x)]=x;return 1;}
Basis canon(Basis b){for(int i=0;i<n;i++)if(b[i])for(int j=i+1;j<n;j++)if(b[j]>>i&1)b[j]^=b[i];return b;}
void visit(int i,int rank,Basis b){if(rank>10)return;if(i==h){assert(rank==10);spaces.insert(canon(b));return;}for(U x:{1u<<i,A[i],A[i]^(1u<<i)}){auto c=b;int d=insert(c,x);visit(i+1,rank+d,c);}}
void join(Graph&g,int i,int j){g[i]|=1u<<j;g[j]|=1u<<i;}
void parse(string g){A.fill(0);assert(g[0]-63==h);int b=0;for(int j=1;j<h;j++)for(int i=0;i<j;i++,b++)if((g[1+b/6]-63)>>(5-b%6)&1)join(A,i,j);}
inline bool edge(int a,int b){return !(bad[a][b/64]>>(b%64)&1);}
array<U,N> ax{};
void init(){spaces.clear();for(auto&b:bad)b.fill(0);visit(0,0,{});for(auto&b:spaces){vector<U>s{0};for(U x:b)if(x){int t=s.size();for(int i=0;i<t;i++)s.push_back(s[i]^x);}Bits mask{};for(U x:s)mask[x/64]|=1ULL<<(x%64);for(U x:s)for(int j=0;j<L;j++)bad[x][j]|=mask[j];}for(int x=0;x<N;x++)assert(!edge(x,x));low.clear();for(U x=1;x<N;x++){ax[x]=ax[x&(x-1)]^A[__builtin_ctz(x)];int w=wt(x|ax[x]);if(w<k+1)low.push_back({x,w});}}
long long nodes,cliques;
void expand(vector<int>cand,vector<int>&cur){++nodes;vector<int>order,colors;int color=0;while(!cand.empty()){++color;vector<int>rest,cls;for(int v:cand){bool ok=true;for(int w:cls)if(edge(v,w)){ok=false;break;}if(ok){cls.push_back(v);order.push_back(v);colors.push_back(color);}else rest.push_back(v);}cand.swap(rest);}for(int i=(int)order.size()-1;i>=0;i--){if(cur.size()+colors[i]<k)return;int v=order[i];bool ok=true;for(size_t a=0;a<cur.size();a++)for(size_t b=a+1;b<cur.size();b++)if(!edge(cur[a]^cur[b],cur[a]^v))ok=false;if(!ok)continue;cur.push_back(v);if(cur.size()==k){cliques++;for(auto[x,w]:low){int c=0;for(int a:cur)c+=par(a&x);if(c<k+1-w||c>w){ok=false;break;}}if(ok){Tuple t{};copy(cur.begin(),cur.end(),t.begin());sort(t.begin(),t.end());assert(tuples.insert(t).second);}}else{vector<int>next;for(int j=0;j<i;j++)if(edge(v,order[j]))next.push_back(order[j]);if(!next.empty())expand(move(next),cur);}cur.pop_back();}}
// Boards modulo LC at the marked vertex: fix edge 01 absent.
array<array<U,KM>,NB> br{};
void init_boards(){for(int b=0;b<NB;b++){array<U,k>B{};int p=-1;for(int j=1;j<k;j++)for(int i=0;i<j;i++,p++){if(p>=0&&(b>>p&1)){B[i]|=1u<<j;B[j]|=1u<<i;}}for(U t=1;t<KM;t++)br[b][t]=br[b][t&(t-1)]^B[__builtin_ctz(t)];}}
vector<int> distance_boards(const Tuple&a){array<U,KM> at{};array<U,N> p{};for(U x=0;x<N;x++)for(int j=0;j<k;j++)p[x]|=U(par(a[j]&x))<<j;for(U t=1;t<KM;t++)at[t]=at[t&(t-1)]^a[__builtin_ctz(t)];array<U,KM> allowed{};for(U t=1;t<KM;t++){U outside=(KM-1)^t;int s=wt(t),o=s%2,l=k-s;U bits=0;for(U z=outside;;z=(z-1)&outside){bits|=1u<<z;if(!z)break;}for(U x=0;x<N&&bits;x++){int w=wt(x|(ax[x]^at[t]));int r=k+1-s-o-w,upper=l-r+1-o;if(r<=0&&upper>=l)continue;for(U z=outside;;z=(z-1)&outside){if(bits>>z&1){int c=wt((z^p[x])&outside);if(c<r||c>upper)bits&=~(1u<<z);}if(!z)break;}}allowed[t]=bits;if(!bits)return {};}
vector<int>ans;for(int b=0;b<NB;b++){bool ok=true;for(U t=1;t<KM;t++)if(!(allowed[t]>>((br[b][t])&((KM-1)^t))&1)){ok=false;break;}if(ok)ans.push_back(b);}return ans;}
// Three explicit coordinate/symbol automorphisms of the seventh core.
// Symbols 1,2,3 encode (1,0),(0,1),(1,1), respectively.
const array<array<int,h>,3> perms={{{0,1,5,6,11,12,2,10,3,13,4,9,8,7},{0,3,2,5,6,12,11,4,7,8,13,1,10,9},{1,0,4,9,2,10,11,12,13,3,5,6,7,8}}};
const array<array<string,h>,3> syms={{{"123","123","321","132","321","213","123","312","231","213","312","312","213","312"},{"321","123","321","132","231","312","132","321","132","123","213","213","231","231"},{"321","321","123","231","123","132","321","123","321","312","132","321","123","321"}}};
U linapply(const Lin&t,U x){U z=0;for(U s=x;s;s&=s-1)z^=t[__builtin_ctz(s)];return z;}
Lin verify_sym(int j){auto perm=perms[j];auto sym=syms[j];auto pp=perm;sort(pp.begin(),pp.end());for(int i=0;i<h;i++){assert(pp[i]==i);auto s=sym[i];sort(s.begin(),s.end());assert(s=="123");}for(int i=0;i<h;i++){U x=1u<<i,z=A[i],xx=0,zz=0;for(int l=0;l<h;l++){int s=((x>>l)&1)+2*((z>>l)&1);int t=s?sym[l][s-1]-'0':0;if(t&1)xx|=1u<<perm[l];if(t&2)zz|=1u<<perm[l];}assert(ax[xx]==zz);}Lin tr{};for(int i=0;i<h;i++){int s=sym[i][1]-'0',l=perm[i];tr[i]=((s&1)?A[l]:0)^((s&2)?(1u<<l):0);}Basis b{};int rank=0;for(U z:tr)rank+=insert(b,z);assert(rank==h);return tr;}
vector<Tuple> orbit_reps(int id){vector<Lin>gen;if(id==6)for(int j=0;j<3;j++)gen.push_back(verify_sym(j));set<Tuple>seen;vector<Tuple>reps;for(auto rep:tuples)if(seen.insert(rep).second){reps.push_back(rep);vector<Tuple>q{rep};for(size_t i=0;i<q.size();i++){Tuple base=q[i];for(auto&t:gen){Tuple p=base;for(U&x:p)x=linapply(t,x);sort(p.begin(),p.end());assert(tuples.count(p));if(seen.insert(p).second)q.push_back(p);}for(U z:base){Tuple p{};int j=0;p[j++]=z;for(U x:base)if(x!=z)p[j++]=x^z;sort(p.begin(),p.end());assert(tuples.count(p));if(seen.insert(p).second)q.push_back(p);}}}assert(seen==tuples);return reps;}
// Positive product-line rank certificates; greedy dependent rows preserve feasibility.
bool decide(const Graph&g,int rank,U todo,Basis b,array<U,n>&witness){if(rank>n-6)return false;if(!todo)return true;int v=-1;array<U,3> rows{};for(U s=todo;s;s&=s-1){int i=__builtin_ctz(s);array<U,3> opts{1u<<i,g[i],(1u<<i)^g[i]};for(U z:opts)if(!reduce(b,z)){witness[i]=z;return decide(g,rank,todo^(1u<<i),b,witness);}if(v<0){v=i;rows=opts;}}if(rank==n-6)return false;for(U z:rows){Basis c=b;assert(insert(c,z)==1);witness[v]=z;if(decide(g,rank+1,todo^(1u<<v),c,witness))return true;}return false;}
void verify_board(const Tuple&a,int b){Graph q=A;for(int i=0;i<k;i++){join(q,h+i,n-1);for(int j=0;j<h;j++)if(a[i]>>j&1)join(q,j,h+i);for(int j=0;j<i;j++)if(br[b][1u<<i]>>j&1)join(q,h+i,h+j);}array<U,n>witness{};assert(decide(q,0,(1u<<n)-1,{},witness));Basis B{};int rank=0;for(int i=0;i<n;i++){assert(witness[i]==(1u<<i)||witness[i]==q[i]||witness[i]==(q[i]^(1u<<i)));rank+=insert(B,witness[i]);}assert(rank<=n-6);}
int main(){init_boards();const array<int,7>es={10125,1863,2156,2103,2184,1974,1911};for(int id=0;id<7;id++){parse(graphs[id]);init();assert(spaces.size()==es[id]);vector<pair<int,int>>ds;for(int a=0;a<N;a++){int d=0;for(W b:bad[a])d+=64-__builtin_popcountll(b);ds.push_back({d,a});}sort(ds.begin(),ds.end(),greater<>());vector<int>cand,cur;for(auto[d,a]:ds)cand.push_back(a);nodes=cliques=0;tuples.clear();expand(move(cand),cur);auto reps=orbit_reps(id);long long nb=0;for(auto&a:reps)for(int b:distance_boards(a)){++nb;verify_board(a,b);}cout<<"core "<<id+1<<" spaces="<<spaces.size()<<" tuples="<<tuples.size()<<" orbits="<<reps.size()<<" boards="<<nb<<" all E6"<<endl;}}
