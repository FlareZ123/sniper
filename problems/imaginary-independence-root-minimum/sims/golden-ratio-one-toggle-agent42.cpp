// One arbitrary base-edge toggle after two deletions and one added vertex.
// Usage: ./check 0 (neighborhood not containing both endpoints);
// ./check 1 lo hi (containing both endpoints, half-open lexicographic edge range).
#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cstdlib>
#include <cassert>
#include <algorithm>
#include <unordered_map>
using namespace std;
using R=array<int32_t,4>; using S=array<int16_t,4>;
const uint32_t N=1u<<28,ALL=N-1;
uint64_t mix(uint64_t a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);}
struct Hash {size_t operator()(uint64_t a)const{return mix(a);}};
uint64_t pack(const S&a){return uint64_t(uint16_t(a[0]))|(uint64_t(uint16_t(a[1]))<<16)|(uint64_t(uint16_t(a[2]))<<32)|(uint64_t(uint16_t(a[3]))<<48);}
R minus_xinv(const S&r){return {-r[1],3*r[0]-r[2],-r[3],r[0]};}
R xmul(const S&r){return {-r[3],r[0],r[1]-3*r[3],r[2]};}
R xm(R r){return {-r[3],r[0],r[1]-3*r[3],r[2]};}
vector<uint32_t> graph(){
 const vector<uint32_t> M={8191,2722,40,4376,3703,1153,3895,3925,11,3415,268,3933,138,4225,2072}, A={17024,32296,3416,14646,7916,29786,32436,15185,30348,3539,13174,8926,1530,19946,8547};
 vector<uint32_t>a(28);for(int i=0;i<13;i++)a[i]=8191^(1u<<i);
 for(int i=0;i<15;i++){a[13+i]=M[i]|(A[i]<<13);for(int j=0;j<13;j++)if(M[i]>>j&1)a[j]|=1u<<(13+i);}
 for(int i=0;i<28;i++){assert(!(a[i]>>i&1));for(int j=0;j<28;j++)assert(((a[i]>>j)&1)==((a[j]>>i)&1));}
 return a;
}
vector<S> residues(const vector<uint32_t>&a){
 vector<S> dp(N);dp[0]={1,0,0,0};int ma=0;
 for(uint32_t s=1;s<N;s++){int i=__builtin_ctz(s);uint32_t t=s&(s-1);auto A=dp[t],B=dp[t&a[i]];R z={A[0]-B[3],A[1]+B[0],A[2]+B[1]-3*B[3],A[3]+B[2]};for(int k=0;k<4;k++){ma=max(ma,abs(z[k]));if(abs(z[k])>32767){cerr<<"OVERFLOW\n";exit(1);}dp[s][k]=z[k];}}
 assert((dp[ALL]==S{0,0,0,0}));cerr<<"DP done max "<<ma<<endl;
 return dp;
}

struct T{uint32_t d,e;};
int main(int argc,char**argv){
 int mode=argc>1?atoi(argv[1]):0;assert(mode==0||mode==1);
 auto a=graph();auto dp=residues(a);
 if(!mode){
 const size_t SZ=1u<<23;vector<uint8_t> filter(SZ);unordered_map<uint64_t,vector<T>,Hash> targets;targets.reserve(130000);
 for(int i=0;i<28;i++)for(int j=i+1;j<28;j++){uint32_t d=(1u<<i)|(1u<<j),b=ALL^d;auto t=minus_xinv(dp[b]);
 for(int u=0;u<28;u++)if(b>>u&1)for(int v=u+1;v<28;v++)if(b>>v&1){uint32_t e=(1u<<u)|(1u<<v);int sign=(a[u]>>v&1)?-1:1;auto q=xmul(dp[b&a[u]&a[v]]);S z;for(int k=0;k<4;k++){int c=t[k]-sign*q[k];assert(abs(c)<=32767);z[k]=c;}uint64_t key=pack(z);targets[key].push_back({d,e});filter[mix(key)&(SZ-1)]=1;}}
 uint64_t matches=0,raw=0;for(uint32_t s=0;s<N;s++){uint64_t k=pack(dp[s]);if(!filter[mix(k)&(SZ-1)])continue;auto it=targets.find(k);if(it==targets.end())continue;raw++;for(T t:it->second){if(!(s&t.d)){matches++;if((s&t.e)!=t.e){cout<<"WITNESS "<<t.d<<" "<<t.e<<" "<<s<<endl;return 0;}}}}
 cout<<"NO "<<targets.size()<<" distinct targets; raw matches "<<raw<<", deletion-compatible "<<matches<<endl;return 0;
 }
 int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):378;assert(0<=lo&&lo<=hi&&hi<=378);
 const int H=1<<16;vector<uint16_t> h(N),hx2(N);
 auto hash=[](int a,int b,int c,int d){return uint16_t(103*a+271*b+541*c+1151*d);};
 for(uint32_t s=0;s<N;s++){auto r=dp[s];h[s]=hash(r[0],r[1],r[2],r[3]);hx2[s]=hash(-r[2],-r[3],r[0]-3*r[2],r[1]-3*r[3]);}
 vector<uint32_t> E;for(int u=0;u<28;u++)for(int v=u+1;v<28;v++)E.push_back((1u<<u)|(1u<<v));
 uint64_t raw=0,comp=0;
 for(int ei=lo;ei<hi;ei++){
 uint32_t e=E[ei];int u=__builtin_ctz(e),v=__builtin_ctz(e^(1u<<u));int sign=(a[u]>>v&1)?-1:1;uint32_t C=a[u]&a[v],free=ALL^e;
 vector<uint8_t> filter(H);unordered_map<uint64_t,vector<uint32_t>,Hash> targets;targets.reserve(350);
 for(uint32_t d:E)if(!(d&e)){uint32_t b=ALL^d;auto t=minus_xinv(dp[b]);auto q=xmul(dp[b&C]);S z;for(int k=0;k<4;k++){int c=t[k]-sign*q[k];assert(abs(c)<=32767);z[k]=c;}targets[pack(z)].push_back(d);filter[hash(z[0],z[1],z[2],z[3])]=1;}
 for(uint32_t t=free;;t=(t-1)&free){uint32_t s=t|e,I=s&C;uint16_t hh=uint16_t(h[s]+sign*int(hx2[I]));if(filter[hh]){auto r=dp[s],q=dp[I];R z={r[0]-sign*q[2],r[1]-sign*q[3],r[2]+sign*(q[0]-3*q[2]),r[3]+sign*(q[1]-3*q[3])};S zz;bool fit=true;for(int k=0;k<4;k++){if(abs(z[k])>32767){fit=false;break;}zz[k]=z[k];}if(fit){auto it=targets.find(pack(zz));if(it!=targets.end()){raw++;for(auto d:it->second)if(!(s&d)){comp++;cout<<"WITNESS "<<d<<" "<<e<<" "<<s<<endl;return 0;}}}}if(!t)break;}
 if((ei-lo)%10==0)cerr<<"edge "<<ei<<" raw "<<raw<<endl;
 }
 cout<<"NO edges ["<<lo<<","<<hi<<") raw "<<raw<<" compatible "<<comp<<endl;
}
