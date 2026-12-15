// Exact compression of the known 21-row separator: retain exactly 15 rows.
// Independent partition-refinement search; no heuristic truncation.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;using U=__uint128_t;
constexpr int N=102,V=204;
struct B {uint64_t w[4]={};
 void set(int i){w[i>>6]|=1ull<<(i&63);} void clear(int i){w[i>>6]&=~(1ull<<(i&63));}
 bool any()const{return w[0]||w[1]||w[2]||w[3];}
 int count()const{int s=0;for(auto a:w)s+=__builtin_popcountll(a);return s;}
 int pop(){for(int j=0;j<4;j++)if(w[j]){int i=__builtin_ctzll(w[j]);w[j]&=w[j]-1;return 64*j+i;}return -1;}
 B operator&(B b)const{B c;for(int j=0;j<4;j++)c.w[j]=w[j]&b.w[j];return c;}
 B operator|(B b)const{B c;for(int j=0;j<4;j++)c.w[j]=w[j]|b.w[j];return c;}
};
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int pop(U&x){uint64_t a=x;int i=a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));x&=x-1;return i;}
U bit(int i){return U(1)<<i;}
int A[10]={0,1,4,43,54,71,74,85,98,100},C[10]={0,2,10,22,34,40,47,55,66,89};
int D[21]={201,134,151,20,199,98,64,130,10,77,203,171,39,86,57,76,31,72,106,172,125};
U row[V];B outside,sep[N][N];bool old[V];uint32_t sig[N];
int f[11][103];uint64_t roots=0,nodes[11]={},prune[7]={};vector<int> chosen;int witness_mask=-1;
void init(){for(int r=0;r<V;r++)for(int x:r<102?A:C)row[r]|=bit((r+x)%102);
 for(int j=0;j<21;j++){assert(!old[D[j]]);old[D[j]]=true;U a=row[D[j]];while(a)sig[pop(a)]|=1u<<j;}
 for(int r=0;r<V;r++)if(!old[r]){outside.set(r);for(int i=0;i<N;i++)for(int j=0;j<i;j++)if(bool(row[r]&bit(i))!=bool(row[r]&bit(j)))sep[i][j].set(r),sep[j][i].set(r);}
 for(int i=0;i<N;i++)for(int j=0;j<i;j++)assert(sig[i]!=sig[j]);
 for(int k=0;k<=10;k++){vector<int>w;for(int i=0;i<(1<<k);i++)w.push_back(__builtin_popcount((unsigned)i));sort(w.begin(),w.end());for(int m=1;m<=102;m++)f[k][m]=m>(int)w.size()?1000000:f[k][m-1]+w[m-1];}
}
struct G {array<U,N> a;int n=0;void add(U x){if(pc(x)>1)a[n++]=x;}};
G split(const G&g,int r){G h;for(int i=0;i<g.n;i++){h.add(g.a[i]&row[r]);h.add(g.a[i]&~row[r]);}return h;}
bool finish_one(const G&g,B a){for(int i=0;i<g.n;i++){U x=g.a[i];if(pc(x)!=2)return false;int u=pop(x),v=pop(x);a=a&sep[u][v];if(!a.any())return false;}if(!a.any())return false;chosen.push_back(a.pop());return true;}
// All unseparated point pairs, least-support pivot. A disjoint-support packing
// gives a valid lower bound, even though greedily constructed.
bool pivot(const G&g,B a,int k,B&best){vector<pair<int,B>> ss;int mn=V+1;for(int i=0;i<g.n;i++){U x=g.a[i];while(x){int u=pop(x);U y=x;while(y){int v=pop(y);B b=a&sep[u][v];int c=b.count();if(!c)return false;if(c<mn){mn=c;best=b;}ss.emplace_back(c,b);}}}
 sort(ss.begin(),ss.end(),[](auto const&x,auto const&y){return x.first<y.first;});B used;int count=0;for(auto [c,b]:ss)if(!(used&b).any()){used=used|b;if(++count>k)return false;}return true;}
