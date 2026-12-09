#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <limits>
#include <string>

// Independent enumeration of all factorizations by increasing prime.
// No segmented totient sieve or inverse totient search.
using U=std::uint64_t;
using I=std::uint32_t;
using C=std::uint16_t;
static I N, target;
static std::vector<I> primes;
static std::vector<C> histogram;
static std::vector<I> preimages;
static U count=0, sum=0;
static void record(I n,I phi) {
  assert(n>=1 && n<=N && phi>=1 && phi<=n);
  assert(phi==1 || phi%2==0);
  C &c=histogram[phi/2];
  assert(c!=std::numeric_limits<C>::max());
  ++c; ++count; sum+=phi;
  if(phi==target) preimages.push_back(n);
}
static void extend(I n,I phi,std::size_t first) {
  // The node itself has already been counted; append exactly one new
  // prime power p^e, with p larger than all primes already in n.
  I limit=N/n;
  for(std::size_t j=first;j<primes.size() && primes[j]<=limit;++j) {
    I p=primes[j];
    I a=n*p, b=phi*(p-1);
    while(true) {
      record(a,b);
      if(j+1<primes.size() && primes[j+1]<=N/a)
        extend(a,b,j+1);
      if(p>N/a) break;
      a*=p; b*=p;
    }
  }
}
static void sieve() {
  // Mark only odd integers, indexed by floor(n/2).
  std::vector<bool> composite(N/2+1,false);
  composite[0]=true;
  if(N>=2) primes.push_back(2);
  for(U p=3;p*p<=N;p+=2)
    if(!composite[p/2])
      for(U k=p*p;k<=N;k+=2*p) composite[k/2]=true;
  for(U p=3;p<=N;p+=2)
    if(!composite[p/2]) primes.push_back(static_cast<I>(p));
}
int main(int argc,char**argv) {
  assert(argc==4);
  N=std::stoul(argv[1]); target=std::stoul(argv[2]);
  assert(N>=2 && N<=1000000000U);
  const std::string prefix=argv[3];
  sieve(); std::cerr<<"primes "<<primes.size()<<"\n";
  histogram.resize(N/2+1);
  record(1,1);
  extend(1,1,0);
  U hc=0, hs=0; C best=0; std::vector<I> winners;
  for(I i=0;i<histogram.size();++i) {
    C c=histogram[i]; I m=i?2*i:1;
    hc+=c; hs+=U(c)*m;
    if(c>best){best=c;winners.clear();}
    if(c==best)winners.push_back(m);
  }
  assert(hc==N && count==N && hs==sum);
  std::cout<<"N "<<N<<" count "<<count<<" sum "<<sum
    <<" max "<<best<<" winners "<<winners.size()<<"\n";
  for(auto m:winners)std::cout<<m<<" ";
  std::cout<<"\n";
  std::sort(preimages.begin(),preimages.end());
  assert(std::adjacent_find(preimages.begin(),preimages.end())==preimages.end());
  if(target<=N && (target==1||target%2==0))
    assert(preimages.size()==histogram[target/2]);
  U ps=0;
  std::ofstream out(prefix+".preimages");
  for(auto n:preimages){out<<n<<"\n";ps+=n;}
  out.close();assert(out.good());
  std::cout<<"target "<<target<<" preimages "<<preimages.size()<<" sum "<<ps<<"\n";
  // Explicit little-endian uint16 representation, independent of host endianness.
  std::ofstream bin(prefix+".hist",std::ios::binary);
  std::vector<char> buf(1<<20);
  std::size_t offset=0;
  for(C c:histogram) {
    buf[offset++]=char(c&255);buf[offset++]=char(c>>8);
    if(offset==buf.size()){bin.write(buf.data(),offset);offset=0;}
  }
  if(offset)bin.write(buf.data(),offset);
  bin.close();assert(bin.good());
}
