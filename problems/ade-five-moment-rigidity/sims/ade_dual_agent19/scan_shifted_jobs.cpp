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
#include <thread>
#include <mutex>
#include <atomic>
#include <chrono>
#include <sstream>
using namespace std;
using u64=uint64_t;using u32=uint32_t;
constexpr u64 L=4172636160ULL;
constexpr u64 CODE_MASK=(1ULL<<48)-1;
struct Q {u32 z; uint16_t x;uint8_t p;};
Q add(Q a,Q b){u64 z=u64(a.z)+b.z;return {u32(z>=L?z-L:z),uint16_t((a.x+b.x)&255),uint8_t(a.p^b.p)};}
u64 key(Q a){return u64(a.z)|(u64(a.x)<<32)|(u64(a.p)<<40);}
struct Type{char family;int rank;Q q;u32 projection;};
vector<Type>T,E;struct Shift{Q q;u32 projection;array<int,3> e;int smallrank,largerank;};vector<Shift>shifts;
Q qneg(Q a){return {a.z?u32(L-a.z):0,uint16_t((-int(a.x))&255),a.p};}
vector<vector<u64>>ways;vector<vector<uint8_t>>dist;
int K,N;u32 M=1105920;
struct Rec{u64 k=0,rc=0;};vector<Rec>tab;u64 mask;
constexpr u32 F_MASK=(1u<<24)-1;vector<uint8_t> filter(1u<<24,255);
u64 build_count=0;
thread_local u64 visited=0,skipped=0,projection_hits=0,exact_hits=0,pairs=0;
thread_local vector<int>path,other;
thread_local ostringstream out;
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
 u64 capacity=1;while(capacity<2*ways[0][K/2]*shifts.size())capacity*=2;tab.resize(capacity);mask=capacity-1;
}
void insert(Q q,int rank,u64 code,u32 p){++build_count;assert(shifts.size()<256);for(size_t j=0;j<shifts.size();++j){const auto&h=shifts[j];if(rank+h.smallrank>149)continue;u64 k=key(add(q,qneg(h.q)))+1,i=mix(k)&mask;while(tab[i].k)i=(i+1)&mask;tab[i]={k,(u64(rank)<<56)|(u64(j)<<48)|code};u32 g=projadd(p,h.projection?u32(L-h.projection):0);auto&m=filter[fidx(g)];if(rank<m)m=uint8_t(rank);}}
void close_cycle(vector<uint8_t>&d,u32 g,int r){if(!g)return;u32 h=gcd(M,g),len=M/h;for(u32 root=0;root<h;++root){u32 x=root;for(u64 j=0;j<2ULL*len;++j){u32 y=x+g;if(y>=M)y-=M;int c=int(d[x])+r;if(c<d[y])d[y]=uint8_t(c);x=y;}assert(x==root);}}
void prepare_dist(){
 assert(L%M==0&&K<254);dist.assign(N+1,vector<uint8_t>(M,uint8_t(K+1)));auto&d=dist.back();d[0]=0;for(auto&h:shifts)d[h.projection%M]=0;
 for(int i=0;i<N;++i){u32 g=T[i].projection%M;close_cycle(d,g?M-g:0,T[i].rank);}
 for(int i=N-1;i>=0;--i){dist[i]=dist[i+1];close_cycle(dist[i],T[i].projection%M,T[i].rank);}
 for(int i=0;i<=N;++i){assert(dist[i][0]==0);for(auto&h:shifts)assert(dist[i][h.projection%M]==0);}
 for(int i=0;i<N;++i){u32 g=T[i].projection%M;int r=T[i].rank;for(u32 x=0;x<M;++x){u32 y=x+g;if(y>=M)y-=M;assert(dist[i][x]<=dist[i+1][x]&&int(dist[i][y])<=int(dist[i][x])+r&&int(d[x])<=int(d[y])+r);}}
}
// Unique preorder code, computed against the full rank-K tree in both passes.
void decode(u64 code,vector<int>&out){out.clear();int b=K,i=0;while(code){--code;bool found=false;for(int j=i;j<N&&T[j].rank<=b;++j){int k=j+(j==0);u64 s=ways[k][b-T[j].rank];if(code<s){out.push_back(j);i=k;b-=T[j].rank;found=true;break;}code-=s;}assert(found);}}
void print_path(const vector<int>&v){for(int i:v)cout<<' '<<T[i].family<<T[i].rank;if(v.empty())cout<<" (empty)";cout<<'\n';}
void print_shifted(const vector<int>&v,const Shift&h,bool large){for(int i:v)out<<' '<<T[i].family<<T[i].rank;int len=int(v.size());for(int j=0;j<3;++j)for(int k=0;k<(large?h.e[j]:-h.e[j]);++k){out<<" E"<<E[j].rank;++len;}if(!len)out<<" (empty)";out<<'\n';}
void match(Q q,int rank,u64 code,u32 p){
 if(rank+filter[fidx(p)]>K)return;
 ++projection_hits;u64 k=key(q)+1,i=mix(k)&mask;bool found=false;
 while(tab[i].k){const auto&v=tab[i];if(v.k==k){found=true;int s=int(v.rc>>56);u64 c=v.rc&CODE_MASK;const auto&h=shifts[(v.rc>>48)&255];
 bool orient=s<rank||(s==rank&&(c<code||(c==code&&rank==0&&h.e>array<int,3>{})));
 if(orient&&rank+s<=K&&rank+h.largerank<=149&&s+h.smallrank<=149){
 decode(c,other);int r=0;for(int j:other)r+=T[j].rank;assert(r==s);size_t x=0,y=0;bool disjoint=true;while(x<path.size()&&y<other.size()){if(path[x]==other[y]){disjoint=false;break;}if(path[x]<other[y])++x;else ++y;}
 if(disjoint){++pairs;out<<"pair "<<pairs<<" combined="<<rank+s+h.smallrank+h.largerank<<" ranks="<<s+h.smallrank<<","<<rank+h.largerank<<" A_combined="<<rank+s<<" E_combined="<<h.smallrank+h.largerank<<" codes="<<c<<","<<code<<'\n';print_shifted(other,h,false);print_shifted(path,h,true);}
 }}i=(i+1)&mask;}if(found)++exact_hits;
}
void scan(int rank,int start,Q q,u32 p,u64 code,int limit,bool build){
 if(build)insert(q,rank,code,p);else{u32 g=p%M,neg=g?M-g:0;if(rank+dist[start][neg]>K){skipped+=ways[start][K-rank];return;}++visited;match(q,rank,code,p);}
 u64 child=code+1;for(int i=start;i<N;++i){int r=T[i].rank;if(rank+r>limit)break;int j=i+(i==0);path.push_back(i);scan(rank+r,j,add(q,T[i].q),projadd(p,T[i].projection),child,limit,build);path.pop_back();child+=ways[j][K-rank-r];}
}
struct Job{u64 code;bool subtree;};vector<Job> jobs;
void split_jobs(int rank,int start,u64 code,u64 cap){if(ways[start][K-rank]<=cap){jobs.push_back({code,true});return;}jobs.push_back({code,false});u64 c=code+1;for(int i=start;i<N;++i){int r=T[i].rank;if(rank+r>K)break;int j=i+(i==0);split_jobs(rank+r,j,c,cap);c+=ways[j][K-rank-r];}}
mutex output_mutex;
void work_job(size_t id){auto j=jobs[id];decode(j.code,path);int rank=0,start=0;Q q{};u32 p=0;for(int i:path){rank+=T[i].rank;start=i+(i==0);q=add(q,T[i].q);p=projadd(p,T[i].projection);}u64 universe=j.subtree?ways[start][K-rank]:1;
 visited=skipped=projection_hits=exact_hits=pairs=0;out.str("");out.clear();if(j.subtree)scan(rank,start,q,p,j.code,K,false);else{++visited;match(q,rank,j.code,p);}assert(visited+skipped==universe);
 lock_guard<mutex> lock(output_mutex);cout<<out.str()<<"job="<<id<<" code="<<j.code<<" subtree="<<j.subtree<<" total="<<universe<<" visited="<<visited<<" skipped="<<skipped<<" projection_hits="<<projection_hits<<" exact_hits="<<exact_hits<<" pairs="<<pairs<<endl;}
