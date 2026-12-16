// Exact compact D-lattice quotient scan; no hash-only equality.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <algorithm>
#include <vector>
using namespace std;
using u64=uint64_t;using u32=uint32_t;
constexpr u64 L=4172636160ULL;
constexpr u64 CODE_MASK=(1ULL<<56)-1;
struct Q {u32 z; uint16_t x;uint8_t p;};
Q add(Q a,Q b){u64 z=u64(a.z)+b.z;return {u32(z>=L?z-L:z),uint16_t((a.x+b.x)&255),uint8_t(a.p^b.p)};}
u64 key(Q a){return u64(a.z)|(u64(a.x)<<32)|(u64(a.p)<<40);}
struct Type{char family;int rank;Q q;u32 projection;};
vector<Type>T;vector<vector<u64>>ways;vector<vector<uint8_t>>dist;
int K,N;u32 M=1105920;bool allowE=false;
struct Rec{u64 k=0,rc=0;};vector<Rec>tab;u64 mask;
constexpr u32 F_MASK=(1u<<24)-1;vector<uint8_t> filter(1u<<24,255);
u64 build_count=0,visited=0,skipped=0,projection_hits=0,exact_hits=0,pairs=0;
vector<int>path,other;
u64 mix(u64 x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
u32 projadd(u32 a,u32 b){u64 x=u64(a)+b;return u32(x>=L?x-L:x);}
u32 fidx(u32 p){return u32(u64(p)*0x9e3779b1U)&F_MASK;}
void prepare(){
 ways.assign(N+1,vector<u64>(K+1,1));
 for(int i=N-1;i>=0;--i)for(int b=0;b<=K;++b){u64 x=ways[i+1][b],y=b>=T[i].rank?ways[i+(i==0)][b-T[i].rank]:0;assert(x<=numeric_limits<u64>::max()-y);ways[i][b]=x+y;}
 assert(ways[0][K]<=CODE_MASK);
 vector<u64>dp(K+1,0);dp[0]=1;for(int i=1;i<N;++i)for(int b=T[i].rank;b<=K;++b)dp[b]+=dp[b-T[i].rank];
 auto count=[&](int b){u64 n=0;for(int j=0;j<=b;++j){n+=dp[j];if(j<b)n+=dp[j];}return n;};
 assert(ways[0][K]==count(K)&&ways[0][K/2]==count(K/2));
 u64 capacity=1;while(capacity<2*ways[0][K/2])capacity*=2;tab.resize(capacity);mask=capacity-1;
}
void insert(Q q,int rank,u64 code,u32 p){u64 k=key(q)+1,h=mix(k)&mask;while(tab[h].k)h=(h+1)&mask;tab[h]={k,(u64(rank)<<56)|code};++build_count;auto& m=filter[fidx(p)];if(rank<m)m=uint8_t(rank);}
void close_cycle(vector<uint8_t>&d,u32 g,int r){if(!g)return;u32 h=gcd(M,g),len=M/h;for(u32 root=0;root<h;++root){u32 x=root;for(u64 j=0;j<2ULL*len;++j){u32 y=x+g;if(y>=M)y-=M;int c=int(d[x])+r;if(c<d[y])d[y]=uint8_t(c);x=y;}assert(x==root);}}
void prepare_dist(){
 assert(L%M==0&&K<254);dist.assign(N+1,vector<uint8_t>(M,uint8_t(K+1)));auto&d=dist.back();d[0]=0;
 for(int i=0;i<N;++i){u32 g=T[i].projection%M;close_cycle(d,g?M-g:0,T[i].rank);}
 for(int i=N-1;i>=0;--i){dist[i]=dist[i+1];close_cycle(dist[i],T[i].projection%M,T[i].rank);}
 for(int i=0;i<=N;++i)assert(dist[i][0]==0);
 for(int i=0;i<N;++i){u32 g=T[i].projection%M;int r=T[i].rank;for(u32 x=0;x<M;++x){u32 y=x+g;if(y>=M)y-=M;assert(dist[i][x]<=dist[i+1][x]&&int(dist[i][y])<=int(dist[i][x])+r&&int(d[x])<=int(d[y])+r);}}
}
// Unique preorder code, computed against the full rank-K tree in both passes.
void decode(u64 code,vector<int>&out){out.clear();int b=K,i=0;while(code){--code;bool found=false;for(int j=i;j<N&&T[j].rank<=b;++j){int k=j+(j==0);u64 s=ways[k][b-T[j].rank];if(code<s){out.push_back(j);i=k;b-=T[j].rank;found=true;break;}code-=s;}assert(found);}}
void print_path(const vector<int>&v){for(int i:v)cout<<' '<<T[i].family<<T[i].rank;if(v.empty())cout<<" (empty)";cout<<'\n';}
void match(Q q,int rank,u64 code,u32 p){
 if(rank+filter[fidx(p)]>K)return;
 ++projection_hits;
 u64 k=key(q)+1,h=mix(k)&mask;bool found=false;
 while(tab[h].k){const auto&v=tab[h];if(v.k==k){found=true;int s=int(v.rc>>56);u64 c=v.rc&CODE_MASK;
 if(s<=rank&&rank+s<=K&&(s<rank||c<code)){
 decode(c,other);int r=0;for(int i:other)r+=T[i].rank;assert(r==s);size_t i=0,j=0;bool disjoint=true;while(i<path.size()&&j<other.size()){if(path[i]==other[j]){disjoint=false;break;}if(path[i]<other[j])++i;else ++j;}
 if(disjoint){++pairs;cout<<"pair "<<pairs<<" combined="<<rank+s<<" ranks="<<s<<","<<rank<<" codes="<<c<<","<<code<<'\n';print_path(other);print_path(path);}
 }}h=(h+1)&mask;}
 if(found)++exact_hits;
}
void scan(int rank,int start,Q q,u32 p,u64 code,int limit,bool build){
 if(build)insert(q,rank,code,p);else{u32 g=p%M,neg=g?M-g:0;if(rank+dist[start][neg]>K){skipped+=ways[start][K-rank];return;}++visited;match(q,rank,code,p);}
 u64 child=code+1;for(int i=start;i<N;++i){int r=T[i].rank;if(rank+r>limit)break;int j=i+(i==0);path.push_back(i);scan(rank+r,j,add(q,T[i].q),projadd(p,T[i].projection),child,limit,build);path.pop_back();child+=ways[j][K-rank-r];}
}
u64 prefix_code(const vector<int>&v){u64 code=0;int b=K,start=0;for(int i:v){++code;for(int j=start;j<i;++j)if(T[j].rank<=b)code+=ways[j+(j==0)][b-T[j].rank];b-=T[i].rank;start=i+(i==0);}return code;}
int main(int argc,char**argv){
 assert(argc==6);K=atoi(argv[1]);allowE=atoi(argv[2]);M=u32(strtoul(argv[3],nullptr,10));int nmod=atoi(argv[4]),shard=atoi(argv[5]);assert(K>=2&&K<=149&&nmod>0&&shard>=0&&shard<2*nmod);
 u64 m;int count;assert(bool(cin>>m>>count)&&m==L&&count==151);for(int i=0;i<count;++i){Type t;unsigned p,x;u64 z,g;assert(bool(cin>>t.family>>t.rank>>p>>x>>z>>g)&&p<2&&x<256&&z<L&&g<L);t.q={u32(z),uint16_t(x),uint8_t(p)};t.projection=u32(g);if(t.rank<=K&&(allowE||t.family=='A'))T.push_back(t);}
 N=int(T.size());assert(T[0].family=='A'&&T[0].rank==1&&T[1].family=='A'&&T[1].rank==2);prepare();path.reserve(K);scan(0,0,{},0,0,K/2,true);assert(build_count==ways[0][K/2]);cerr<<"built "<<build_count<<" exact keys, capacity="<<tab.size()<<"\n";prepare_dist();cerr<<"prepared distances\n";
 u64 universe=0;for(int a=0;a<=1;++a)for(int c=0;a+2*c<=K;++c){if(a*nmod+c%nmod!=shard)continue;path.clear();Q q={};u32 p=0;if(a){path.push_back(0);q=T[0].q;p=T[0].projection;}for(int j=0;j<c;++j){path.push_back(1);q=add(q,T[1].q);p=projadd(p,T[1].projection);}u64 code=prefix_code(path);decode(code,other);assert(path==other);int r=a+2*c;universe+=ways[2][K-r];scan(r,2,q,p,code,K,false);}
 assert(visited+skipped==universe);cout<<"K="<<K<<" allowE="<<allowE<<" shard="<<shard<<" of "<<2*nmod<<" full_universe="<<ways[0][K]<<" small="<<build_count<<" total="<<universe<<" visited="<<visited<<" skipped="<<skipped<<" projection_hits="<<projection_hits<<" exact_hits="<<exact_hits<<" pairs="<<pairs<<'\n';
}
