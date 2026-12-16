#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Mask = uint32_t;
using Pair = pair<Mask,Mask>;

// Exhaust all squarefree equigenerated families A subset B on n<=6.
// D=B\A is nonempty and every element is blocked against A.
int main() {
  for(int n=1;n<=6;++n) for(int d=1;d<=n;++d) {
    vector<Mask> mon;
    for(Mask a=1;a<(1u<<n);++a) if(__builtin_popcount(a)==d) mon.push_back(a);
    int N=mon.size(); assert(N<=20);
    Mask full=(1u<<N)-1;
    vector<array<Mask,6>> witness(N), cover(N);
    for(int b=0;b<N;++b) for(int a=0;a<N;++a) {
      Mask q=mon[a]&~mon[b];
      for(int j=0;j<n;++j) if(q&(1u<<j)) {
        cover[b][j]|=1u<<a;
        if(q==(1u<<j)) witness[b][j]|=1u<<a;
      }
    }
    auto append=[&](Mask P,int b) {
      Mask covered=0;
      for(int j=0;j<n;++j) if(P&witness[b][j]) covered|=cover[b][j];
      return (P&~covered)==0;
    };
    vector<uint8_t> good(full+1); good[0]=1;
    for(Mask S=1;S<=full;++S) for(Mask bits=S;bits;bits&=bits-1) {
      int b=__builtin_ctz(bits); Mask P=S^(1u<<b);
      if(good[P]&&append(P,b)) {good[S]=1;break;}
    }
    map<pair<int,int>,uint64_t> shape;
    set<Pair> minimum;
    uint64_t count=0;
    for(Mask A=1;A<=full;++A) if(good[A]) {
      Mask bad=0;
      for(Mask bits=full^A;bits;bits&=bits-1) {
        int b=__builtin_ctz(bits);
        if(!append(A,b)) bad|=1u<<b;
      }
      for(Mask D=bad;D;D=(D-1)&bad) if(good[A|D]) {
        ++count;
        int a=__builtin_popcount(A), dd=__builtin_popcount(D);
        ++shape[{a,dd}];
        if(a+dd==9) minimum.insert({A,D});
      }
    }
    cout<<n<<" "<<d<<": "<<count<<"\n";
    if(n!=6||d!=3) {assert(count==0);continue;}
    const map<pair<int,int>,uint64_t> expected={{{4,5},720},{{4,6},2160},{{4,7},480},{{5,5},1440},{{6,5},360}};
    assert(shape==expected&&count==5160&&minimum.size()==720);
    for(auto [p,c]:shape) cout<<"  "<<p.first<<","<<p.second<<": "<<c<<"\n";
    // Classify all 720 minimal pairs under simultaneous variable permutations.
    auto show=[&](Mask S) {
      for(int i=0;i<N;++i) if(S&(1u<<i)) {
        cout<<" ";for(int j=0;j<n;++j) if(mon[i]&(1u<<j)) cout<<j+1;
      }
    };
    int numOrbits=0;
    while(!minimum.empty()) {
      auto [A,D]=*minimum.begin();
      vector<int> p(n); iota(p.begin(),p.end(),0);
      set<Pair> orbit;
      do {
        auto image=[&](Mask S) {
          Mask T=0;
          for(int i=0;i<N;++i) if(S&(1u<<i)) {
            Mask t=0; for(int j=0;j<n;++j) if(mon[i]&(1u<<j)) t|=1u<<p[j];
            int l=lower_bound(mon.begin(),mon.end(),t)-mon.begin();
            assert(l<N&&mon[l]==t); T|=1u<<l;
          }
          return T;
        };
        orbit.insert({image(A),image(D)});
      } while(next_permutation(p.begin(),p.end()));
      assert(orbit.size()==360); ++numOrbits;
      cout<<"  orbit "<<orbit.size()<<" A:";show(A);cout<<" D:";show(D);cout<<"\n";
      for(auto pair:orbit) assert(minimum.erase(pair)==1);
    }
    assert(numOrbits==2);
  }
  cout<<"PASS\n";
}
