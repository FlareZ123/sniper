#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using U=uint64_t;
constexpr int MAX=11;
U eb[MAX][MAX];
int n; U best;
std::array<int,MAX> p, color;
std::array<unsigned,MAX> adj;
std::array<std::vector<int>,MAX> cells;
int nc;
// Invariant refinement by degrees, then by neighbor-color count profiles.
// A color is an integer canonically assigned by sorting the signatures.
void refine(int n, const std::array<unsigned,MAX>& a, std::array<int,MAX>& c){
  for(int i=0;i<n;++i)c[i]=std::popcount(a[i]);
  while(true){
    std::array<U,MAX> sig{};
    for(int i=0;i<n;++i){
      U s=U(c[i])<<44;
      for(unsigned x=a[i];x;x&=x-1){int j=std::countr_zero(x);s+=U(1)<<(4*c[j]);}
      sig[i]=s;
    }
    std::array<U,MAX> sorted=sig;
    std::sort(sorted.begin(),sorted.begin()+n);
    auto end=std::unique(sorted.begin(),sorted.begin()+n);
    std::array<int,MAX> d{};
    for(int i=0;i<n;++i)d[i]=std::lower_bound(sorted.begin(),end,sig[i])-sorted.begin();
    if(std::equal(c.begin(),c.begin()+n,d.begin()))return;
    c=d;
  }
}
void canonical_dfs(int i,int grp,int pos,U m){
  if(i==n){best=std::min(best,m);return;}
  // p stores the vertex assigned to each new label; each cell is permuted.
  auto &cell=cells[grp];
  for(int j=pos;j<(int)cell.size();++j){
    std::swap(cell[pos],cell[j]);
    int v=cell[pos];p[i]=v;U x=m;
    for(int h=0;h<i;++h)if((adj[v]>>p[h])&1)x|=eb[i][h];
    // All future bits are nonnegative, so pruning at the current lower bound is exact.
    if(x<best){if(pos+1==(int)cell.size())canonical_dfs(i+1,grp+1,0,x);else canonical_dfs(i+1,grp,pos+1,x);}
    std::swap(cell[pos],cell[j]);
  }
}
std::array<unsigned,MAX> unpack(U m,int n){
  std::array<unsigned,MAX>a{};
  for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(m&eb[i][j]){a[i]|=1u<<j;a[j]|=1u<<i;}
  return a;
}
U canonical(U m,int k){
  if(m==0)return 0;
  n=k;adj=unpack(m,n);refine(n,adj,color);
  for(auto &c:cells)c.clear();nc=0;
  for(int i=0;i<n;++i){cells[color[i]].push_back(i);nc=std::max(nc,color[i]+1);}
  best=~U(0);canonical_dfs(0,0,0,0);assert(best!=~U(0));return best;
}
bool dfs(const std::array<unsigned,MAX>& a,int v,unsigned used,int r){
  if(r==0)return true;
  for(unsigned cand=a[v]&~used;cand;cand&=cand-1){int u=std::countr_zero(cand);if(dfs(a,u,used|(1u<<u),r-1))return true;}
  return false;
}
bool path(U m,int n,int k){
  auto a=unpack(m,n);std::array<int,MAX>d{};
  for(int i=0;i<n;++i)d[i]=std::popcount(a[i]);
  for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(d[j]<d[i])a[i]&=~(1u<<j);
  for(int i=0;i<n;++i)if(dfs(a,i,1u<<i,k-1))return true;
  return false;
}
bool sat(U m,int n,int k){
  if(path(m,n,k))return false;
  // Every insertion, with newly recomputed degrees.
  for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(!(m&eb[i][j])&&!path(m|eb[i][j],n,k))return false;
  return true;
}
int main(int argc,char**argv){
  int top=argc>1?std::atoi(argv[1]):9;
  int cap=argc>2?std::atoi(argv[2]):55;
  assert(top<=MAX && top>=1 && cap>=0);
  for(int j=1;j<MAX;++j)for(int i=0;i<j;++i)eb[i][j]=eb[j][i]=U(1)<<(j*(j-1)/2+i);
  std::vector<U> prev{0};
  for(int k=1;k<=top;++k){
    std::unordered_set<U> next;
    U extensions=0;
    for(U a:prev){int e=std::popcount(a);int b=k-1;for(unsigned s=0;s<(1u<<b);++s){if(e+std::popcount(s)>cap)continue;U m=a|(U(s)<<(b*(b-1)/2));next.insert(canonical(m,k));++extensions;}}
    prev.assign(next.begin(),next.end());std::sort(prev.begin(),prev.end());
    std::cout<<"order "<<k<<" extensions "<<extensions<<" classes "<<prev.size()<<std::endl;
    if(k>=6){for(int t=6;t<=k;++t){int min=cap+1;U witness=0;U count=0;
      for(U m:prev){int e=std::popcount(m);if(e>min)continue;auto a=unpack(m,k); // no assumptions used except trivial isolated exclusion via actual test
        if(sat(m,k,t)){if(e<min){min=e;witness=m;count=0;}++count;}}
      std::cout<<"h("<<k<<","<<t<<") "<<(min<=cap?std::to_string(min):(">"+std::to_string(cap)))<<" witness="<<witness<<" minimizer_classes="<<count<<std::endl;
    }}
  }
}
