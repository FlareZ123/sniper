#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <thread>
#include <vector>
using namespace std;
using R=array<int64_t,4>;using P=array<int16_t,4>;
const uint32_t A[27]={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
constexpr uint32_t ALL=(1u<<27)-1;
R expand(P a){return {a[0],a[1],a[2],a[3]};}
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R x(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R nxi(R a){return {-a[1],3*a[0]-a[2],-a[3],a[0]};}
uint64_t key(R a){return uint64_t(a[0])+(uint64_t(a[1])<<16)+(uint64_t(a[2])<<32)+(uint64_t(a[3])<<48);}
uint64_t mix(uint64_t a){a^=a>>30;a*=0xbf58476d1ce4e5b9ull;a^=a>>27;a*=0x94d049bb133111ebull;return a^(a>>31);}
struct Node{uint64_t k;uint32_t d,next;};
struct Table{vector<Node>V;vector<uint32_t>heads;size_t mask;array<uint64_t,65536>filter{};Table(){heads.assign(8192,UINT32_MAX);mask=8191;}void add(uint64_t k,uint32_t d){filter[uint16_t(k)]|=1ull<<((k>>16)&63);size_t h=mix(k)&mask;V.push_back({k,d,heads[h]});heads[h]=V.size()-1;}uint32_t find(uint64_t k,uint32_t avail)const{if(!(filter[uint16_t(k)]>>((k>>16)&63)&1))return 0;for(uint32_t p=heads[mix(k)&mask];p!=UINT32_MAX;p=V[p].next)if(V[p].k==k&&(V[p].d&avail)==V[p].d)return V[p].d;return 0;}};
struct Pat{uint16_t s,t,u;};
vector<Pat> patterns(int k){vector<Pat>V;uint32_t all=(1u<<k)-1;for(uint32_t u=0;u<=all;u++){if(__builtin_popcount(u)>k-3)continue;if(!u){V.push_back({0,0,0});continue;}uint32_t b=u&-u,rest=u^b;for(uint32_t s=rest;;s=(s-1)&rest){V.push_back({uint16_t(s|b),uint16_t(rest^s),uint16_t(u)});if(!s)break;}}return V;}
int main(int argc,char**argv){int maxK=argc>1?atoi(argv[1]):9,threads=argc>2?atoi(argv[2]):3,minK=argc>3?atoi(argv[3]):3;assert(3<=minK&&minK<=maxK&&maxK<=12);auto time=chrono::steady_clock::now();auto sec=[&](){return chrono::duration<double>(chrono::steady_clock::now()-time).count();};vector<P>F(1u<<27);F[0]={1,0,0,0};int64_t M=0;for(uint32_t s=1;s<=ALL;s++){int v=31-__builtin_clz(s);uint32_t b=s^(1u<<v);R z=add(expand(F[b]),x(expand(F[b&A[v]])));for(int j=0;j<4;j++){M=max(M,abs(z[j]));assert(-32768<=z[j]&&z[j]<=32767);F[s][j]=int16_t(z[j]);}}assert(expand(F[ALL])==R({0,0,0,0}));assert(10*M<65536); // candidate bound 6M, target bound 4M; exact signed radix injectivity on differences
 Table table;for(int u=0;u<27;u++)for(int v=u+1;v<27;v++)for(int w=v+1;w<27;w++){uint32_t D=(1u<<u)|(1u<<v)|(1u<<w);table.add(key(nxi(expand(F[ALL^D]))),D);}cerr<<"table complete M="<<M<<" targets="<<table.V.size()<<" seconds="<<sec()<<"\n";
 for(int k=minK;k<=maxK;k++){auto pats=patterns(k);vector<uint32_t>C;uint32_t c=(1u<<k)-1;while(c<=ALL){C.push_back(c);uint32_t a=c&-c,b=c+a;if(b>ALL)break;c=b|(((b^c)>>2)/a);}atomic<size_t>next{0};atomic<uint64_t>done{0},tested{0};atomic<bool>found{false};array<uint32_t,4>sol{};vector<thread>workers;auto begin=sec();for(int id=0;id<threads;id++)workers.emplace_back([&](){vector<uint32_t>actual(1u<<k);vector<uint64_t>z(1u<<k);uint64_t count=0,graphs=0;for(;;){size_t start=next.fetch_add(64);if(start>=C.size()||found.load())break;for(size_t i=start;i<min(start+64,C.size())&&!found.load();i++){uint32_t B=C[i],J=ALL^B;uint32_t bits[27];int n=0;for(uint32_t m=B;m;m&=m-1)bits[n++]=m&-m;assert(n==k);actual[0]=0;uint64_t w=key(x(expand(F[J])));z[0]=key(expand(F[J]));for(uint32_t s=1;s<(1u<<k);s++){int v=__builtin_ctz(s);actual[s]=actual[s^(1u<<v)]|bits[v];z[s]=key(expand(F[J|actual[s]]));}for(auto p:pats){uint64_t t=z[p.s]+z[p.t]+w;uint32_t d=table.find(t,B^actual[p.u]);count++;if(d){if(!found.exchange(true)){sol={d,J|actual[p.s],J|actual[p.t],J};}break;}}graphs++;}if(graphs>=8192){done+=graphs;tested+=count;graphs=count=0;}}done+=graphs;tested+=count;});for(auto&t:workers)t.join();cerr<<"k="<<k<<" Jsize="<<27-k<<" intersections="<<done<<" expected="<<C.size()<<" pairs="<<tested<<" expected_pairs="<<uint64_t(C.size())*pats.size()<<" seconds="<<sec()-begin<<" total="<<sec()<<"\n";if(found){auto[d,s,t,j]=sol;assert((s&t)==j&&!(d&(s|t)));assert(add(add(expand(F[ALL^d]),x(add(expand(F[s]),expand(F[t])))),x(x(expand(F[j]))))==R({0,0,0,0}));cout<<"FOUND D="<<d<<" S="<<s<<" T="<<t<<" J="<<j<<"\n";return 0;}assert(done==C.size()&&tested==uint64_t(C.size())*pats.size());}
 cout<<"EXACT NO WITNESS for intersection sizes "<<27-maxK<<" through "<<27-minK<<"\n";
}
