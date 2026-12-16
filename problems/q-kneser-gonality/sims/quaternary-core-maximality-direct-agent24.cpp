// Independent direct point-avoidance enumeration of the same F4 core.
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <array>
#include <algorithm>
using namespace std; using U=uint64_t;
const int q[4][4]={{0,0,0,0},{0,1,2,3},{0,2,3,1},{0,3,1,2}};
const int beta0[6]={52,20,21,26,39,42};
const int A[6][9]={{0,0,0,0,0,0,0,2,0},{0,1,0,0,3,0,0,2,0},{0,0,3,2,0,0,1,1,2},{0,0,3,2,1,1,3,0,3},{2,1,2,2,1,0,2,3,2},{0,1,1,0,2,2,2,0,1}};
int prod[64][64],sm[4][64],f[64][16],off[64][64],g[64][64],ne[256][16],pe[4096][16];
int times(int a,int b){int v[3]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++){int z=q[(a>>(2*i))&3][(b>>(2*j))&3];if(i+j>=3)z=q[z][2];v[(i+j)%3]^=z;}return v[0]+4*v[1]+16*v[2];}
int trace(int a){return a&3;}
int cut(int a){return a&15;}
int eval(int c0,int c1,int c2,int w){return sm[w&3][c0]^sm[(w>>2)&3][c1]^sm[w>>4][c2];}
int next(U &m){int t=__builtin_ctzll(m);m&=m-1;return t;}
vector<int>N;
vector<int> W={1,4,5,7,6,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31};
void init(){for(int a=0;a<64;a++)for(int b=0;b<64;b++)prod[a][b]=times(a,b);for(int c=0;c<4;c++)for(int x=0;x<64;x++)sm[c][x]=prod[c][x];
 for(int a=0;a<64;a++){
  int beta=0;for(int j=0;j<6;j++)if(a>>j&1)beta^=beta0[j];for(int x=0;x<16;x++)f[a][x]=prod[beta][x];
  int col[3]={};for(int k=0;k<6;k++)if(a>>k&1)for(int j=0;j<3;j++)for(int i=0;i<3;i++)col[j]^=A[k][3*i+j]<<(2*i);
  for(int w=0;w<64;w++){g[a][w]=trace(prod[a][w])+4*trace(prod[4][prod[a][w]]);off[a][w]=eval(col[0],col[1],col[2],w);}
  // Verify normalization rank directly: G(1)=(a0,omega*a2), G(t)=(omega*a2,omega*a1).
  assert(g[a][1]==((a&3)+4*q[2][a>>4]));assert(g[a][4]==(q[2][a>>4]+4*q[2][(a>>2)&3]));
 }
 for(int n=0;n<256;n++){bool good=true;for(int u=0;u<16;u++){int v=sm[u&3][n&15]^sm[u>>2][n>>4];ne[n][u]=v;if(u&&(v==0||v==u))good=false;}if(good)N.push_back(n);}assert(N.size()==124);
 for(int p=0;p<4096;p++)for(int u=0;u<16;u++)pe[p][u]=sm[u&3][p&63]^sm[u>>2][p>>6];
}
struct Result{U tested=0,pairs=0,all=0,triples=0,good=0;};
Result run(int n){Result r;int Y[21][64],Z[21][64];U masks[21];
 // In the graph x=N(u+D w), D(1)=0, D(t)=(d,0), D(t^2) arbitrary.
 // Use original graph v=P u+B w, not shifted B'.
 for(int d=0;d<4;d++)for(int e=0;e<16;e++){
  for(int i=0;i<21;i++){int w=W[i],dw=eval(0,d,e,w);for(int a=0;a<64;a++){Y[i][a]=g[a][w];Z[i][a]=f[a][ne[n][g[a][w]^dw]]^off[a][w];}}
  auto get=[&](int i,int p){U bad=0;int w=W[i];for(int a=0;a<64;a++){int v=Z[i][a]^pe[p][Y[i][a]];bad|=(1ULL<<v)|(1ULL<<(v^w));}return ~bad;};
  for(int p=0;p<4096;p++){
   r.tested++;bool ok=true;for(int i=0;i<5;i++){masks[i]=get(i,p);if(!masks[i]){ok=false;break;}}if(!ok)continue;
   vector<array<int,2>> pairs;
   for(U x=masks[0];x;){int b0=next(x);for(U y=masks[1];y;){int b1=next(y);bool hit=false;for(int i=2;i<5;i++)if(!(masks[i]>>eval(b0,b1,0,W[i])&1)){hit=true;break;}if(!hit)pairs.push_back({b0,b1});}}
   if(pairs.empty())continue;r.pairs+=pairs.size();
   // Solve third column from remaining constraints, with bitset intersection instead of enumerating all b2.
   for(int i=5;i<21;i++){masks[i]=get(i,p);if(!masks[i]){ok=false;break;}}if(!ok)continue;r.all++;
   for(auto b:pairs){U choices=masks[5];r.triples+=__builtin_popcountll(choices);for(int i=6;i<21&&choices;i++){
    int w=W[i],base=eval(b[0],b[1],0,w);U allowed=0;for(U s=choices;s;){int b2=next(s);if(masks[i]>>(base^sm[w>>4][b2])&1)allowed|=1ULL<<b2;}choices=allowed;
   }r.good+=__builtin_popcountll(choices);}
  }
 }return r;}
int main(){init();Result tot;vector<Result> rr(N.size());
 #pragma omp parallel for schedule(dynamic)
 for(int i=0;i<(int)N.size();i++)rr[i]=run(N[i]);
 for(auto r:rr){tot.tested+=r.tested;tot.pairs+=r.pairs;tot.all+=r.all;tot.triples+=r.triples;tot.good+=r.good;}
 printf("direct normalization: N=%zu D=64 tested=%llu first-line-pairs=%llu all-nonempty=%llu basis-triples=%llu compatible=%llu\n",N.size(),(unsigned long long)tot.tested,(unsigned long long)tot.pairs,(unsigned long long)tot.all,(unsigned long long)tot.triples,(unsigned long long)tot.good);
 assert(tot.tested==32505856&&tot.pairs==2588128&&tot.all==1113737&&tot.triples==17533112&&tot.good==0);
}
