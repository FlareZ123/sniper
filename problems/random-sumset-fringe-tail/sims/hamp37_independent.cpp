// Independent exact anchored ruler histogram: single-site recursion and
// generating-polynomial inclusion/exclusion, no symmetry quotient.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <omp.h>
using U=uint64_t;
using I=int64_t;
using H=std::array<U,64>;
static int pop(U x){return __builtin_popcountll(x);}
static U low(int n){return (U(1)<<n)-1;}
static int binom(int n,int k){int c=1;for(int i=1;i<=k;i++)c=c*(n-i+1)/i;return c;}
struct Node {U set,rev,seen; int l,r;};
struct Counter {
  int n,cap; U full;
  Counter(int n,int cap):n(n),cap(cap),full(low(n)){}
  void put(H& h,int j,U w) const {if(j<=cap)h[j]+=w;}
  Node assign(Node a, bool yes) const {
    // Alternate sides, starting on left. All selected positions in `set`.
    int i=((n-2-(a.r-a.l+1))&1)?a.r--:a.l++;
    if(yes){a.seen|=(a.set>>i)|(a.rev>>(n-1-i));a.set|=U(1)<<i;a.rev|=U(1)<<(n-1-i);}
    return a;
  }
  void dfs(Node a,H& h) const {
    int len=a.r-a.l+1;
    if(len<=0){put(h,pop(full&~a.seen),1);return;}
    U remaining=full&~a.seen;
    int cutoff=std::max(a.r+1,n-a.l);
    U impossible=remaining&~low(cutoff);
    int lost=pop(impossible);
    if(lost>cap)return;
    U unknown=remaining&~impossible;
    if(!unknown){put(h,lost,U(1)<<len);return;}
    // For d>=len there are no pairs of free sites at distance d.
    // Count exact missing-event cardinalities directly via
    //    sum_X z^{m(X)} = sum_J (z-1)^|J| 2^{len-|union F_J|}.
    if(!(unknown&low(len)) && pop(unknown)<=6){
      U mid=low(len)<<a.l;
      U f[6]; int t=0;
      while(unknown){int d=__builtin_ctzll(unknown);unknown&=unknown-1;
        U m=((a.set<<d)|(a.set>>d))&mid;
        if(!m)++lost; else f[t++]=m;
      }
      if(lost>cap)return;
      U unions[64]={}; I moments[7]={};
      moments[0]=I(1)<<len;
      for(unsigned j=1;j<(1u<<t);++j){unions[j]=unions[j&(j-1)]|f[__builtin_ctz(j)];
        moments[pop(j)]+=I(1)<<(len-pop(unions[j]));}
      I sum=0;
      for(int k=0;k<=t;k++){
        I v=0;
        for(int s=k;s<=t;s++){I z=moments[s]*binom(s,k);v+=((s-k)&1)?-z:z;}
        assert(v>=0);sum+=v;put(h,lost+k,U(v));
      }
      assert(sum==(I(1)<<len)); return;
    }
    dfs(assign(a,false),h);dfs(assign(a,true),h);
  }
  H run(int from,int to,int p)const{
    H total{};
    #pragma omp parallel
    {
      H local{};
      #pragma omp for schedule(dynamic,1)
      for(int j=from;j<to;j++){
        Node a{1|(U(1)<<(n-1)),1|(U(1)<<(n-1)),1|(U(1)<<(n-1)),1,n-2};
        for(int k=0;k<p;k++)a=assign(a,(j>>k)&1);
        dfs(a,local);
      }
      #pragma omp critical
      for(int k=0;k<=cap;k++)total[k]+=local[k];
    }
    return total;
  }
};
int main(int argc,char**argv){
  if(argc!=3 && argc!=5)return 2;
  int a=atoi(argv[1]),b=atoi(argv[2]);
  if(a<2||b<a||b>47)return 2;
  for(int n=a;n<=b;n++){
    int p=std::min(n-2,12), cap=n<=36?n-2:3;
    int from=argc==5?atoi(argv[3]):0,to=argc==5?atoi(argv[4]):(1<<p);
    if(from<0||to<from||to>(1<<p))return 2;
    H h=Counter(n,cap).run(from,to,p);
    if(n<=36){U sum=0;for(int k=0;k<=cap;k++)sum+=h[k];assert(sum==U(to-from)*(U(1)<<(n-2-p)));}
    printf("%d",n);for(int k=0;k<=cap;k++)printf(" %llu",(unsigned long long)h[k]);puts("");fflush(stdout);
  }
}
