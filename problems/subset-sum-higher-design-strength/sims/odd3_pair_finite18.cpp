// Exact bounded replay for odd two-point-deleted pair designs, 9 <= n < 243.
// C++17; g++ -O3 -std=c++17 odd3_pair_finite18.cpp -o check && ./check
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
  // Valid automorphisms only: multiply a coordinate by a unit, or add a
  // homomorphism from a distinct cyclic coordinate to a target coordinate.
  // No completeness theorem for generators is needed: any smaller orbit
  // just causes an additional representative to be tested.
  vector<int> orbitReps() const {
    vector<vector<int>> gen;
    for(size_t i=0;i<m.size();i++) {
      for(int u=2;u<m[i];u++)if(gcd(u,m[i])==1){
        vector<int> p(n);for(int x=0;x<n;x++)p[x]=x+(u*coord[x][i]%m[i]-coord[x][i])*stride[i];gen.push_back(move(p));
      }
      for(size_t j=0;j<m.size();j++)if(i!=j){
        int step=m[i]/gcd(m[i],m[j]);if(step==m[i])continue;
        vector<int> p(n);for(int x=0;x<n;x++)p[x]=x+((coord[x][i]+step*coord[x][j])%m[i]-coord[x][i])*stride[i];gen.push_back(move(p));
      }
    }
    for(const auto& p:gen){vector<int> s=p;sort(s.begin(),s.end());for(int x=0;x<n;x++)assert(s[x]==x);}
    vector<bool> seen(n,false);seen[0]=true;vector<int> reps;
    for(int a=1;a<n;a++)if(!seen[a]){
      reps.push_back(a);queue<int> q;q.push(a);seen[a]=true;
      while(!q.empty()) {int x=q.front();q.pop();for(const auto& p:gen){int y=p[x];if(!seen[y]){seen[y]=true;q.push(y);}}}
    }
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
void partitions(int left,int maxpart,vector<int>& acc,vector<vector<int>>& out){
  if(left==0){out.push_back(acc);return;}
  for(int j=min(left,maxpart);j>=1;j--){acc.push_back(j);partitions(left-j,j,acc,out);acc.pop_back();}
}
int power(int p,int a){int r=1;while(a--)r*=p;return r;}
void groupTypes(const vector<pair<int,int>>& primes,size_t i,vector<int>& acc){
  if(i==primes.size()){check(acc);return;}
  auto [p,e]=primes[i];vector<int> a;vector<vector<int>> ps;partitions(e,e,a,ps);
  for(const auto& part:ps){if(p==3&&part.size()<2)continue;size_t sz=acc.size();for(int k:part)acc.push_back(power(p,k));groupTypes(primes,i+1,acc);acc.resize(sz);}
}
int main(){
  for(int n=9;n<243;n+=18){ // all odd multiples of 9
    int w=n;vector<pair<int,int>> primes;
    for(int p=3;p<=w;p+=2)if(w%p==0){int e=0;while(w%p==0){w/=p;e++;}primes.emplace_back(p,e);}
    assert(w==1&&primes[0].first==3&&primes[0].second>=2);vector<int> acc;groupTypes(primes,0,acc);
  }
  cout<<"PASS groups="<<groups<<" directions="<<directions<<" profiles="<<all_profiles<<" positive="<<positive<<" divisible="<<divisibility<<" singleton="<<singletons<<" pair="<<pairs<<" singleton-tests="<<single_tests<<" pair-tests="<<pair_tests<<"\n";
}
