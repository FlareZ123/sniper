// Agent 13, 2026-12-03. Exhaustive obstruction for binary h=5 minimal
// high-profile component with three saturated distinguished members.
// Build: g++ -O3 -march=native -fopenmp -std=c++17 binary-odd-minimal-component-agent13.cpp -o check
// Run: OMP_NUM_THREADS=4 ./check [start [end]]
// Full run: 2966540 triples, 2336666 propagation rejections,
// 629874 exact rational-rank rejections, zero survivors.
#include <array>
#include <vector>
#include <iostream>
#include <unordered_map>
#include <algorithm>
#include <numeric>
#include <cstdint>
#include <cassert>
#include <chrono>
#include <string>
#include <atomic>
#include <omp.h>
#include <memory>
using namespace std;
using U64=uint64_t;
using Bits=array<U64,16>;
struct Hash { size_t operator()(Bits const& a) const { U64 h=0x9e3779b97f4a7c15ull;for(auto x:a)h^=x+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2);return h; } };
struct Space { array<uint16_t,31> pts; Bits bits; int t; };
using Perm=array<uint16_t,1024>;
int M[8][8],I[8];
int mul(int a,int b){int x=0;for(;b;b>>=1){if(b&1)x^=a;a<<=1;if(a&8)a^=11;}return x;}
int pi(int x){return x>>1;}
int pack(int w,int x,int y,int z){return w|(x<<2)|(y<<5)|(z<<8);}
int pow2(int x,int k){for(int i=0;i<k;i++)x=M[x][x];return x;}
vector<Space> P; unordered_map<Bits,int,Hash> indexP;
vector<Perm> G;
vector<vector<U64>> adj,point;
int N,NW;
Bits maskPoints;
vector<int> oid,reps;
vector<vector<int>> stabs;
vector<array<int,8>> Fs,As;
vector<array<int,4>> Bs,Cs;
void add_space(int t,vector<int> w0,vector<int> zs,array<int,8> const& f,array<int,8> const& A,vector<int> B,vector<int> C){
 Space p{};p.t=t;int n=0;
 for(int zi=0;zi<(int)zs.size();zi++)for(int x=0;x<8;x++){
  int z=zs[zi],y=f[x]^C[zi],target=z?pi(M[M[x][y]][I[z]]):-1;
  for(int w:w0){int ww=A[x]^B[zi]^w;if(z&&ww==target)return;int v=pack(ww,x,y,z);if(!v)continue;assert(n<31);p.pts[n++]=v;p.bits[v>>6]|=1ull<<(v&63);}
 }
 assert(n==31);sort(p.pts.begin(),p.pts.end());assert(adjacent_find(p.pts.begin(),p.pts.end())==p.pts.end());
 assert(indexP.emplace(p.bits,P.size()).second);P.push_back(p);
}
void generate(){
 for(int a=0;a<8;a++)for(int b=0;b<8;b++)M[a][b]=mul(a,b);
 for(int a=1;a<8;a++)for(int b=1;b<8;b++)if(M[a][b]==1)I[a]=b;
 for(int p=0;p<512;p++){int c[3]={p&7,(p>>3)&7,p>>6};array<int,8> v{};int mask=0;for(int x=0;x<8;x++){for(int k=0;k<3;k++)if(x>>k&1)v[x]^=c[k];mask|=1<<v[x];}if(mask==255)Fs.push_back(v);}
 for(int p=0;p<64;p++){int c[3]={p&3,(p>>2)&3,p>>4};array<int,8> v{};for(int x=0;x<8;x++)for(int k=0;k<3;k++)if(x>>k&1)v[x]^=c[k];As.push_back(v);}
 for(int p=0;p<16;p++){array<int,4> v={0,p&3,p>>2,(p&3)^(p>>2)};if(v[1]&&v[2]&&v[3])Bs.push_back(v);}
 for(int p=0;p<64;p++)Cs.push_back({0,p&7,p>>3,(p&7)^(p>>3)});
 for(auto &f:Fs)for(auto &A:As)for(auto &b:Bs)for(auto &c:Cs)add_space(0,{0},{0,1,2,3},f,A,{b.begin(),b.end()},{c.begin(),c.end()});
 cerr<<"t0 "<<P.size()<<"\n";
 for(int w=1;w<4;w++){int other=w==1?2:1;for(int z=1;z<4;z++)for(auto&f:Fs)for(int a=0;a<8;a++){
  array<int,8>A{};for(int x=0;x<8;x++)A[x]=__builtin_parity(a&x)?other:0;
  for(int c=0;c<8;c++)add_space(1,{0,w},{0,z},f,A,{0,other},{0,c});
 }}
 cerr<<"t0+t1 "<<P.size()<<"\n";
 for(auto &f:Fs)add_space(2,{0,1,2,3},{0},f,{},{0},{0});
 cerr<<"all "<<P.size()<<"\n";N=P.size();NW=(N+63)/64;assert(N==14728);
 for(auto&p:P)for(int k=0;k<16;k++)maskPoints[k]|=p.bits[k];
 int cnt=0;for(auto x:maskPoints)cnt+=__builtin_popcountll(x);assert(cnt==775);
 for(int v=1;v<1024;v++){int w=v&3,x=(v>>2)&7,y=(v>>5)&7,z=v>>8;bool s=z? w==pi(M[M[x][y]][I[z]]):((x==0)!=(y==0));assert(bool((maskPoints[v>>6]>>(v&63))&1)==!s);}
}
Perm makeperm(int s,int t,int alpha,int swapxy,int k){
 int gamma=0;for(int g=1;g<8;g++){bool ok=1;for(int z=1;z<4;z++)if(M[g][pow2(z,k)]>=4)ok=0;if(ok){assert(!gamma);gamma=g;}}
 assert(gamma);Perm p{};array<bool,1024> used{};
 for(int v=0;v<1024;v++){
  int w=v&3,x=(v>>2)&7,y=(v>>5)&7,z=v>>8;
  w=pi(pow2(w<<1,k));x=M[gamma][pow2(x,k)];y=pow2(y,k);z=M[gamma][pow2(z,k)];
  x=M[alpha][x];y=M[I[alpha]][y];if(swapxy)swap(x,y);
  w^=pi(M[s][y]^M[t][x]^M[M[s][t]][z]);x^=M[s][z];y^=M[t][z];
  int vv=pack(w,x,y,z);assert(vv<1024&&!used[vv]);used[vv]=true;p[v]=vv;
 }
 return p;
}
int image(int i,Perm const& g){Bits b{};for(auto v:P[i].pts){int u=g[v];b[u>>6]|=1ull<<(u&63);}auto it=indexP.find(b);assert(it!=indexP.end());return it->second;}
void group(){
 for(int k=0;k<3;k++)for(int sw=0;sw<2;sw++)for(int alpha=1;alpha<8;alpha++)for(int s=0;s<8;s++)for(int t=0;t<8;t++)G.push_back(makeperm(s,t,alpha,sw,k));
 cerr<<"G "<<G.size()<<"\n";
 oid.assign(N,-1);
 for(int i=0;i<N;i++)if(oid[i]<0){int oi=reps.size();reps.push_back(i);vector<int> stab;int sz=0;for(int g=0;g<(int)G.size();g++){int j=image(i,G[g]);if(oid[j]<0){oid[j]=oi;sz++;}else assert(oid[j]==oi);if(j==i)stab.push_back(g);}assert(sz*stab.size()==G.size());stabs.push_back(stab);cerr<<"orbit "<<oi<<" rep "<<i<<" t "<<P[i].t<<" size "<<sz<<" stab "<<stab.size()<<"\n";}
 cerr<<"orbits "<<reps.size()<<"\n";
}
void adjacency(){
 point.assign(1024,vector<U64>(NW));
 for(int i=0;i<N;i++)for(auto v:P[i].pts)point[v][i>>6]|=1ull<<(i&63);
 adj.assign(N,vector<U64>(NW));
 #pragma omp parallel for schedule(static)
 for(int i=0;i<N;i++){
  auto& a=adj[i];for(auto v:P[i].pts){auto&b=point[v];for(int k=0;k<NW;k++)a[k]|=b[k];}
  for(auto&x:a)x=~x;if(N%64)a.back()&=(1ull<<(N%64))-1;
 }
}
struct Job{int i,j;vector<int> stab;};
vector<Job> jobs;
void pairjobs(){
 for(int oi=0;oi<(int)reps.size();oi++){
  int i=reps[oi];vector<bool>seen(N);long long nj=0;
  for(int j=0;j<N;j++)if(oid[j]>=oi&&(adj[i][j>>6]>>(j&63)&1)&&!seen[j]){
   vector<int>stab;for(int g:stabs[oi]){int k=image(j,G[g]);assert(oid[k]==oid[j]);seen[k]=true;if(k==j)stab.push_back(g);}assert(!stab.empty());jobs.push_back({i,j,move(stab)});nj++;
  }
  cerr<<"pair jobs orbit "<<oi<<" "<<nj<<"\n";
 }
 cerr<<"total pair jobs "<<jobs.size()<<"\n";
}
struct Triple{int i,j,k;};
vector<Triple> triples;
void make_triples(){for(auto&job:jobs){int i=job.i,j=job.j;vector<bool>seen(N);for(int w=0;w<NW;w++){U64 x=adj[i][w]&adj[j][w];while(x){int k=w*64+__builtin_ctzll(x);x&=x-1;if(oid[k]<oid[j]||seen[k])continue;triples.push_back({i,j,k});if(job.stab.size()>1)for(int g:job.stab)seen[image(k,G[g])]=true;}}}cerr<<"triple jobs "<<triples.size()<<"\n";}
constexpr int MAXWORDS=32;
struct Row{U64 pos[MAXWORDS],neg[MAXWORDS];};
struct Scratch{
 array<uint16_t,1024> degree,sole;
 vector<int> cand,forced,order;
 vector<U64> avail;
 Row rows[1024],basis[64*MAXWORDS];
 bool present[64*MAXWORDS];
 Scratch(){cand.reserve(2048);forced.reserve(1024);order.reserve(1024);avail.resize(NW);}
};
int firstbit(Row const&r,int w,int nw){for(;w<nw;w++){U64 x=r.pos[w]|r.neg[w];if(x)return w*64+__builtin_ctzll(x);}return -1;}
// Rational rank upper bound from explicitly verified integer nullspace lifts.
bool real_modp(Scratch const&sc,int prime){
 int m=sc.cand.size(),n=sc.order.size();vector<vector<int>> a(n,vector<int>(m+1));
 array<int,1024> idx;idx.fill(-1);for(int i=0;i<n;i++){idx[sc.order[i]]=i;a[i][m]=1;}
 for(int j=0;j<m;j++)for(auto p:P[sc.cand[j]].pts){assert(idx[p]>=0);a[idx[p]][j]=1;}
 vector<vector<int>> b(m);int rank=0;bool inconsistent=false;
 for(auto&r:a){for(int j=0;j<=m;j++)if(r[j]){
  if(j==m){inconsistent=true;break;}
  if(b[j].empty()){int inv=1;while((long long)inv*r[j]%prime!=1)inv++;for(int k=j;k<=m;k++)r[k]=(long long)r[k]*inv%prime;b[j]=move(r);rank++;break;}
  int f=r[j];for(int k=j;k<=m;k++){int v=(r[k]-(long long)f*b[j][k])%prime;r[k]=v<0?v+prime:v;}
 }}
 if(!inconsistent)return false;if(rank==m)return true;
 for(int f=0;f<m;f++)if(b[f].empty()){
  vector<int> v(m);v[f]=1;
  for(int j=m-1;j>=0;j--)if(!b[j].empty()){
   long long sum=0;for(int k=j+1;k<m;k++)sum+=(long long)b[j][k]*v[k];int x=(-sum)%prime;if(x<0)x+=prime;if(x>prime/2)x-=prime;v[j]=x;
  }
  bool lifted=false;
  for(int d=1;d<=128&&!lifted;d++){
   if(d%prime==0)continue;
   array<long long,1024> sum{};for(int j=0;j<m;j++)if(v[j]){int c=(long long)v[j]*d%prime;if(c<0)c+=prime;if(c>prime/2)c-=prime;if(c)for(auto p:P[sc.cand[j]].pts)sum[p]+=c;}
   lifted=true;for(auto p:sc.order)if(sum[p]){lifted=false;break;}
  }
  if(!lifted)return false;
 }
 return true;
}
// 0 propagation; 1 unresolved rank; 2 mod-3 survivor; 3 mod-3 rational rank; 4 other-prime rational rank.
int test(Triple const&t,Scratch&sc){
 Bits covered;for(int w=0;w<16;w++)covered[w]=P[t.i].bits[w]|P[t.j].bits[w]|P[t.k].bits[w];
 for(int w=0;w<NW;w++)sc.avail[w]=adj[t.i][w]&adj[t.j][w]&adj[t.k][w];
 // Unique available member at a point must be saturated; all intersecting members then have zero weight.
 while(true){
  sc.cand.clear();sc.degree.fill(0);sc.sole.fill(0);
  for(int w=0;w<NW;w++){U64 x=sc.avail[w];while(x){int j=w*64+__builtin_ctzll(x);x&=x-1;sc.cand.push_back(j);for(auto p:P[j].pts){sc.degree[p]++;sc.sole[p]=j;}}}
  sc.forced.clear();sc.order.clear();
  for(int w=0;w<16;w++){U64 x=maskPoints[w]&~covered[w];while(x){int p=w*64+__builtin_ctzll(x);x&=x-1;if(sc.degree[p]==0)return 0;if(sc.degree[p]==1)sc.forced.push_back(sc.sole[p]);sc.order.push_back(p);}}
  if(sc.order.empty())return 2;
  if(sc.forced.empty())break;
  sort(sc.forced.begin(),sc.forced.end());sc.forced.erase(unique(sc.forced.begin(),sc.forced.end()),sc.forced.end());
  for(int j:sc.forced){for(int w=0;w<16;w++){if(covered[w]&P[j].bits[w])return 0;covered[w]|=P[j].bits[w];}for(int w=0;w<NW;w++)sc.avail[w]&=adj[j][w];}
 }
 int m=sc.cand.size(),nw=(m+1+63)/64;assert(nw<=MAXWORDS);int rw=m>>6;U64 rb=1ull<<(m&63);
 for(int p:sc.order){auto&r=sc.rows[p];for(int w=0;w<nw;w++)r.pos[w]=r.neg[w]=0;r.pos[rw]=rb;}
 for(int j=0;j<m;j++){int w=j>>6;U64 b=1ull<<(j&63);for(auto p:P[sc.cand[j]].pts)sc.rows[p].pos[w]|=b;}
 // Low-degree equations first, then exact elimination in GF(3).
 sort(sc.order.begin(),sc.order.end(),[&](int a,int b){return sc.degree[a]<sc.degree[b];});
 fill(sc.present,sc.present+m,false);int rank=0;bool inconsistent=false;
 for(int p:sc.order){Row&r=sc.rows[p];int w=0;while(true){int j=firstbit(r,w,nw);if(j<0)break;if(j==m){inconsistent=true;break;}assert(j<m);w=j>>6;bool neg=(r.neg[w]>>(j&63))&1;
   if(!sc.present[j]){rank++;sc.present[j]=true;for(int a=w;a<nw;a++){sc.basis[j].pos[a]=neg?r.neg[a]:r.pos[a];sc.basis[j].neg[a]=neg?r.pos[a]:r.neg[a];}break;}
   auto& b=sc.basis[j];
   if(neg){for(int a=w;a<nw;a++){U64 x=r.pos[a],y=r.neg[a],u=b.pos[a],v=b.neg[a],z=~(x|y),zz=~(u|v);r.pos[a]=(x&zz)|(z&u)|(y&v);r.neg[a]=(y&zz)|(z&v)|(x&u);}}
   else{for(int a=w;a<nw;a++){U64 x=r.pos[a],y=r.neg[a],u=b.neg[a],v=b.pos[a],z=~(x|y),zz=~(u|v);r.pos[a]=(x&zz)|(z&u)|(y&v);r.neg[a]=(y&zz)|(z&v)|(x&u);}}
  }
 }
 if(!inconsistent)return 2;
 if(rank==m)return 3;
 for(int f=0;f<m;f++)if(!sc.present[f]){
  vector<int> v(m);v[f]=1;
  for(int j=m-1;j>=0;j--)if(sc.present[j]){
   auto& b=sc.basis[j];int sum=0;
   for(int k=j+1;k<m;k++)if(v[k]){
    U64 bit=1ull<<(k&63);int w=k>>6;
    if(b.pos[w]&bit)sum+=v[k];if(b.neg[w]&bit)sum-=v[k];
   }
   int x=(-sum)%3;if(x==2)x=-1;if(x==-2)x=1;v[j]=x;
  }
  array<int,1024> sum{};for(int j=0;j<m;j++)if(v[j])for(auto p:P[sc.cand[j]].pts)sum[p]+=v[j];
  for(auto p:sc.order)if(sum[p]){for(int prime:{5,7,11,13,17,101,1009,65521})if(real_modp(sc,prime))return 4;return 1;}
 }
 return 3;
}
int main(int argc,char**argv){generate();group();adjacency();pairjobs();make_triples();long long start=argc>1?stoll(argv[1]):0, end=argc>2?min((long long)triples.size(),stoll(argv[2])):(long long)triples.size();
 atomic<long long>counts[5]{};auto begin=chrono::steady_clock::now();
 #pragma omp parallel
 {
  auto sc=make_unique<Scratch>();
  #pragma omp for schedule(dynamic,64)
  for(long long k=start;k<end;k++){
   int res=test(triples[k],*sc);counts[res]++;
   if(res==1||res==2||res==4){
    #pragma omp critical
    cerr<<"SURVIVOR "<<k<<" "<<triples[k].i<<" "<<triples[k].j<<" "<<triples[k].k<<"\n";
   }
   if((k-start)%100000==0){
    #pragma omp critical
    cerr<<"progress "<<k<<" counts "<<counts[0]<<" "<<counts[1]<<" "<<counts[2]<<" "<<counts[3]<<" "<<counts[4]<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
   }
  }
 }
 cerr<<"FINAL "<<start<<" "<<end<<" counts "<<counts[0]<<" "<<counts[1]<<" "<<counts[2]<<" "<<counts[3]<<" "<<counts[4]<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
}
