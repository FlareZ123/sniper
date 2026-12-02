#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <algorithm>
using namespace std;
using BS=array<uint64_t,16>;using V=array<int,5>;
int m64[64][64],m4[4][1024],ff[64],fc[64],h[4],basis[2],pow16[64],eta[64],tw[64];vector<int> syms,topreps,inputs;
int mul64(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&64)a^=67;}return c;}
int power(int a,int n){int c=1;while(n){if(n&1)c=m64[c][a];a=m64[a][a];n>>=1;}return c;}
int tr(int a){return a^power(a,4)^power(a,16);}
vector<BS> forb;
BS sh(const BS&b,int t){BS c{};int s=t&63;for(int i=0;i<16;i++){auto x=b[i^(t>>6)];
 if(s&1)x=((x&0x5555555555555555ULL)<<1)|((x&0xAAAAAAAAAAAAAAAAULL)>>1);
 if(s&2)x=((x&0x3333333333333333ULL)<<2)|((x&0xCCCCCCCCCCCCCCCCULL)>>2);
 if(s&4)x=((x&0x0F0F0F0F0F0F0F0FULL)<<4)|((x&0xF0F0F0F0F0F0F0F0ULL)>>4);
 if(s&8)x=((x&0x00FF00FF00FF00FFULL)<<8)|((x&0xFF00FF00FF00FF00ULL)>>8);
 if(s&16)x=((x&0x0000FFFF0000FFFFULL)<<16)|((x&0xFFFF0000FFFF0000ULL)>>16);
 if(s&32)x=(x<<32)|(x>>32);c[i]=x;}return c;}
int mf(int a,int v){int x=m64[h[v&3]][basis[0]]^m64[h[(v>>2)&3]][basis[1]],y=ff[v>>4];int u=m64[a][x]^m64[m64[2][pow16[a]]][y],w=m64[a][y];return fc[u]|((fc[w]>>2)<<6);}
int eval(const V&a,int v){int r=0;for(int i=0;i<5;i++){r^=m4[v&3][a[i]];v>>=2;}return r;}
int outtransform(int s,int w){return fc[m64[s][ff[w&63]]]|(m4[eta[s]][w&~63]);}
int intransform(int s,int v){return (v&15)|(fc[m64[tw[s]][ff[v>>4]]]<<4);}
V transform(int s,const V&c){V d;for(int i=0;i<5;i++)d[i]=outtransform(s,eval(c,intransform(s,1<<(2*i))));return d;}
void init(){
 for(int a=0;a<64;a++)for(int b=0;b<64;b++)m64[a][b]=mul64(a,b);
 int w=0;for(int a=2;a<64;a++)if(m64[a][a]==(a^1)){w=a;break;}assert(w==58);
 h[0]=0;h[1]=1;h[2]=w;h[3]=w^1;int t=2,t2=m64[t][t];
 for(int a=0;a<64;a++){ff[a]=h[a&3]^m64[h[(a>>2)&3]][t]^m64[h[(a>>4)&3]][t2];fc[ff[a]]=a;pow16[a]=power(a,16);}
 for(int a=0;a<64;a++)assert(ff[fc[a]]==a);
 basis[0]=t^tr(t);basis[1]=t2^tr(t2);
 assert(basis[0]==3&&basis[1]==5&&tr(basis[0])==0&&tr(basis[1])==0);
 for(int a=0;a<4;a++)for(int v=0;v<1024;v++){int z=0;for(int i=0;i<5;i++)z|=fc[m64[h[a]][h[(v>>(2*i))&3]]]<<(2*i);m4[a][v]=z;}
 for(int a=1;a<64;a++)assert(tr(m64[2][power(a,14)])!=0);
 for(int s=1;s<64;s++)if(power(s,21)==1){syms.push_back(s);eta[s]=fc[power(s,49)];assert(eta[s]>0&&eta[s]<4);tw[s]=power(s,15);}
 assert(syms.size()==21);bool seen[64]={};for(int z=0;z<64;z++)if(!seen[z]){topreps.push_back(fc[z]);for(int s:syms)seen[m64[s][z]]=true;}assert(topreps==vector<int>({0,1,4,16}));
 forb.resize(1024*1024);
 for(int j=0;j<5;j++)for(int v=1<<(2*j);v<(2<<(2*j));v++){
  inputs.push_back(v);BS b{};for(int a=0;a<64;a++){int z=mf(a,v);b[z/64]|=1ULL<<(z%64);}
  int count=0;for(auto u:b)count+=__builtin_popcountll(u);assert(count==64);
  for(int s=0;s<1024;s++)forb[v*1024+s]=sh(b,s);
 }
 assert(inputs.size()==341);
 for(int s:syms)for(int a=0;a<64;a++)for(int j=0;j<5;j++){int v=1<<(2*j);assert(outtransform(s,mf(a,intransform(s,v)))==mf(m64[s][a],v));}
}
bool allowed(const V&c){for(int v:inputs){int w=eval(c,v);if((forb[v*1024][w/64]>>(w%64))&1)return false;}return true;}
BS options(const V&c,int j){BS b{};int n=1<<(2*j);for(int v=n;v<2*n;v++){int s=eval(c,v);const BS&t=forb[v*1024+s];for(int w=0;w<16;w++)b[w]|=t[w];bool full=true;for(int w=0;w<16;w++)full&=(b[w]==~0ULL);if(full)break;}for(auto&u:b)u=~u;return b;}
uint64_t code(const V&c){uint64_t r=0;for(int i=0;i<5;i++)r|=(uint64_t)c[i]<<(10*i);return r;}
V decode(uint64_t u){V c{};for(int i=0;i<5;i++){c[i]=u&1023;u>>=10;}return c;}
int rank2(int a,int b){if(!a||!b)return 0;for(int c=0;c<4;c++)if((m4[c][a<<6]>>6)==b)return 0;return 1;}
uint64_t total[6]={};vector<uint64_t> reps;
void rec(V&c,int j){total[j]++;if(j==5){assert(allowed(c));reps.push_back(code(c));return;}c[j]=0;BS mask=options(c,j);for(int w=0;w<16;w++){uint64_t m=mask[w];while(m){int i=__builtin_ctzll(m);m&=m-1;c[j]=64*w+i;rec(c,j+1);}}}
int main(){init();
 for(int z:topreps){for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(rank2(a,b)){V c{};c[0]=a<<6;c[1]=(b<<6)|z;rec(c,2);}}
 assert(reps.size()==52);assert(total[2]==720&&total[3]==263511&&total[4]==4110505);
 vector<uint64_t> all;for(auto u:reps)for(int s:syms){V c=transform(s,decode(u));assert((c[0]&63)==0&&allowed(c));all.push_back(code(c));}
 sort(all.begin(),all.end());all.erase(unique(all.begin(),all.end()),all.end());assert(all.size()==252);
 cout<<"normalized candidates "<<all.size()<<"; full candidates "<<64*all.size()<<"\n";
 int missed=0;for(int v:inputs){BS cover{};for(int a=0;a<64;a++){int w=mf(a,v);cover[w/64]|=1ULL<<(w%64);}
  for(auto u:all){int t=eval(decode(u),v);for(int a=0;a<64;a++){int w=t^mf(a,v);cover[w/64]|=1ULL<<(w%64);}}
  for(int w=0;w<1024;w++)if(!(cover[w/64]>>(w%64)&1)){if(missed==0){assert(v==1&&w==256);cout<<"first hole v="<<v<<", w="<<w<<"\n";}missed++;}
 }
 cout<<"uncovered projective-input evaluations "<<missed<<"\n";assert(missed==1152);
}
