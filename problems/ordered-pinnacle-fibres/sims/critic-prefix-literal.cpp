#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
// Encode a list of labels or digits in fixed-width nibbles, high digit first.
int main(int argc, char **argv) {
  int limit = argc>1 ? atoi(argv[1]) : 10;
  if(limit<3 || limit>12) return 2;
  for(int n=3;n<=limit;++n){
    const int k=(n-1)/2;
    vector<int> p(n);for(int i=0;i<n;++i)p[i]=i+1;
    map<uint64_t,set<uint64_t>> groups;
    uint64_t accepted=0;
    do {
      vector<int> peaks;
      for(int j=1;j<n-1;++j) if(p[j]>p[j-1]&&p[j]>p[j+1])peaks.push_back(p[j]);
      if((int)peaks.size()!=k || *max_element(peaks.begin(),peaks.end())!=n)continue;
      ++accepted;
      uint64_t word=0;for(int a:peaks)word=(word<<4)|a;
      int lo=*min_element(peaks.begin(),peaks.end());
      array<int,13> pos{};for(int j=0;j<n;++j)pos[p[j]]=j;
      uint64_t code=0;
      for(int a=n;a>=lo;--a){int c=0;for(int b=1;b<a;++b)c+=pos[b]<pos[a];code=(code<<4)|c;}
      groups[word].insert(code);
    }while(next_permutation(p.begin(),p.end()));
    cerr<<"n="<<n<<" accepted="<<accepted<<" fibres="<<groups.size()<<'\n';
    for(auto const& [w,cs]:groups){cout<<n<<' '<<w;for(auto c:cs)cout<<' '<<c;cout<<'\n';}
  }
}
