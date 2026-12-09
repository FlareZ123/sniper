// Exhaustive GF(32) line maps and all <=2-active-exponent K^2->K maps.
// g++ -O3 -std=c++17 degree5_critic.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int m[32][32],pw[32][32],inv[32],scale[32][4];
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&32)a^=37;}return z;}
using L=array<int,4>; using C=array<int,8>; using Sig=array<uint32_t,33>;
int lid(const L&a){int n=0;for(int s=3;s>=0;--s)n=(n<<5)|a[s];return n;}
L ldecode(int n){L a{};for(int&x:a){x=n&31;n>>=5;}return a;}
uint64_t cid(const C&a){uint64_t n=0;for(int j=7;j>=0;--j)n=(n<<5)|a[j];return n;}
C decode(uint64_t n){C a{};for(int&x:a){x=n&31;n>>=5;}return a;}
L slice(const C&c,int t){L a{};for(int s=0;s<4;++s)a[s]=t==32?c[2*s+1]:(c[2*s]^m[c[2*s+1]][pw[t][1<<(s+1)]]);return a;}
L adj(const L&a){return {pw[a[3]][2],pw[a[2]][4],pw[a[1]][8],pw[a[0]][16]};}
int canon(L a){for(int s=0;s<4;++s)if(a[s]){int l=1;while(m[a[s]][scale[l][s]]!=1)++l;for(int j=0;j<4;++j)a[j]=m[a[j]][scale[l][j]];break;}return lid(a);}
int active(const L&a){return count_if(a.begin(),a.end(),[](int z){return z!=0;});}
struct Record{Sig sig;uint64_t code;};
int main(){for(int a=0;a<32;++a){pw[a][0]=1;for(int b=0;b<32;++b)m[a][b]=mul(a,b);for(int b=1;b<32;++b)pw[a][b]=mul(pw[a][b-1],a);if(a)inv[a]=pw[a][30];}for(int l=1;l<32;++l)for(int s=0;s<4;++s)scale[l][s]=m[l][pw[inv[l]][1<<(s+1)]];
 vector<uint32_t> line(1u<<20);vector<pair<uint32_t,int>> lr;for(int i=0;i<(1<<20);++i){L a=ldecode(i);for(int t=1;t<32;++t){int slope=0;for(int s=0;s<4;++s)slope^=m[a[s]][pw[t][(1<<(s+1))-1]];line[i]|=1u<<slope;}if(canon(a)==i)lr.push_back({line[i],i});}
 sort(lr.begin(),lr.end());uint64_t lg=0,lp=0,ln=0,lother=0;size_t lmax=0;for(size_t i=0,j;i<lr.size();i=j){for(j=i+1;j<lr.size()&&lr[j].first==lr[i].first;++j){}++lg;lmax=max(lmax,j-i);if(j-i>1)++ln;for(size_t a=i;a<j;++a)for(size_t b=a+1;b<j;++b){++lp;L u=ldecode(lr[a].second),v=ldecode(lr[b].second);if(canon(adj(u))!=canon(v)){// q=2 pseudoregulus: 31 distinct slopes.
 assert(__builtin_popcount(lr[a].first)==31);++lother;}}}
 cout<<"line_maps="<<(1u<<20)<<" line_orbits="<<lr.size()<<" line_signatures="<<lg<<" line_nonscalar_buckets="<<ln<<" line_nonscalar_pairs="<<lp<<" line_nonadjoint_pairs="<<lother<<" line_largest_bucket="<<lmax<<" PASS\n";
 vector<Record> rows;rows.reserve(203000);auto add=[&](const C&c){Record r{};r.code=cid(c);for(int t=0;t<33;++t)r.sig[t]=line[lid(slice(c,t))];rows.push_back(r);};add(C{});
 for(int s=0;s<4;++s)for(int p=0;p<33;++p){C c{};c[2*s]=p<32?1:0;c[2*s+1]=p<32?p:1;add(c);for(int u=s+1;u<4;++u)for(int z=1;z<1024;++z){C d=c;d[2*u]=z&31;d[2*u+1]=z>>5;add(d);}}
 sort(rows.begin(),rows.end(),[](auto&a,auto&b){return a.sig<b.sig;});uint64_t groups=0,pairs=0,nontrivial=0,nonadjoint=0;size_t largest=0;
 for(size_t i=0,j;i<rows.size();i=j){for(j=i+1;j<rows.size()&&rows[j].sig==rows[i].sig;++j){}++groups;largest=max(largest,j-i);if(j-i==1)continue;++nontrivial;
 for(size_t a=i;a<j;++a)for(size_t b=a+1;b<j;++b){++pairs;C x=decode(rows[a].code),y=decode(rows[b].code);int core=-1;for(int t=0;t<33;++t){bool zx=lid(slice(x,t))==0,zy=lid(slice(y,t))==0;assert(zx==zy);if(zx){assert(core==-1);core=t;}}assert(core!=-1);int t=core==0?32:0;L u=slice(x,t),v=slice(y,t);assert(canon(u)!=canon(v));if(canon(adj(u))!=canon(v)){assert(__builtin_popcount(line[lid(u)])==31);++nonadjoint;}}}
 cout<<"sparse_maps="<<1+31*(rows.size()-1)<<" scalar_orbits="<<rows.size()<<" support_signatures="<<groups<<" nonscalar_buckets="<<nontrivial<<" nonscalar_orbit_pairs="<<pairs<<" nonadjoint_pairs="<<nonadjoint<<" largest_bucket="<<largest<<" PASS\n";
}
