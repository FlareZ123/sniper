#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <limits>
#ifdef _OPENMP
#include <omp.h>
#endif
using u64=uint64_t; using u32=uint32_t; using u128=__uint128_t;
static std::array<unsigned char,1<<20> good{};
static thread_local u64 checks=0;
static u64 sm(u64 &s){u64 z=(s+=0x9e3779b97f4a7c15ULL);z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31);}
int dist(u32 w){int d=9; for(u32 i=1;i<16;++i){u32 x=0;for(int j=0;j<4;++j)if((i>>j)&1)x^=(w>>(5*j))&31; d=std::min(d,__builtin_popcount(i)+__builtin_popcount(x));}return d;}
void prep(){int a[10]={};for(u32 w=0;w<good.size();++w){int d=dist(w);++a[d];good[w]=(d==4);}std::cout<<"distance counts";for(int d=1;d<=4;++d)std::cout<<' '<<a[d];std::cout<<'\n';assert(a[1]==125055&&a[2]==564721&&a[3]==348840&&a[4]==9960);}
std::vector<u32> orbit(u32 n,u32 a,u32 b,int L){std::vector<u32> z(L);z[0]=a;z[1]=b;for(int i=2;i<L;++i)z[i]=(z[i-2]+n-(u64(z[i-1])*z[i-1])%n)%n;return z;}
bool direct(u32 n,u32 s,u32 a,u32 b){u32 w=0;for(int j=0;j<20;++j){w|=u32((u64(s)*a%n)&1)<<j;u32 t=(a+n-(u64(b)*b)%n)%n;a=b;b=t;}++checks;return good[w];}
// Since n is odd and n^3 < 2^64, ceil(2^64/n) gives floor(x/n) exactly for 0<=x<n^2.
// Every discovered window is then checked using independent literal modular arithmetic.
bool scan(u32 n,u32 s,const std::vector<u32>&z){assert(n%2&&u128(n)*n*n<(u128(1)<<64));u64 mu=std::numeric_limits<u64>::max()/n+1;u32 w=0;for(int i=0;i<int(z.size());++i){u64 x=u64(s)*z[i];u64 q=u128(x)*mu>>64;w=(w>>1)|(u32((x^q)&1)<<19);++checks;if(i>=19&&good[w]){assert(direct(n,s,z[i-19],z[i-18]));return true;}}return false;}
std::pair<int,int> robust(u32 n,u32 L=2048){
 std::vector<u32> missing;for(u32 s=1;s<n;++s)if(std::gcd(s,n)==1)missing.push_back(s);
 u64 state=0x5e2d58d8b3bc4c89ULL^n;
 for(int j=0;j<12&&!missing.empty();++j){u32 a=j==0?1:sm(state)%n,b=j==0?1:sm(state)%n;auto z=orbit(n,a,b,L);auto it=std::remove_if(missing.begin(),missing.end(),[&](u32 s){return scan(n,s,z);});missing.erase(it,missing.end());}
 int bad=0,unknown=0;
 for(auto s:missing){if(n>1000){++unknown;continue;}bool hit=false;for(u32 a=0;a<n&&!hit;++a)for(u32 b=0;b<n&&!hit;++b)hit=direct(n,s,a,b);if(!hit){++bad;
 #pragma omp critical
 std::cout<<" nonrobust scale n="<<n<<" s="<<s<<'\n';}}
 return {bad,unknown};
}
std::vector<int> primes(int N){std::vector<bool> p(N+1,true);p[0]=p[1]=false;for(int i=2;i*i<=N;++i)if(p[i])for(int j=i*i;j<=N;j+=i)p[j]=false;std::vector<int> out;for(int i=3;i<=N;++i)if(p[i])out.push_back(i);return out;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):3, P=argc>2?atoi(argv[2]):131072,Q=argc>3?atoi(argv[3]):1024;assert(lo>=3&&P>=lo&&P<=2097151&&Q>=0&&Q<=1448);prep();auto ps=primes(std::max(P,Q));int pn=0,sn=0,unknown=0;u64 total=0;
#pragma omp parallel for schedule(dynamic,1) reduction(+:pn,sn,unknown,total)
 for(int i=0;i<int(ps.size());++i){int p=ps[i];checks=0;if(lo<=p&&p<=P){auto [bad,unk]=robust(p);unknown+=unk;if(bad||unk){
 #pragma omp critical
 std::cout<<"prime "<<p<<" bad="<<bad<<" unknown="<<unk<<'\n';}else ++pn;}if(lo==3&&p<=Q){auto [bad,unk]=robust(p*p);unknown+=unk;if(bad||unk){
 #pragma omp critical
 std::cout<<"square "<<p<<" bad="<<bad<<" unknown="<<unk<<'\n';}else ++sn;}total+=checks;}
 std::cout<<"tested primes "<<lo<<".."<<P<<" robust="<<pn<<" squares p up to "<<Q<<" robust="<<sn<<" checks="<<total<<" unresolved="<<unknown<<'\n';assert(!unknown);
 if(lo==3){std::vector<int> a={3,9,5,25,7,11,13,17,19,29,31};for(int n:{125,3125,105}){auto [b,u]=robust(n);std::cout<<"EXTRA n="<<n<<" bad="<<b<<" unknown="<<u<<'\n';assert(b==0&&u==0);}for(int i=0;i<int(a.size());++i)for(int j=i+1;j<int(a.size());++j)if(std::gcd(a[i],a[j])==1){int n=a[i]*a[j];auto [b,u]=robust(n);std::cout<<"PAIR "<<a[i]<<' '<<a[j]<<" n="<<n<<" bad="<<b<<" unknown="<<u<<'\n';assert(!u);assert((b>0)==(n==15||n==21||n==35));}}std::cout<<"PASS\n";
}
