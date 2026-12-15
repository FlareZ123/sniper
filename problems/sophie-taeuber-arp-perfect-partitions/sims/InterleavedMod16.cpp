#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;

// State (a_{k-1},a_k,a_{k+1}); an edge appends a_{k+2}.
// This includes all residues, not just geometrically feasible strips.
struct Case {int p,a,L;};
constexpr Case cases[] = {
 {3,1,4},{5,2,11},{7,1,12},{11,1,26},{13,2,28},
 {23,1,96},{31,1,134},{37,2,228},{43,1,162},{47,1,191},
 {59,1,208},{61,2,397},{71,1,243},{73,5,301},{83,1,497},
 {89,3,407},{97,5,476},{101,2,503},{103,1,594},{107,1,707},
 {113,3,470},{127,1,588},{131,1,919},{137,3,514},{149,2,792},
 {151,1,836}
};
uint64_t totalNodes=0,totalEdges=0;
void require(bool b,const char* why){if(!b)throw runtime_error(why);}
void check(Case t) {
  const int p=t.p,a=t.a;
  require(p>2&&a>0&&a<p,"bad parameters");
  for(int d=2;d*d<=p;++d)require(p%d!=0,"nonprime modulus");
  vector<vector<int>> roots(p);
  for(int x=0;x<p;++x)roots[x*x%p].push_back(x);
  require(roots[p-a].empty(),"representative not nonsquare");
  const uint32_t n=uint32_t(p)*p*p;
  vector<uint32_t> ind(n),depth(n),q;
  q.reserve(n);
  uint64_t edges=0,longest=0;
  auto succ=[&](uint32_t v,auto cb){
    int z=v%p,y=v/p%p,x=v/(p*p);
    int rhs=(y*y+2*y*(x-z)-a)%p;if(rhs<0)rhs+=p;
    for(int w:roots[rhs])cb(uint32_t((y*p+z)*p+w));
  };
  for(uint32_t v=0;v<n;++v)succ(v,[&](uint32_t w){++ind[w];++edges;});
  for(uint32_t v=0;v<n;++v)if(ind[v]==0)q.push_back(v);
  for(size_t head=0;head<q.size();++head){
    uint32_t v=q[head];longest=max(longest,uint64_t(depth[v]));
    succ(v,[&](uint32_t w){depth[w]=max(depth[w],depth[v]+1);if(--ind[w]==0)q.push_back(w);});
  }
  require(q.size()==n,"cyclic graph");
  require(longest==uint64_t(t.L),"unexpected longest path");
  // Direct certificate check independent of the order of the traversal.
  for(uint32_t v=0;v<n;++v){
    require(depth[v]<=uint32_t(t.L),"rank too large");
    succ(v,[&](uint32_t w){require(depth[v]<depth[w],"nonincreasing rank");});
  }
  totalNodes+=n;totalEdges+=edges;
  cout<<p<<" A="<<a<<" states="<<n<<" edges="<<edges<<" L="<<longest<<" maxcols="<<longest/2<<'\n';
}
int main(){
 for(auto t:cases)check(t);
 require(totalNodes==22058376&&totalEdges==21867206,"aggregate mismatch");
 cout<<"PASS primes="<<sizeof(cases)/sizeof(cases[0])<<" states="<<totalNodes<<" edges="<<totalEdges<<'\n';
}
