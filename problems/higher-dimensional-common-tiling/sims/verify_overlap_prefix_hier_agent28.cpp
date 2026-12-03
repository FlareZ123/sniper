// Hierarchical trimming of synchronized prefix automata.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <queue>
#include <unordered_map>
#include <vector>
using U=uint64_t;using W=__uint128_t;
struct WHash{size_t operator()(W x)const{U a=U(x),b=U(x>>64);auto mix=[](U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);};return mix(a)^mix(b+0x9e3779b97f4a7c15ULL);}};
struct Edge{uint32_t dst;uint16_t s,d;bool nonempty;};
using Graph=std::vector<std::vector<Edge>>;
int bits(size_t n){int b=0;while((size_t(1)<<b)<n)++b;return b;}
struct TrimResult{Graph G;bool nonempty;size_t edges;};
TrimResult trim(Graph& G){
 size_t n=G.size();std::vector<size_t>off(n+1);for(auto& v:G)for(auto e:v)++off[e.dst+1];for(size_t i=0;i<n;++i)off[i+1]+=off[i];std::vector<uint32_t>rev(off.back());auto cur=off;
 for(uint32_t i=0;i<n;++i)for(auto e:G[i])rev[cur[e.dst]++]=i;
 std::vector<int>id(n,-1);std::vector<uint32_t>q{0};id[0]=0;for(size_t i=0;i<q.size();++i){auto u=q[i];for(size_t j=off[u];j<off[u+1];++j){auto v=rev[j];if(id[v]<0){id[v]=q.size();q.push_back(v);}}}
 Graph H(q.size());bool any=false;size_t ne=0;for(uint32_t i:q){auto& a=H[id[i]];for(auto e:G[i])if(id[e.dst]>=0){e.dst=id[e.dst];a.push_back(e);any|=e.nonempty;++ne;}}
 return {std::move(H),any,ne};
}
Graph planar(int w,int b){int mask=(1<<w)-1;assert(w*(b+1)<64&&w<16);std::vector<int>rows;
 for(int r=0;r<=mask;++r){bool ok=true;for(int i=0;i<w;){if(!(r>>i&1)){++i;continue;}if(i+1==w||!(r>>(i+1)&1)){ok=false;break;}i+=2;}if(ok)rows.push_back(r);}
 Graph G;std::vector<U>S;std::unordered_map<U,uint32_t>id;
 auto ins=[&](U k){auto [it,fresh]=id.emplace(k,S.size());if(fresh){S.push_back(k);G.emplace_back();}return it->second;};
 ins(0);U tailmask=(U(1)<<(w*(b-1)))-1;
 for(uint32_t i=0;i<S.size();++i){U st=S[i];int a=st&mask,d=(st>>w)&mask;for(int r:rows)if(!((a|d)&~r)&&!((r&~d)>>(w-1)&1)){U queue=((st>>(2*w))&tailmask)|(U((r^d)<<1)<<(w*(b-1)));auto j=ins(U(r^a)|(queue<<w));G[i].push_back({j,uint16_t(r),uint16_t(r),r!=0});}}
 auto t=trim(G);std::cout<<"K 1 reached "<<G.size()<<" live "<<t.G.size()<<" live_edges "<<t.edges<<" nonempty "<<t.nonempty<<'\n'<<std::flush;return std::move(t.G);
}
bool extend(const Graph&P,const Graph&A,int w,int c,size_t cap,Graph&out){
 int mask=(1<<w)-1,B=bits(P.size()),D=bits(A.size());assert(B+D+w*c<128);W pm=(W(1)<<B)-1,am=(W(1)<<D)-1,qmask=(W(1)<<(w*(c-1)))-1;
 std::unordered_map<W,uint32_t,WHash>id;std::vector<W>S;Graph G;size_t ne=0;
 auto ins=[&](W k){auto [it,fresh]=id.emplace(k,S.size());if(fresh){S.push_back(k);G.emplace_back();}return it->second;};ins(0);
 for(uint32_t i=0;i<S.size();++i){if(S.size()>cap){std::cout<<"CAP "<<i<<' '<<S.size()<<'\n'<<std::flush;return false;}W st=S[i];uint32_t p=st&pm,a=(st>>B)&am;W q=st>>(B+D);int d=q&mask;W tail=(q>>w)&qmask;
  for(auto e:P[p]){int req=e.s|d;W nq=tail|(W(e.d)<<(w*(c-1)));for(auto f:A[a]){int r=f.s;if(req&~r)continue;W dst=W(e.dst)|(W(f.dst)<<B)|(nq<<(B+D));auto j=ins(dst);G[i].push_back({j,uint16_t(r^e.s),uint16_t(r^d),e.nonempty});++ne;}}
  if((i&1048575)==1048575)std::cerr<<"processed "<<i<<" states "<<S.size()<<'\n';
 }
 std::cout<<"reached "<<G.size()<<" edges "<<ne<<' '<<std::flush;id.clear();id.rehash(0);S.clear();S.shrink_to_fit();auto t=trim(G);std::cout<<"live "<<t.G.size()<<" live_edges "<<t.edges<<" nonempty "<<t.nonempty<<'\n'<<std::flush;out=std::move(t.G);return true;
}
int main(int argc,char**argv){assert(argc>=5);int w=std::atoi(argv[1]),b=std::atoi(argv[2]),c=std::atoi(argv[3]),K=std::atoi(argv[4]);size_t cap=argc>5?std::strtoull(argv[5],nullptr,10):10000000;auto A=planar(w,b),P=A;
 for(int k=2;k<=K;++k){std::cout<<"K "<<k<<' '<<std::flush;Graph Q;if(!extend(P,A,w,c,cap,Q))return 0;bool any=false;for(auto&v:Q)for(auto e:v)any|=e.nonempty;if(!any){std::cout<<"EXCLUDED "<<w<<' '<<b<<' '<<c<<' '<<k<<'\n';return 0;}P=std::move(Q);}
 std::cout<<"PREFIX POSSIBLE "<<w<<' '<<b<<' '<<c<<' '<<K<<'\n';
}
