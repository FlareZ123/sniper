#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <queue>
#include <tuple>
#include <unordered_map>
#include <vector>
using U=uint64_t;using W=__uint128_t;
struct WHash{size_t operator()(W x)const{U a=U(x),b=U(x>>64);auto mix=[](U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);};return mix(a)^mix(b+0x9e3779b97f4a7c15ULL);}};
struct Edge{uint32_t dst;uint16_t s,d;uint32_t weights;};
using Graph=std::vector<std::vector<Edge>>;
int bits(size_t n){int b=0;while((size_t(1)<<b)<n)++b;return b;}
Graph trim(Graph& G){
 size_t n=G.size();std::vector<size_t>off(n+1);for(auto& v:G)for(auto e:v)++off[e.dst+1];for(size_t i=0;i<n;++i)off[i+1]+=off[i];std::vector<uint32_t>rev(off.back());auto cur=off;
 for(uint32_t i=0;i<n;++i)for(auto e:G[i])rev[cur[e.dst]++]=i;
 std::vector<int>id(n,-1);std::vector<uint32_t>q{0};id[0]=0;for(size_t i=0;i<q.size();++i){auto u=q[i];for(size_t j=off[u];j<off[u+1];++j){auto v=rev[j];if(id[v]<0){id[v]=q.size();q.push_back(v);}}}
 Graph H(q.size());size_t ne=0;for(uint32_t i:q){auto& a=H[id[i]];for(auto e:G[i])if(id[e.dst]>=0){e.dst=id[e.dst];a.push_back(e);++ne;}}
 std::cout<<"live "<<H.size()<<" live_edges "<<ne<<'\n'<<std::flush;return H;
}
Graph planar(int w){int mask=(1<<w)-1;std::vector<int>rows;
 for(int r=0;r<=mask;++r){bool ok=true;for(int i=0;i<w;){if(!(r>>i&1)){++i;continue;}if(i+1==w||!(r>>(i+1)&1)){ok=false;break;}i+=2;}if(ok)rows.push_back(r);}
 Graph G;std::vector<U>S;std::unordered_map<U,uint32_t>id;
 auto ins=[&](U k){auto [it,fresh]=id.emplace(k,S.size());if(fresh){S.push_back(k);G.emplace_back();}return it->second;};
 ins(0);
 for(uint32_t i=0;i<S.size();++i){U st=S[i];int a=st&mask,d=(st>>w)&mask;for(int r:rows)if(!((a|d)&~r)&&!((r&~d)>>(w-1)&1)){auto j=ins(U(r^a)|(U((r^d)<<1)<<w));G[i].push_back({j,uint16_t(r),uint16_t(r),uint32_t(__builtin_popcount(r)/2)});}}
 std::cout<<"K 1 reached "<<G.size()<<' '<<std::flush;return trim(G);
}
bool extend(const Graph&P,const Graph&A,int w,int K,size_t cap,Graph&out){
 int mask=(1<<w)-1,B=bits(P.size()),D=bits(A.size());assert(B+D+w<128&&K<7);W pm=(W(1)<<B)-1,am=(W(1)<<D)-1;
 std::unordered_map<W,uint32_t,WHash>id;std::vector<W>S;Graph G;size_t ne=0;
 auto ins=[&](W k){auto [it,fresh]=id.emplace(k,S.size());if(fresh){S.push_back(k);G.emplace_back();}return it->second;};ins(0);
 for(uint32_t i=0;i<S.size();++i){if(S.size()>cap){std::cout<<"CAP "<<i<<' '<<S.size()<<'\n'<<std::flush;return false;}W st=S[i];uint32_t p=st&pm,a=(st>>B)&am;int d=st>>(B+D);
  for(auto e:P[p]){int req=e.s|d;W nq=e.d;for(auto f:A[a]){int r=f.s;if(req&~r)continue;W dst=W(e.dst)|(W(f.dst)<<B)|(nq<<(B+D));auto j=ins(dst);G[i].push_back({j,uint16_t(r^e.s),uint16_t(r^d),e.weights|(f.weights<<(5*(K-1)))});++ne;}}
  if((i&1048575)==1048575)std::cerr<<"processed "<<i<<" states "<<S.size()<<'\n';
 }
 std::cout<<"K "<<K<<" reached "<<G.size()<<" edges "<<ne<<' '<<std::flush;id.clear();id.rehash(0);S.clear();S.shrink_to_fit();out=trim(G);return true;
}
void minpair(Graph& G,int maxA,int maxB){
 size_t N=G.size();using Q=std::tuple<int,int,uint32_t>;const uint16_t inf=65535;std::vector<uint16_t>D(N*(maxA+1),inf);D[0]=0;std::priority_queue<Q,std::vector<Q>,std::greater<Q>>q;q.emplace(0,0,0);size_t pops=0;
 while(!q.empty()){
  auto [b,a,s]=q.top();q.pop();if(D[N*a+s]!=b)continue;++pops;
  for(auto e:G[s]){int aa=a+(e.weights&31),bb=b+((e.weights>>5)&31);if(aa>maxA||bb>maxB)continue;auto &x=D[N*aa+e.dst];if(bb<x){x=bb;q.emplace(bb,aa,e.dst);}}
 }
 std::cout<<"min pair pops "<<pops<<'\n';for(int a=0;a<=maxA;++a)if(D[N*a]!=inf)std::cout<<"PAIR "<<2*a<<' '<<2*D[N*a]<<'\n';std::cout<<std::flush;
}
int main(int argc,char**argv){assert(argc>=3);int w=std::atoi(argv[1]),K=std::atoi(argv[2]);size_t cap=argc>3?std::strtoull(argv[3],nullptr,10):3000000;auto A=planar(w),P=A;
 for(int k=2;k<=K;++k){Graph Q;if(!extend(P,A,w,k,cap,Q))return 0;P=std::move(Q);if(k==2)minpair(P,36,52);}
}
