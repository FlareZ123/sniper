#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t; using V=uint64_t;
struct Move {int j,d; U next;};
struct State {U mask[2]={0,0}; int m=0, area=0; array<Move,24> a;};
int n; U power3[25]; int parity; unordered_set<V> dead; V visits=0, edges=0, prunes=0, seeds=0; int maxDepth=0; vector<array<int,3>> witness;
State info(U x) {
  array<int,25> c{}, q{}; int top=-1; U y=x; State s;
  for(int j=0;j<n;j++){c[j]=y%3;y/=3;q[j+1]=max(0,q[j]+c[j]-1);s.area+=q[j+1];if(c[j]==1){top=j;s.mask[q[j+1]%2]|=1u<<j;} if(c[j]==2){s.mask[0]|=1u<<j;s.mask[1]|=1u<<j;}}
  s.area+=q[n]*(q[n]-1)/2;
  int end=n+q[n]; // one-based last occupied endpoint if external
  // nearest zero carry at or after j+1
  for(int j=n-1;j>=0;j--){if(q[j+1]==0)end=j+1;if(j<top)break;if(c[j]==2 || (j==top&&c[j]==1)){s.a[s.m++]={j+1,end-(j+1),x-power3[j]};}}
  return s;
}
V key(U a,U b){if(a>b)swap(a,b);return (V(a)<<32)|b;}
bool dfs(U a,U b,int depth){
  if(a==b)return true;
  V k=key(a,b);if(dead.count(k))return false;
  auto A=info(a), B=info(b); ++visits; maxDepth=max(maxDepth,depth);
  if(A.mask[parity]!=B.mask[parity] || A.area!=B.area){++prunes;dead.insert(k);return false;}
  for(int x=0;x<A.m;x++)for(int y=0;y<B.m;y++){
    auto p=A.a[x],q=B.a[y]; if(p.d!=q.d || (p.d%2==parity && p.j!=q.j))continue;
    ++edges; if(dfs(p.next,q.next,depth+1)){witness.push_back({p.j,q.j,p.d});return true;}
  }
  dead.insert(k);return false;
}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):10;parity=argc>2?atoi(argv[2]):1; assert(n<=20);power3[0]=1;for(int j=1;j<=n;j++)power3[j]=3*power3[j-1];
  for(U a=1;a<power3[n];a++){
    auto s=info(a);
    for(int x=0;x<s.m;x++)for(int y=x+1;y<s.m;y++){
      auto p=s.a[x],q=s.a[y]; if(p.d!=q.d || p.d%2==parity)continue; ++seeds;
      if(dfs(p.next,q.next,1)){witness.push_back({p.j,q.j,p.d});cerr<<"COLLISION state="<<a<<" n="<<n<<" parity="<<parity<<"\n";for(auto it=witness.rbegin();it!=witness.rend();it++)cerr<<(*it)[0]<<","<<(*it)[1]<<":"<<(*it)[2]<<" ";cerr<<"\n";return 1;}
    }
  }
  cout<<"n="<<n<<" parity="<<parity<<" initial="<<power3[n]-1<<" seeds="<<seeds<<" pair_states="<<visits<<" prunes="<<prunes<<" edges="<<edges<<" max_dfs_depth="<<maxDepth<<" PASS\n";
}
