#include <array>
#include <algorithm>
#include <set>
#include <numeric>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cassert>
using namespace std;
// Exact, all labeled simple graphs; no graph-library completeness assumption.
struct Result { int zir, upper, abandoning; };
Result upper(const array<unsigned,8>& A,int n) {
  unsigned full=(1u<<n)-1;
  array<unsigned,256> C{}; C[full]=full;
  for(int m=int(full)-1;m>=0;--m) {
    unsigned mask=m, white=full^mask;
    unsigned blue=mask;
    bool found=false;
    while(blue) {
      int v=__builtin_ctz(blue); blue&=blue-1;
      unsigned w=A[v]&white;
      if(w && !(w&(w-1))) { C[mask]=C[mask|w]; found=true; break; }
    }
    if(!found) C[mask]=mask;
  }
  Result r{-1,0,0};
  for(unsigned s=0;s<=full;++s) {
    int k=__builtin_popcount(s); if(k<r.zir)continue;
    unsigned t=s; bool zir=true;
    while(t) {
      unsigned b=t&(-t); t^=b;
      if(C[s^b]&b) {zir=false;break;}
    }
    if(!zir)continue;
    if(k>r.zir)r={k,0,0};
    ++r.upper; r.abandoning+=(C[s]!=full);
  }
  return r;
}
int main(int argc,char** argv) {
  int top=argc>1?atoi(argv[1]):7; assert(top>=0 && top<=7);
  const uint64_t expected_ab[]={0,0,0,3,21,672,23579,1911874};
  for(int n=0;n<=top;++n) {
    vector<pair<int,int>> E;
    for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)E.push_back({u,v});
    uint64_t count=0, ab=0, counter=0;
    set<unsigned> bad;
    for(unsigned m=0;m<(1u<<E.size());++m) {
      array<unsigned,8>A{}; unsigned z=m;
      while(z) {int i=__builtin_ctz(z);z&=z-1;auto [u,v]=E[i];A[u]|=1u<<v;A[v]|=1u<<u;}
      ++count;
      Result h=upper(A,n); if(!h.abandoning)continue; ++ab;
      for(int v=0;v<n;++v){A[v]|=1u<<n;A[n]|=1u<<v;}
      Result j=upper(A,n+1);
      if(!j.abandoning){++counter;bad.insert(m);}
    }
    printf("n=%d labeled=%llu abandon=%llu counter=%llu\n",n,(unsigned long long)count,(unsigned long long)ab,(unsigned long long)counter);fflush(stdout);
    assert(ab==expected_ab[n]);assert(counter==(n==7?1890:0));
    if(n==7) {
      const unsigned reps[]={44856,65468,131004}, sizes[]={1260,210,420};
      for(int k=0;k<3;++k){
        assert(!bad.empty() && *bad.begin()==reps[k]);
        vector<int> p(n);iota(p.begin(),p.end(),0);set<unsigned> orbit;
        do { unsigned m=0;
          for(int i=0;i<int(E.size());++i) if((reps[k]>>i)&1){
            auto [u,v]=E[i];int a=p[u],b=p[v];if(a>b)swap(a,b);
            auto j=find(E.begin(),E.end(),make_pair(a,b))-E.begin();assert(j<int(E.size()));m|=1u<<j;
          }
          orbit.insert(m);
        } while(next_permutation(p.begin(),p.end()));
        assert(orbit.size()==sizes[k]);
        for(unsigned m:orbit)assert(bad.erase(m)==1);
        printf("rep=%u orbit=%zu\n",reps[k],orbit.size());
      }
      assert(bad.empty());
    }
  }
}
