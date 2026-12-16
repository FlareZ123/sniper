// Exact partition-refinement certificates for nine vertices and four colors.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <unordered_map>
#include <vector>
#include <random>
#include <chrono>
#include <set>
using namespace std;
constexpr int N=9,K=4,NB=21147,FACT=24,CHOICES=262144;
struct Flow{
 struct Edge {int to,res,rev,cap;}; vector<vector<Edge>> g;vector<int>lev,it;
 Flow(int n):g(n),lev(n),it(n){}
 void add(int u,int v,int cap){g[u].push_back({v,cap,(int)g[v].size(),cap});g[v].push_back({u,0,(int)g[u].size()-1,0});}
 bool bfs(int s,int t){fill(lev.begin(),lev.end(),-1);vector<int>q={s};lev[s]=0;for(size_t i=0;i<q.size();i++){int u=q[i];for(auto&e:g[u])if(e.res&&lev[e.to]<0){lev[e.to]=lev[u]+1;q.push_back(e.to);}}return lev[t]>=0;}
 int dfs(int u,int t,int z){if(u==t)return z;for(int &i=it[u];i<(int)g[u].size();i++){auto&e=g[u][i];if(e.res&&lev[e.to]==lev[u]+1){int x=dfs(e.to,t,min(z,e.res));if(x){e.res-=x;g[e.to][e.rev].res+=x;return x;}}}return 0;}
 int solve(int s,int t){int z=0;while(bfs(s,t)){fill(it.begin(),it.end(),0);while(int x=dfs(s,t,CHOICES))z+=x;}return z;}
 void verify(int s,int t,int wanted){vector<int>b(g.size());for(int u=0;u<(int)g.size();u++)for(auto&e:g[u])if(e.cap){int x=e.cap-e.res;assert(x>=0&&x<=e.cap&&g[e.to][e.rev].res==x);b[u]-=x;b[e.to]+=x;}for(int u=0;u<(int)b.size();u++)assert(b[u]==(u==s?-wanted:u==t?wanted:0));}
};
struct Part{array<int,N>a;int b;};
struct Trie{array<int,N>child{};int id=-1;};
vector<Part>parts;vector<Trie>trie(1);unordered_map<uint64_t,int>ids;vector<vector<int>>edges;vector<int>target;
uint64_t code(const array<int,N>&a){uint64_t z=0;for(int v:a)z=z*16+v;return z;}
void prep(array<int,N>&a,int i,int b,int node){if(i==N){trie[node].id=parts.size();ids[code(a)]=parts.size();parts.push_back({a,b});return;}for(int c=0;c<=b;c++){int v=trie.size();trie[node].child[c]=v;trie.emplace_back();a[i]=c;prep(a,i+1,max(b,c+1),v);}}
void prep(){array<int,N>a{};prep(a,0,0,0);assert(parts.size()==NB);edges.resize(NB);for(int u=0;u<NB;u++){auto P=parts[u];if(P.b==K)target.push_back(u);if(P.b>K)for(int i=0;i<P.b;i++)for(int j=i+1;j<P.b;j++){array<int,N>b,ren;ren.fill(-1);int c=0;for(int v=0;v<N;v++){int x=P.a[v];if(x==j)x=i;if(ren[x]<0)ren[x]=c++;b[v]=ren[x];}edges[u].push_back(ids.at(code(b)));}}cerr<<"parts="<<parts.size()<<" targets="<<target.size()<<"\n";}
using Ls=array<unsigned,N>;
void count_color(const Ls&ls,int i,int b,int node,array<int,12>&names,vector<int>&cnt){if(i==N){cnt[trie[node].id]++;return;}unsigned m=ls[i];while(m){int c=__builtin_ctz(m);m&=m-1;int old=names[c];if(old<0)names[c]=b;count_color(ls,i+1,b+(old<0),trie[node].child[names[c]],names,cnt);names[c]=old;}}
long long tested=0;int maxdef=0;long long totaldef=0;int flowmax=0;
bool check(const Ls&ls,int p,bool verbose=false){vector<int>cnt(NB);array<int,12>names;names.fill(-1);count_color(ls,0,0,0,names,cnt);assert(accumulate(cnt.begin(),cnt.end(),0)==CHOICES);int s=NB,t=s+1,wanted=0;vector<char>useful(NB);for(int u:target)if(cnt[u]<FACT){wanted+=FACT-cnt[u];useful[u]=1;}
 tested++;maxdef=max(maxdef,wanted);totaldef+=wanted;if(!wanted)return true;
 // Increasing-block order, independent of RGS order. Keep only nodes that reach deficient targets.
 for(int b=K+1;b<=p;b++)for(int u=0;u<NB;u++)if(parts[u].b==b)for(int v:edges[u])if(useful[v]){useful[u]=1;break;}
 Flow f(NB+2);for(int u=0;u<NB;u++)if(useful[u]){if(parts[u].b==K)f.add(u,t,FACT-cnt[u]);else{if(cnt[u])f.add(s,u,cnt[u]);for(int v:edges[u])if(useful[v])f.add(u,v,CHOICES);}}
 int z=f.solve(s,t);f.verify(s,t,z);if(z==wanted)return true;
 cout<<"FAIL p="<<p<<" lists=";for(int x:ls)cout<<x<<",";cout<<" wanted="<<wanted<<" got="<<z<<"\n";
 // Intersect all deficient target edge sets on the sink side to test a possible graph witness.
 uint64_t graph=(1ull<<36)-1;int tcount=0;for(int u:target)if(useful[u]&&f.lev[u]<0){uint64_t g=0;int k=0;for(int i=0;i<N;i++)for(int j=0;j<i;j++,k++)if(parts[u].a[i]!=parts[u].a[j])g|=1ull<<k;graph&=g;tcount++;}int proper=0,ordinary=0;for(int u=0;u<NB;u++){bool ok=true;int k=0;for(int i=0;i<N;i++)for(int j=0;j<i;j++,k++)if((graph>>k&1)&&parts[u].a[i]==parts[u].a[j])ok=false;if(ok){proper+=cnt[u];if(parts[u].b<=K){int w=1;for(int i=0;i<parts[u].b;i++)w*=K-i;ordinary+=w;}}}cout<<"CUT targets="<<tcount<<" graph="<<graph<<" list="<<proper<<" ordinary="<<ordinary<<"\n";return false;}
