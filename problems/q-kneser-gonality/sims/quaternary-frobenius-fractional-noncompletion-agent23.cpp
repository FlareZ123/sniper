// Agent23: exact unrestricted obstruction for both quaternary Frobenius twists.
// Candidate generator uses Agent32's prefix enumeration and symmetry reductions.
#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <algorithm>
using namespace std;
int twist=1; int inv64[64],sig[64],tau[64],we[64],wd[16],prim;
using BS=array<uint64_t,16>;
using V=array<int,5>;
int m64[64][64],m4[4][1024],ff[64],fc[64],h[4],basis[2];
int mul64(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&64)a^=67;}return c;}
int tr(int a){int b=m64[m64[a][a]][m64[a][a]];int c=m64[m64[b][b]][m64[b][b]];return a^b^c;}
vector<BS> forb;
BS sh(const BS&b,int t){BS c{};int s=t&63;for(int i=0;i<16;i++){auto x=b[i^(t>>6)];
 if(s&1)x=((x&0x5555555555555555ULL)<<1)|((x&0xAAAAAAAAAAAAAAAAULL)>>1);
 if(s&2)x=((x&0x3333333333333333ULL)<<2)|((x&0xCCCCCCCCCCCCCCCCULL)>>2);
 if(s&4)x=((x&0x0F0F0F0F0F0F0F0FULL)<<4)|((x&0xF0F0F0F0F0F0F0F0ULL)>>4);
 if(s&8)x=((x&0x00FF00FF00FF00FFULL)<<8)|((x&0xFF00FF00FF00FF00ULL)>>8);
 if(s&16)x=((x&0x0000FFFF0000FFFFULL)<<16)|((x&0xFFFF0000FFFF0000ULL)>>16);
 if(s&32)x=(x<<32)|(x>>32);c[i]=x;}return c;}
