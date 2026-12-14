// Exact threshold-three census using a two-bit saturating prefilter.
// g++ -O3 -march=native -std=c++17 -fopenmp quartic_triple_filter25.cpp -o qtf25
// OMP_NUM_THREADS=4 ./qtf25 600000 6000000 25
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
#include <atomic>
#include <omp.h>
using u64=uint64_t; using u128=__uint128_t;
u128 B(u64 a){return (u128)(a+1)*(a+2)*(a+3)*(a+4)/24;}
std::string decimal(u128 x){std::string s;do{s.push_back(char('0'+x%10));x/=10;}while(x);std::reverse(s.begin(),s.end());return s;}
u64 count_le(const std::vector<u128>& b,int T,u128 e){u64 n=0;int j=T;for(int i=0;i<=j;i++){while(j>=i&&b[i]+b[j]>e)--j;if(j<i)break;n+=j-i+1;}return n;}
template<class F> u64 visit(const std::vector<u128>& b,int T,u128 lo,u128 hi,F f){u64 n=0;int l=T+1,r=T;for(int i=0;i<=r;i++){while(r>=i&&b[i]+b[r]>hi)--r;if(r<i)break;while(l>i&&b[i]+b[l-1]>lo)--l;int first=std::max(i,l);if(first<=r){n+=(u64)(r-first+1);for(int j=first;j<=r;j++)f(b[i]+b[j]);}}return n;}
inline u64 mix(u128 E){u64 x=(u64)E ^ ((u64)(E>>64)*0x9e3779b97f4a7c15ULL);x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;x^=x>>31;return x;}
struct Result{u64 pairs=0,candidates=0;std::vector<std::pair<u128,u64>> triples;};
int main(int argc,char**argv){
 int T=argc>1?atoi(argv[1]):600000;u64 target=argc>2?strtoull(argv[2],nullptr,10):6000000ULL;int bits=argc>3?atoi(argv[3]):25;
 assert(T>=0&&T<=1000000&&target>=1&&bits>=5&&bits<=30);
 std::vector<u128>b(T+1);for(int i=0;i<=T;i++)b[i]=B(i);
 const u128 maxsum=2*b.back();const u64 total=(u64)(T+1)*(T+2)/2;
 u64 K0=std::max<u64>(1,(14*total+10*target-1)/(10*target));
 std::vector<u128> edges{0};for(u64 k=1;k<=K0;k++){u128 e=(u128)maxsum*k*k/((u128)K0*K0);if(e>edges.back())edges.push_back(e);}assert(edges.back()==maxsum);
 int K=edges.size()-1;std::vector<Result> results(K);std::atomic<int> done{0};const u64 mask=(1ULL<<bits)-1;
 std::cerr<<"T "<<T<<" total "<<total<<" buckets "<<K<<" slots "<<(1ULL<<bits)<<" threads "<<omp_get_max_threads()<<"\n";
 double start=omp_get_wtime();
 #pragma omp parallel
 {
  std::vector<u64> counts(1ULL<<(bits-5));std::vector<u128> candidates;
  #pragma omp for schedule(dynamic)
  for(int k=0;k<K;k++){
   u128 lo=edges[k],hi=edges[k+1];std::fill(counts.begin(),counts.end(),0);candidates.clear();
   auto first=visit(b,T,lo,hi,[&](u128 E){u64 h=mix(E)&mask;u64 &v=counts[h>>5];unsigned shift=2*(h&31);if(((v>>shift)&3)<3)v+=1ULL<<shift;});
   auto second=visit(b,T,lo,hi,[&](u128 E){u64 h=mix(E)&mask;if(((counts[h>>5]>>(2*(h&31)))&3)==3)candidates.push_back(E);});
   assert(first==second&&first==count_le(b,T,hi)-count_le(b,T,lo));
   auto& out=results[k];out.pairs=first;out.candidates=candidates.size();
   std::sort(candidates.begin(),candidates.end());
   for(size_t i=0,j;i<candidates.size();i=j){for(j=i+1;j<candidates.size()&&candidates[j]==candidates[i];++j);if(j-i>=3)out.triples.emplace_back(candidates[i],j-i);}
   int d=++done;if(d%512==0||d==K){
    #pragma omp critical
    std::cerr<<"done "<<d<<"/"<<K<<" seconds "<<omp_get_wtime()-start<<"\n";
   }
  }
 }
 u64 pairs=0,cand=0,triples=0;for(auto& r:results){pairs+=r.pairs;cand+=r.candidates;triples+=r.triples.size();}assert(pairs==total);
 std::cout<<"pairs "<<pairs<<" candidates "<<cand<<" triple_levels "<<triples<<" seconds "<<omp_get_wtime()-start<<"\n";
 for(auto& r:results)for(auto [E,m]:r.triples){std::cout<<"triple "<<decimal(E)<<" "<<m<<":";int j=T;u64 n=0;for(int i=0;i<=j;i++){while(j>=i&&b[i]+b[j]>E)--j;if(j>=i&&b[i]+b[j]==E){std::cout<<" ("<<i<<","<<j<<")";++n;}}assert(n==m);std::cout<<"\n";}
}
