#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I=int64_t; using U=uint32_t; using R=array<I,4>;
constexpr int K=8, E=28, P=61, X=4, Q=65521, Y=4412;
int N=26; int edge[K][K];
int inv[P]; int qi[Q];
struct Weight{int n,t,p,q;R r;}; vector<Weight> w;
R add(R a,const R&b){for(int i=0;i<4;i++){__int128 v=(__int128)a[i]+b[i];assert(v>=INT64_MIN&&v<=INT64_MAX);a[i]=v;}return a;}
R mul(const R&a,const R&b){__int128 c[7]={};for(int i=0;i<4;i++)for(int j=0;j<4;j++)c[i+j]+=(__int128)a[i]*b[j];for(int i=6;i>=4;i--){c[i-2]-=3*c[i];c[i-4]-=c[i];}R r;for(int i=0;i<4;i++){assert(c[i]>=INT64_MIN && c[i]<=INT64_MAX);r[i]=c[i];}return r;}
void weights(){assert((X*X*X*X+3*X*X+1)%P==0);assert(((I)Y*Y*Y*Y+3*(I)Y*Y+1)%Q==0);for(int d=2;d*d<=P;d++)assert(P%d);for(int d=2;d*d<=Q;d++)assert(Q%d);inv[1]=qi[1]=1;for(int i=2;i<P;i++)inv[i]=P-(P/i)*inv[P%i]%P;for(int i=2;i<Q;i++)qi[i]=Q-(I)(Q/i)*qi[Q%i]%Q;R y{1,0,0,0};int yp=1,yq=1;for(int n=1;n<=N-K+1;n++){y=mul(y,{1,1,0,0});yp=yp*(X+1)%P;yq=(I)yq*(Y+1)%Q;R z=y;z[0]--;w.push_back({n,1,(yp+P-1)%P,(yq+Q-1)%Q,z});if(n>1)w.push_back({n,0,n*X%P,n*Y%Q,{0,n,0,0}});}assert(w.size()<64);}
// Graph orbit generation: adjacent transpositions generate S8. Mark the full orbit by BFS.
vector<U> skeletons(){int e=0;for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)edge[i][j]=edge[j][i]=e++;assert(e==E);static U tab[K-1][4][128];for(int z=0;z<K-1;z++){int a[K];iota(a,a+K,0);swap(a[z],a[z+1]);int target[E];for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)target[edge[i][j]]=edge[a[i]][a[j]];for(int s=0;s<4;s++)for(int mask=0;mask<128;mask++)for(int b=0;b<7;b++)if(mask>>b&1)tab[z][s][mask]|=U(1)<<target[7*s+b];}
 vector<uint64_t> seen((U(1)<<E)/64);vector<U> out,queue;queue.reserve(40320);uint64_t total=0;
 auto mark=[&](U x){uint64_t bit=uint64_t(1)<<(x&63);auto &s=seen[x>>6];if(s&bit)return false;s|=bit;return true;};
 for(U s=0;s<(U(1)<<E);s++){if(!mark(s))continue;out.push_back(s);queue.clear();queue.push_back(s);for(size_t i=0;i<queue.size();i++){U x=queue[i];for(int z=0;z<K-1;z++){U y=tab[z][0][x&127]|tab[z][1][(x>>7)&127]|tab[z][2][(x>>14)&127]|tab[z][3][x>>21];if(mark(y))queue.push_back(y);}}assert(40320%queue.size()==0);total+=queue.size();}
 assert(total==(U(1)<<E));assert(out.size()==12346);cerr<<"ORBIT PASS "<<out.size()<<" labeled "<<total<<"\n";return out;}
