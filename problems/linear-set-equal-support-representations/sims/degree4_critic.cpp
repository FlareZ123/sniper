// Exhaustive GF(16), k=2, d=1 check, shared linear part removed.
// g++ -O3 -std=c++17 degree4_critic.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int m[16][16], pw[16][16], inv[16], scale[16][3];
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&16)a^=19;}return z;}
using C=array<int,6>; using L=array<int,3>; using Sig=array<uint16_t,17>;
C decode(uint32_t n){C c{};for(int &x:c){x=n&15;n>>=4;}return c;}
uint32_t encode(const C &c){uint32_t n=0;for(int j=5;j>=0;--j)n=(n<<4)|c[j];return n;}
L slice(const C&c,int t){L a{};for(int s=0;s<3;++s)a[s]=t==16?c[2*s+1]:(c[2*s]^m[c[2*s+1]][pw[t][1<<(s+1)]]);return a;}
int lid(const L&a){return a[0]|(a[1]<<4)|(a[2]<<8);}
L adj(const L&a){return {pw[a[2]][2],pw[a[1]][4],pw[a[0]][8]};}
bool scalar(const L&a,const L&b){for(int l=1;l<16;++l){bool ok=true;for(int s=0;s<3;++s)ok&=m[scale[l][s]][a[s]]==b[s];if(ok)return true;}return false;}
struct Record{Sig sig;uint32_t code;};
int main(){for(int a=0;a<16;++a){pw[a][0]=1;for(int b=0;b<16;++b)m[a][b]=mul(a,b);for(int b=1;b<16;++b)pw[a][b]=mul(pw[a][b-1],a);if(a)inv[a]=pw[a][14];}for(int l=1;l<16;++l)for(int s=0;s<3;++s)scale[l][s]=m[l][pw[inv[l]][1<<(s+1)]];
 array<uint16_t,4096> line{};for(int i=0;i<4096;++i){L a={i&15,(i>>4)&15,(i>>8)&15};for(int t=1;t<16;++t){int slope=0;for(int s=0;s<3;++s)slope^=m[a[s]][pw[t][(1<<(s+1))-1]];line[i]|=uint16_t(1u<<slope);}}
 vector<uint8_t> seen(1u<<24);vector<Record> rows;rows.reserve(1120000);for(uint32_t i=0;i<(1u<<24);++i){if(seen[i])continue;C c=decode(i);for(int l=1;l<16;++l){C b=c;for(int j=0;j<6;++j)b[j]=m[c[j]][scale[l][j/2]];seen[encode(b)]=1;}Record r{};r.code=i;for(int t=0;t<17;++t)r.sig[t]=line[lid(slice(c,t))];rows.push_back(r);}
 sort(rows.begin(),rows.end(),[](auto&a,auto&b){return a.sig<b.sig;});uint64_t groups=0,pairs=0,nontrivial=0;size_t largest=0;
 for(size_t i=0,j;i<rows.size();i=j){for(j=i+1;j<rows.size()&&rows[j].sig==rows[i].sig;++j){}++groups;largest=max(largest,j-i);if(j-i==1)continue;++nontrivial;pairs+=(j-i)*(j-i-1)/2;
 for(size_t a=i;a<j;++a)for(size_t b=a+1;b<j;++b){C x=decode(rows[a].code),y=decode(rows[b].code);int core=-1;for(int t=0;t<17;++t){bool zx=lid(slice(x,t))==0,zy=lid(slice(y,t))==0;assert(zx==zy);if(zx){assert(core==-1);core=t;}}assert(core!=-1);int t=core==0?16:0;L u=slice(x,t),v=slice(y,t);assert(!scalar(u,v));assert(scalar(adj(u),v));}}
 cout<<"maps="<<(1u<<24)<<" scalar_orbits="<<rows.size()<<" support_signatures="<<groups<<" nonscalar_buckets="<<nontrivial<<" nonscalar_orbit_pairs="<<pairs<<" largest_bucket="<<largest<<" PASS\n";
}
