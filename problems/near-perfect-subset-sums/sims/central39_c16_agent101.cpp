// Exact C16 scalar frontier for central 78/39. No input files.
// g++ -O3 -std=c++17 -mavx2 central39_c16_agent101.cpp -o c16
#include <immintrin.h>
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
using namespace std;
using I=unsigned __int128;
constexpr int M=78,R=39,H=8;
constexpr array<int,3> Q{257,769,1153};
I choose(int n,int k){I a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
int powm(int a,int b,int q){int x=1;for(;b;b>>=1,a=(long long)a*a%q)if(b&1)x=(long long)x*a%q;return x;}
int root(int q){for(int x=2;x<q;x++)if(powm(x,8,q)==q-1&&powm(x,16,q)==1)return x;assert(false);return 0;}
using Counts=array<int,8>;
using Split=array<int,8>;
using Dp=array<array<I,16>,40>;
Dp cyclic(const array<int,16>&n,int h){Dp p{};p[0][0]=1;int k=0;for(int i=0;i<h;i++)for(int t=0;t<n[i];t++){++k;for(int j=min(k,R);j>0;j--)for(int y=0;y<h;y++)p[j][(y+i)%h]+=p[j-1][y];}return p;}
bool uniform(const array<int,16>&n,int h){auto p=cyclic(n,h);for(int y=0;y<h;y++)if(p[R][y]!=choose(M,R)/h)return false;return true;}
// All possible high-bit parity vectors allowed by exact full C16 first incidence.
// Conditional sum of actual C16 coordinates in each C8 output fibre is known.
struct Aff {array<int,8> col{};int rhs=0;};
Aff parity(const Counts&n){array<int,16>a{};copy(n.begin(),n.end(),a.begin());auto p=cyclic(a,8);for(int y=0;y<8;y++)assert(p[R][y]==choose(M,R)/8);Aff b;array<int,8>lo{};for(int i=0;i<8;i++){assert(n[i]>0);array<I,8>v{},w{};for(int s=0;s<R;s++){for(int y=0;y<8;y++)w[y]=p[s][y]-v[(y-i+8)%8];v=w;}for(int y=0;y<8;y++){int d=(int)(v[(y-i+8)%8]%16);lo[y]=(lo[y]+d*n[i]*i)%16;b.col[i]|=(d&1)<<y;}}
for(int y=0;y<8;y++){int z=((int)(choose(M,R)/8%16)*(y+4)-lo[y]+16*16)%16;assert(z%8==0);b.rhs|=(z/8)<<y;}return b;}
struct alignas(32) Half {array<array<uint16_t,48>,3>p{};array<uint8_t,4> c{};};
// Multiply by each of the literal factors; reverse right polynomial for inner product.
Half build(const Counts&n,const Split&c,int offset,bool rev,const array<int,3>&w){Half h;for(int i=0;i<4;i++)h.c[i]=c[offset+i];for(int j=0;j<3;j++){int q=Q[j],deg=0;array<int,40>p{};p[0]=1;for(int i=offset;i<offset+4;i++){int u=powm(w[j],i,q);for(int k=0;k<n[i];k++){int a=k<c[i]?q-u:u;for(int d=min(R,++deg);d>0;d--)p[d]=(p[d]+a*p[d-1])%q;}}for(int d=0;d<=R;d++)h.p[j][rev?R-d:d]=p[d];}return h;}
uint32_t dot(const array<uint16_t,48>&a,const array<uint16_t,48>&b){__m256i z=_mm256_setzero_si256();for(int k=0;k<48;k+=16)z=_mm256_add_epi32(z,_mm256_madd_epi16(_mm256_load_si256((const __m256i*)(a.data()+k)),_mm256_load_si256((const __m256i*)(b.data()+k))));alignas(32) uint32_t v[8];_mm256_store_si256((__m256i*)v,z);uint32_t s=0;for(int i=0;i<8;i++)s+=v[i];return s;}
using Buckets=array<vector<Half>,256>;
void halves(const Counts&n,Split&c,int k,int end,int off,int sy,const Aff&b,const array<int,3>&w,Buckets&out){if(k==end){out[sy].push_back(build(n,c,off,off==4,w));return;}int lim=(k==0||k==1)?n[k]/2:n[k];for(int j=0;j<=lim;j++){c[k]=j;halves(n,c,k+1,end,off,sy^((j&1)?b.col[k]:0),b,w,out);}}
int main(){array<int,3>w{};for(int j=0;j<3;j++){w[j]=root(Q[j]);cerr<<Q[j]<<":"<<w[j]<<" ";}cerr<<"\n";for(int B:{15,31}){long long n1=0,n2=0,n3=0,n4=0,n5=0;for(int mask=0;mask<16;mask++){array<int,4>l=B==15?array<int,4>{32,8,31,7}:array<int,4>{24,16,23,15};Counts n{};for(int s=0;s<4;s++){int h=(B==15?(s%2?3:15):(s%2?7:11))+((mask>>s)&1);n[s]=l[s]-h;n[s+4]=h;}Aff a=parity(n);long long box=1;for(int i=0;i<8;i++){int lo=B==15?(i%2?1:7):(i%2?3:5);int hi=min(n[i]-lo,(i<2)?n[i]/2:n[i]);assert(hi>=lo);box*=hi-lo+1;}Buckets L,K;Split c{};halves(n,c,0,4,0,0,a,w,L);halves(n,c,4,8,4,0,a,w,K);long long z=0;for(int t=0;t<256;t++)for(auto&u:L[t])for(auto&v:K[t^a.rhs]){n1++;if(dot(u.p[0],v.p[0])%Q[0])continue;n2++;if(dot(u.p[1],v.p[1])%Q[1])continue;n3++;if(dot(u.p[2],v.p[2])%Q[2])continue;n4++;array<int,16>x{};for(int i=0;i<8;i++){int h=i<4?u.c[i]:v.c[i-4];x[i]=n[i]-h;x[i+8]=h;}if(!uniform(x,16))continue;for(int i=0;i<16;i++)assert(x[i]>=(B==15?(i%2?1:7):(i%2?3:5)));n5++;z++;cout<<B<<' '<<mask;for(int j:x)cout<<' '<<j;cout<<'\n';}assert(z==box);cerr<<B<<" "<<mask<<" exact "<<z<<" cumulative "<<n1<<" "<<n2<<" "<<n3<<" "<<n4<<" "<<n5<<"\n";}
cerr<<"TOTAL "<<B<<" "<<n1<<" "<<n2<<" "<<n3<<" "<<n4<<" "<<n5<<"\n";} }
