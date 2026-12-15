// Exact bucketed saturating-hash census of unordered pentatope pair sums.
// A hash may create false candidates, never a false negative. Exact sort confirms.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <map>
#include <mutex>
#include <stdexcept>
#include <thread>
#include <vector>
#include <atomic>
#include <chrono>
using U=uint64_t;
using I=int64_t;
using W=__uint128_t;
struct Result { U pairs=0,candidates=0,levels=0,triples=0,listed=0,max_mult=0; std::map<U,U> hits; };
static std::vector<U> values(unsigned n) {
  std::vector<U> v(n+1);
  for(U a=0;a<=n;++a){W z=W(a+1)*(a+2)*(a+3)*(a+4)/24; if(z>std::numeric_limits<U>::max()/2)throw std::runtime_error("sum exceeds uint64");v[a]=U(z);}
  return v;
}
static U count_leq(const std::vector<U>& v,U h){
  I j=I(v.size())-1; U total=0;
  for(I i=0;i<I(v.size());++i){while(j>=i&&v[i]+v[j]>h)--j;if(j<i)break;total+=U(j-i+1);}
  return total;
}
static U boundary(const std::vector<U>& v,U index,U buckets){
  U total=U(v.size())*(v.size()+1)/2;
  if(index==0)return 0;
  if(index==buckets)return 2*v.back();
  U target=U(W(total)*index/buckets); if(!target)return 0;
  U a=0,b=2*v.back();while(a<b){U m=a+(b-a)/2;if(count_leq(v,m)>=target)b=m;else a=m+1;}return a;
}
template<class F>static U scan(const std::vector<U>&v,U lo,U hi,F f){
  I a=I(v.size())-1,b=a; U total=0;
  for(I i=0;i<I(v.size());++i){U x=v[i];while(b>=i&&x+v[b]>hi)--b;if(b<i)break;
    while(a>=i&&x+v[a]>lo)--a;
    I start=std::max(i,a+1);
    if(start>b)continue;
    total+=U(b-start+1);
    for(I j=start;j<=b;++j)f(x+v[j]);
  }return total;
}
static inline U hash64(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
static bool is_listed(U D,U n){
  U lo=0,hi=2*n+4;while(lo<=hi){U m=lo+(hi-lo)/2;W w=W(m+1)*(m+2)*(m+3)*(m+4)/24;if(w==D)return true;if(w<D)lo=m+1;else{if(!m)return false;hi=m-1;}}return false;
}
static Result one(const std::vector<U>&v,U lo,U hi,unsigned bits,unsigned threshold,bool keep){
  if(bits<2||bits>32||threshold<2||threshold>3)throw std::runtime_error("bad counter configuration");
  const U mask=(U(1)<<bits)-1;std::vector<uint8_t> ctr(U(1)<<(bits-2));
  Result r; r.pairs=scan(v,lo,hi,[&](U x){U h=hash64(x)&mask;auto &c=ctr[h>>2];unsigned shift=(h&3)*2;unsigned level=(c>>shift)&3;if(level<3)c+=uint8_t(1u<<shift);});
  if(r.pairs!=count_leq(v,hi)-count_leq(v,lo))throw std::runtime_error("first scan count mismatch");
  std::vector<U> cand;
  U again=scan(v,lo,hi,[&](U x){U h=hash64(x)&mask;unsigned shift=(h&3)*2;if(((ctr[h>>2]>>shift)&3)>=threshold)cand.push_back(x);});
  if(again!=r.pairs)throw std::runtime_error("second scan count mismatch");
  r.candidates=cand.size();std::sort(cand.begin(),cand.end());
  for(size_t i=0;i<cand.size();){size_t j=i+1;while(j<cand.size()&&cand[j]==cand[i])++j;U m=j-i;if(m>=threshold){++r.levels;r.max_mult=std::max(r.max_mult,m);if(m>=3)++r.triples;if(is_listed(cand[i],v.size()-1))++r.listed;if(keep||m>=3)r.hits[cand[i]]=m;}i=j;}
  return r;
}
static void selftest(){
  auto v=values(300);std::map<U,U> exact;for(size_t i=0;i<v.size();++i)for(size_t j=i;j<v.size();++j)++exact[v[i]+v[j]];
  for(unsigned t:{2u,3u})for(unsigned b:{1u,7u,128u})for(unsigned bits:{2u,5u,10u}){
    std::map<U,U> got,want;U count=0;for(auto [k,m]:exact)if(m>=t)want[k]=m;
    for(U i=0;i<b;++i){auto r=one(v,boundary(v,i,b),boundary(v,i+1,b),bits,t,true);count+=r.pairs;for(auto p:r.hits)if(!got.insert(p).second)throw std::runtime_error("boundary duplicate");}
    if(got!=want||count!=U(v.size())*(v.size()+1)/2)throw std::runtime_error("selftest mismatch");
  }
  std::cout<<"selftest PASS (18 configurations including severe hash collisions)\n";
}
int main(int argc,char**argv){
  try{
    if(argc==2&&std::string(argv[1])=="--selftest"){selftest();return 0;}
    if(argc!=8){std::cerr<<"usage: N buckets shard nshards bits threshold threads\n";return 2;}
    unsigned n=std::stoul(argv[1]),B=std::stoul(argv[2]),shard=std::stoul(argv[3]),ns=std::stoul(argv[4]),bits=std::stoul(argv[5]),t=std::stoul(argv[6]),nt=std::stoul(argv[7]);
    if(!B||!ns||shard>=ns||!nt)throw std::runtime_error("bad shard configuration");
    auto v=values(n);U first=U(B)*shard/ns,last=U(B)*(shard+1)/ns;
    std::vector<U> bounds;for(U i=first;i<=last;++i)bounds.push_back(boundary(v,i,B));
    std::atomic<U> next{first};std::mutex mu;Result all;std::atomic<bool> failed{false};
    auto worker=[&]{try{while(true){U i=next.fetch_add(1);if(i>=last||failed.load())return;
      auto start=std::chrono::steady_clock::now();auto r=one(v,bounds[i-first],bounds[i-first+1],bits,t,false);
      double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
      std::lock_guard<std::mutex> lk(mu);all.pairs+=r.pairs;all.candidates+=r.candidates;all.levels+=r.levels;all.triples+=r.triples;all.listed+=r.listed;all.max_mult=std::max(all.max_mult,r.max_mult);
      std::cout<<"bucket "<<i<<" lo "<<bounds[i-first]<<" hi "<<bounds[i-first+1]<<" pairs "<<r.pairs<<" candidates "<<r.candidates<<" levels "<<r.levels<<" triples "<<r.triples<<" listed "<<r.listed<<" max "<<r.max_mult<<" seconds "<<sec<<std::endl;
      for(auto [D,m]:r.hits){std::cout<<"TRIPLE "<<D<<" multiplicity "<<m<<" pairs";I l=0,h=I(v.size())-1;U c=0;while(l<=h){U s=v[l]+v[h];if(s<D)++l;else if(s>D)--h;else{std::cout<<" ("<<l<<","<<h<<")";++c;++l;--h;}}if(c!=m)throw std::runtime_error("witness count mismatch");std::cout<<std::endl;}
    }}catch(const std::exception&e){failed=true;std::lock_guard<std::mutex> lk(mu);std::cerr<<e.what()<<std::endl;}};
    std::vector<std::thread> threads;for(unsigned i=0;i<nt;++i)threads.emplace_back(worker);for(auto &th:threads)th.join();if(failed)return 1;
    U expected=count_leq(v,bounds.back())-count_leq(v,bounds.front());if(expected!=all.pairs)throw std::runtime_error("shard total mismatch");
    std::cout<<"SUMMARY n "<<n<<" shard "<<shard<<"/"<<ns<<" buckets "<<first<<".."<<last<<" pairs "<<all.pairs<<" candidates "<<all.candidates<<" levels_at_least_"<<t<<" "<<all.levels<<" triples "<<all.triples<<" listed "<<all.listed<<" max "<<all.max_mult<<std::endl;
  }catch(const std::exception&e){std::cerr<<e.what()<<std::endl;return 1;}
}
