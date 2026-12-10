// Independent complete bounded totient census, Agent 100.
// Euler's *linear* recurrence on odd integers: each composite is written once.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using U = std::uint32_t;
using W = std::uint64_t;
int main(int argc, char **argv) {
  if (argc != 4) { std::cerr << "usage: linear_odd100 N target prefix\n"; return 2; }
  const W cap = std::stoull(argv[1]);
  const W tar = std::stoull(argv[2]);
  if (cap < 2 || cap > 1000000000 || tar > cap) return 2;
  const U N = static_cast<U>(cap), target = static_cast<U>(tar);
  const std::string prefix = argv[3];
  const W oddCount = (cap + 1) / 2;
  std::vector<U> phi(oddCount, 0), primes;
  std::vector<std::uint16_t> hist(cap/2+1, 0);
  std::vector<U> preimages;
  W total=0, sum=0, oddPrimes=0, compositeWrites=0;
  const auto emit = [&](U n, U f) {
    assert(n>=1 && n<=N && f>=1 && f<=n);
    assert((f==1) == (n<=2));
    assert(f==1 || f%2==0);
    auto &v=hist[f/2];
    if(v==std::numeric_limits<std::uint16_t>::max()) {
      std::cerr << "count overflow at " << f << '\n'; std::abort();
    }
    ++v; ++total; sum+=f;
    if(f==target) preimages.push_back(n);
  };
  // Count every positive n by its unique odd part u, including u=1.
  const auto emitPowers = [&](U u, U f) {
    emit(u,f);
    if(u>N/2) return;
    U n=u*2;
    emit(n,f);
    while(n<=N/2) {n*=2; f*=2; emit(n,f);}
  };
  phi[0]=1; emitPowers(1,1);
  for(W u=3;u<=N;u+=2) {
    U &f=phi[u/2];
    if(f==0) {
      // Any composite would already have a unique least-prime write.
      f=static_cast<U>(u-1); ++oddPrimes;
      if(u<=N/u) primes.push_back(static_cast<U>(u));
    }
    emitPowers(static_cast<U>(u),f);
    // Only primes <= sqrt(N) can be the least factor of a composite <= N.
    for(U p:primes) {
      if(p>N/u) break;
      const W v=u*p;
      assert(v<=N && v%2==1 && phi[v/2]==0);
      if(u%p==0) {
        const W value=static_cast<W>(f)*p;
        assert(value<=v); phi[v/2]=static_cast<U>(value); ++compositeWrites;
        break;
      }
      const W value=static_cast<W>(f)*(p-1);
      assert(value<=v); phi[v/2]=static_cast<U>(value); ++compositeWrites;
    }
    if((u+1)%100000000==0) std::cerr << "odd sweep through " << u << ", total " << total << '\n';
  }
  assert(oddPrimes+compositeWrites+1==oddCount);
  assert(total==N);
  phi.clear(); phi.shrink_to_fit();
  W recount=0, resum=0;
  U maxCount=0; std::vector<U> winners;
  for(W j=0;j<hist.size();++j) {
    const U f=static_cast<U>(j?2*j:1); const U c=hist[j];
    recount+=c; resum+=static_cast<W>(c)*f;
    if(c>maxCount) {maxCount=c; winners.clear();}
    if(c==maxCount) winners.push_back(f);
  }
  assert(recount==total && resum==sum);
  std::sort(preimages.begin(),preimages.end());
  assert(std::adjacent_find(preimages.begin(),preimages.end())==preimages.end());
  assert(preimages.size()==hist[target/2] || (target>1 && target%2==1 && preimages.empty()) || target==0);
  W preSum=0;
  std::ofstream out(prefix+".preimages");
  for(U n:preimages) {out<<n<<'\n';preSum+=n;}
  out.close(); assert(out);
  // Explicit little-endian serialization, independent of host byte order.
  std::ofstream h(prefix+".hist",std::ios::binary);
  std::vector<char> buf(1<<20);
  for(W base=0;base<hist.size();base+=buf.size()/2) {
    const W len=std::min<W>(buf.size()/2,hist.size()-base);
    for(W i=0;i<len;++i) {
      const U c=hist[base+i];
      buf[2*i]=static_cast<char>(c&255); buf[2*i+1]=static_cast<char>(c>>8);
    }
    h.write(buf.data(),static_cast<std::streamsize>(2*len));
  }
  h.close(); assert(h);
  std::cout << "N=" << N << " odd_primes=" << oddPrimes << " odd_composite_writes=" << compositeWrites << " total=" << total << " sum=" << sum << " max_count=" << maxCount << " winners=";
  for(U m:winners) std::cout << m << ',';
  std::cout << " target=" << target << " target_count=" << preimages.size() << " target_sum=" << preSum;
  if(!preimages.empty()) std::cout << " min=" << preimages.front() << " max=" << preimages.back();
  std::cout << '\n';
}
