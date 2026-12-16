#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cstdlib>
using namespace std;
using u64=uint64_t; using u128=__uint128_t;
constexpr u64 P=(1ULL<<61)-1;
static inline u64 mul(u64 a,u64 b) {u128 v=u128(a)*b;u64 x=u64(v&P)+u64(v>>61); return x>=P?x-P:x;}
struct Entry {u64 value; uint32_t k,r;};
int main(int argc,char**argv){
  unsigned N=argc>1?stoul(argv[1]):2000;
  if(N==0 || N>=P || N>1000000) return 2;
  vector<u64> inv(N+1);inv[1]=1;for(unsigned i=2;i<=N;i++)inv[i]=P-mul(P/i,inv[P%i]);
  vector<Entry> a; a.reserve((u64(N)+1)*(u64(N)+1)/4+N);
  for(unsigned k=1;k<=N;k++) {
    u64 z=k;
    for(unsigned r=0;r<=(k-1)/2;r++) {
      a.push_back({z,k,r});
      if(r<(k-1)/2)z=mul(mul(z,k-1-r),inv[r+1]);
    }
  }
  cerr<<"entries="<<a.size()<<"\n";
  sort(a.begin(),a.end(),[](const Entry&x,const Entry&y){return x.value<y.value;});
  u64 pairs=0;
  for(size_t i=0,j;i<a.size();i=j){
    for(j=i+1;j<a.size()&&a[j].value==a[i].value;j++);
    for(size_t p=i;p<j;p++) for(size_t q=p+1;q<j;q++) if(a[p].k!=a[q].k){
      auto x=a[p],y=a[q]; if(x.k>y.k)swap(x,y);
      cout<<x.k<<' '<<x.r<<' '<<y.k<<' '<<y.r<<'\n'; pairs++;
    }
  }
  cerr<<"modular cross-row pairs="<<pairs<<"\n";
}