// Final-pair table. For each nonzero projective (a,b,c,d), list all (u,v)
// satisfying a+b*u+c*v+d*u*v=0 mod P, in increasing total cost.
struct Pair {uint8_t u,v,cost;}; vector<Pair> pairs;vector<U> offsets;vector<uint8_t> mincost;vector<U> idx;constexpr U PP=P*P, PPP=PP*P, PPPP=PPP*P;
inline U key(int a,int b,int c,int d){return ((a*P+b)*P+c)*P+d;}
void table(){vector<vector<int>> by(P);for(int j=0;j<(int)w.size();j++)by[w[j].p].push_back(j);idx.resize(PPPP);mincost.resize(PPPP,255);offsets.push_back(0);auto build=[&](int a,int b,int c,int d){U id=offsets.size()-1;size_t start=pairs.size();for(int u=0;u<(int)w.size();u++){int A=(a+b*w[u].p)%P,B=(c+d*w[u].p)%P;auto append=[&](int v){int cost=w[u].n+w[v].n;if(cost<=N-K+2)pairs.push_back({(uint8_t)u,(uint8_t)v,(uint8_t)cost});};if(B){int want=(P-A)*inv[B]%P;for(int v:by[want])append(v);}else if(!A){for(int v=0;v<(int)w.size();v++)append(v);}}
 sort(pairs.begin()+start,pairs.end(),[](auto p,auto q){return p.cost<q.cost;});offsets.push_back(pairs.size());uint8_t m=start<pairs.size()?pairs[start].cost:255;
 for(int s=1;s<P;s++){U k=key(a*s%P,b*s%P,c*s%P,d*s%P);idx[k]=id;mincost[k]=m;}
 if(a==0&&b==0&&c==0&&d==0){idx[0]=id;mincost[0]=m;}};
 build(0,0,0,0);for(int b=0;b<P;b++)for(int c=0;c<P;c++)for(int d=0;d<P;d++)build(1,b,c,d);for(int c=0;c<P;c++)for(int d=0;d<P;d++)build(0,1,c,d);for(int d=0;d<P;d++)build(0,0,1,d);build(0,0,0,1);
 cerr<<"TABLE PASS classes="<<offsets.size()-1<<" pairs="<<pairs.size()<<"\n";assert(offsets.size()-1==1+PPP+PP+P+1);}
