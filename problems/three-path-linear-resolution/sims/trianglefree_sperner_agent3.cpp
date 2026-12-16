// Rooted labeled extension enumeration for the four-obstruction problem.
// Build: g++ -O3 -std=c++17 trianglefree_sperner_agent3.cpp -o tf
// Run: ./tf 12 . Rows: order, avoiding graphs, incomparable graphs, no good vertex.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
U adj[24]; int types[11]; int nmax=12;
uint64_t nodes[24]{},sperner[24]{},nogood[24]{};
int pc(U x){return __builtin_popcount(x);} int ct(U x){return __builtin_ctz(x);} U bit(int i){return U(1)<<i;} U mask(int n){return bit(n)-1;}
bool p3free(U V){for(U R=V;R;R&=R-1){int v=ct(R);if(pc(adj[v]&V)>=2)return false;}return true;}
bool badp3(int v){U N=adj[v];U W=mask(v+1);for(U R=N;R;R&=R-1){int a=ct(R);for(U S=R&(R-1);S;S&=S-1){int b=ct(S);U A=W&~(bit(v)|bit(a)|bit(b)|adj[v]|adj[a]|adj[b]);if(!p3free(A))return true;}for(U S=adj[a]&~bit(v);S;S&=S-1){int b=ct(S);U A=W&~(bit(v)|bit(a)|bit(b)|adj[v]|adj[a]|adj[b]);if(!p3free(A))return true;}}return false;}
bool cdfs(int last,U visited,U forbidden,U N,U V,int depth){
 U cand=adj[last]&~forbidden&~visited;
 if(depth>=4 && depth<=5 && (cand&N))return true;
 if(depth==5)return false;
 cand &= V;
 while(cand){int z=ct(cand);cand&=cand-1;if(cdfs(z,visited|bit(z),forbidden|adj[last],N,V,depth+1))return true;}
 return false;
}
bool badcycle(int v){U N=adj[v],V=mask(v)&~N;for(U R=N;R;R&=R-1){int a=ct(R);if(cdfs(a,bit(a),0,N,V,1))return true;}return false;}
vector<uint32_t> wmask;
uint32_t emask(const vector<int>&L){uint32_t m=0;int t=0;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++,t++)if(adj[L[i]]&bit(L[j]))m|=bit(t);return m;}
bool wdfs(int v,int start,int need,U W){if(!need){for(U R=W;R;R&=R-1)if(pc(adj[ct(R)]&W)!=3)return false;vector<int>L;for(U R=W;R;R&=R-1)L.push_back(ct(R));return binary_search(wmask.begin(),wmask.end(),emask(L));}for(int a=start;a<=v-need;a++)if(wdfs(v,a+1,need-1,W|bit(a)))return true;return false;}
bool badw(int v){if(v<7||pc(adj[v])<3)return false;return wdfs(v,0,7,bit(v));}
bool independent(U M){for(U R=M;R;R&=R-1)if(adj[ct(R)]&M)return false;return true;}
bool bad(int v){return badp3(v)||badcycle(v)||badw(v);}
bool no_comparable(int n){for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){U a=adj[i]&~bit(j),b=adj[j]&~bit(i);if(!(a&~b)||!(b&~a))return false;}return true;}
bool hasgood(int n){for(int i=0;i<n;i++)if(p3free(mask(n)&~(bit(i)|adj[i])))return true;return false;}
void printgraph(int n){cerr<<"n="<<n<<" edges=";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(adj[i]&bit(j))cerr<<i<<","<<j<<" ";cerr<<"\n";}
void add(int n,U M){adj[n]=M;for(U R=M;R;R&=R-1)adj[ct(R)]|=bit(n);}
void removev(int n,U M){for(U R=M;R;R&=R-1)adj[ct(R)]&=~bit(n);adj[n]=0;}
void dfs(int n,int mint){nodes[n]++;if(no_comparable(n)){sperner[n]++;int d=0;for(int j=0;j<n;j++)d=max(d,pc(adj[j]));for(int j=0;j<n;j++)if(pc(adj[j])==d&&!p3free(mask(n)&~(bit(j)|adj[j]))){cerr<<"bad maximum "<<j<<" ";printgraph(n);exit(1);}if(!hasgood(n))nogood[n]++;}if(n==nmax)return;for(int t=mint;t<11;t++){U T=types[t];for(U E=0;E<bit(n-5);E++){U M=T|(E<<5);if(!independent(M))continue;add(n,M);if(!bad(n))dfs(n+1,t);removev(n,M);}}}
void init(){array<int,8>P;for(int i=0;i<8;i++)P[i]=i;do{uint32_t m=0;int t=0;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++,t++){int d=(P[i]-P[j]+8)%8;if(d==1||d==7||d==4)m|=bit(t);}wmask.push_back(m);}while(next_permutation(P.begin(),P.end()));sort(wmask.begin(),wmask.end());wmask.erase(unique(wmask.begin(),wmask.end()),wmask.end());assert(wmask.size()==2520);types[0]=0;for(int i=0;i<5;i++){types[1+i]=bit(i);types[6+i]=bit((i+4)%5)|bit((i+1)%5);adj[i]=bit((i+4)%5)|bit((i+1)%5);}}
int main(int argc,char**argv){init();if(argc>1)nmax=atoi(argv[1]);assert(nmax>=5&&nmax<=23);dfs(5,0);for(int i=5;i<=nmax;i++)cout<<i<<" "<<nodes[i]<<" "<<sperner[i]<<" "<<nogood[i]<<"\n";return 0;}
