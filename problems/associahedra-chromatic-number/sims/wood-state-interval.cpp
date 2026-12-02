#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <algorithm>
using namespace std;
using U=uint16_t;
struct Graph{U s=0;array<U,16> e{};void edge(int a,int b){assert(a!=b);assert((a>>2)!=(b>>2)||(a^b)==3);e[a]|=U(1u<<b);e[b]|=U(1u<<a);}bool has(int a,int b)const{return e[a]>>b&1;}};
int op[16][16];
int Q(int a,int b){int a0=a>>3,a1=(a>>2)&1,x0=(a>>1)&1,x1=a&1,b0=b>>3,b1=(b>>2)&1,y0=(b>>1)&1,y1=b&1;int q0=a0^a1^b0,q1=a1^b0^b1^1;int d0=(a1^b0)?x0^y1:1^x1^y0;int d1=x0^y0;return 8*q0+4*q1+2*d0+d1;}
#define BITS(i,mask) for(unsigned m##i=(mask);m##i;m##i&=m##i-1)for(int i=__builtin_ctz(m##i),once##i=1;once##i;once##i=0)
int cliques(const Graph&g){int result=0;for(int m=0;m<16;m++){int v[8];for(int i=0;i<4;i++){int j=(m>>i)&1;v[2*i]=4*i+j;v[2*i+1]=4*i+(3-j);}bool ok=true;for(int i=0;i<8&&ok;i++)for(int j=0;j<i;j++)if(!g.has(v[i],v[j])){ok=false;break;}if(ok)result++;}return result;}
int main(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)op[a][b]=Q(a,b);vector<vector<Graph>> d(9);d[1].resize(4);for(int a=0;a<4;a++)d[1][a].s=1u<<(4*a);for(int n=2;n<=8;n++){unsigned count=1u<<(2*n);d[n].resize(count);array<int,17> freq{};int minEdges=105;for(unsigned w=0;w<count;w++){Graph&g=d[n][w];for(int i=1;i<n;i++){auto&L=d[i][w&((1u<<(2*i))-1)];auto&R=d[n-i][w>>(2*i)];BITS(a,L.s)BITS(b,R.s)g.s|=1u<<op[a][b];BITS(a,L.s)BITS(b,L.e[a]&~((1u<<(a+1))-1))BITS(c,R.s)g.edge(op[a][c],op[b][c]);BITS(a,R.s)BITS(b,R.e[a]&~((1u<<(a+1))-1))BITS(c,L.s)g.edge(op[c][a],op[c][b]);for(int j=1;i+j<n;j++){auto&B=d[j][(w>>(2*i))&((1u<<(2*j))-1)];auto&C=d[n-i-j][w>>(2*(i+j))];BITS(a,L.s)BITS(b,B.s)BITS(c,C.s)g.edge(op[op[a][b]][c],op[a][op[b][c]]);}}
int e=0;for(auto a:g.e)e+=__builtin_popcount(a);minEdges=min(minEdges,e/2);freq[cliques(g)]++;if(n==7&&w==65){int color[16]={1,2,1,4,0,0,3,5,3,5,4,4,3,2,5,5};for(int a=0;a<16;a++)BITS(b,g.e[a])assert(color[a]!=color[b]);}}
cout<<n<<" minE="<<minEdges<<" frequencies:";for(int i=0;i<=16;i++)if(freq[i])cout<<" "<<i<<":"<<freq[i];cout<<endl;
if(n==7)assert(freq[0]==3840);
if(n==8){array<int,17> expected={0,0,0,2560,5632,6656,16384,7168,7680,6656,5120,0,6656,0,0,0,1024};assert(freq==expected);assert(minEdges==85);}
}}