int main(int argc,char**argv){
 assert(argc==9);K=atoi(argv[1]);int emax=atoi(argv[2]),emin=atoi(argv[3]);M=u32(strtoul(argv[4],nullptr,10));u64 cap=strtoull(argv[5],nullptr,10);size_t startjob=strtoull(argv[6],nullptr,10);int millis=atoi(argv[7]),threads=atoi(argv[8]);assert(K>=2&&K<=149&&0<=emin&&emin<emax&&emax<=20&&cap>0&&threads>0&&millis>0);
 u64 m;int count;assert(bool(cin>>m>>count)&&m==L&&count==151);for(int i=0;i<count;++i){Type t;unsigned p,x;u64 z,g;assert(bool(cin>>t.family>>t.rank>>p>>x>>z>>g)&&p<2&&x<256&&z<L&&g<L);t.q={u32(z),uint16_t(x),uint8_t(p)};t.projection=u32(g);if(t.family=='E')E.push_back(t);else if(t.rank<=K)T.push_back(t);}
 assert(E.size()==3&&E[0].rank==6&&E[1].rank==7&&E[2].rank==8);
 for(int a=-emax;a<=emax;++a)for(int b=-emax;b<=emax;++b)for(int c=-emax;c<=emax;++c){int count=abs(a)+abs(b)+abs(c);if(count<=emin||count>emax)continue;Shift h{};h.e={a,b,c};for(int j=0;j<3;++j){int k=h.e[j];if(k>0)h.largerank+=k*E[j].rank;else h.smallrank-=k*E[j].rank;Q v=k>=0?E[j].q:qneg(E[j].q);u32 p=k>=0?E[j].projection:(E[j].projection?u32(L-E[j].projection):0);for(int l=0;l<abs(k);++l){h.q=add(h.q,v);h.projection=projadd(h.projection,p);}}shifts.push_back(h);}
 cerr<<"shifts="<<shifts.size()<<"\n";
 N=int(T.size());assert(T[0].family=='A'&&T[0].rank==1&&T[1].family=='A'&&T[1].rank==2);prepare();path.reserve(K);scan(0,0,{},0,0,K/2,true);assert(build_count==ways[0][K/2]);cerr<<"built "<<build_count<<" exact keys, capacity="<<tab.size()<<"\n";prepare_dist();cerr<<"prepared distances\n";
 split_jobs(0,0,0,cap);assert(startjob<=jobs.size());u64 total=0;for(auto j:jobs){if(j.subtree){decode(j.code,other);int r=0,i=0;for(int t:other){r+=T[t].rank;i=t+(t==0);}total+=ways[i][K-r];}else ++total;}assert(total==ways[0][K]);cout<<"K="<<K<<" emax="<<emax<<" emin="<<emin<<" cap="<<cap<<" full_universe="<<total<<" small="<<build_count<<" jobs="<<jobs.size()<<" start="<<startjob<<endl;
 atomic<size_t>next(startjob);auto deadline=chrono::steady_clock::now()+chrono::milliseconds(millis);vector<thread>pool;for(int k=0;k<threads;++k)pool.emplace_back([&]{while(chrono::steady_clock::now()<deadline){size_t id=next.fetch_add(1);if(id>=jobs.size())break;work_job(id);}});for(auto&t:pool)t.join();cout<<"next="<<min(next.load(),jobs.size())<<" jobs="<<jobs.size()<<endl;
}
