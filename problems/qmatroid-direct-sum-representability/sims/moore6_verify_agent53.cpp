#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr unsigned Q=2048,M=2047,P=2053;
uint16_t mt[Q][Q],rt[31][Q],fro[Q],rrep[31];
unsigned product(unsigned a,unsigned b){unsigned c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&Q)a^=P;}return c;}
void init(unsigned s){for(unsigned a=0;a<Q;a++)for(unsigned b=0;b<Q;b++)mt[a][b]=product(a,b);bool seen[Q]={};unsigned a=1;for(unsigned i=0;i<M;i++){assert(a&&!seen[a]);seen[a]=true;a=mt[a][2];}assert(a==1);for(unsigned i=0;i<Q;i++){a=i;for(unsigned j=0;j<s;j++)a=mt[a][a];fro[i]=a;}
// Independently build ratio orbits by all six fractional transforms of each conjugate.
uint16_t inv[Q]={};for(unsigned a=1;a<Q;a++){for(unsigned b=1;b<Q;b++)if(mt[a][b]==1){inv[a]=b;break;}assert(inv[a]);}fill(seen,seen+Q,false);seen[0]=seen[1]=true;unsigned k=0;for(unsigned r=2;r<Q;r++)if(!seen[r]){assert(k<31);rrep[k]=r;for(unsigned j=0;j<Q;j++)rt[k][j]=mt[r][j];++k;unsigned z=r;unsigned cnt=0;for(unsigned i=0;i<11;i++){for(unsigned y:{z,z^1u,unsigned(inv[z]),unsigned(inv[z])^1u,unsigned(inv[z^1]),unsigned(inv[z^1])^1u})if(!seen[y]){seen[y]=true;++cnt;}z=mt[z][z];}assert(z==r&&cnt==66);}assert(k==31);}
using X=array<unsigned,6>;
uint64_t total=0,passed[64]={};unsigned ss;unsigned ts[Q]={},tick=0;
bool check(const X&a){unsigned d[6][6]={};for(unsigned i=0;i<6;i++)for(unsigned j=i+1;j<6;j++)d[i][j]=d[j][i]=mt[a[i]][fro[a[j]]]^mt[fro[a[i]]][a[j]];unsigned cs=0x7fffffffu;for(unsigned u=1;u<64;u++){unsigned j=__builtin_ctz(u),k=0,z[5];for(unsigned i=0;i<6;i++)if(i!=j){unsigned v=0;for(unsigned b=0;b<6;b++)if(u>>b&1)v^=d[b][i];z[k++]=v;}unsigned span[32]={};++tick;assert(tick);ts[0]=tick;for(unsigned i=1;i<32;i++){span[i]=span[i&(i-1)]^z[__builtin_ctz(i)];assert(ts[span[i]]!=tick);ts[span[i]]=tick;}
for(unsigned m=cs;m;m&=m-1){unsigned r=__builtin_ctz(m);bool fail=false;for(unsigned i=1;i<32;i++)if(ts[rt[r][span[i]]]==tick){fail=true;break;}if(fail)cs^=1u<<r;}if(!cs)return false;passed[u]+=__builtin_popcount(cs);}cerr<<"UNEXPECTED WITNESS s="<<ss<<" r="<<rrep[__builtin_ctz(cs)]<<"\n";for(unsigned x:a)cerr<<x<<","<<fro[x]<<"\n";return true;}
int main(int argc,char**argv){ss=argc>1?stoul(argv[1]):1;assert(ss>=1&&ss<=5);init(ss);for(unsigned piv=0;piv<512;piv++)if(__builtin_popcount(piv)==4){unsigned p[4],k=0;for(unsigned i=0;i<9;i++)if(piv>>i&1)p[k++]=i;vector<pair<unsigned,unsigned>> free;for(unsigned i=0;i<4;i++)for(unsigned j=0;j<p[i];j++)if(!(piv>>j&1))free.push_back({i+2,j+2});for(unsigned t=0;t<(1u<<free.size());t++){X a{1,2,1u<<(p[0]+2),1u<<(p[1]+2),1u<<(p[2]+2),1u<<(p[3]+2)};for(unsigned j=0;j<free.size();j++)if(t>>j&1)a[free[j].first]|=1u<<free[j].second;++total;if(check(a))return 1;}}assert(total==3309747);cout<<"INDEPENDENT PASS s="<<ss<<" domains="<<total<<"\n";for(unsigned i=1;i<64;i++)if(passed[i])cout<<i<<":"<<passed[i]<<" ";cout<<"\n";}
