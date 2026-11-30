// Reproduction of R_vm(5)<=15. Compile: g++ -O3 -std=c++17 upper15.cpp -o upper15
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <memory>
#include <set>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using U=uint32_t; using B=bitset<1024>; using C=bitset<128>;
int pc(U x){return __builtin_popcount(x);} int par(U x){return __builtin_parity(x);}
struct G {array<U,16>a{}; U alive=0;};
void edge(G&g,int i,int j){g.a[i]^=1u<<j;g.a[j]^=1u<<i;}
G read6(const string&s){G g;int n=s[0]-63;g.alive=(1u<<n)-1;int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if((s[1+k/6]-63)>>(5-k%6)&1)edge(g,i,j);return g;}
void lc(G&g,int v){U b=g.a[v]&g.alive;for(U t=b;t;t&=t-1){int i=__builtin_ctz(t);g.a[i]^=b^(1u<<i);}}
void del(G&g,int v){g.alive^=1u<<v;for(U t=g.alive;t;t&=t-1)g.a[__builtin_ctz(t)]&=~(1u<<v);g.a[v]=0;}
// Record a positive certificate: 0=LC, 1=delete, 2=keep isolated.
bool witness(G g,int k,vector<pair<int,int>>&ops){if(k==0)return true;if(pc(g.alive)<k)return false;int v=-1,d=100;for(U t=g.alive;t;t&=t-1){int i=__builtin_ctz(t),x=pc(g.a[i]&g.alive);if(x<d){v=i;d=x;}}if(d==0){auto old=ops.size();ops.emplace_back(2,v);del(g,v);if(witness(g,k-1,ops))return true;ops.resize(old);return false;}if(pc(g.alive)==k)return false;int w=__builtin_ctz(g.a[v]&g.alive);auto old=ops.size();for(int b=0;b<3;b++){G h=g;if(b>=1){lc(h,v);ops.emplace_back(0,v);}if(b==2){lc(h,w);lc(h,v);ops.emplace_back(0,w);ops.emplace_back(0,v);}del(h,v);ops.emplace_back(1,v);if(witness(h,k,ops))return true;ops.resize(old);}return false;}
// Independent direct verifier, using an explicit adjacency matrix and never deleting kept vertices.
void verify(const G&g,const vector<pair<int,int>>&ops){bool a[15][15]{};bool alive[15];fill(alive,alive+15,true);for(int i=0;i<15;i++)for(int j=0;j<15;j++)a[i][j]=g.a[i]>>j&1;U keep=0;for(auto [op,v]:ops){assert(alive[v]&&!(keep>>v&1));if(op==0){for(int i=0;i<15;i++)if(alive[i]&&a[v][i])for(int j=0;j<i;j++)if(alive[j]&&a[v][j])a[i][j]=a[j][i]=!a[i][j];}else if(op==1){alive[v]=false;}else{assert(op==2);for(int i=0;i<15;i++)assert(!alive[i]||!a[v][i]);keep|=1u<<v;}}assert(pc(keep)==5);for(int i=0;i<15;i++)if(keep>>i&1)for(int j=0;j<15;j++)if(keep>>j&1)assert(!a[i][j]);}
void verify_distance(const G&g){for(U x=1;x<(1u<<15);x++){if(pc(x)>=6)continue;U z=0;for(U t=x;t;t&=t-1)z^=g.a[__builtin_ctz(t)];assert(pc(x|z)>=6);}}
// All 3-dimensional embedded kernels of all principal diagonal shifts.
vector<B> signatures(const G&H,int n){set<vector<U>> kernels;for(U S=0;S<(1u<<n);S++)for(U D=S;;D=(D-1)&S){array<U,16> basis{};int rank=0;for(int i=0;i<n;i++)if(S>>i&1){U r=(H.a[i]&S)^(D&(1u<<i));while(r){int j=__builtin_ctz(r);if(basis[j])r^=basis[j];else{basis[j]=r;rank++;break;}}}int nul=pc(S)-rank;assert(nul<=3);if(nul==3){vector<U>K;for(U x=S;;x=(x-1)&S){bool ok=true;for(U r:basis)if(par(r&x)){ok=false;break;}if(ok)K.push_back(x);if(!x)break;}assert(K.size()==8);kernels.insert(K);}if(!D)break;}assert(kernels.size()<=1024);vector<B>sig(1u<<n);int id=0;for(const auto&K:kernels){for(U x=0;x<(1u<<n);x++){bool ok=true;for(U y:K)if(par(x&y)){ok=false;break;}if(ok)sig[x].set(id);}id++;}cout<<"kernels "<<kernels.size()<<'\n';return sig;}
vector<B> compatibility(const vector<B>&sig){vector<B> adj(sig.size());long long edges=0;int maxdeg=0,zero=0;for(size_t i=0;i<sig.size();i++){zero+=sig[i].none();for(size_t j=0;j<i;j++)if((sig[i]&sig[j]).none()){adj[i].set(j);adj[j].set(i);edges++;}}for(const auto&x:adj)maxdeg=max(maxdeg,int(x.count()));cout<<"zero signatures "<<zero<<" edges "<<edges<<" max degree "<<maxdeg<<'\n';return adj;}
struct Search {
 G H;vector<B> adj;array<C,512> cov{};array<C,4> req{};int ax[512]{},p[512][512]{},m[5]{},Bmat[1024][5]{},edgeidx[5][5]{};
 vector<pair<int,int>>low[512];B allowed[32][32][7];long long tuples=0,rowsok=0,full=0,distok=0;bool testboards;
 Search(const string&g6,bool t):H(read6(g6)),testboards(t){adj=compatibility(signatures(H,9));for(int x=0;x<512;x++){for(int i=0;i<9;i++)if(x>>i&1)ax[x]^=H.a[i];for(int y=0;y<512;y++)p[x][y]=par(x&y);}int id=0;for(int x=1;x<512;x++){int w=pc(x|ax[x]);assert(w>=3);if(w<6){assert(id<128);req[6-w].set(id);for(int a=0;a<512;a++)if(p[x][a])cov[a].set(id);id++;}}if(!t)return;for(int a=0;a<512;a++){for(int x=0;x<512;x++){int w=pc(x|(ax[x]^a));if(w<6)low[a].push_back({x,w});}sort(low[a].begin(),low[a].end(),[](auto x,auto y){return x.second<y.second;});}int e=0;for(int i=0;i<5;i++)for(int j=0;j<i;j++)edgeidx[i][j]=edgeidx[j][i]=e++;for(int b=0;b<1024;b++)for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(i!=j&&(b>>edgeidx[i][j]&1))Bmat[b][i]|=1<<j;
 for(int W=1;W<32;W++){int L=5-pc(W),odd=pc(W)%2;for(int b=0;b<1024;b+=2){int z=0;for(int j=0;j<5;j++)if(par(Bmat[b][j]&W))z|=1<<j;for(int x=0;x<32;x++){int c=pc((x^z)&(31^W));for(int r=0;r<=6;r++)if(c>=r&&L-c>=r-(odd?0:1))allowed[W][x][r].set(b);}}}}
 void test(int board){G g=H;g.alive=(1u<<15)-1;for(int i=0;i<5;i++){edge(g,9,10+i);for(int j=0;j<9;j++)if(m[i]>>j&1)edge(g,j,10+i);for(int j=0;j<i;j++)if(Bmat[board][i]>>j&1)edge(g,10+i,10+j);}verify_distance(g);vector<pair<int,int>>ops;if(!witness(g,5,ops)){cerr<<"COUNTEREXAMPLE\n";abort();}verify(g,ops);distok++;}
 void boards(){for(auto [x,w]:low[0])if(x&&w<=4){int c=0;for(int i=0;i<5;i++)c+=p[x][m[i]];if(5-c<5-w)return;}rowsok++;B cand;for(int b=0;b<1024;b+=2)cand.set(b);int xorw[32]{};for(int W=1;W<32;W++)xorw[W]=xorw[W&(W-1)]^m[__builtin_ctz(W)];for(int k=5;k>=1;k--)for(int W=1;W<32;W++)if(pc(W)==k){int limit=6-k-(k%2);for(auto [x,w]:low[xorw[W]]){int r=limit-w;if(r<=0)break;int t=0;for(int j=0;j<5;j++)t|=p[x][m[j]]<<j;cand&=allowed[W][t][r];if(cand.none())return;}}full++;for(int b=0;b<1024;b+=2)if(cand[b])test(b);}
 void dfs(B P,int d,C a,C b,C c){if(d==5){if((a&req[1])==req[1]&&(b&req[2])==req[2]&&(c&req[3])==req[3]){tuples++;if(testboards)boards();}return;}if((d>=3&&(req[3]&~a).any())||(d>=4&&((req[3]&~b).any()||(req[2]&~a).any())))return;for(int v=0;v<512;v++)if(P[v]){if(P.count()<unsigned(5-d))return;P.reset(v);m[d]=v;C t=cov[v];dfs(P&adj[v],d+1,a|t,b|(a&t),c|(b&t));}}
 void run(){B P;for(int i=0;i<512;i++)P.set(i);dfs(P,0,{},{},{});cout<<"tuples "<<tuples<<" both v choices "<<rowsok<<" sets with boards "<<full<<" verified boards "<<distok<<'\n';}
};
int main(){cout<<"core10\n";auto sig=signatures(read6("I_Chb}}~w"),10);auto adj=compatibility(sig);for(auto s:sig)assert(s.any());for(auto a:adj)assert(a.count()<=2);cout<<"core9 A\n";auto A=make_unique<Search>("H_Chb}}",false);A->run();assert(A->tuples==0);A.reset();cout<<"core9 B\n";auto Bp=make_unique<Search>("HAgrCnM",true);Bp->run();assert(Bp->tuples==406134&&Bp->rowsok==221076&&Bp->full==2481&&Bp->distok==2634);cout<<"All cases excluded\n";return 0;}