uint8_t m61[64][P][P]; // indexed by weight index, coefficient a,b; value a+w*b.
// enumerate one quotient, eliminating from low bit. Arrays at depth d
// encode coefficients on the 8-d remaining vertices, ascending masks.
struct Search{
 U code; int pos[K]; U adj[K]; vector<int> cliques; bool twin[K][K]{}; bool connected;
 int chosen[K]; uint8_t A[K+1][1<<K]{}; uint16_t B[K+1][1<<K]{};
 uint64_t prefixes=0,mod1=0,mod2=0,exact=0,skipped=0;
 // A twin pair of quotient vertices adjacent in H can merge if both class interiors are
 // cliques, and a nonedge pair can merge if both interiors independent. Singletons both.
 inline bool compatible(int d,int j){for(int i=0;i<d;i++)if(twin[i][d]){int k=chosen[i];if(j<k)return false;bool e=adj[i]>>d&1;bool a=w[k].n==1||w[k].t==e,b=w[j].n==1||w[j].t==e;if(a&&b)return false;}return true;}
 void verify(int u,int v){chosen[6]=u;chosen[7]=v;R total{};for(int S:cliques){R t{1,0,0,0};for(int i=0;i<K;i++)if(S>>i&1)t=mul(t,w[chosen[i]].r);total=add(total,t);}if(total==R{}){exact++;int n=0;for(int i=0;i<K;i++)n+=w[chosen[i]].n;cout<<"WITNESS n="<<n<<" graph="<<code<<" permutation=";for(int x:pos)cout<<x<<",";cout<<" weights=";for(int i=0;i<K;i++)cout<<w[chosen[i]].n<<":"<<w[chosen[i]].t<<",";cout<<endl;}}
 inline void deepest(int remain){auto a=A[5];auto b=B[5];for(int j=0;j<(int)w.size()&&w[j].n<=remain-2;j++){if(!compatible(5,j))continue;chosen[5]=j;int left=remain-w[j].n;prefixes++;auto &mt=m61[j];int aa=mt[a[0]][a[1]],bb=mt[a[2]][a[3]],cc=mt[a[4]][a[5]],dd=mt[a[6]][a[7]];U k=key(aa,bb,cc,dd);if(mincost[k]>left)continue;mod1++;int z=w[j].q;int ca=(b[0]+(I)z*b[1])%Q,cb=(b[2]+(I)z*b[3])%Q,cc2=(b[4]+(I)z*b[5])%Q,cd=(b[6]+(I)z*b[7])%Q;U id=idx[k];for(U l=offsets[id];l<offsets[id+1]&&pairs[l].cost<=left;l++){int u=pairs[l].u,v=pairs[l].v;if(!compatible(6,u))continue;chosen[6]=u;if(!compatible(7,v))continue;int x=w[u].q,y=w[v].q;int c0=(ca+(I)cb*x)%Q,c1=(cc2+(I)cd*x)%Q;if((c0+(I)c1*y)%Q)continue;mod2++;verify(u,v);}}}
 void rec(int d,int remain){if(d==5){deepest(remain);return;}int s=1<<(K-d-1);auto a=A[d];auto b=B[d];auto aa=A[d+1];auto bb=B[d+1];for(int j=0;j<(int)w.size()&&w[j].n<=remain-(K-d-1);j++){if(!compatible(d,j))continue;chosen[d]=j;auto &mt=m61[j];int z=w[j].q;for(int i=0;i<s;i++){aa[i]=mt[a[2*i]][a[2*i+1]];bb[i]=(b[2*i]+(I)z*b[2*i+1])%Q;}rec(d+1,remain-w[j].n);}}
 Search(U s):code(s){U g[K]={};for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)if(s>>edge[i][j]&1){g[i]|=1u<<j;g[j]|=1u<<i;}
 // If complement disconnected, an independence root appears in a smaller component.
 U reach=1;while(true){U nxt=reach;for(int i=0;i<K;i++)if(reach>>i&1)nxt|=(255u^g[i]);if(nxt==reach)break;reach=nxt;}connected=(reach==255);if(!connected)return;
 // Process highly connected quotient vertices early, retaining sparse final polynomials.
 iota(pos,pos+K,0);sort(pos,pos+K,[&](int i,int j){int x=__builtin_popcount(g[i]),y=__builtin_popcount(g[j]);return x!=y?x>y:i<j;});for(int i=0;i<K;i++){adj[i]=0;for(int j=0;j<K;j++)if(g[pos[i]]>>pos[j]&1)adj[i]|=1u<<j;}for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)twin[i][j]=(((adj[i]^adj[j])&~((1u<<i)|(1u<<j)))==0);for(int m=0;m<256;m++){bool ok=true;for(int i=0;i<K;i++)if(m>>i&1)if((m&~(1u<<i))&~adj[i]){ok=false;break;}if(ok){cliques.push_back(m);A[0][m]=B[0][m]=1;}}}
 void run(){if(connected)rec(0,N);}
};
int main(int argc,char**argv){for(int i=0,e=0;i<K;i++)for(int j=i+1;j<K;j++)edge[i][j]=edge[j][i]=e++;if(argc>=2&&string(argv[1])=="generate"){for(U x:skeletons())cout<<x<<"\n";return 0;}if(argc<5){cerr<<"usage: nd8 N skeletons lo hi\n";return 2;}N=stoi(argv[1]);assert(N>=8&&N<=26);weights();for(int j=0;j<(int)w.size();j++)for(int a=0;a<P;a++)for(int b=0;b<P;b++)m61[j][a][b]=(a+w[j].p*b)%P;table();ifstream f(argv[2]);vector<U> ss;U s;while(f>>s)ss.push_back(s);assert(ss.size()==12346&&is_sorted(ss.begin(),ss.end()));int lo=stoi(argv[3]),hi=stoi(argv[4]);assert(0<=lo&&lo<=hi&&hi<=(int)ss.size());uint64_t np=0,n1=0,n2=0,nx=0,sk=0;auto start=chrono::steady_clock::now();for(int i=lo;i<hi;i++){Search t(ss[i]);if(!t.connected)sk++;else t.run();np+=t.prefixes;n1+=t.mod1;n2+=t.mod2;nx+=t.exact;if((i+1-lo)%50==0||i+1==hi)cout<<"PROGRESS "<<lo<<" "<<i+1<<" "<<hi<<" prefix="<<np<<" mod1="<<n1<<" mod2="<<n2<<" exact="<<nx<<" disconnected="<<sk<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}cout<<"COMPLETE N="<<N<<" interval="<<lo<<":"<<hi<<" prefix="<<np<<" mod1="<<n1<<" mod2="<<n2<<" exact="<<nx<<" disconnected="<<sk<<endl;}
