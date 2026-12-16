// Exact restricted two-toggle search: added vertex contains neither whole toggled pair.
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

struct Edge{uint32_t mask,common;int u,v,sg;};
struct Rec{uint64_t key;uint32_t id;};
int main(){
 auto a=graph();auto dp=residues(a);
 vector<Edge> edges;for(int u=0;u<28;u++)for(int v=u+1;v<28;v++)edges.push_back({(1u<<u)|(1u<<v),a[u]&a[v],u,v,(a[u]>>v&1)?-1:1});
 int n=edges.size();vector<uint32_t> cross(n*n,0);vector<int> power(n*n,0);
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){auto e=edges[i],f=edges[j];uint32_t U=e.mask|f.mask;bool ok=true;uint32_t common=ALL;for(int u=0;u<28;u++)if(U>>u&1){common&=a[u];for(int v=u+1;v<28;v++)if(U>>v&1){uint32_t p=(1u<<u)|(1u<<v);if(p!=e.mask&&p!=f.mask&&!(a[u]>>v&1))ok=false;}}if(ok){cross[i*n+j]=common&~U;power[i*n+j]=__builtin_popcount(U)-1;}}
 vector<Rec> targets;targets.reserve(20000000);
 for(int d=0;d<n;d++){uint32_t b=ALL^edges[d].mask;auto t=minus_xinv(dp[b]);vector<R> q(n);for(int i=0;i<n;i++)if(!(edges[i].mask&edges[d].mask))q[i]=xmul(dp[b&edges[i].common]);
 for(int i=0;i<n;i++)if(!(edges[i].mask&edges[d].mask))for(int j=i+1;j<n;j++)if(!(edges[j].mask&edges[d].mask)){auto e=edges[i],f=edges[j];R z=t;for(int k=0;k<4;k++)z[k]-=e.sg*q[i][k]+f.sg*q[j][k];int p=power[i*n+j];if(p){auto s=dp[b&cross[i*n+j]];R w={s[0],s[1],s[2],s[3]};for(int k=0;k<p;k++)w=xm(w);for(int k=0;k<4;k++)z[k]-=e.sg*f.sg*w[k];}S zz;for(int k=0;k<4;k++){assert(abs(z[k])<=32767);zz[k]=z[k];}targets.push_back({pack(zz),uint32_t(d|(i<<9)|(j<<18))});}}
 cerr<<"targets "<<targets.size()<<endl;assert(targets.size()==uint64_t(378)*325*324/2);
 sort(targets.begin(),targets.end(),[](auto a,auto b){return a.key<b.key;});
 const size_t SZ=1u<<27;vector<uint8_t> filter(SZ/8);uint64_t distinct=0;for(size_t i=0;i<targets.size();i++)if(i==0||targets[i].key!=targets[i-1].key){distinct++;auto h=mix(targets[i].key)&(SZ-1);filter[h>>3]|=1u<<(h&7);}
 cerr<<"distinct "<<distinct<<endl;
 uint64_t raw=0,compatible=0;for(uint32_t s=0;s<N;s++){uint64_t k=pack(dp[s]),h=mix(k)&(SZ-1);if(!(filter[h>>3]>>(h&7)&1))continue;auto it=lower_bound(targets.begin(),targets.end(),k,[](const Rec&r,uint64_t q){return r.key<q;});if(it==targets.end()||it->key!=k)continue;raw++;for(;it!=targets.end()&&it->key==k;++it){uint32_t id=it->id,d=id&511,i=(id>>9)&511,j=(id>>18)&511;uint32_t dm=edges[d].mask,e=edges[i].mask,f=edges[j].mask;if(s&dm)continue;compatible++;cout<<"NEAR "<<dm<<" "<<e<<" "<<f<<" "<<s<<endl;if((s&e)!=e&&(s&f)!=f){cout<<"WITNESS "<<dm<<" "<<e<<" "<<f<<" "<<s<<endl;return 0;}}}
 cout<<"NO "<<distinct<<" distinct targets; raw matches "<<raw<<", deletion-compatible "<<compatible<<endl;
}
