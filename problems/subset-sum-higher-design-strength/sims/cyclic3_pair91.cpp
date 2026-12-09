// Exact bounded replay for cyclic odd 3-divisible two-deletion pair designs, 9 <= n < 363.
// C++17; g++ -O3 -std=c++17 cyclic3_pair91.cpp -o check && ./check
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <vector>
using namespace std;
using Z=boost::multiprecision::cpp_int;
using Table=vector<vector<Z>>;
struct Group {
  vector<int> m,stride; int n=1,K;
  vector<vector<int>> coord, sub;
  explicit Group(vector<int> factors):m(move(factors)) {
    for(int q:m){stride.push_back(n); n*=q;}
    K=(n-3)/2;
    coord.assign(n,vector<int>(m.size()));
    for(int x=0;x<n;x++)for(size_t i=0;i<m.size();i++)coord[x][i]=(x/stride[i])%m[i];
    sub.assign(n,vector<int>(n));
    for(int x=0;x<n;x++)for(int y=0;y<n;y++){
      int z=0;for(size_t i=0;i<m.size();i++)z+=((coord[x][i]-coord[y][i]+m[i])%m[i])*stride[i];sub[x][y]=z;
    }
  }
  vector<int> orbitReps() const {
    // Units act transitively on each nonzero gcd class in a cyclic group.
    assert(m.size()==1); vector<int> reps;
    for(int a=1;a<n;++a)if(n%a==0)reps.push_back(a);
    return reps;
  }
  Table remove(const Table& a,int y) const {
    Table b=a;
    for(int k=1;k<=K;k++)for(int x=0;x<n;x++){
      b[k][x]-=b[k-1][sub[x][y]];assert(b[k][x]>=0);
    }
    return b;
  }
  Table full() const {
    Table a(K+1,vector<Z>(n));a[0][0]=1;
    for(int y=0;y<n;y++)for(int k=min(K,y+1);k>=1;k--)for(int x=0;x<n;x++)a[k][x]+=a[k-1][sub[x][y]];
    // Check full cardinalities against Pascal, independently of target sums.
    Z b=1;for(int k=0;k<=K;k++){Z s=0;for(const Z& z:a[k])s+=z;assert(s==b);b=b*(n-k)/(k+1);}
    return a;
  }
};
struct Profile {int k,x;Z r,lambda;};
uint64_t groups=0,directions=0,all_profiles=0,positive=0,divisibility=0,singletons=0,pairs=0,single_tests=0,pair_tests=0;
void check(vector<int> m){
  Group g(m);int n=g.n,K=g.K,v=n-2;
  auto reps=g.orbitReps();auto A0=g.remove(g.full(),0);groups++;
  uint64_t before=divisibility,ss=singletons;
  for(int a:reps){
    directions++; auto A=g.remove(A0,a); vector<Profile> p;
    for(int k=2;k<=K;k++)for(int x=0;x<n;x++){
      all_profiles++;const Z& B=A[k][x];if(B==0)continue;positive++;
      Z b1=B*k,b2=b1*(k-1);if(b1%v!=0||b2%(v*(v-1))!=0)continue;
      p.push_back({k,x,b1/v,b2/(v*(v-1))});divisibility++;
    }
    for(int y=1;y<n&&!p.empty();y++)if(y!=a){
      auto AY=g.remove(A,y);auto end=remove_if(p.begin(),p.end(),[&](const Profile& b){single_tests++;return AY[b.k-1][g.sub[b.x][y]]!=b.r;});p.erase(end,p.end());
    }
    singletons+=p.size();
    for(int y=1;y<n&&!p.empty();y++)if(y!=a){
      auto AY=g.remove(A,y);
      for(int w=y+1;w<n&&!p.empty();w++)if(w!=a){
        auto AYW=g.remove(AY,w);auto end=remove_if(p.begin(),p.end(),[&](const Profile& b){pair_tests++;return AYW[b.k-2][g.sub[g.sub[b.x][y]][w]]!=b.lambda;});p.erase(end,p.end());
      }
    }
    pairs+=p.size();for(const auto& b:p){cerr<<"SURVIVOR n="<<n<<" a="<<a<<" k="<<b.k<<" x="<<b.x<<"\n";}
    assert(p.empty());
  }
  cout<<"n="<<n<<" factors=";for(int q:m)cout<<q<<",";cout<<" directions="<<reps.size()<<" divisible="<<divisibility-before<<" singleton="<<singletons-ss<<"\n";
}
int main(){
  for(int n=9;n<363;n+=6) check({n});
  cout<<"PASS groups="<<groups<<" directions="<<directions<<" profiles="<<all_profiles<<" positive="<<positive<<" divisible="<<divisibility<<" singleton="<<singletons<<" pair="<<pairs<<" singleton-tests="<<single_tests<<" pair-tests="<<pair_tests<<"\n";
}
