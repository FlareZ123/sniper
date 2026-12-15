// Filter the complete nauty-geng stream of order-12 graphs.
// Graph6 bit order is (0,1),(0,2),(1,2),...,(10,11).
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
using namespace std;
int main() {
  string s; uint64_t all=0, good=0; array<uint64_t,3> tot{}, kept{};
  while(getline(cin,s)) {
    if(s.empty()) continue;
    if(s=="\x3e\x3egraph6\x3c\x3c") continue;
    if(s.size()!=12 || s[0]!='K') { cerr<<"BAD graph6 "<<s<<"\n"; return 2; }
    array<unsigned,12> A{}; int k=0, m=0;
    for(int j=1;j<12;++j) for(int i=0;i<j;++i,++k) {
      int b=int(s[1+k/6])-63;
      if(b<0 || b>63) return 2;
      if((b>>(5-k%6))&1) { A[i]|=1u<<j; A[j]|=1u<<i; ++m; }
    }
    if(m<20||m>22) return 2;
    for(unsigned a:A) if(__builtin_popcount(a)<3 || __builtin_popcount(a)>5) return 2;
    ++all; ++tot[m-20];
    bool ok=true;
    for(int i=0;i<12 && ok;++i) {
      unsigned reach=A[i]|(1u<<i);
      unsigned nb=A[i];
      while(nb) { int j=__builtin_ctz(nb); nb&=nb-1; reach|=A[j]; }
      if(reach!=4095u) ok=false;
    }
    if(ok) { ++good; ++kept[m-20]; cout<<s<<"\n"; }
  }
  if(!cin.eof()) return 2;
  cerr<<"GENG_FILTER generated="<<all<<" diameter2="<<good<<" by_m=";
  for(auto x:tot) cerr<<x<<",";
  cerr<<" kept_by_m="; for(auto x:kept) cerr<<x<<",";
  cerr<<"\n";
}
