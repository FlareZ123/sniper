// g++ -O3 -march=native -std=c++17 leafless-13-completions-agent4.cpp -o completions
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using U=unsigned;using W=uint64_t;constexpr int N=13,F=(1<<N)-1, M=1<<N;
using G=array<U,N>;using Poly=array<int,N+1>;
const Poly targetD{0,0,0,54,270,702,1188,1395,1161,686,283,78,13,1};
int binom(int n,int k){if(k<0||k>n)return 0;int b=1;for(int i=1;i<=k;i++)b=b*(n-i+1)/i;return b;}
int pc(U x){return __builtin_popcount(x);}int first(U x){return __builtin_ctz(x);}int pc64(W x){return __builtin_popcountll(x);}
// All omitted sets grouped by size, each layer padded to 64 bits.
constexpr int B=138;
using Bits=array<W,B>;
array<Bits,M> sup;
int off[N+2],idx[M],word[M],sz[M];W bit[M];Poly target{};
void init(){int w=0;for(int k=0;k<=N;k++){off[k]=w;int j=0;for(int S=0;S<M;S++)if(pc(S)==k){idx[S]=j;word[S]=w+j/64;bit[S]=1ull<<(j%64);sz[S]=k;j++;}w+=(j+63)/64;target[k]=binom(N,k)-targetD[N-k];}off[N+1]=w;cerr<<"words="<<w<<endl;assert(w<=B);for(U n=0;n<M;n++)for(U s=F^n;;s=(s-1)&(F^n)){U t=s|n;sup[n][word[t]]|=bit[t];if(!s)break;}}
struct Choice{U out,n;};
struct Search{
 G g;int z,r;U all;array<vector<Choice>,10> d;
 Bits cov{};Poly rem;array<U,10> rows{};
 uint64_t nodes=0,witnesses=0,prune=0;bool possible=true;
 Search(const G&gg,int zz):g(gg),z(zz),r(N-z),all((1<<r)-1),rem(target){
  for(int i=0;i<z;i++)for(int w=0;w<off[N+1];w++)cov[w]|=sup[g[i]][w];
  for(int k=0;k<=N;k++)for(int w=off[k];w<off[k+1];w++)rem[k]-=pc64(cov[w]);
  for(int x:rem)assert(x>=0);
  for(int i=0;i<r;i++){U f=g[z+i];assert((f>>z)==(1u<<i));for(U S=0;S<=all;S++)if(S>>i&1){U n=f|(S<<z);if(pc(n)>=4&&admissible(n,cov,rem))d[i].push_back({S,n});}if(d[i].empty())possible=false;}
 }
 bool admissible(U n,const Bits&c,const Poly&rem){for(int k=pc(n);k<=N;k++){int t=0;for(int w=off[k];w<off[k+1];w++)t+=pc64(sup[n][w]&~c[w]);if(t>rem[k])return false;}return true;}
 void dfs(U done,const Bits& c,const Poly& rem){nodes++;if(done==all){if(all_of(rem.begin(),rem.end(),[](int x){return !x;})){witnesses++;cout<<"WITNESS z="<<z<<" fixed";for(U x:g)cout<<" "<<x;cout<<" rows";for(int i=0;i<r;i++)cout<<" "<<rows[i];cout<<endl;}return;}
  U unseen=all^done;array<U,10> eq{},req{},allow{};
  for(U a=unseen;a;a&=a-1){int i=first(a);U fixed=g[z+i];req[i]=fixed>>z;for(U b=done;b;b&=b-1){int j=first(b);if(rows[j]>>i&1)req[i]|=1u<<j;}allow[i]=req[i]|unseen;}
  // Quick extremal completion bounds; prioritize restrictive layers.
  static const int order[]={11,10,9,4,5,6,7,8,3,12,13,2,1,0};
  for(int k:order){int lo=0,hi=0;for(int w=off[k];w<off[k+1];w++){W l=0,h=0;for(U a=unseen;a;a&=a-1){int i=first(a);U f=g[z+i]&((1u<<z)-1);l|=sup[f|(allow[i]<<z)][w];h|=sup[f|(req[i]<<z)][w];}lo+=pc64(l&~c[w]);hi+=pc64(h&~c[w]);}if(lo>rem[k]||hi<rem[k]){prune++;return;}}
  for(U a=unseen;a;a&=a-1){int i=first(a);for(U b=unseen;b;b&=b-1){int j=first(b);if((g[z+i]&((1u<<z)-1))==(g[z+j]&((1u<<z)-1))&&(req[i]&done)==(req[j]&done))eq[i]|=1u<<j;}}
  auto canonical=[&](int i,U row){U seen=1u<<i;for(U a=unseen&~seen;a;a&=a-1){int j=first(a);if(seen>>j&1)continue;U C=eq[j]&~(1u<<i);seen|=C;U chosen=row&C,rest=C&~row;if(chosen&&rest&&first(rest)<31-__builtin_clz(chosen))return false;}return true;};
  array<vector<int>,10> dom;int best=-1,min=10000;
  // Pair and triple layer feasibility using actual row domains (do not symmetry-restrict here).
  array<Bits,10> possibleCov{};array<U,10> n_or{};
  for(U a=unseen;a;a&=a-1){int i=first(a);for(int j=0;j<(int)d[i].size();j++){auto v=d[i][j];if((v.out&req[i])!=req[i]||(v.out&~allow[i]))continue;if(!admissible(v.n,c,rem))continue;dom[i].push_back(j);n_or[i]|=v.n;for(int w=off[9];w<off[12];w++)possibleCov[i][w]|=sup[v.n][w];}if(dom[i].empty()){prune++;return;}}
  for(int k: {11,10,9}){int lo=0,hi=0;for(int w=off[k];w<off[k+1];w++){W l=0,h=0;for(U a=unseen;a;a&=a-1){int i=first(a);l|=sup[n_or[i]][w];h|=possibleCov[i][w];}lo+=pc64(l&~c[w]);hi+=pc64(h&~c[w]);}if(lo>rem[k]||hi<rem[k]){prune++;return;}}
  // Unit propagation for every uncovered pair: if only one row can cover it, that row must.
  for(U a=unseen;a;a&=a-1){int i=first(a);W must[2]{};for(int w=off[11];w<off[12];w++){W other=0;for(U b=unseen&~(1u<<i);b;b&=b-1)other|=possibleCov[first(b)][w];must[w-off[11]]=possibleCov[i][w]&~(other|c[w]);}if(must[0]||must[1]){auto& v=dom[i];v.erase(remove_if(v.begin(),v.end(),[&](int j){U n=d[i][j].n;return (sup[n][off[11]]&must[0])!=must[0]||(sup[n][off[11]+1]&must[1])!=must[1];}),v.end());if(v.empty()){prune++;return;}}}
  vector<int> cand;
  for(U a=unseen;a;a&=a-1){int i=first(a);if(first(eq[i])!=i)continue;vector<int> v;for(int j:dom[i])if(canonical(i,d[i][j].out))v.push_back(j);if(v.empty()){prune++;return;}if((int)v.size()<min){best=i;min=v.size();cand=move(v);}}
  assert(best>=0);
  for(int j:cand){const auto& v=d[best][j];Bits next=c;Poly nr=rem;for(int k=pc(v.n);k<=N;k++)for(int w=off[k];w<off[k+1];w++){nr[k]-=pc64(sup[v.n][w]&~c[w]);next[w]|=sup[v.n][w];}rows[best]=v.out;dfs(done|(1<<best),next,nr);}
 }
};
int main(int argc,char**argv){assert(argc==4);init();ifstream f(argv[3]);assert(f);string s;for(int i=0;i<6;i++)getline(f,s);int lo=atoi(argv[1]),hi=atoi(argv[2]);assert(0<=lo&&lo<=hi&&hi<=10340);int z;G g{};int i=0;uint64_t nodes=0,witnesses=0,pass=0,prune=0;
 while(f>>z){for(U& x:g)f>>x;if(i>=hi)break;if(i++<lo)continue;Search q(g,z);if(!q.possible)continue;pass++;q.dfs(0,q.cov,q.rem);nodes+=q.nodes;witnesses+=q.witnesses;prune+=q.prune;if((i-lo)%100==0)cerr<<"completed "<<i<<" nodes="<<nodes<<endl;}
 assert(i==hi);
 cout<<"range="<<lo<<":"<<hi<<" possible="<<pass<<" nodes="<<nodes<<" pruned="<<prune<<" witnesses="<<witnesses<<endl;
}