uint64_t choose[100][10];
void chprep(){for(int n=0;n<100;n++){choose[n][0]=1;for(int k=1;k<=9;k++)choose[n][k]=(n?choose[n-1][k-1]+choose[n-1][k]:0);}}
uint64_t mrank(const array<int,N>&a){uint64_t r=0;for(int i=0;i<N;i++)r+=choose[a[i]+i][i+1];return r;}
vector<unsigned>types;vector<uint64_t>cover;vector<vector<int>>perms;vector<uint64_t>mark;uint64_t full;long long covered=0,orbits=0,marked=0;
void setmark(uint64_t z){auto&x=mark[z/64];uint64_t m=1ull<<(z%64);if(!(x&m)){x|=m;marked++;}}
bool seen(uint64_t z){return mark[z/64]>>(z%64)&1;}
int dgr[12]={},shard=0,shards=1;long long sorted_candidates=0,canonical_candidates=0;
vector<int> plist[7];
void enumerate(array<int,N>&a,int i,int lo,uint64_t m,int p){
 if(__builtin_popcountll(full&~m)>6*(N-i))return;
 if(i==N){if(m!=full)return;covered++;
  for(int j=1;j<p;j++)if(dgr[j-1]<dgr[j])return;
  // The color degree multiset is invariant under relabeling; disjoint shards by hash.
  int h=0;for(int j=0;j<p;j++)h=(h*13+dgr[j])%1000003;if(h%shards!=shard)return;
  sorted_candidates++;auto r=mrank(a);if(seen(r))return;
  // All maps of a sorted degree sequence that preserve it are exactly within tied-degree groups.
  vector<int> perm(p);iota(perm.begin(),perm.end(),0);
  auto go=[&](auto&&self,int st)->void{if(st==p){array<int,N>b;for(int j=0;j<N;j++){unsigned x=types[a[j]],y=0;while(x){int c=__builtin_ctz(x);x&=x-1;y|=1u<<perm[c];}b[j]=lower_bound(types.begin(),types.end(),y)-types.begin();}sort(b.begin(),b.end());setmark(mrank(b));return;}
  int en=st+1;while(en<p&&dgr[en]==dgr[st])en++;do{self(self,en);}while(next_permutation(perm.begin()+st,perm.begin()+en));};
  go(go,0);orbits++;Ls ls;for(int j=0;j<N;j++)ls[j]=types[a[j]];if(!check(ls,p))exit(2);if(orbits%1000==0)cerr<<"p="<<p<<" shard="<<shard<<" orbit="<<orbits<<" covered prefix="<<covered<<" sorted="<<sorted_candidates<<" maxdef="<<maxdef<<"\n";return;}
 for(int j=lo;j<(int)types.size();j++){a[i]=j;unsigned x=types[j];while(x){int c=__builtin_ctz(x);x&=x-1;dgr[c]++;}enumerate(a,i+1,j,m|cover[j],p);x=types[j];while(x){int c=__builtin_ctz(x);x&=x-1;dgr[c]--;}}
}
void exact(int p){types.clear();cover.clear();covered=orbits=marked=0;tested=totaldef=maxdef=0;for(unsigned x=0;x<(1u<<p);x++)if(__builtin_popcount(x)==K){types.push_back(x);uint64_t m=0;int z=0;for(int i=0;i<p;i++)for(int j=0;j<i;j++,z++)if((x>>i&1)&&(x>>j&1))m|=1ull<<z;cover.push_back(m);}full=(1ull<<(p*(p-1)/2))-1;uint64_t n=choose[types.size()+N-1][N];mark.assign((n+63)/64,0);array<int,N>a;enumerate(a,0,0,0,p);assert(sorted_candidates==marked&&orbits==tested);cout<<"EXACT p="<<p<<" multisets="<<covered<<" sorted_degree="<<sorted_candidates<<" orbits="<<orbits<<" all="<<n<<" maxdef="<<maxdef<<" totaldef="<<totaldef<<" shards="<<shards<<" shard="<<shard<<"\n";}
void randomtests(int p,int n,int seed){mt19937 gen(seed);vector<unsigned>ts;for(unsigned x=0;x<(1u<<p);x++)if(__builtin_popcount(x)==K)ts.push_back(x);Ls ls;for(int i=0;i<n;i++){for(int j=0;j<N;j++)ls[j]=ts[gen()%ts.size()];sort(ls.begin(),ls.end());if(!check(ls,p))exit(2);if(i%100==99)cerr<<"random p="<<p<<" n="<<i+1<<" maxdef="<<maxdef<<"\n";}cout<<"RANDOM p="<<p<<" n="<<n<<" seed="<<seed<<" maxdef="<<maxdef<<"\n";}
int main(int argc,char**argv){prep();chprep();if(argc==5&&string(argv[1])=="random"){int p=stoi(argv[2]);assert(p>=4&&p<=10);randomtests(p,stoi(argv[3]),stoi(argv[4]));return 0;}assert(argc==2||argc==4);if(argc==4){shards=stoi(argv[2]);shard=stoi(argv[3]);assert(shard>=0&&shard<shards);}int p=stoi(argv[1]);assert(p>=4&&p<=7);exact(p);}
