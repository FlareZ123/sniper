// Exact normalized-key-prefix parity-filter census; filters are only necessary conditions.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <thread>
#include <vector>
using U=uint64_t;
constexpr U MASK=(U(1)<<61)-1, RED=(U(1)<<45)|(U(1)<<32)|5;
U step(U x){return ((x<<1)&MASK)^((U(0)-(x>>60))&RED);}
U mul(U a,U b){U out=0;while(b){if(b&1)out^=a;b>>=1;a=step(a);}return out;}
U power(U e){U a=2,r=1;while(e){if(e&1)r=mul(r,a);e>>=1;a=mul(a,a);}return r;}
U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct Filter {
 unsigned b; U mask; std::vector<U> a,c;
 explicit Filter(unsigned b):b(b),mask((U(1)<<b)-1),a(U(1)<<(b-6)),c(U(1)<<(b-6)){}
 U i(U h)const{return h&mask;} U j(U h)const{return h>>(64-b);}
 void pre(U h,bool w)const{if(w){__builtin_prefetch(&a[i(h)>>6],1,1);__builtin_prefetch(&c[j(h)>>6],1,1);}else{__builtin_prefetch(&a[i(h)>>6],0,1);__builtin_prefetch(&c[j(h)>>6],0,1);}}
 void add(U h){U x=i(h),y=j(h);__atomic_fetch_or(&a[x>>6],U(1)<<(x&63),__ATOMIC_RELAXED);__atomic_fetch_or(&c[y>>6],U(1)<<(y&63),__ATOMIC_RELAXED);}
 bool has(U h)const{U x=i(h),y=j(h);return (a[x>>6]>>(x&63)&1)&&(c[y>>6]>>(y&63)&1);}
 void clear(){std::fill(a.begin(),a.end(),0);std::fill(c.begin(),c.end(),0);}
};
struct Rec {U key, exp; bool operator<(const Rec& o)const{return key<o.key||(key==o.key&&exp<o.exp);}};
struct Count{U even=0,odd=0,pass=0,end=0;};
int main(int argc,char**argv){
 U N=argc>1?std::stoull(argv[1]):(U(1)<<31); unsigned b=argc>2?std::stoul(argv[2]):33,T=argc>3?std::stoul(argv[3]):4;
 unsigned p=argc>4?std::stoul(argv[4]):3; U part=argc>5?std::stoull(argv[5]):0;
 assert(N>0&&N<=(U(1)<<36)&&b>=6&&b<=33&&T>0&&T<=N&&p<=20&&part<(U(1)<<p));
 auto t0=std::chrono::steady_clock::now();auto time=[&](){return std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count();};
 Filter f(b);std::vector<std::vector<Rec>> local(T),matches(T);std::vector<Count> counts(T);std::vector<Rec> odds;
 U baseline_even=0,baseline_odd=0;
 auto run=[&](int stage){
  std::vector<std::thread> threads;
  for(unsigned k=0;k<T;k++)threads.emplace_back([&,k]{
   U begin=N*k/T+1,end=N*(k+1)/T,r=power(begin);Count ct;
   constexpr unsigned B=1024;U keys[B],hash[B],exps[B];
   for(U start=begin;start<=end;){unsigned len=0;U stop=std::min(end,start+B-1);
    for(;start<=stop;start++,r=step(r)){if((r>>1)>>(60-p)!=part)continue;bool odd=r&1;if(odd)ct.odd++;else ct.even++;if(odd!=(stage==2))continue;keys[len]=r>>1;hash[len]=mix(keys[len]);exps[len++]=start;}
    for(unsigned u=0;u<len;u++){
     if(u==0)for(unsigned j=0;j<std::min(len,32u);j++)f.pre(hash[j],stage==1);
     if(u+32<len)f.pre(hash[u+32],stage==1);
     if(stage==1)f.add(hash[u]);
     else if(f.has(hash[u])){ct.pass++;if(stage==2)local[k].push_back({keys[u],exps[u]});else{
      auto p=std::lower_bound(odds.begin(),odds.end(),Rec{keys[u],0});
      for(;p!=odds.end()&&p->key==keys[u];p++){U a=std::min(p->exp,exps[u]),c=std::max(p->exp,exps[u]);assert(a<c);matches[k].push_back({a,c});}
     }}
    }
   }
   ct.end=r;assert(r==power(end+1));counts[k]=ct;
  });
  for(auto& th:threads)th.join();U even=0,odd=0,pass=0;for(auto ct:counts){even+=ct.even;odd+=ct.odd;pass+=ct.pass;}
  assert(even+odd<=N);if(stage==1){baseline_even=even;baseline_odd=odd;}else assert(even==baseline_even&&odd==baseline_odd);std::cout<<"stage "<<stage<<" even "<<even<<" odd "<<odd<<" filter_pass "<<pass<<" final_residue "<<power(N)<<" seconds "<<time()<<std::endl;
 };
 std::cout<<"N "<<N<<" bits_per_filter "<<b<<" threads "<<T<<" prefix_bits "<<p<<" part "<<part<<std::endl;
 run(1);run(2);
 U total=0;for(auto& v:local)total+=v.size();odds.reserve(total);for(auto& v:local){odds.insert(odds.end(),v.begin(),v.end());std::vector<Rec>().swap(v);}std::sort(odds.begin(),odds.end());
 f.clear();for(const auto& v:odds)f.add(mix(v.key));std::cout<<"retained exact odd keys "<<odds.size()<<" seconds "<<time()<<std::endl;
 run(3);std::vector<Rec> all;for(auto& v:matches)all.insert(all.end(),v.begin(),v.end());std::sort(all.begin(),all.end(),[](auto a,auto b){return a.exp<b.exp||(a.exp==b.exp&&a.key<b.key);});
 for(auto p:all){assert((power(p.key)^power(p.exp))==1);std::cout<<"pair "<<p.key<<" "<<p.exp<<std::endl;}
 std::cout<<"complete pairs "<<all.size()<<" seconds "<<time()<<std::endl;
}
