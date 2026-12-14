// Exhaustive finite corroboration (not a premise of the analytic proof).
// g++ -O3 -std=c++17 check_mpf_regular_critic.cpp -o check && ./check
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <utility>
#include <vector>
using namespace std;
static int pop(unsigned x) { return __builtin_popcount(x); }
static int bit(unsigned x, int i) { return (x >> i) & 1; }
int main() {
  for (int n=2; n<=6; ++n) {
    vector<pair<int,int>> pairs;
    uint64_t count=1;
    for(int i=0;i<n;++i) for(int j=i+1;j<n;++j) {
      pairs.emplace_back(i,j); count*=3;
    }
    uint64_t cases[3]={}; // missing, excess, spurious (all multiplicities)
    for(uint64_t code=0;code<count;++code) {
      // A one-error product necessarily has disjoint factor edges.
      unsigned B[6]={},C[6]={}; uint64_t x=code;
      for(auto [i,j]:pairs) {
        unsigned digit=x%3; x/=3;
        if(digit==1) {B[i]|=1u<<j; B[j]|=1u<<i;}
        if(digit==2) {C[i]|=1u<<j; C[j]|=1u<<i;}
      }
      int i0=-1,j0=-1; bool valid=true;
      unsigned A0[6]={};
      for(auto [i,j]:pairs) {
        int p=pop(B[i]&C[j]),q=pop(B[j]&C[i]);
        if(p==q && p<=1) {
          if(p) {A0[i]|=1u<<j; A0[j]|=1u<<i;}
        } else {
          if(i0>=0 || p==q || (p>1 && q>1)) {valid=false;break;}
          i0=i;j0=j;
        }
      }
      if(!valid || i0<0) continue;
      // If the exceptional unordered pair has values (0,1), both choices
      // of the target bit give distinct valid one-error representations.
      for(int flip=0;flip<2;++flip) {
        int u=flip?j0:i0, v=flip?i0:j0;
        unsigned R=B[u]&C[v], S=B[v]&C[u];
        int p=pop(R),a=pop(S);
        if(a>1 || p==a) continue;
        assert((R&S)==0 && !bit(R,u) && !bit(R,v) && !bit(S,u) && !bit(S,v));
        unsigned A[6]={};for(int i=0;i<n;++i) A[i]=A0[i];
        if(a) {A[u]|=1u<<v;A[v]|=1u<<u;}
        ++cases[a?(p==0?0:1):2];
        int deg[6]={},m2=0;
        for(int i=0;i<n;++i) {
          deg[i]=pop(A[i]);m2+=deg[i];
          for(int j=0;j<n;++j) {
            int error=(i==u&&j==v)?p-a:0;
            assert(pop(B[i]&C[j])==bit(A[i],j)+error);
          }
          int expected=pop(B[i])*pop(C[i]);
          if(a) expected+=(p-1)*(bit(S,i)-(i==u)-(i==v));
          else expected-=bit(R,i);
          assert(deg[i]==expected);
        }
        assert(m2%2==0 && (m2/2)%2==(a*(p+1))%2);
        for(auto [i,j]:pairs) {
          if(bit(B[i],j)) {
            int expected=(1-a)*((i==u)*bit(R,j)-(j==u)*bit(R,i))
                        -(p-1)*((i==v)*bit(S,j)-(j==v)*bit(S,i));
            assert(pop(C[j])-pop(C[i])==expected);
          }
          if(bit(C[i],j)) {
            int expected=(1-a)*((i==v)*bit(R,j)-(j==v)*bit(R,i))
                        -(p-1)*((i==u)*bit(S,j)-(j==u)*bit(S,i));
            assert(pop(B[j])-pop(B[i])==expected);
          }
        }
        bool regular=deg[0]>0;
        for(int i=1;i<n;++i) regular &= deg[i]==deg[0];
        assert(!regular);
      }
    }
    printf("n=%d colorings=%llu missing=%llu excess=%llu spurious=%llu PASS\n",n,
      (unsigned long long)count,(unsigned long long)cases[0],
      (unsigned long long)cases[1],(unsigned long long)cases[2]);
  }
}
