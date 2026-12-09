// Exact adaptive positive-deletion upper bound for Stirling displacement fibers.
// Agent68, 2026-12-07. Build: g++ -O3 -std=c++17 adaptive_fibers68.cpp -o adaptive
// Run: ./adaptive 4  (enumerates all 1<=m<=4; optional second argument restricts e)
// No randomization, no floating point. The proof of the relaxation is in the companion note.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <unordered_map>
#include <vector>
using U=uint64_t;
struct State { std::array<int,32> c{}; int n=0; };
U encode(State s) {
  U r=1;
  for(int i=s.n-1;i>=0;--i) r=(r<<2)|s.c[i];
  return r;
}
State decode(U r) {
  State s;
  while(r>1) { s.c[s.n++]=r&3; r>>=2; }
  assert(r==1);return s;
}
State normalize(State s) {
  State t;int q=0;
  for(int i=0;i<s.n;++i) {
    int a=s.c[i],v=std::max(0,q+a-1);
    if(q||v) t.c[t.n++]=a;
    q=v;
  }
  return t;
}
std::unordered_map<U,U> memo;
U add(U a,U b) { assert(a<=std::numeric_limits<U>::max()-b);return a+b; }
U adaptive(U code,int P) {
  if(!P) return code==1;
  if(code==1) return 0;
  assert(P<32 && code<=(std::numeric_limits<U>::max()>>5));
  U key=(code<<5)|P;
  auto it=memo.find(key);if(it!=memo.end())return it->second;
  State s=decode(code);
  int sum=0,nz=0,h=-1;std::array<int,33> q{};
  for(int i=0;i<s.n;++i) {
    int a=s.c[i];sum+=a;nz+=(a!=0);if(a==1)h=i;
    q[i+1]=std::max(0,q[i]+a-1);
    assert(q[i]||q[i+1]); // normalized
  }
  if(P>sum || P<nz) return 0;
  std::array<U,64> buckets{};
  for(int i=0;i<s.n;++i) {
    int a=s.c[i];
    if(!((a==1&&i==h)||(a==2&&i>h)))continue;
    assert(q[i+1]>0);
    int j=i+1;
    while(j<=s.n && q[j]) ++j;
    if(j>s.n)j=s.n+q[s.n];
    int d=j-i-1;
    assert(d>0&&d<64);
    State t=s;t.c[i]=(a==2&&q[i+1]>1)?1:0;
    U v=adaptive(encode(normalize(t)),P-1);
    buckets[d]=add(buckets[d],v);
  }
  U answer=*std::max_element(buckets.begin(),buckets.end());
  memo.emplace(key,answer);return answer;
}
struct Census {
  int m,e,P,N;U count=0,best=0;State witness;
  void visit(State &s,int q,int nz,int sum) {
    if(q==e && sum>=P) {
      ++count;U v=adaptive(encode(s),P);
      if(v>best){best=v;witness=s;}
    }
    if(s.n==N)return;
    int left=N-s.n;
    if(q+left<e||q-left>e||sum+2*left<P)return;
    for(int a=q?0:2;a<=2;++a) {
      if(nz+(a>0)>P)continue;
      s.c[s.n++]=a;
      visit(s,std::max(0,q+a-1),nz+(a>0),sum+a);
      --s.n;
    }
  }
  void run() {
    State s;visit(s,0,0,0);
    std::cout<<"m="<<m<<" e="<<e<<" roots="<<count<<" bound="<<best<<" witness=";
    for(int j=0;j<witness.n;++j)std::cout<<witness.c[j];
    std::cout<<" memo="<<memo.size()<<std::endl;
  }
};
U fact(int n){U r=1;for(int j=2;j<=n;++j)r*=j;return r;}
int main(int argc,char**argv){
  int M=argc>1?std::atoi(argv[1]):4;
  assert(M>=1&&M<=7);
  for(int m=argc>2?M:1;m<=M;++m){
    int lo=argc>2?std::atoi(argv[2]):0,hi=argc>2?lo+1:2*m;
    assert(0<=lo&&hi<=2*m);
    for(int e=lo;e<hi;++e){
      memo.clear();
      Census x{m,e,m+e,2*m+e};
      x.run();
      assert(x.best==fact(m+(e>0)));
    }
  }
}
