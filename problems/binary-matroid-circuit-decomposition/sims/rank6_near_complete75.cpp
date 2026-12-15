// Generator for rank-six near-complete Eulerian subsets.
// The separate verifier checks every emitted circuit and every normalized hole set.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <unordered_set>
#include <vector>
using U=uint64_t;
static constexpr U FULL=~U(1);
static U bit(int v){return U(1)<<v;}
static int pop(U s){return __builtin_popcountll(s);}
static int first(U s){return __builtin_ctzll(s);}
static int sx(U s){int z=0;while(s){int v=first(s);s&=s-1;z^=v;}return z;}
static int rank(U s){int b[6]={},r=0;while(s){int v=first(s);s&=s-1;for(int i=5;i>=0;--i)if(v>>i&1){if(b[i])v^=b[i];else{b[i]=v;++r;break;}}}return r;}
static bool circuit(U s){int n=pop(s);return n>=3&&n<=7&&!(s&1)&&sx(s)==0&&rank(s)==n-1;}
struct RNG{U state;U next(){U z=(state+=0x9e3779b97f4a7c15ULL);z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31);}int pick(int n){return int(next()%U(n));}};
static U random_circuit(U s,int k,RNG&g){
  std::array<int,63> a{};int n=0;for(U t=s;t;t&=t-1)a[n++]=first(t);
  if(n<k)return 0;
  for(int trial=0;trial<128;++trial){
    int b[6]={},z=0;U m=0;bool ok=true;
    for(int j=0;j<k-1;++j){int idx=j+g.pick(n-j);std::swap(a[j],a[idx]);int x=a[j],v=x;bool independent=false;
      for(int i=5;i>=0;--i)if(v>>i&1){if(b[i])v^=b[i];else{b[i]=v;independent=true;break;}}
      if(!independent){ok=false;break;}z^=x;m|=bit(x);
    }
    if(ok&&z&&!(m&bit(z))&&(s&bit(z)))return m|bit(z);
  }
  return 0;
}
static bool last_pair(U s,int k,U&out){
  std::array<int,14> a{};int n=0;for(U t=s;t;t&=t-1){if(n==14)throw std::runtime_error("too many final points");a[n++]=first(t);}
  if(n<k+3||n-k>7)return false;
  // In equal sizes force first point into the first block.
  for(unsigned mask=0;mask<(1U<<n);++mask){if(__builtin_popcount(mask)!=k||(n==2*k&&!(mask&1)))continue;U c=0;int z=0;for(int i=0;i<n;++i)if(mask>>i&1){c|=bit(a[i]);z^=a[i];}if(!z&&circuit(c)&&circuit(s^c)){out=c;return true;}}
  return false;
}
static std::vector<U> decompose(U holes){
  int h=pop(holes);std::vector<int> sizes(9,7);for(int i=0;i<h;++i)--sizes[8-i%9];
  std::sort(sizes.rbegin(),sizes.rend());
  RNG g{7520261215ULL^holes};
  for(int attempt=0;attempt<50000;++attempt){
    U s=FULL^holes;std::vector<U> c;bool ok=true;
    // Try varied order after the first attempts; keep two shortest/longest choices variable.
    std::vector<int> order=sizes;
    if(attempt%4==1)std::reverse(order.begin(),order.end());
    if(attempt%4>=2)for(int j=8;j>0;--j)std::swap(order[j],order[g.pick(j+1)]);
    for(int i=0;i<7;++i){U a=random_circuit(s,order[i],g);if(!a){ok=false;break;}c.push_back(a);s^=a;}
    U a=0;if(!ok||!last_pair(s,order[7],a))continue;
    c.push_back(a);c.push_back(s^a);
    U union_mask=0;for(U x:c){if(!circuit(x)||(union_mask&x))throw std::runtime_error("invalid generator output");union_mask|=x;}
    if(union_mask!=(FULL^holes))throw std::runtime_error("wrong coverage");
    return c;
  }
  throw std::runtime_error("no witness for holes "+std::to_string(holes));
}
static std::vector<std::array<int,64>> permutations(int t){
  std::vector<int> p(t);std::iota(p.begin(),p.end(),0);std::vector<std::array<int,64>> out;
  do{std::array<int,64> a{};for(int v=0;v<(1<<t);++v)for(int i=0;i<t;++i)if(v>>i&1)a[v]|=1<<p[i];out.push_back(a);}while(std::next_permutation(p.begin(),p.end()));return out;
}
static U permute(U s,const std::array<int,64>&p){U z=0;while(s){int v=first(s);s&=s-1;z|=bit(p[v]);}return z;}
static void enumerate_prefix(const std::vector<int>&a,int pos,int left,int xor_prefix,U mask,int target,U basis,std::vector<U>&out){
  if(!left){int x=target^xor_prefix;if(x<=0||x>=64||!(std::binary_search(a.begin()+pos,a.end(),x)))return;out.push_back(basis|mask|bit(x));return;}
  for(int i=pos;i+left<int(a.size());++i)enumerate_prefix(a,i+1,left-1,xor_prefix^a[i],mask|bit(a[i]),target,basis,out);
}
static void emit(U h){auto c=decompose(h);std::cout<<std::hex<<h;for(U x:c)std::cout<<' '<<x;std::cout<<'\n'<<std::dec;}
int main(){
  emit(0);size_t total=1,reps=1;
  for(int t=2;t<=6;++t){
    U basis=0;std::vector<int>a;for(int i=0;i<t;++i)basis|=bit(1<<i);for(int v=1;v<(1<<t);++v)if(!(basis&bit(v)))a.push_back(v);
    std::vector<U> all;for(int j=1;j<=12-t&&j<=int(a.size());++j)enumerate_prefix(a,0,j-1,0,0,(1<<t)-1,basis,all);
    std::sort(all.begin(),all.end());if(std::adjacent_find(all.begin(),all.end())!=all.end())throw std::runtime_error("duplicate normalized hole mask");
    std::unordered_set<U> remaining(all.begin(),all.end());auto ps=permutations(t);size_t nr=0;
    for(U h:all){if(!remaining.count(h))continue;emit(h);++nr;for(const auto&p:ps)remaining.erase(permute(h,p));}
    if(!remaining.empty())throw std::runtime_error("orbit coverage failed");
    total+=all.size();reps+=nr;std::cerr<<"rank="<<t<<" normalized="<<all.size()<<" witnesses="<<nr<<'\n';
  }
  std::cerr<<"TOTAL normalized="<<total<<" witnesses="<<reps<<'\n';
}