int mf(int a,int v){int x=wd[v&15],y=ff[v>>4];int u=m64[a][x]^m64[m64[a][sig[a]]][y],w=m64[sig[a]][y];return fc[u]|((fc[w]>>2)<<6);}
int J(int z){int y=ff[z<<2];return y^tau[y];}
int G(int t,int y){return m64[sig[t]][y]^m64[t][tau[y]];}
int norm(int v){assert(v);int t=v;while(t>=4)t>>=2;for(int a=1;a<4;a++)if(m4[a][t]==1)return a;abort();}
int Qt(int t,int v){int y=ff[v>>4],x=wd[v&15]^G(t,y);assert(we[x]>=0);return we[x]|(v&~15);}
int Pt(int t,int w){return fc[ff[w&63]^m64[t][J(w>>6)]]|(w&~63);}
int eval(const V&a,int v){int r=0;for(int i=0;i<5;i++){r^=m4[v&3][a[i]];v>>=2;}return r;}
void init(){
 for(int a=0;a<64;a++)for(int b=0;b<64;b++)m64[a][b]=mul64(a,b);
 int w=0;for(int a=2;a<64;a++)if(m64[a][a]==(a^1)){w=a;break;}assert(w==58);
 h[0]=0;h[1]=1;h[2]=w;h[3]=w^1;int t=2,t2=m64[t][t];
 for(int a=0;a<64;a++){ff[a]=h[a&3]^m64[h[(a>>2)&3]][t]^m64[h[(a>>4)&3]][t2];fc[ff[a]]=a;}
 for(int a=0;a<64;a++)assert(ff[fc[a]]==a);
 basis[0]=t^tr(t);basis[1]=t2^tr(t2);
 assert(basis[0]==3&&basis[1]==5&&tr(basis[0])==0&&tr(basis[1])==0);
 fill(we,we+64,-1);for(int a=0;a<16;a++){wd[a]=m64[h[a&3]][basis[0]]^m64[h[(a>>2)&3]][basis[1]];we[wd[a]]=a;}
 for(int a=0;a<64;a++){int b=a;for(int i=0;i<twist;i++)b=m64[m64[b][b]][m64[b][b]];sig[a]=b;tau[b]=a;}
 for(int a=1;a<64;a++){int b=1;while(m64[a][b]!=1)b++;inv64[a]=b;}
 for(int a=2;a<64;a++){int b=a,k=1;while(b!=1){b=m64[a][b];k++;}if(k==63){prim=a;break;}}
 assert(prim>0);
 for(int a=0;a<4;a++)for(int v=0;v<1024;v++){int z=0;for(int i=0;i<5;i++)z|=fc[m64[h[a]][h[(v>>(2*i))&3]]]<<(2*i);m4[a][v]=z;}
 forb.resize(1024*1024);
 for(int j=0;j<5;j++)for(int v=1<<(2*j);v<(2<<(2*j));v++){
  BS b{};for(int a=0;a<64;a++){int z=mf(a,v);b[z/64]|=1ULL<<(z%64);}
  int count=0;for(auto u:b)count+=__builtin_popcountll(u);assert(count==64);
  for(int s=0;s<1024;s++)forb[v*1024+s]=sh(b,s);
 }
}
bool allowed(const V&c){
 for(int j=0;j<5;j++)for(int v=1<<(2*j);v<(2<<(2*j));v++){
  int w=eval(c,v);if((forb[v*1024][w/64]>>(w%64))&1)return false;
 }return true;
}
BS options(const V&c,int j){
 BS b{};int n=1<<(2*j);
 for(int v=n;v<2*n;v++){int s=eval(c,v);const BS&t=forb[v*1024+s];for(int w=0;w<16;w++)b[w]|=t[w];
  bool full=true;for(int w=0;w<16;w++)full&=(b[w]==~0ULL);if(full)break;}
 for(auto&u:b)u=~u;return b;
}
uint64_t code(const V&c){uint64_t r=0;for(int i=0;i<5;i++)r|=(uint64_t)c[i]<<(10*i);return r;}
V decode(uint64_t u){V c{};for(int i=0;i<5;i++){c[i]=u&1023;u>>=10;}return c;}
int proj(const V&c){return (c[0]>>6)|((c[1]>>6)<<4);}
int rank2(int p){int a=p&15,b=p>>4;if(!a&&!b)return 0;for(int c=0;c<4;c++)if((m4[c][a<<6]>>6)==b)return 1;if(!a)return 1;return 2;}
uint64_t total[6]={},zcount[2]={};
vector<uint64_t> reps[256];
void rec(V&c,int j,int p,int z){
 total[j]++;
 if(j==5){assert(allowed(c));assert(proj(c)==p);assert(allowed(c));
  reps[p].push_back(code(c));return;
 }
 c[j]=0;BS mask=options(c,j);
 for(int w=0;w<16;w++){uint64_t m=mask[w];while(m){int i=__builtin_ctzll(m);m&=m-1;c[j]=64*w+i;rec(c,j+1,p,z);}}
}
void check(int t,const int* weights,int64_t expected,int n3,int n4,int sp){
 twist=t;fill(total,total+6,0);for(auto& r:reps)r.clear();init(); int special=0;
 for(int a=1;a<16;a++)for(int b=1;b<16;b++){
  int p=a|(b<<4);if(rank2(p)!=2)continue;
  int h0=wd[1]^J(a),h1=wd[4]^J(b);
  if(h0 || h1){for(int z=0;z<2;z++){V c{};c[0]=(a<<6)|(h0?0:z);c[1]=(b<<6)|(h0?z:0);rec(c,2,p,z);}}
  else{special=p;V c{};c[0]=a<<6;c[1]=b<<6;rec(c,2,p,0);c[1]|=1;rec(c,2,p,1);c[0]|=1;for(int j=0;j<64;j++){c[1]=(b<<6)|j;rec(c,2,p,j);}}
 }
 assert(special==sp && total[2]==424 && total[3]==(uint64_t)n3 && total[4]==(uint64_t)n4 && total[5]==120174);
 vector<int> inputs;int vi[1024];fill(vi,vi+1024,-1);
 for(int j=0;j<5;j++)for(int v=1<<(2*j);v<(2<<(2*j));v++){vi[v]=inputs.size();inputs.push_back(v);}
 assert(inputs.size()==341);
 int nr0=341*1024;vector<int> parent(nr0,-1);for(int v:inputs)for(int w=0;w<1024;w++)if(!((forb[v*1024][w>>6]>>(w&63))&1))parent[vi[v]*1024+w]=vi[v]*1024+w;
 auto find=[&](int a){assert(parent[a]>=0);while(parent[a]!=a){parent[a]=parent[parent[a]];a=parent[a];}return a;};
 for(int v:inputs)for(int gen=0;gen<7;gen++){
  int raw=gen<6?Qt(1<<gen,v):((v&15)|(fc[m64[inv64[sig[prim]]][ff[v>>4]]]<<4));int lam=norm(raw),v2=m4[lam][raw];assert(vi[v2]>=0);
  for(int w=0;w<1024;w++)if(parent[vi[v]*1024+w]>=0){int w2=gen<6?(Pt(1<<gen,w)^mf(1<<gen,raw)):(fc[m64[prim][ff[w&63]]]|(w&~63));w2=m4[lam][w2];int i=vi[v]*1024+w,j=vi[v2]*1024+w2;assert(parent[j]>=0);parent[find(i)]=find(j);}
 }
 vector<int> oid(nr0,-1),osize;for(int i=0;i<nr0;i++)if(parent[i]>=0){int j=find(i);if(oid[j]<0){oid[j]=osize.size();osize.push_back(0);}oid[i]=oid[j];osize[oid[i]]++;}
 assert(osize.size()==160);assert(count(osize.begin(),osize.end(),1)==5);assert(count(osize.begin(),osize.end(),63)==5);assert(count(osize.begin(),osize.end(),64)==70);assert(count(osize.begin(),osize.end(),4032)==80);
 int64_t target=0;for(int i=0;i<160;i++)target+=(int64_t)osize[i]*weights[i];assert(target==expected && target<0);
 int64_t lo=INT64_MAX,hi=INT64_MIN;int nn=0;
 for(int p=0;p<256;p++)for(auto u:reps[p]){V c=decode(u);int64_t cost=0;
  for(int v:inputs){int w=eval(c,v),k=oid[vi[v]*1024+w];assert(k>=0);cost+=weights[k];}
  assert(cost>=0);lo=min(lo,cost);hi=max(hi,cost);nn++;
 }assert(nn==120174);
 cout<<"twist "<<twist<<" representatives "<<nn<<" cost min "<<lo<<" max "<<hi<<" target "<<target<<" PASS\n";
}
int main(){
 const int w1[160]={89,0,0,0,-3,-37,34,0,-3,34,-37,0,-19,44,0,0,-37,44,-37,89,34,0,-19,34,0,-3,0,0,0,0,0,-3,44,0,0,0,-135,44,33,44,33,0,-118,0,0,0,33,-53,0,0,-19,0,44,-3,89,-3,-37,0,34,0,-37,0,34,0,0,0,44,0,33,44,-135,0,-53,33,0,44,0,0,-118,33,-63,-63,-34,-63,-34,0,5,5,0,37,8,8,37,11,84,11,8,37,37,8,0,5,0,5,37,8,37,8,8,37,8,37,11,11,84,30,-44,-44,-44,0,0,0,-25,-30,-25,-25,-29,-25,-29,-29,0,5,0,5,11,11,84,37,8,37,8,8,37,8,37,30,-44,-44,-44,0,0,0,-25,-29,-29,-29,-25,-25,-30,-25};
 check(1,w1,-17947,155986,2800164,108);
 const int w2[160]={46,0,0,-19,17,0,-2,-19,17,-2,0,22,0,-10,0,0,0,0,-10,0,46,-2,22,-2,0,17,0,-19,0,-19,0,17,0,0,21,21,-63,0,17,0,17,-26,0,0,21,17,0,-59,-19,22,-19,0,-10,17,46,17,0,0,-2,0,0,0,-2,0,21,0,0,21,17,0,-63,0,0,-59,17,21,0,0,-26,17,-31,-31,-17,-31,-17,0,2,2,-1,4,19,19,4,5,42,5,19,4,4,19,0,2,-1,2,5,42,5,4,19,4,19,19,4,19,4,17,-21,-21,-21,-15,-15,-12,-15,0,0,0,-13,-13,-16,-13,0,2,-1,2,19,4,19,4,4,19,4,19,5,5,42,17,-21,-21,-21,-12,-15,-15,-15,-13,-16,-13,-13,0,0,0};
 check(2,w2,-2668,155984,2867301,45);
}