bool solve(const G&g,B allowed,int k){++nodes[k];if(!g.n)return true;if(!k)return false;if(allowed.count()<k)return false;
 int size[N],need=0;for(int i=0;i<g.n;i++){size[i]=pc(g.a[i]);if(size[i]>(1<<k)){++prune[0];return false;}need+=f[k][size[i]];}if(need>10*k){++prune[1];return false;}
 if(k==1)return finish_one(g,allowed);
 // Filter any row whose first split leaves too-large a class. A final separator
 // with k rows permits this condition for every one of those rows as first.
 B usable;array<int,V>score{},after{};int top[10]={};B it=allowed;
 while(it.any()){int r=it.pop(),s=0,need2=0;bool ok=true;for(int i=0;i<g.n;i++){int x=pc(g.a[i]&row[r]);int y=size[i]-x;if(max(x,y)>(1<<(k-1))){ok=false;break;}s+=min(x,y);need2+=f[k-1][x]+f[k-1][y];}if(!ok||need2>10*(k-1))continue;usable.set(r);score[r]=s;after[r]=need2;for(int j=0;j<k&&s;j++)if(s>top[j])swap(s,top[j]);}
 if(usable.count()<k){++prune[2];return false;}int sum=0;for(int j=0;j<k;j++)sum+=top[j];if(sum<need){++prune[3];return false;}
 // Refinement cannot increase any future row's minority score.
 bool changed=true;while(changed){changed=false;int top2[10]={};B it2=usable;while(it2.any()){int v=it2.pop(),s=score[v];for(int j=0;j<k&&s;j++)if(s>top2[j])swap(s,top2[j]);}int sm=0;for(int j=0;j<k-1;j++)sm+=top2[j];if(sm+top2[k-1]<need){++prune[3];return false;}it2=usable;while(it2.any()){int v=it2.pop(),cap=sm-max(0,score[v]-top2[k-1]);if(after[v]>cap||score[v]+cap<need){usable.clear(v);changed=true;++prune[5];}}if(usable.count()<k){++prune[2];return false;}}
 B p;if(!pivot(g,usable,k,p)){++prune[4];return false;}
 vector<pair<int,int>> branches;while(p.any()){int r=p.pop();branches.emplace_back(-score[r],r);}sort(branches.begin(),branches.end());
 for(auto [s,r]:branches){usable.clear(r);chosen.push_back(r);G h=split(g,r);if(solve(h,usable,k-1))return true;chosen.pop_back();}return false;}
// 'solve' allows padding by unused outside rows. A partial solution is enough
// because separation is monotone. The count<k check is safe for exact-k search
// (all exact-k completions have k distinct remaining permitted rows).
bool root(int mask,int k){++roots;map<uint32_t,U> groups;for(int i=0;i<N;i++)groups[sig[i]&~(uint32_t)mask]|=bit(i);G g;for(auto [s,x]:groups)g.add(x);chosen.clear();if(!solve(g,outside,k-1))return false;
 vector<int> sol;for(int i=0;i<21;i++)if(!(mask&(1<<i)))sol.push_back(D[i]);for(int r:chosen)sol.push_back(r);for(int r=0;r<V&&sol.size()<20;r++)if(!old[r]&&find(sol.begin(),sol.end(),r)==sol.end())sol.push_back(r);
 assert(sol.size()==20);for(int i=0;i<N;i++)for(int j=0;j<i;j++){bool ok=false;for(int r:sol)ok|=bool(row[r]&bit(i))!=bool(row[r]&bit(j));assert(ok);}cout<<"WITNESS";for(int r:sol)cout<<' '<<r;cout<<"\n";witness_mask=mask;return true;}
uint64_t ordinal=0;bool rec(int start,int left,int mask,int k,int shard,int shards){if(!left){uint64_t i=ordinal++;if(i%shards==shard)return root(mask,k);return false;}for(int i=start;i<=21-left;i++)if(rec(i+1,left-1,mask|(1<<i),k,shard,shards))return true;return false;}
int main(int argc,char**argv){if(argc!=4)return 2;int k=atoi(argv[1]),shard=atoi(argv[2]),shards=atoi(argv[3]);if(k<1||k>11||shards<1||shard<0||shard>=shards)return 2;init();bool found=rec(0,k,0,k,shard,shards);cout<<"END k="<<k<<" shard="<<shard<<" shards="<<shards<<" roots="<<roots<<" ordinal="<<ordinal<<" found="<<found<<" mask="<<witness_mask<<" nodes=";for(auto x:nodes)cout<<x<<',';cout<<" prunes=";for(auto x:prune)cout<<x<<',';cout<<'\n';return found?0:1;}
