#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <thread>
#include <vector>
using namespace std; using U=uint64_t;using K=array<U,3>;
namespace fs=std::filesystem;
K mod,neg,logt[2420],g[180][4][2];int d,m,q,N,T;const int B=64;
inline K add(K a,const K&b){for(int i=0;i<3;i++){a[i]+=b[i];if(a[i]>=mod[i])a[i]-=mod[i];}return a;}
inline K sub(K a,const K&b){for(int i=0;i<3;i++){a[i]+=mod[i]-b[i];if(a[i]>=mod[i])a[i]-=mod[i];}return a;}
inline U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
inline U hashkey(const K&a){return mix(a[0]+0x9e3779b97f4a7c15ULL)^mix(a[1]+0x846ca68bULL)^mix(a[2]+0x71e429b3ULL);}
bool allowed(int j,int s){return j==0?s==0:j==3?s==1:true;}
bool domain(int c,int j){if(c==d||c==2*d)return false;int k=c/d;return k<=j&&j<=k+1;}
U countlists(int start,int end,int a,int b){U z[4]={};z[a]=1;for(int c=start;c<=end;c++){U sum=0;for(int j=a;j<=b;j++){sum+=z[j];if(domain(c,j))z[j]+=(j==0||j==3?1:2)*sum;}}U total=0;for(int j=a;j<=b;j++)total+=z[j];return total;}
template<class F> void enumerate(int start,int end,int lo,int hi,K k,F&visit){visit(k);for(int c=start;c<=end;c++)for(int j=lo;j<=hi;j++)for(int s=0;s<2;s++)if(allowed(j,s)&&domain(c,j))enumerate(c+1,end,j,hi,add(k,g[c][j][s]),visit);}
struct Shard{int j;K k;U count;};
vector<Shard> shards(int start,int end,int lo,int hi){vector<Shard> a={{lo,K{},0}};for(int c=start;c<start+3;c++){vector<Shard>b;for(auto u:a){b.push_back(u);for(int j=u.j;j<=hi;j++)for(int s=0;s<2;s++)if(allowed(j,s)&&domain(c,j))b.push_back({j,add(u.k,g[c][j][s]),0});}a=move(b);}U total=0;for(auto&u:a){u.count=countlists(start+3,end,u.j,hi);total+=u.count;}assert(total==countlists(start,end,lo,hi));return a;}
// All shards are claimed once by an atomic index. Every individual shard checks its DP count.
template<class F> void parallel_shards(int start,int end,int lo,int hi,F work){auto a=shards(start,end,lo,hi);atomic<size_t>next{0};vector<thread>th;for(int t=0;t<T;t++)th.emplace_back([&,t]{work(t,a,next,start+3,end,hi);});for(auto&x:th)x.join();assert(next>=a.size());}
string dir;
string path(char side,int t,int b){return dir+"/"+side+to_string(t)+"-"+to_string(b)+".bin";}
// Buffered bucket output. No stored hash is dropped or deduplicated.
struct Buckets{array<ofstream,B> f;array<vector<U>,B> buf;U count=0;Buckets(char side,int t){for(int b=0;b<B;b++){f[b].open(path(side,t,b),ios::binary|ios::trunc);assert(f[b]);buf[b].reserve(4096);}}void flush(int b){auto&v=buf[b];if(v.empty())return;f[b].write((char*)v.data(),v.size()*sizeof(U));assert(f[b]);v.clear();}void push(U h){int b=h>>58;auto&v=buf[b];v.push_back(h);++count;if(v.size()==4096)flush(b);}void finish(){for(int b=0;b<B;b++){flush(b);f[b].close();assert(f[b]);}}};
U mask(U h){U x=mix(h+0x9e3779b97f4a7c15ULL);return (1ULL<<(x&63))|(1ULL<<((x>>6)&63))|(1ULL<<((x>>12)&63))|(1ULL<<((x>>18)&63));}
vector<U> load(char side,int b){U n=0;for(int t=0;t<T;t++){auto size=fs::file_size(path(side,t,b));assert(size%8==0);n+=size/8;}vector<U>v(n);U k=0;for(int t=0;t<T;t++){auto p=path(side,t,b);auto size=fs::file_size(p);ifstream f(p,ios::binary);assert(f);if(size)f.read((char*)(v.data()+k),size);assert(f);k+=size/8;}assert(k==n);return v;}
int main(int argc,char**argv){assert(argc==6);d=atoi(argv[1]);m=atoi(argv[2]);q=atoi(argv[3]);N=3*d-1;T=atoi(argv[4]);dir=argv[5];assert(d>=3&&d<=13&&m==d+d/2&&q==1&&T>=1&&T<=16);assert(!fs::exists(dir));fs::create_directories(dir);for(U&v:mod)cin>>v;for(U&v:neg)cin>>v;for(int t=0;t<2420;t++){long long x,y,z;cin>>x>>y>>z;if(t==0||t==1210){assert(x==-1&&y==-1&&z==-1);continue;}assert(x>=0&&y>=0&&z>=0&&(U)x<mod[0]&&(U)y<mod[1]&&(U)z<mod[2]);logt[t]={(U)x,(U)y,(U)z};}assert(cin);assert(add(neg,neg)==K{}&&neg!=K{});for(int c=1;c<=N;c++)for(int j=0;j<=3;j++)for(int s=0;s<2;s++)if(allowed(j,s)){int t=(1089*(1-s)+(847+d)*j-c)%2420;if(t<0)t+=2420;assert(t!=0&&t!=1210);g[c][j][s]=s?add(logt[t],neg):logt[t];}for(int c=1;c<=N;c++)for(int j=0;j<=3;j++)for(int s=0;s<2;s++)if(allowed(j,s))assert(add(g[c][j][s],g[3*d-c][3-j][1-s])==K{});
 assert(add(g[d][1][0],g[2*d][2][1])==K{});
 U nl=countlists(1,m,0,q),nr=countlists(m+1,N,q,3),words=1<<14;while(words*64<11*nl)words*=2;vector<U>bloom(words,0);atomic<U>stored{0},queried{0},passed{0};
 cerr<<"d "<<d<<" m "<<m<<" q "<<q<<" left "<<nl<<" right "<<nr<<" bloom_words "<<words<<endl;
 parallel_shards(1,m,0,q,[&](int t,const auto&a,auto&next,int start,int end,int hi){Buckets out('l',t);U total=0;for(size_t i;(i=next.fetch_add(1))<a.size();){U n=0;auto visit=[&](const K&k){U h=hashkey(k);__atomic_fetch_or(&bloom[h&(words-1)],mask(h),__ATOMIC_RELAXED);out.push(h);++n;};enumerate(start,end,a[i].j,hi,a[i].k,visit);assert(n==a[i].count);total+=n;}out.finish();assert(out.count==total);stored+=total;});assert(stored==nl);cerr<<"stored "<<stored<<endl;
 parallel_shards(m+1,N,q,3,[&](int t,const auto&a,auto&next,int start,int end,int hi){Buckets out('r',t);U total=0;for(size_t i;(i=next.fetch_add(1))<a.size();){U n=0;auto visit=[&](const K&k){++n;U h=hashkey(sub(neg,k)),v=mask(h);if((bloom[h&(words-1)]&v)==v)out.push(h);};enumerate(start,end,a[i].j,hi,a[i].k,visit);assert(n==a[i].count);total+=n;}out.finish();queried+=total;passed+=out.count;});assert(queried==nr);cerr<<"queried "<<queried<<" bloom_pass "<<passed<<endl;vector<U>().swap(bloom);
 // Sort each disjoint bucket and compare exact 64-bit hashes. Replay full keys for every common hash.
 array<set<U>,B>hits;atomic<int>next{0};atomic<U>lc{0},rc{0};vector<thread>th;for(int t=0;t<T;t++)th.emplace_back([&]{for(int b;(b=next.fetch_add(1))<B;){auto l=load('l',b),r=load('r',b);lc+=l.size();rc+=r.size();sort(l.begin(),l.end());sort(r.begin(),r.end());size_t i=0,j=0;while(i<l.size()&&j<r.size()){if(l[i]<r[j])++i;else if(l[i]>r[j])++j;else{hits[b].insert(l[i]);++i;++j;}}}});for(auto&x:th)x.join();assert(lc==nl&&rc==passed);set<U>common;for(auto&h:hits)common.insert(h.begin(),h.end());cerr<<"common hashes "<<common.size()<<endl;
 U exact=0;if(!common.empty()){map<K,U>left;auto getl=[&](const K&k){if(common.count(hashkey(k)))++left[k];};enumerate(1,m,0,q,K{},getl);auto getr=[&](const K&k){K want=sub(neg,k);if(common.count(hashkey(want))){auto it=left.find(want);if(it!=left.end()){exact+=it->second;cerr<<"EXACT "<<want[0]<<" "<<want[1]<<" "<<want[2]<<endl;}}};enumerate(m+1,N,q,3,K{},getr);}
 cout<<"d "<<d<<" m "<<m<<" q "<<q<<" stored "<<nl<<" queried "<<nr<<" bloom_pass "<<passed<<" common_hashes "<<common.size()<<" exact "<<exact<<endl;fs::remove_all(dir);if(exact)return 1;
}
