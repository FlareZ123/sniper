// Exact GF32 model-I rank-one y-block census; mode 0 exhaustive, modes 1/2 samples.
// g++ -O3 -std=c++17 this.cpp -o rankone_y
// ./rankone_y 0 0 3840 (or four chunks of length 960).
#include <bits/stdc++.h>
using namespace std; using U64=uint64_t;
constexpr int H=5,Q=32,V=1024,N=4,NS=256;
int mul[Q][Q],tr[Q],dot[V][V],dir[V],K[16],U[NS],base[N];
int fm(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&Q)a^=37;}return z;}
int sm(int t,int v){return mul[t][v%Q]+Q*mul[t][v/Q];}
void init(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)mul[a][b]=fm(a,b);for(int a=0;a<Q;a++){int z=a,v=0;for(int i=0;i<H;i++)v^=z,z=mul[z][z];tr[a]=v;}int n=1;K[0]=0;for(int a=1;a<Q;a++)if(!tr[a]&&find(K,K+n,a)==K+n){base[__builtin_ctz(n)]=a;for(int j=0;j<n;j++)K[n+j]=K[j]^a;n*=2;}assert(n==16);for(int i=0;i<NS;i++)U[i]=K[i%16]+Q*K[i/16];for(int w=0;w<V;w++){for(int x=0;x<V;x++)dot[w][x]=tr[mul[w%Q][x%Q]^mul[w/Q][x/Q]];if(!w)dir[w]=-1;else if(w%Q==0)dir[w]=Q;else{int k=0;while(mul[w%Q][k]!=w/Q)k++;dir[w]=k;}}}
struct Bits {U64 a[4]; Bits operator|(const Bits&b)const{return {{a[0]|b.a[0],a[1]|b.a[1],a[2]|b.a[2],a[3]|b.a[3]}};} Bits operator&(const Bits&b)const{return {{a[0]&b.a[0],a[1]&b.a[1],a[2]&b.a[2],a[3]&b.a[3]}};} bool any()const{return a[0]|a[1]|a[2]|a[3];}};
struct Triple {U64 mask;Bits b[N];};
struct Time {int t; array<int,64> W; vector<Triple>triples; U64 f[N][NS];};
vector<Time> ts;int sol[N]; long long nodes[N+1],allnodes[N+1];
bool dfs(int k,const vector<U64>&m){nodes[k]++;if(k==N)return true;Bits possible{{~0ull,~0ull,~0ull,~0ull}};
 for(int j=0;j<(int)ts.size();j++)if(ts[j].t!=1){Bits b{};U64 x=m[j];for(auto&v:ts[j].triples)if((x&v.mask)==v.mask)b=b|v.b[k];possible=possible&b;if(!possible.any())return false;}
 vector<U64>mm(ts.size());for(int w=0;w<4;w++)for(U64 x=possible.a[w];x;x&=x-1){int b=64*w+__builtin_ctzll(x);bool valid=true;for(int j=0;j<(int)ts.size();j++){U64 y=m[j]&ts[j].f[k][b];if(y==m[j]){valid=false;break;}mm[j]=y;}if(valid){sol[k]=U[b];if(dfs(k+1,mm))return true;}}
 return false;
}
bool search(array<int,N> Y){ts.clear();for(int t=1;t<Q;t++){Time a;a.t=t;int p[N];for(int i=0;i<N;i++)p[i]=Q*base[i]^sm(t,Y[i]);int n=0;int idx[V];fill(idx,idx+V,-1);for(int w=0;w<V;w++){bool ok=true;for(int i=0;i<N;i++)if(dot[w][p[i]]){ok=false;break;}if(ok){if(n==64)return false;idx[w]=n;a.W[n++]=w;}}if(n!=64)return false;
 // Orthogonality masks are computed from the eight binary basis values.
 U64 dU[NS]={},dX[N]={};for(int i=0;i<8;i++){int v=sm(t,U[1<<i]);for(int j=0;j<64;j++)if(dot[a.W[j]][v])dU[1<<i]|=1ull<<j;}for(int i=1;i<NS;i++)if(i&(i-1))dU[i]=dU[i&(i-1)]^dU[i&-i];
 for(int k=0;k<N;k++){for(int j=0;j<64;j++)if(dot[a.W[j]][base[k]])dX[k]|=1ull<<j;for(int b=0;b<NS;b++)a.f[k][b]=~(dX[k]^dU[b]);}
 if(t!=1){Bits eq[N][64]{};for(int k=0;k<N;k++)for(int b=0;b<NS;b++)for(U64 x=a.f[k][b];x;x&=x-1)eq[k][__builtin_ctzll(x)].a[b/64]|=1ull<<(b%64);
 for(int i=1;i<64;i++)for(int j=i+1;j<64;j++)if(dir[a.W[i]]==dir[a.W[j]]){int l=idx[a.W[i]^a.W[j]];assert(l>0);if(l<=j)continue;Triple v;v.mask=(1ull<<i)|(1ull<<j)|(1ull<<l);for(int k=0;k<N;k++)v.b[k]=eq[k][i]&eq[k][j];a.triples.push_back(v);}if(a.triples.empty())return false;}
 ts.push_back(move(a));}
 sort(ts.begin(),ts.end(),[](auto&a,auto&b){auto score=[](auto&x){return x.t==1?1000:int(x.triples.size());};return score(a)<score(b);});
 vector<U64>m(ts.size(),~0ull);fill(nodes,nodes+N+1,0);bool r=dfs(0,m);for(int i=0;i<=N;i++)allnodes[i]+=nodes[i];return r;}
int main(int argc,char**argv){init();int mode=argc>1?atoi(argv[1]):0;int start=argc>2?atoi(argv[2]):0,limit=argc>3?atoi(argv[3]):3840;mt19937_64 rng(start);int cases=0;for(int id=start;id<start+limit;id++){array<int,N>Y;if(mode==0){if(id>=3840)break;int f=id/256+1,c=U[id%256];if(c==0&&id>0)continue;for(int i=0;i<N;i++)Y[i]=base[i]^((f>>i&1)?c:0);}else if(mode==1){for(int i=0;i<N;i++)Y[i]=U[rng()%NS];}else if(mode==2){int f=rng()%15+1,g=rng()%15+1,c=U[rng()%NS],d=U[rng()%NS];for(int i=0;i<N;i++)Y[i]=base[i]^((f>>i&1)?c:0)^((g>>i&1)?d:0);}else{abort();}
 if(search(Y)){cout<<"FOUND id "<<id<<" X";for(int x:sol)cout<<" "<<x;cout<<" Y";for(int y:Y)cout<<" "<<y;cout<<"\n";return 0;}cases++;if(cases%256==0){cerr<<"tested through "<<id<<" nodes";for(auto n:allnodes)cerr<<" "<<n;cerr<<"\n";}}
 cerr<<"DONE "<<cases<<" nodes";for(auto n:allnodes)cerr<<" "<<n;cerr<<"\n";
}
