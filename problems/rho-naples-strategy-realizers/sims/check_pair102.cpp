// Literal finite-street diagnostic for two essential allowance coordinates.
// g++ -O3 -std=c++17 check_pair102.cpp -o check_pair102; ./check_pair102 7
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using Key=tuple<int,int,int,int,int>;
int n; vector<int>a;
uint64_t tests=0, words=0;
// Bit masks, zero-based spots; literal backward, then forward.
int dest(unsigned free,int p,int r){
  int lower=max(0,p-r);
  unsigned back=free & ((1U<<(p+1))-1) & ~((1U<<lower)-1);
  if(back)return 31-__builtin_clz(back);
  unsigned forw=free & ~((1U<<(p+1))-1);
  return forw?__builtin_ctz(forw):-1;
}
bool park(int i,int j,int x,int y,bool top){
  ++tests;
  unsigned free=(1U<<n)-1;
  for(int k=0;k<n;k++){
    int r=k==i?x:k==j?y:top?k:0;
    int d=dest(free,a[k],r); if(d<0)return false; free^=1U<<d;
  }
  return true;
}
set<Key> seen;
void process(){
  ++words;
  for(int i=1;i<n;i++)for(int j=i+1;j<n;j++){
    int u=0,v=0;
    while(u<=j&&!park(i,j,0,u,0))++u;
    while(v<=j&&!park(i,j,i,v,0))++v;
    if(v>=u||v>j||(u==j+1&&v==0))continue;
    int t=1;while(t<=i&&!park(i,j,t,v,0))++t;if(t>i)continue;
    // By monotonicity, equality at the all-zero and all-maximum settings
    // for other coordinates implies exact all-other independence.
    bool good=true;
    for(int x=0;x<=i&&good;x++)for(int y=0;y<=j;y++){
      bool pred=y>=(x>=t?v:u);
      if(park(i,j,x,y,0)!=pred||park(i,j,x,y,1)!=pred){good=false;break;}
    }
    if(good)seen.emplace(i+1,j+1,t,u,v);
  }
}
void rec(int k){if(k==n){process();return;}for(int p=0;p<n;p++){a[k]=p;rec(k+1);}}
// One-based indices from here.
bool feasible(int i,int j,int t,int u,int v){
  if(u==j)return v>0;
  if(v==0)return u<=i;
  return t+1<=u-v&&u-v<=i;
}
vector<int> witness(int n,int i,int j,int t,int u,int v){
  vector<int> p(n+1);assert(feasible(i,j,t,u,v));
  if(u==j){for(int k=1;k<=n;k++)p[k]=n-k+1+(k==i?t:k==j?v:0);return p;}
  int d=v?u-v:max(t+1,u),h=n-j+1;
  assert(t<d&&d<=i&&v==max(0,u-d));
  for(int k=1;k<=n;k++)p[k]=k<i?h+k+(k>=d):k==i?h+t:k<j?h+k:k==j?h+u:k-j;
  return p;
}
// Deliberately independent implementation: literal scans of Boolean array.
bool literal(const vector<int>&p,const vector<int>&r){
  int n=int(p.size())-1;vector<bool>used(n+1);
  for(int k=1;k<=n;k++){
    assert(1<=p[k]&&p[k]<=n&&0<=r[k]&&r[k]<k);
    int d=0;
    for(int s=p[k];s>=max(1,p[k]-r[k]);--s)if(!used[s]){d=s;break;}
    if(!d)for(int s=p[k]+1;s<=n;s++)if(!used[s]){d=s;break;}
    if(!d)return false;
    used[d]=true;
  }
  return true;
}
long long choose(int n,int k){if(n<k)return 0;long long a=1;for(int z=1;z<=k;z++)a=a*(n-z+1)/z;return a;}
int main(int argc,char**argv){
  int maxn=argc>1?stoi(argv[1]):7;assert(3<=maxn&&maxn<=9);
  mt19937 gen(10220261207U);uint64_t witness_count=0,witness_tests=0;
  for(n=3;n<=maxn;n++){
    a.resize(n);seen.clear();words=tests=0;rec(0);
    set<Key> expected;
    for(int i=2;i<n;i++)for(int j=i+1;j<=n;j++)for(int t=1;t<i;t++)for(int u=1;u<=j;u++)for(int v=0;v<u;v++)
      if(feasible(i,j,t,u,v))expected.emplace(i,j,t,u,v);
    assert(seen==expected);
    assert(seen.size()==size_t(4*choose(n,3)+7*choose(n,4)+2*choose(n,5)));
    cout<<"n="<<n<<" words="<<words<<" literal checks="<<tests<<" sets="<<seen.size()<<'\n';
    for(auto [i,j,t,u,v]:expected){
      auto p=witness(n,i,j,t,u,v);++witness_count;
      for(int x=0;x<i;x++)for(int y=0;y<j;y++)for(int trial=0;trial<3;trial++){
        vector<int> r(n+1);for(int k=1;k<=n;k++)r[k]=trial==0?0:trial==1?k-1:int(gen()%k);
        r[i]=x;r[j]=y;assert(literal(p,r)==(y>=(x<t?u:v)));++witness_tests;
      }
    }
  }
  // Random large dimensions, then sample the two thresholds and the other budgets.
  for(int trial=0;trial<20000;trial++){
    int n=3+gen()%98,i=2+gen()%(n-2),j=i+1+gen()%(n-i),t=1+gen()%(i-1),u,v;
    if(trial%3==0){u=j;v=1+gen()%(j-1);}else{
      u=1+gen()%(j-1);int d=t+1+gen()%(i-t);v=max(0,u-d);
    }
    auto p=witness(n,i,j,t,u,v);++witness_count;
    for(int z=0;z<12;z++){
      vector<int>r(n+1);for(int k=1;k<=n;k++)r[k]=gen()%k;
      int x=z%3==0?t-1:z%3==1?t:int(gen()%i),y=z%4==0?max(0,u-1):z%4==1?min(j-1,u):z%4==2?v:int(gen()%j);
      r[i]=x;r[j]=y;assert(literal(p,r)==(y>=(x<t?u:v)));++witness_tests;
    }
  }
  cout<<"PASS witnesses="<<witness_count<<" literal witness checks="<<witness_tests<<'\n';
}
