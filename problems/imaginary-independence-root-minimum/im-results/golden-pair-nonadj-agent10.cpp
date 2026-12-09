// Exact arbitrary-neighborhood replacement of three vertices of a 27-witness by two nonadjacent vertices.
// C++17; 2^27 exact induced-subgraph residues, no floating point.
#include <array>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <vector>
#include <thread>
#include <atomic>
#include <fstream>
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
using namespace std;
using R=array<int32_t,4>;
const R ONE={1,0,0,0}, ZERO={0,0,0,0};
R add(R a,const R&b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R sub(R a,const R&b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R xx(const R&a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R invx(const R&a){return {a[1],a[2]-3*a[0],a[3],-a[0]};}
R neg(R a){for(auto &x:a)x=-x;return a;}
bool packable(const R&a){for(auto x:a)if(x<-32768 || x>32767)return false;return true;}
uint64_t pack(const R&a){assert(packable(a));uint64_t k=0;for(int i=0;i<4;i++)k|=uint64_t(uint16_t(a[i]))<<(16*i);return k;}
R unpack(uint64_t a){return {int16_t(a),int16_t(a>>16),int16_t(a>>32),int16_t(a>>48)};}
uint64_t mix(uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct Node{uint64_t key=0;uint32_t head=0;};
struct HTable{
 vector<Node> data; vector<uint32_t> next,indices; size_t mask,nkeys=0;
 HTable(size_t n):data(1u<<20),next(n),mask(data.size()-1){}
 void grow(){vector<Node> old;old.swap(data);data.resize(old.size()*2);mask=data.size()-1;for(auto a:old)if(a.head){size_t i=mix(a.key)&mask;while(data[i].head)i=(i+1)&mask;data[i]=a;}}
 void insert(uint64_t k,uint32_t S){if(nkeys*2>=data.size())grow();size_t i=mix(k)&mask;while(data[i].head&&data[i].key!=k)i=(i+1)&mask;if(!data[i].head){data[i].key=k;nkeys++;}next[S]=data[i].head;data[i].head=S+1;}
 uint32_t lookup(uint64_t k)const{size_t i=mix(k)&mask;while(data[i].head&&data[i].key!=k)i=(i+1)&mask;return data[i].head;}
 void finalize(){indices.reserve(nkeys);for(size_t i=0;i<data.size();i++)if(data[i].head)indices.push_back(i);assert(indices.size()==nkeys);}
 uint32_t available(uint32_t head,uint32_t D)const{for(uint32_t v=head;v;v=next[v-1])if(((v-1)&D)==0)return v;return 0;}
};
const vector<uint32_t> orig={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
vector<uint32_t> make_graph(uint32_t D,uint32_t A,uint32_t B){vector<int> keep;for(int i=0;i<27;i++)if(!(D>>i&1))keep.push_back(i);int n=keep.size();vector<uint32_t> G(n+2);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(orig[keep[i]]>>keep[j]&1)G[i]|=1u<<j;
for(int i=0;i<n;i++){if(A>>keep[i]&1){G[i]|=1u<<n;G[n]|=1u<<i;}if(B>>keep[i]&1){G[i]|=1u<<(n+1);G[n+1]|=1u<<i;}}return G;}
R full_residue(const vector<uint32_t>&G,uint32_t S){R r=ONE;while(S){int v=__builtin_ctz(S);S&=S-1;r=add(r,xx(full_residue(G,S&G[v])));}return r;}
int build(const string& filename){int argc=1;char**argv=nullptr;int limit=argc>1?atoi(argv[1]):27;assert(limit<=27&&limit>=3);uint32_t N=1u<<limit,all=N-1;
 auto start=chrono::steady_clock::now();auto sec=[&](){return chrono::duration<double>(chrono::steady_clock::now()-start).count();};
 vector<uint64_t> F(N);F[0]=pack(ONE);array<int32_t,4> lo=ONE,hi=ONE;
 for(uint32_t S=1;S<N;S++){int v=__builtin_ctz(S);uint32_t T=S&(S-1);R r=add(unpack(F[T]),xx(unpack(F[T&orig[v]])));if(!packable(r)){cerr<<"PACK FAILURE "<<S<<"\n";return 2;}F[S]=pack(r);for(int i=0;i<4;i++){lo[i]=min(lo[i],r[i]);hi[i]=max(hi[i],r[i]);}}
 cerr<<"DP done "<<N<<" in "<<sec()<<" extrema";for(int i=0;i<4;i++)cerr<<" ["<<lo[i]<<","<<hi[i]<<"]";cerr<<"\n";if(limit==27)assert(unpack(F[all])==ZERO);
 HTable H(N);for(uint32_t S=0;S<N;S++)H.insert(F[S],S);H.finalize();cerr<<"HASH done "<<H.nkeys<<" unique in "<<sec()<<"\n";
 ofstream o(filename,ios::binary);assert(o);uint64_t sz[3]={F.size(),H.data.size(),H.indices.size()};o.write((char*)sz,sizeof(sz));o.write((char*)F.data(),F.size()*sizeof(uint64_t));o.write((char*)H.data.data(),H.data.size()*sizeof(Node));o.write((char*)H.next.data(),H.next.size()*sizeof(uint32_t));o.write((char*)H.indices.data(),H.indices.size()*sizeof(uint32_t));assert(o);cerr<<"Saved immutable exact index at "<<filename<<" in "<<sec()<<" s\n";return 0;}
int search(const string&fn,int first,int last,int nth){
 int fd=open(fn.c_str(),O_RDONLY);assert(fd>=0);struct stat st{};assert(fstat(fd,&st)==0);auto* mem=(char*)mmap(nullptr,st.st_size,PROT_READ,MAP_SHARED,fd,0);assert(mem!=MAP_FAILED);uint64_t sz[3];memcpy(sz,mem,24);assert(sz[0]==1u<<27);assert((sz[1]&(sz[1]-1))==0);assert((uint64_t)st.st_size==24+8*sz[0]+sizeof(Node)*sz[1]+4*sz[0]+4*sz[2]);
 const auto*F=(const uint64_t*)(mem+24);const auto*data=(const Node*)(F+sz[0]);const auto*next=(const uint32_t*)(data+sz[1]);const auto*indices=next+sz[0];size_t mask=sz[1]-1;
 auto lookup=[&](uint64_t k){size_t i=mix(k)&mask;while(data[i].head&&data[i].key!=k)i=(i+1)&mask;return data[i].head;};
 auto available=[&](uint32_t h,uint32_t D){for(uint32_t v=h;v;v=next[v-1])if(((v-1)&D)==0)return v;return (uint32_t)0;};
 vector<uint32_t> Ds;for(int a=0;a<27;a++)for(int b=a+1;b<27;b++)for(int c=b+1;c<27;c++)Ds.push_back((1u<<a)|(1u<<b)|(1u<<c));assert(Ds.size()==2925);last=min(last,(int)Ds.size());assert(0<=first&&first<last);atomic<int> pos{first},done{0};atomic<uint64_t> pairs{0};atomic<bool> found{false};vector<thread> pool;
 auto start=chrono::steady_clock::now();for(int j=0;j<nth;j++)pool.emplace_back([&](){uint64_t pp=0;while(!found){int id=pos.fetch_add(1);if(id>=last)break;uint32_t D=Ds[id];R target=neg(invx(unpack(F[((1u<<27)-1)^D])));for(size_t k0=0;k0<sz[2];k0++){const Node&nd=data[indices[k0]];R r=unpack(nd.key),s=sub(target,r);if(!packable(s))continue;uint64_t k=pack(s);if(k<nd.key)continue;uint32_t B=lookup(k);if(!B)continue;pp++;uint32_t A=available(nd.head,D);if(!A)continue;B=available(B,D);if(!B)continue;auto G=make_graph(D,A-1,B-1);assert(full_residue(G,(1u<<G.size())-1)==ZERO);if(!found.exchange(true)){cout<<"FOUND id="<<id<<" D="<<D<<" A="<<A-1<<" B="<<B-1<<" masks";for(auto x:G)cout<<" "<<x;cout<<"\n";}break;}done++;}pairs+=pp;});for(auto&t:pool)t.join();double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();if(found)return 0;assert(done==last-first);cout<<"EXACT NO WITNESS range ["<<first<<","<<last<<") triples "<<done<<" pairs "<<pairs<<" keys "<<sz[2]<<" seconds "<<sec<<"\n";munmap(mem,st.st_size);close(fd);return 0;
}
int main(int argc,char**argv){assert(argc>=3);string cmd=argv[1],fn=argv[2];if(cmd=="build")return build(fn);assert(cmd=="search"&&argc==6);return search(fn,atoi(argv[3]),atoi(argv[4]),atoi(argv[5]));}
