// Exact normalized affine-basis enumeration for M_r(t), r<=6.
// Compile g++ -O3 -std=c++17 difference_cover13.cpp -o difference_cover13
// Run ./difference_cover13 5 9, ./difference_cover13 6 12, ./difference_cover13 6 13.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using U=uint64_t;
int r,n,N,best=-1;
unsigned long long nodes=0, leaves=0;
std::vector<int> s,candidates,witness;
void rec(int i,int rem,U mask) {
  ++nodes;
  if(!rem) {
    ++leaves; int m=__builtin_popcountll(mask);
    if(m>best){best=m;witness=s;} return;
  }
  for(int j=i;j<=(int)candidates.size()-rem;++j) {
    int v=candidates[j]; U m=mask;
    for(int a:s)m|=U(1)<<(v^a);
    s.push_back(v);rec(j+1,rem-1,m);s.pop_back();
  }
}
int main(int argc,char**argv){
  assert(argc==3);
  r=atoi(argv[1]);n=atoi(argv[2]);assert(1<=r&&r<=6);
  N=1<<r;assert(n>=r+1&&n<=N);
  s={0};for(int i=0;i<r;++i)s.push_back(1<<i);
  for(int i=1;i<N;++i)
    if(std::find(s.begin(),s.end(),i)==s.end())candidates.push_back(i);
  U m=0;for(int a:s)for(int b:s)if(a!=b)m|=U(1)<<(a^b);
  rec(0,n-s.size(),m);
  printf("r=%d n=%d max=%d nodes=%llu leaves=%llu witness:",r,n,best,nodes,leaves);
  for(int a:witness)printf(" %d",a);puts("");
  if(r==5&&n==9)assert(best==28&&leaves==2600);
  if(r==6&&n==12)assert(best==57&&leaves==4187106);
  if(r==6&&n==13)assert(best==62&&leaves==36288252);
}
