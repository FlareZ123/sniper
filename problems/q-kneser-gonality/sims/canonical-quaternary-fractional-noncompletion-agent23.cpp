// Agent23: exact integer separating certificate. Candidate generator adapted
// from Agent32 canonical-core-quaternary-agent32.cpp; no LP solver required.
#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <algorithm>

using namespace std;
int beta=1;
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
int mf(int a,int v){int x=m64[h[v&3]][basis[0]]^m64[h[(v>>2)&3]][basis[1]],y=ff[v>>4];int u=m64[a][x]^m64[m64[beta][m64[a][a]]][y],w=m64[a][y];return fc[u]|((fc[w]>>2)<<6);}
int eval(const V&a,int v){int r=0;for(int i=0;i<5;i++){r^=m4[v&3][a[i]];v>>=2;}return r;}
void init(){
 for(int a=0;a<64;a++)for(int b=0;b<64;b++)m64[a][b]=mul64(a,b);
 int w=0;for(int a=2;a<64;a++)if(m64[a][a]==(a^1)){w=a;break;}assert(w==58);
 h[0]=0;h[1]=1;h[2]=w;h[3]=w^1;int t=2,t2=m64[t][t];
 for(int a=0;a<64;a++){ff[a]=h[a&3]^m64[h[(a>>2)&3]][t]^m64[h[(a>>4)&3]][t2];fc[ff[a]]=a;}
 for(int a=0;a<64;a++)assert(ff[fc[a]]==a);
 basis[0]=t^tr(t);basis[1]=t2^tr(t2);
 assert(basis[0]==3&&basis[1]==5&&tr(basis[0])==0&&tr(basis[1])==0);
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
 if(j==5){assert(allowed(c));assert(proj(c)==p);assert((c[1]&63)==z);
  zcount[z]++;reps[p].push_back(code(c));
  return;
 }
 c[j]=0;BS mask=options(c,j);
 for(int w=0;w<16;w++){uint64_t m=mask[w];while(m){int i=__builtin_ctzll(m);m&=m-1;c[j]=64*w+i;rec(c,j+1,p,z);}}
}
void check(int beta0,const int* weights,int64_t expected,int n3,int n4,int n5,int z0,int z1){
 beta=beta0; fill(total,total+6,0);fill(zcount,zcount+2,0);for(auto& r:reps)r.clear();
 init();
 for(int a=1;a<16;a++)for(int b=1;b<16;b++){
  int p=a|(b<<4);if(rank2(p)!=2)continue;
  for(int z=0;z<2;z++){V c{};c[0]=a<<6;c[1]=(b<<6)|z;rec(c,2,p,z);}
 }
 assert(tr(beta)==1); assert(total[5]==(uint64_t)n5);
 vector<int> inputs;int vi[1024];fill(vi,vi+1024,-1);
 for(int j=0;j<5;j++)for(int v=1<<(2*j);v<(2<<(2*j));v++){vi[v]=inputs.size();inputs.push_back(v);}
 assert(inputs.size()==341);
 int coset[1024][1024]; vector<array<int,16>> cosrep(341);
 for(int v:inputs){fill(coset[v],coset[v]+1024,-1);int c=0;
  for(int w=0;w<1024;w++)if(coset[v][w]<0){cosrep[vi[v]][c]=w;for(int a=0;a<64;a++){int u=w^mf(a,v);assert(coset[v][u]<0);coset[v][u]=c;}c++;}assert(c==16);
 }
 vector<int> parent(5115);for(int i=0;i<5115;i++)parent[i]=i;
 auto find=[&](int a){while(parent[a]!=a){parent[a]=parent[parent[a]];a=parent[a];}return a;};
 for(int v:inputs)for(int c=1;c<16;c++)for(int s=1;s<64;s++){
  int inv=1;while(m64[s][inv]!=1)inv++;
  int raw=(v&15)|(fc[m64[inv][ff[v>>4]]]<<4);int lead=raw;while(lead>=4)lead>>=2;int lam=1;while((m4[lam][lead])!=1)lam++;
  int v2=m4[lam][raw],w=cosrep[vi[v]][c],w2=m4[lam][fc[m64[s][ff[w&63]]]|(w&~63)];int c2=coset[v2][w2];assert(vi[v2]>=0&&c2>0);
  int i=vi[v]*15+c-1,j=vi[v2]*15+c2-1;parent[find(i)]=find(j);
 }
 int oid[5115];fill(oid,oid+5115,-1);vector<int> osize;for(int i=0;i<5115;i++){int j=find(i);if(oid[j]<0){oid[j]=osize.size();osize.push_back(0);}oid[i]=oid[j];osize[oid[i]]++;}
 assert(osize.size()==155); assert(count(osize.begin(),osize.end(),1)==75); assert(count(osize.begin(),osize.end(),63)==80);
 int64_t target=0; for(int i=0;i<155;i++)target+=(int64_t)osize[i]*weights[i];
 assert(target==expected && target<0);
 int64_t lo=INT64_MAX,hi=INT64_MIN; int zero=0,nn=0;
 for(int p=0;p<256;p++)for(auto u:reps[p]){V c=decode(u);int64_t cost=0;
  for(int v:inputs){int w=eval(c,v),k=coset[v][w];assert(k>0);cost+=weights[oid[vi[v]*15+k-1]];}
  assert(cost>=0);lo=min(lo,cost);hi=max(hi,cost);zero+=(cost==0);nn++;
 }
 assert(nn==n5);assert(total[2]==360 && total[3]==(uint64_t)n3 && total[4]==(uint64_t)n4);assert(zcount[0]==(uint64_t)z0 && zcount[1]==(uint64_t)z1);
 cout<<"beta "<<beta<<" representatives "<<nn<<"; cost min "<<lo<<", max "<<hi<<", zero "<<zero<<"; target per 64 "<<target<<"; PASS\n";
}
int main(){
 const int w1[155]={14182,504,504,-12775,0,-12775,0,-12775,0,0,-12775,0,0,-10507,-10507,-12775,0,-12775,14182,0,0,0,504,0,-10507,-12775,504,-12775,-10507,0,0,-11382,0,0,-34853,0,1393,0,1393,-13867,-11382,-11382,0,1393,-13867,-12775,0,-12775,0,0,14182,0,-12775,-10507,0,504,-12775,504,0,-10507,0,-11382,0,0,1393,0,-34853,-11382,-13867,1393,0,0,-11382,-13867,1393,1278,1278,-2215,1278,-2215,819,819,2268,-819,504,0,-819,0,0,0,0,0,0,0,0,819,2268,819,-819,0,-819,504,0,0,0,0,0,0,0,0,0,0,0,112,112,112,1750,1190,1190,1190,-448,-2485,-1393,-1393,-1393,819,2268,819,-819,504,-819,0,0,0,0,0,0,0,0,0,0,0,0,112,112,112,1750,-1393,-1393,-1393,-2485,-448,1190,1190,1190};
 check(1,w1,-52976,131867,2259742,62664,45360,17304);
 const int w2[155]={1951,-1572,-704,-801,1,-1489,1867,1144,1191,2563,1981,1198,1,-1622,1,632,652,-1004,-433,1,1921,-1087,1712,2548,2527,-12404,-266,1921,1,-1254,-5814,2194,2194,1,-820,-268,1598,-1426,-2247,2913,1047,926,-1761,1,1,-595,2120,-1168,1202,1301,2149,727,-3906,1867,-1119,-14,-3906,1,-1119,1852,1,-1182,2507,-558,1867,-1099,-1376,1588,-1376,-1379,1,1534,2536,-8874,1896,-733,-788,448,1,1,229,-108,591,-205,-309,1,-526,560,72,1,245,417,-27,1,-326,-772,166,-298,174,-29,749,-264,-202,152,-197,-625,344,-30,1,692,413,-491,-459,-11,-252,620,225,554,-39,721,-402,368,-89,286,1,22,-126,-377,514,-273,709,540,140,-16,-45,-1179,207,-357,353,1,-114,-527,173,309,-657,1,1,-96,-444,-309,-141,1,272,58,510};
 check(2,w2,-4743,131332,2216364,42820,27468,15352);
 const int w7[155]={-30,-1586,1,1,-234,-469,-265,307,283,276,-188,158,506,190,976,245,1,-200,1,22,-651,507,32,-231,-649,-225,-181,37,32,-9,1,691,235,-260,876,-438,-247,1,1,691,-204,-260,437,1,-247,-862,939,1,822,-243,147,-501,-862,2965,1,438,-243,320,-501,649,-797,1,170,1,51,1,-199,170,1,-797,-1667,-199,1,51,1,1,1,1,-484,-466,136,691,-233,-191,358,-73,1,-278,113,1,-19,372,1,-82,393,-54,227,1,271,1,-204,1,264,260,146,-136,168,-338,-144,-504,408,-239,-328,277,233,1,-491,-5,-295,547,-246,462,273,84,-83,265,116,294,1,-810,-217,140,519,-282,-226,578,91,-185,1,-335,175,149,-206,-616,1,256,-794,-147,94,243,1,-147,-64,231,1};
 check(7,w7,-4805,131673,2251834,54290,38556,15734);
 const int w15[155]={85,1,1,1,-33,1,1,1,-33,1,1,83,1,1,1,1,14,1,-501,-8,14,-8,1,1,42,1,1,1,42,1,1,48,1,1,1,-12,3,1,1,-101,48,1,1,1,-14,1,1,1,34,28,41,28,1,-68,1,-68,1,-68,1,-68,1,48,1,1,3,-12,1,1,-14,1,1,1,48,-101,1,-177,1,81,126,1,100,-57,-57,25,1,7,7,78,-36,-202,1,-36,78,-202,1,-43,55,-43,150,-84,150,1,62,-45,34,1,1,62,-45,34,20,6,-88,-110,-46,1,1,15,173,-77,85,-84,24,21,-33,-30,66,-30,33,1,33,90,-134,131,1,1,1,-134,131,1,-88,6,20,1,-46,-110,1,24,21,-33,-84,85,15,173,-77};
 check(15,w15,-15,131662,2252664,54716,39060,15656);
 // Verify Frobenius orbits cover the entire trace-one set.
 bool seen[64]={};for(int b:{1,2,7,15}){int a=b;do{assert(!seen[a] && tr(a)==1);seen[a]=true;a=m64[a][a];}while(a!=b);}
 for(int a=0;a<64;a++)assert(seen[a]==(tr(a)==1));
}
