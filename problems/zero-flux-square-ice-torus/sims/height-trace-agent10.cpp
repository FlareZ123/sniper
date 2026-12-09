#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using U = unsigned __int128;
std::string decimal(U x) {
  std::string s; do { s += char('0' + x % 10); x /= 10; } while(x);
  std::reverse(s.begin(),s.end()); return s;
}
struct Edge { int v, up; };
// Integer heights on the dual cylinder; normalized first entry is zero.
// A horizontal slope word has w/2 rises, hence periodic height.
// Each allowed vertical offset is +1 or -1. Zero vertical height winding
// means h/2 offsets +1 on a closed walk of h rows.
int main(int argc, char **argv) {
  int w=argc>1?std::stoi(argv[1]):12, h=argc>2?std::stoi(argv[2]):w;
  assert(w>=4 && w<=12 && w%2==0 && h>=4 && h<=12 && h%2==0);
  std::vector<int> masks, id(1<<w,-1);
  std::vector<std::vector<int>> profiles;
  for(int s=0;s<(1<<w);++s) if(__builtin_popcount((unsigned)s)==w/2) {
    id[s]=masks.size(); masks.push_back(s);
    std::vector<int> H(w,0);
    for(int x=1;x<w;++x) H[x]=H[x-1]+((s>>(x-1)&1)?1:-1);
    assert(H[w-1]+((s>>(w-1)&1)?1:-1)==0);
    profiles.push_back(H);
  }
  int n=masks.size(); std::vector<std::vector<Edge>> out(n);
  int transitions=0,degree=0;
  for(int a=0;a<n;++a) {
    for(int b=0;b<n;++b) for(int d:{-1,1}) {
      bool ok=true;
      for(int x=0;x<w;++x) if(std::abs(profiles[b][x]+d-profiles[a][x])!=1){ok=false;break;}
      if(ok) out[a].push_back({b,d==1}),++transitions;
    }
    degree=std::max(degree,(int)out[a].size());
  }
  // In an individual DP at most degree^h paths exist. This also bounds
  // the total count times n, strictly within unsigned 128 bits at these sizes.
  U bound=n, maxval=~U(0);
  for(int i=0;i<h;++i){assert(bound<=maxval/(unsigned)degree);bound*=degree;}
  int q=h/2, orbit_count=0, covered=0;
  U answer=0;
  // Rotation acts on the entire height field, followed by normalization.
  // Zero windings are preserved, so diagonal count is constant on each orbit.
  std::vector<bool> done(n);
  for(int root=0;root<n;++root) if(!done[root]) {
    int s=masks[root],rot=s,mult=0;
    do { assert(id[rot]>=0 && !done[id[rot]]); done[id[rot]]=true; ++mult; rot=((rot<<1)&((1<<w)-1))|(rot>>(w-1)); } while(rot!=s);
    ++orbit_count; covered+=mult;
    std::vector<U> dp((q+1)*n), next((q+1)*n); dp[root]=1;
    for(int j=0;j<h;++j){
      std::fill(next.begin(),next.end(),U(0));
      int lo=std::max(0,j-(h-q)),hi=std::min(q,j);
      for(int k=lo;k<=hi;++k) for(int a=0;a<n;++a){
        U v=dp[k*n+a]; if(!v) continue;
        for(auto e:out[a]) { int l=k+e.up; if(l<=q && l+(h-j-1)>=q) next[l*n+e.v]+=v; }
      }
      dp.swap(next);
    }
    answer+=mult*dp[q*n+root];
  }
  assert(covered==n && answer<=bound);
  std::cout << "width="<<w<<" height="<<h<<" profiles="<<n<<" transitions="<<transitions<<" max_degree="<<degree<<" orbits="<<orbit_count<<" covered="<<covered<<" bound="<<decimal(bound)<<" zero_flux="<<decimal(answer)<<"\n";
}
