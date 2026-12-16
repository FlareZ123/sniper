// Exact unlabeled C4-free edge-addition game, no external graph library.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <chrono>
#ifndef NN
#define NN 12
#endif
constexpr int N=NN;
using Mask=unsigned __int128;
using Bits=uint16_t;
using Graph=std::array<Bits,N>;
struct Hash { size_t operator()(Mask x) const {uint64_t a=x,b=x>>64; a^=b+0x9e3779b97f4a7c15ULL+(a<<6)+(a>>2);a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);} };
std::unordered_map<Mask,uint8_t,Hash> memo;
std::array<uint64_t,N*(N-1)/2+1> depths{};
std::array<uint64_t,64> values{};
uint64_t moves=0,calls=0;
inline int pc(Bits b){return __builtin_popcount((unsigned)b);}
inline int low(Bits b){return __builtin_ctz((unsigned)b);}
struct Part {std::array<Bits,N> c{};int k=0;};
Part refine(const Graph& g,Part p){
 for(;;){Part q;for(int z=0;z<p.k;++z){Bits c=p.c[z];if(!(c&(c-1))){q.c[q.k++]=c;continue;}
  std::array<std::pair<uint64_t,Bits>,N> sig;int len=0;
  for(Bits b=c;b;b&=b-1){int u=low(b);uint64_t key=0;for(int j=0;j<p.k;++j)key=(key<<4)|pc(g[u]&p.c[j]);sig[len++]={key,Bits(1u<<u)};}
  std::sort(sig.begin(),sig.begin()+len);
  for(int j=0;j<len;){int k=j+1;Bits s=sig[j].second;while(k<len&&sig[k].first==sig[j].first)s|=sig[k++].second;q.c[q.k++]=s;j=k;}
 }
 if(q.k==p.k)return q;
 p=q;
 }
}
Mask encode(const Graph&g,const Part&p){Mask m=0;int b=0;for(int i=0;i<N;++i)for(int j=i+1;j<N;++j,++b)if(g[low(p.c[i])]&p.c[j])m|=Mask(1)<<b;return m;}
bool twins(const Graph&g,int a,int b){return ((g[a]^g[b])&~((1u<<a)|(1u<<b)))==0;}
Mask canonRec(const Graph& g,Part p){
 p=refine(g,p);if(p.k==N)return encode(g,p);
 int z=-1,best=N+1;for(int i=0;i<p.k;++i){int sz=pc(p.c[i]);if(sz>1&&sz<best){best=sz;z=i;}}
 Bits cell=p.c[z], seen=0; Mask ans=~Mask(0);
 for(Bits b=cell;b;b&=b-1){int u=low(b);bool dup=false;for(Bits s=seen;s;s&=s-1)if(twins(g,u,low(s))){dup=true;break;}if(dup)continue;seen|=Bits(1u<<u);
  Part q;q.k=p.k+1;for(int j=0;j<z;++j)q.c[j]=p.c[j];q.c[z]=Bits(1u<<u);q.c[z+1]=cell^q.c[z];for(int j=z+1;j<p.k;++j)q.c[j+1]=p.c[j];
  ans=std::min(ans,canonRec(g,q));
 }
 return ans;
}
Mask canonical(const Graph&g){Part p;std::array<Bits,N> d{};for(int i=0;i<N;++i)d[pc(g[i])]|=Bits(1u<<i);for(auto c:d)if(c)p.c[p.k++]=c;return canonRec(g,p);}
Graph decode(Mask m){Graph g{};int b=0;for(int i=0;i<N;++i)for(int j=i+1;j<N;++j,++b)if((m>>b)&1){g[i]|=Bits(1u<<j);g[j]|=Bits(1u<<i);}return g;}
bool legal(const Graph&g,int a,int b){if((g[a]>>b)&1)return false;for(Bits s=g[a];s;s&=s-1)if(g[low(s)]&g[b])return false;return true;}
int grundy(Mask m,int depth){auto it=memo.find(m);if(it!=memo.end())return it->second;Graph g=decode(m);uint64_t opts=0;for(int a=0;a<N;++a)for(int b=a+1;b<N;++b)if(legal(g,a,b)){++moves;g[a]^=Bits(1u<<b);g[b]^=Bits(1u<<a);Mask c=canonical(g);g[a]^=Bits(1u<<b);g[b]^=Bits(1u<<a);int v=grundy(c,depth+1);if(v>=64){std::cerr<<"nimber overflow\n";std::exit(2);}opts|=uint64_t(1)<<v;}int v=0;while(v<64&&((opts>>v)&1))++v;if(v==64)std::exit(3);memo.emplace(m,v);depths[depth]++;values[v]++;if(++calls%100000==0)std::cerr<<"classes "<<calls<<" moves "<<moves<<"\n";return v;}
int main(){static_assert(N<=15&&N*(N-1)/2<=128);int g=grundy(0,0);std::cout<<"n "<<N<<" classes "<<memo.size()<<" moves "<<moves<<" grundy "<<g<<"\ndepths";for(int i=0;i<(int)depths.size();++i)if(depths[i])std::cout<<' '<<i<<':'<<depths[i];std::cout<<"\nvalues";for(int i=0;i<64;++i)if(values[i])std::cout<<' '<<i<<':'<<values[i];std::cout<<'\n';}
