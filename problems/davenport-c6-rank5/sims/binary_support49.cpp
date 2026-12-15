#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}
int first(U x){return __builtin_ctz(x);}
U R[32], rot[4][256];
U cyc(U x){return rot[0][x&255]|rot[1][x>>8&255]|rot[2][x>>16&255]|rot[3][x>>24];}
U tr(U x){return (x&0x33333333u)|((x&0x44444444u)<<1)|((x&0x88888888u)>>1);}
int xor_sum(U x){int s=0;while(x){int v=first(x);x&=x-1;s^=v;}return s;}
U basis(U x){U span=1,b=0;while(x){int v=first(x);x&=x-1;if((span>>v)&1)continue;b|=U(1)<<v;U z=span;while(z){int w=first(z);z&=z-1;span|=U(1)<<(w^v);}}return b;}
// A balanced pair contributes zero to every Walsh coefficient.
// For total length 27, a word of even weight at distance >=12 contradicts
// minimal zero-sum. All codeword weights are even (xor O = 0).
struct Check{U forbidden=0;bool hole=false;U witness=0;};
Check check(U O,int p){Check out;U free=O^basis(O);U row[32];for(int a=0;a<32;a++)row[a]=O&R[a];int k=pc(O);
 for(U w=free;;w=(w-1)&free){int parity=pc(w)&1;if(parity==(p&1)){bool ok=true;for(int a=0;a<32;a++)if(k-2*pc(w^row[a])>3){ok=false;break;}if(ok){out.hole=true;out.witness=w;return out;}}else if(p>0&&out.forbidden!=~U(0)){int h=-1;U candidates=~U(0);bool ok=true;for(int a=0;a<32;a++){int z=k-2*pc(w^row[a]);if(z>5){ok=false;break;}if(z==5){if(h<0)h=a;else candidates&=~R[a^h];}}if(ok)out.forbidden|=candidates;}
 if(!w)break;}
 return out;
}
int main(){for(int a=0;a<32;a++)for(int v=0;v<32;v++)if(pc(a&v)&1)R[a]|=U(1)<<v;for(int i=0;i<4;i++)for(int b=0;b<256;b++)for(int j=0;j<8;j++)if(b>>j&1){int v=8*i+j;int w=((v<<1)|(v>>4))&31;rot[i][b]|=U(1)<<w;}
 for(int v=0;v<32;v++){assert(cyc(U(1)<<v)==(U(1)<<(((v<<1)|(v>>4))&31)));assert(tr(U(1)<<v)==(U(1)<<(v^((v>>1)&1))));}
 std::vector<U> f;for(int v=1;v<32;v++)if(pc(v)>1){U x=U(1)<<v;for(int i=0;i<5;i++)if(v>>i&1)x^=U(1)<<(1<<i);f.push_back(x);}
 assert(f.size()==26);std::array<std::vector<U>,2> z;for(int i=0;i<2;i++){z[i].resize(8192);for(int j=1;j<8192;j++)z[i][j]=z[i][j&(j-1)]^f[13*i+first(j)];}
 std::vector<uint64_t> seen(size_t(1)<<25);auto mark=[&](U x){U j=x>>1;auto& m=seen[j>>6];uint64_t bit=uint64_t(1)<<(j&63);if(m&bit)return false;m|=bit;return true;};
 std::vector<U> q;q.reserve(10000000);uint64_t total=0,all[33]={},bad[33]={},nall[33]={},nbad[33]={};
 for(U i=0;i<(1u<<26);i++){U x=z[0][i&8191]^z[1][i>>13];if(!mark(x))continue;assert(xor_sum(x)==0);q.clear();q.push_back(x);U rep=x;for(size_t j=0;j<q.size();j++){U y=q[j];rep=std::min(rep,y);for(U v:{cyc(y),tr(y)})if(mark(v))q.push_back(v);}total+=q.size();assert(xor_sum(rep)==0);U O=rep|U(!(pc(rep)&1));int k=pc(O);all[k]+=q.size();nall[k]++;if(k>27||k<7)continue;int p=(27-k)/2;Check c=check(O,p);if(!c.hole){bad[k]+=q.size();nbad[k]++;printf("residual k=%d p=%d rank=%d O=%08x orbit=%zu forbidden=%08x allowed=%08x\n",k,p,pc(basis(O)),O,q.size(),c.forbidden,~c.forbidden);fflush(stdout);}}
 assert(total==(1u<<26));printf("total %llu\n",(unsigned long long)total);for(int k=1;k<=31;k+=2)printf("k %d all %llu orbits %llu residual %llu orbits %llu\n",k,(unsigned long long)all[k],(unsigned long long)nall[k],(unsigned long long)bad[k],(unsigned long long)nbad[k]);}
