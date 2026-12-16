// Exact census of all intervals [s,s+d-1] with endpoint <= B.
// The default B=30000 uses about 3.6 GB for the packed key vector.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using u64 = uint64_t;
using u128 = __uint128_t;

static u64 isqrt64(u64 x) {
  u64 r = (u64)sqrtl((long double)x);
  while ((u128)r*r > x) --r;
  while ((u128)(r+1)*(r+1) <= x) ++r;
  return r;
}

int main(int argc, char** argv) {
  int B = argc > 1 ? atoi(argv[1]) : 30000;
  if (B < 1 || B > 30000) return 2;
  vector<u64> pref(B+1);
  for (int i=1; i<=B; ++i) pref[i] = pref[i-1] + (u64)i*i;
  assert(pref[B] < (1ULL<<48));
  const u64 mask = (1ULL<<15)-1;
  const size_t total = (size_t)B*(B+1)/2;
  vector<u64> keys;
  keys.reserve(total);
  for (int d=1; d<=B; ++d) {
    for (int s=1; s+d-1<=B; ++s) {
      u64 N = pref[s+d-1] - pref[s-1];
      keys.push_back((N<<15) | (u64)d);
    }
  }
  assert(keys.size() == total);
  sort(keys.begin(), keys.end());

  u64 groups3=0, groups4=0, groups5=0, maxrep=0;
  for (size_t i=0; i<keys.size();) {
    u64 N = keys[i] >> 15;
    size_t j=i+1;
    while (j<keys.size() && (keys[j]>>15)==N) ++j;
    u64 count=(u64)(j-i);
    if (count>maxrep) maxrep=count;
    if (count>=3) {
      ++groups3;
      if (count>=4) ++groups4;
      if (count>=5) ++groups5;
      printf("N=%llu count=%llu reps", (unsigned long long)N,
             (unsigned long long)count);
      u64 found=0, S=12*N;
      for (size_t k=i; k<j; ++k) {
        u64 d=keys[k]&mask;
        if (S%d) continue;
        u64 q=S/d;
        if (q+1 < d*d) continue;
        u64 w=q+1-d*d;
        if (w%3) continue;
        u64 z=w/3, m=isqrt64(z);
        if ((u128)m*m != z || m<=d || !((m+d)&1)) continue;
        u64 s=(m-d+1)/2;
        assert(s>=1 && s+d-1<=B);
        assert(pref[s+d-1]-pref[s-1] == N);
        ++found;
        printf(" [%llu,%llu](L=%llu)",
               (unsigned long long)s,
               (unsigned long long)(s+d-1),
               (unsigned long long)d);
      }
      assert(found==count);
      printf("\n");
    }
    i=j;
  }
  fprintf(stderr,
    "B=%d intervals=%zu groups_ge3=%llu groups_ge4=%llu groups_ge5=%llu maxrep=%llu maxN=%llu\n",
    B,total,(unsigned long long)groups3,(unsigned long long)groups4,
    (unsigned long long)groups5,(unsigned long long)maxrep,
    (unsigned long long)pref[B]);
}
