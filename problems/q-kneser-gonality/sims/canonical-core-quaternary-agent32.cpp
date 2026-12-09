// Exhaustive canonical even-field R core coset completion obstruction, q=4,d=3.
// g++ -O3 -std=c++17 canonical-core-quaternary-agent32.cpp -o check && ./check
#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <cassert>
using namespace std;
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
int mf(int a,int v){int x=m64[h[v&3]][basis[0]]^m64[h[(v>>2)&3]][basis[1]],y=ff[v>>4];int u=m64[a][x]^m64[m64[a][a]][y],w=m64[a][y];return fc[u]|((fc[w]>>2)<<6);}
int eval(const V&a,int v){int r=0;for(int i=0;i<5;i++){r^=m4[v&3][a[i]];v>>=2;}return r;}
void init(){
 for(int a=0;a<64;a++)for(int b=0;b<64;b++)m64[a][b]=mul64(a,b);
 for(int a=1;a<64;a++){uint64_t t=0;for(int b=0;b<64;b++)t|=1ULL<<m64[a][b];assert(t==~0ULL);}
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
V scale(const V&c,int s){V d=c;for(int j=0;j<5;j++){
 int t=j<2?c[j]:eval(c,fc[m64[s][ff[1<<(2*(j-2))]]]<<4);
 d[j]=fc[m64[s][ff[t&63]]]|(t&~63);
 }return d;}
int proj(const V&c){return (c[0]>>6)|((c[1]>>6)<<4);}
int rank2(int p){int a=p&15,b=p>>4;if(!a&&!b)return 0;for(int c=0;c<4;c++)if((m4[c][a<<6]>>6)==b)return 1;if(!a)return 1;return 2;}
uint64_t total[6]={},zcount[2]={};
vector<uint64_t> reps[256],all[256];
unordered_set<uint64_t>S;
void rec(V&c,int j,int p,int z){
 total[j]++;
 if(j==5){assert(allowed(c));assert(proj(c)==p);assert((c[1]&63)==z);
  zcount[z]++;reps[p].push_back(code(c));
  if(z){for(int s=1;s<64;s++){V d=scale(c,s);assert(proj(d)==p);assert((d[1]&63)==fc[s]);
    uint64_t v=code(d);assert(S.insert(v).second);all[p].push_back(v);}}
  else{uint64_t v=code(c);assert(S.insert(v).second);all[p].push_back(v);}
  return;
 }
 c[j]=0;BS mask=options(c,j);
 for(int w=0;w<16;w++){uint64_t m=mask[w];while(m){int i=__builtin_ctzll(m);m&=m-1;c[j]=64*w+i;rec(c,j+1,p,z);}}
}
int main(){
 init();
 for(int a=1;a<16;a++)for(int b=1;b<16;b++){
  int p=a|(b<<4);if(rank2(p)!=2)continue;
  for(int z=0;z<2;z++){V c{};c[0]=a<<6;c[1]=(b<<6)|z;rec(c,2,p,z);}
 }
 assert(total[2]==360&&total[3]==131867&&total[4]==2259742&&total[5]==62664);
 assert(zcount[0]==45360&&zcount[1]==17304&&S.size()==1135512);
 assert(all[65].empty());
 vector<int>P;int supported=0;
 for(int p=1;p<256;p++)if(!all[p].empty()){supported++;if(rank2(p^65)==1)P.push_back(p);}
 assert(supported==160&&P.size()==36);
 int pairs=0,good=0;
 for(int p:P)for(int q:P)if(p<q&&rank2(p^q)==2){
  pairs++;bool hit=false;
  for(uint64_t a:reps[p]){for(uint64_t b:all[q])if(S.count(a^b)){hit=true;break;}if(hit)break;}
  good+=hit;
 }
 assert(pairs==420&&good==0);
 cout<<"prefix counts "<<total[2]<<" "<<total[3]<<" "<<total[4]<<" "<<total[5]<<"\n";
 cout<<"normalized zero/one "<<zcount[0]<<" "<<zcount[1]<<"; expanded "<<S.size()<<"\n";
 cout<<"supported P "<<supported<<"; rank-one-relative "<<P.size()<<"; pairs "<<pairs<<"; compatible "<<good<<"\n";
}
