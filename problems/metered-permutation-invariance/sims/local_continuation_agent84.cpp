#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <unordered_map>
#include <vector>

using Count = std::uint64_t;

static std::uint64_t encode(const std::vector<int>& q, int n) {
  std::uint64_t z = 0;
  for (int x : q) z = z * static_cast<std::uint64_t>(n) + x;
  return z;
}
static int park(const std::vector<int>& q, int a) {
  for (int x = a; x >= 0; --x)
    if (std::find(q.begin(), q.end(), x) == q.end()) return x;
  return -1;
}
static bool accepts(int n, int meter, const std::vector<int>& word) {
  std::vector<int> q;
  for (int a : word) {
    int x = park(q, a);
    if (x < 0) return false;
    q.push_back(x);
    if (static_cast<int>(q.size()) > meter) q.erase(q.begin());
  }
  return true;
}
struct Model {
  int n, cap;
  std::vector<std::vector<int>> queues, next;
  std::unordered_map<std::uint64_t, int> index;
  std::vector<Count> ways, scratch;
  Model(int sites, int capacity) : n(sites), cap(capacity) {
    std::vector<int> q(cap);
    std::function<void(int,int)> gen = [&](int k, int used) {
      if (k == cap) { queues.push_back(q); return; }
      for (int x=0; x<n; ++x) if (!(used & (1<<x))) {
        q[k]=x; gen(k+1,used|(1<<x));
      }
    };
    gen(0,0);
    index.reserve(queues.size()*2);
    for (int i=0;i<(int)queues.size();++i) index.emplace(encode(queues[i],n),i);
    next.assign(queues.size(),std::vector<int>(n,-1));
    for (int i=0;i<(int)queues.size();++i) for (int a=0;a<n;++a) {
      int x=park(queues[i],a);
      if (x<0) continue;
      std::vector<int> q2(queues[i].begin()+1,queues[i].end());
      q2.push_back(x);
      next[i][a]=index.at(encode(q2,n));
    }
    ways.assign(queues.size(),1);
    scratch.resize(queues.size());
  }
  void advance() {
    for (int i=0;i<(int)queues.size();++i) {
      Count z=0;
      for (int j:next[i]) if (j>=0) z+=ways[j];
      scratch[i]=z;
    }
    ways.swap(scratch);
  }
  int find(const std::vector<int>& q) const { return index.at(encode(q,n)); }
};
static void check_wordwise_counterexample() {
  const std::vector<int> w{2,1,2,2,1,0};
  assert(accepts(3,2,w));
  assert(!accepts(3,1,w));
}
static void check(int n,int K,int only_t) {
  for (int t=1;t<n;++t) {
    if (only_t && t!=only_t) continue;
    Model lo(n,t), hi(n,t+1);
    std::uint64_t comparisons=0;
    for (int k=0;k<=K;++k) {
      for (int i=0;i<(int)lo.queues.size();++i) {
        const auto& S=lo.queues[i]; int used=0;
        for (int x:S) used|=1<<x;
        for (int y=0;y<n;++y) if (!(used&(1<<y))) {
          std::vector<int> q{y}; q.insert(q.end(),S.begin(),S.end());
          Count a=lo.ways[i], b=hi.ways[hi.find(q)];
          ++comparisons;
          if (a<b) {
            std::cerr<<"FAIL n="<<n<<" t="<<t<<" k="<<k<<" y="<<y<<" a="<<a<<" b="<<b<<"\n";
            std::exit(1);
          }
        }
      }
      if (k<K) { lo.advance(); hi.advance(); }
    }
    std::cout<<"PASS n="<<n<<" t="<<t<<" k<="<<K<<" states="<<lo.queues.size()<<"/"<<hi.queues.size()<<" comparisons="<<comparisons<<"\n";
  }
}
int main(int argc,char**argv) {
  int n=argc>1?std::atoi(argv[1]):9;
  int K=argc>2?std::atoi(argv[2]):12;
  int t=argc>3?std::atoi(argv[3]):0;
  if(n<2||n>10||K<0||K>12||t<0||t>=n) return 2;
  check_wordwise_counterexample();
  check(n,K,t);
}