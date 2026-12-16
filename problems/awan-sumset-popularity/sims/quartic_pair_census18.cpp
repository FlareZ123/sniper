// Exact bucket census. g++ -O3 -std=c++17 -fopenmp quartic_pair_census18.cpp -o census
// ./census T [first_bucket last_bucket_exclusive bucket_target] (default all, 8M each)
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using u64=uint64_t;
using u128=__uint128_t;
u64 B(u64 a){u128 x=(u128)(a+1)*(a+2)*(a+3)*(a+4)/24;assert(x<=numeric_limits<u64>::max());return (u64)x;}
struct Result {array<u64,128> hist{}, unlisted{}; u64 pairs=0; vector<pair<u64,u64>> triples;};
// Count unordered index pairs i<=j with sum <= bound, in linear time.
u64 count_le(const vector<u64>& b,int T,u64 bound){u64 n=0;int j=T;for(int i=0;i<=j;i++){while(j>=i && b[i]+b[j]>bound)--j;if(j<i)break;n+=j-i+1;}return n;}
// Stable LSD radix sort. Restrict passes to varying bits by subtracting lower level.
void radix(vector<u64>& v,u64 range){
  constexpr unsigned bits=11, K=1u<<bits;vector<u64> w(v.size());
  for(unsigned shift=0;shift<64 && (range>>shift);shift+=bits){
    array<size_t,K> c{};for(u64 x:v)++c[(x>>shift)&(K-1)];
    size_t s=0;for(auto& x:c){size_t y=x;x=s;s+=y;}
    for(u64 x:v)w[c[(x>>shift)&(K-1)]++]=x;v.swap(w);
  }
}
int main(int argc,char**argv){
  int T=argc>1?atoi(argv[1]):10000;assert(T>=0&&T<=120000);
  u64 target=argc>4?strtoull(argv[4],nullptr,10):8000000ULL;assert(target>=1);
  vector<u64>b(T+1);for(int i=0;i<=T;i++)b[i]=B(i);assert(b.back()<=numeric_limits<u64>::max()/2);
  u64 maxsum=2*b.back(),total=(u64)(T+1)*(T+2)/2;
  vector<u64> edges{0};
  // Binary search quantiles. All equal levels remain in the same bucket.
  for(u64 n=target;n<total;n+=target){u64 lo=edges.back()+1,hi=maxsum;
    if(count_le(b,T,edges.back())>=n)continue;
    while(lo<hi){u64 m=lo+(hi-lo)/2;if(count_le(b,T,m)>=n)hi=m;else lo=m+1;}edges.push_back(lo);
  }
  if(edges.back()!=maxsum)edges.push_back(maxsum);
  int K=edges.size()-1,first=argc>2?atoi(argv[2]):0,last=argc>3?atoi(argv[3]):K;
  if(last<0)last=K; assert(first>=0&&first<=last&&last<=K);
  vector<u64> listed=b;for(u64 i=T+1;B(i)<=maxsum;i++)listed.push_back(B(i));
  cerr<<"T "<<T<<" buckets "<<K<<" first "<<first<<" last "<<last<<" total "<<total<<"\n";
  vector<Result> results(last-first);
  #pragma omp parallel for schedule(dynamic)
  for(int k=first;k<last;k++){
    u64 lo=edges[k],hi=edges[k+1];vector<u64> v;v.reserve(target+T+1);
    int l=T+1,r=T;for(int i=0;i<=r;i++){
      while(r>=i&&b[i]+b[r]>hi)--r;
      if(r<i)break;
      while(l>i&&b[i]+b[l-1]>lo)--l;
      for(int j=max(i,l);j<=r;j++)v.push_back(b[i]+b[j]-lo);
    }
    auto& out=results[k-first];out.pairs=v.size();
    assert(out.pairs==count_le(b,T,hi)-count_le(b,T,lo));
    radix(v,hi-lo);
    for(size_t i=0,j;i<v.size();i=j){for(j=i+1;j<v.size()&&v[j]==v[i];j++);size_t m=j-i;assert(m<out.hist.size());out.hist[m]++;
      u64 E=v[i]+lo;if(!binary_search(listed.begin(),listed.end(),E))out.unlisted[m]++;
      if(m>=3)out.triples.emplace_back(E,m);
    }
  }
  Result all;for(auto& z:results){all.pairs+=z.pairs;for(size_t m=1;m<all.hist.size();m++){all.hist[m]+=z.hist[m];all.unlisted[m]+=z.unlisted[m];}all.triples.insert(all.triples.end(),z.triples.begin(),z.triples.end());}
  assert(all.pairs==count_le(b,T,edges[last])-count_le(b,T,edges[first]));
  cout<<"pairs "<<all.pairs<<"\n";for(size_t m=1;m<all.hist.size();m++)if(all.hist[m])cout<<"hist "<<m<<" "<<all.hist[m]<<" unlisted "<<all.unlisted[m]<<"\n";
  for(auto [E,m]:all.triples){cout<<"triple "<<E<<" "<<m<<":";int j=T;for(int i=0;i<=j;i++){while(j>=i&&b[i]+b[j]>E)j--;if(j>=i&&b[i]+b[j]==E)cout<<" ("<<i<<","<<j<<")";}cout<<"\n";}
}
