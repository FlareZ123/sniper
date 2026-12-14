#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using U=uint64_t;
using Graph=std::vector<U>;
const int MAX=32;
int triple_id[MAX][MAX][MAX];
std::vector<std::array<int,3>> triples;
int nn;
void init(int n){nn=n;triples.clear();for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){int id=triples.size();triples.push_back({a,b,c});triple_id[a][b][c]=triple_id[a][c][b]=triple_id[b][a][c]=triple_id[b][c][a]=triple_id[c][a][b]=triple_id[c][b][a]=id;}}
inline int bit(U x){return std::countr_zero(x);}
std::vector<std::pair<int,int>> defects(const Graph&g){std::vector<std::pair<int,int>> ds;for(int a=0;a<(int)g.size();a++)for(int b=a+1;b<(int)g.size();b++)if(!(g[a]&g[b]))ds.push_back({a,b});return ds;}
bool triangle(const Graph&g,U S){while(S){int a=bit(S);S&=S-1;U T=S&g[a];while(T){int b=bit(T);T&=T-1;if(T&g[b])return true;}}return false;}
int winning(const Graph&g){int n=g.size();if(nn!=n)init(n);U all=(U(1)<<n)-1;U F[MAX][MAX]{};for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){U C=g[a]&g[b], f=0;while(C){int z=bit(C);C&=C-1;f|=g[z];}F[a][b]=F[b][a]=f;}
 std::vector<char> good(triples.size(),0), istri(triples.size(),0);int left=0;
 for(int id=0;id<(int)triples.size();id++){auto [a,b,c]=triples[id];bool tri=((g[a]>>b)&1)&&((g[a]>>c)&1)&&((g[b]>>c)&1);istri[id]=tri;if(g[a]&g[b]&g[c]){if(tri)return 0;continue;}U bad=(g[a]|F[b][c])&(g[b]|F[a][c])&(g[c]|F[a][b])&~((U(1)<<a)|(U(1)<<b)|(U(1)<<c));if(bad){if(tri)return 0;continue;}good[id]=1;left++;}
 bool change=true;while(change&&left){change=false;for(int id=0;id<(int)triples.size();id++)if(good[id]){auto [a,b,c]=triples[id];U T=all^((U(1)<<a)|(U(1)<<b)|(U(1)<<c));bool fail=false;while(T){int x=bit(T);T&=T-1;if(!((g[a]>>x)&1)&&good[triple_id[x][b][c]])continue;if(!((g[b]>>x)&1)&&good[triple_id[a][x][c]])continue;if(!((g[c]>>x)&1)&&good[triple_id[a][b][x]])continue;fail=true;break;}if(fail){if(istri[id])return 0;good[id]=0;left--;change=true;}}}
 return left;}
Graph extend(const Graph&g,U S){Graph h=g;int n=g.size();for(int a=0;a<n;a++)if((S>>a)&1)h[a]|=U(1)<<n;h.push_back(S);return h;}
void print(const Graph&g){for(U a:g)printf("%llu,",(unsigned long long)a);puts("");fflush(stdout);}
long long tested[MAX]{}, surviving[MAX]{}, nodes[MAX]{};int best[MAX], maxn, maxseconds;long long start;bool timed=false;
long long seconds(){return std::chrono::duration_cast<std::chrono::seconds>(std::chrono::steady_clock::now().time_since_epoch()).count();}
void dfs(const Graph&g){if(timed)return;int n=g.size();nodes[n]++;auto ds=defects(g);if((int)ds.size()<best[n]){best[n]=ds.size();printf("BEST n=%d defects=%d winning=%d t=%lld graph=",n,best[n],winning(g),seconds()-start);print(g);}if(ds.empty()){puts("FOUND");print(g);exit(0);}if(n>=maxn)return;
 auto pair=*std::max_element(ds.begin(),ds.end(),[&](auto a,auto b){return std::popcount(g[a.first]|g[a.second])<std::popcount(g[b.first]|g[b.second]);});
 U must=(U(1)<<pair.first)|(U(1)<<pair.second), rem=((U(1)<<n)-1)^must;std::vector<std::pair<int,Graph>> next;
 for(U S=rem;;S=(S-1)&rem){if((++tested[n+1]&16383)==0&&seconds()-start>=maxseconds){timed=true;return;}U x=S|must;if(!triangle(g,x)){Graph h=extend(g,x);if(winning(h)){surviving[n+1]++;int d=defects(h).size();next.emplace_back(d,std::move(h));}}if(S==0)break;}
 std::sort(next.begin(),next.end(),[](auto&a,auto&b){return a.first<b.first;});for(auto&h:next){dfs(h.second);if(timed)return;}}
int main(int argc,char**argv){maxn=argc>1?atoi(argv[1]):17;maxseconds=argc>2?atoi(argv[2]):120;for(int&i:best)i=1000000;Graph g={102,149,523,564,170,89,417,338,704,268};start=seconds();dfs(g);for(int n=g.size();n<=maxn;n++)printf("n=%d nodes=%lld tested=%lld surviving=%lld best=%d\n",n,nodes[n],tested[n],surviving[n],best[n]);printf("timed=%d seconds=%lld\n",timed,seconds()-start);}
