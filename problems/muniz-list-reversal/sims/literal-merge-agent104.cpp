// Independent literal edge checker, Agent 104, 2026-12-07.
// A single direct combine edge determines all undirected edges (split is its inverse).
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <numeric>
#include <vector>
using namespace std;
struct DSU {
 vector<int32_t> p;
 explicit DSU(size_t n):p(n,-1){}
 int root(int i){while(p[i]>=0){int j=p[i]; if(p[j]>=0)p[i]=p[j];i=j;}return i;}
 void join(int i,int j){i=root(i);j=root(j);if(i==j)return;if(p[i]>p[j])swap(i,j);p[i]+=p[j];p[j]=i;}
};
int main(int argc,char**argv){
 assert(argc==4||argc==5);int k=atoi(argv[1]),lo=atoi(argv[2]),hi=atoi(argv[3]);
 int extra=argc==5?atoi(argv[4]):1;
 assert(k>=2&&k<=5&&lo>=k&&hi<=30&&lo<=hi&&extra>=1&&extra<=2);
 for(int n=lo;n<=hi;++n){
  // Full graph for small caps, truncated at k+extra otherwise. We can eliminate
  // the largest layer: every incident edge there joins a legal merge result.
  const int cap=(n<=9?n:min(n,k+extra)), stored=max(k,cap-1);
  vector<int64_t> pow(n+1,1),off(n+1,0);
  for(int j=1;j<=cap;++j){pow[j]=pow[j-1]*n;off[j]=off[j-1]+pow[j-1];}
  assert(off[stored]+pow[stored]<INT32_MAX);
  DSU d(off[stored]+pow[stored]);
  vector<int> xs(cap);
  uint64_t vertices=0, edges=0, test=0,fail=0;
  auto visit=[&](int len, uint32_t mask,int64_t v){
   ++vertices;
   int first=-1;
   for(int i=0;i+1<len;++i){
    const int z=xs[i]+xs[i+1];
    if(z>n||(mask&(1u<<z)))continue;
    int64_t w=0;
    for(int j=0;j<i;++j)w=w*n+xs[j]-1;
    w=w*n+z-1;
    for(int j=i+2;j<len;++j)w=w*n+xs[j]-1;
    assert(w>=0&&w<pow[len-1]);int id=off[len-1]+w;++edges;
    if(len<=stored)d.join(off[len]+v,id);
    else if(first<0)first=id;else d.join(first,id);
   }
  };
  auto enumerate=[&](auto&& f,int len,int pos,uint32_t mask,int64_t v,auto&& action)->void{
   if(pos==len){action(len,mask,v);return;}
   for(int x=1;x<=n;++x)if(!(mask&(1u<<x))){xs[pos]=x;f(f,len,pos+1,mask|(1u<<x),v*n+x-1,action);}
  };
  for(int len=1;len<=cap;++len)enumerate(enumerate,len,0,0,0,visit);
  uint64_t expectedV=0,fall=1;for(int j=1;j<=cap;++j){fall*=n-j+1;expectedV+=fall;}assert(vertices==expectedV);
  assert(k<=stored);
  auto check=[&](int len,uint32_t mask,int64_t v){
   if(!(mask&(1u<<n))||xs.front()>xs[len-1])return;
   ++test;int64_t rev=0;for(int i=len;i-->0;)rev=rev*n+xs[i]-1;
   if(d.root(off[len]+v)!=d.root(off[len]+rev))++fail;
  };
  enumerate(enumerate,k,0,0,0,check);
  uint64_t expected=k;for(int i=1;i<k;++i)expected*=n-i;expected/=2;
  assert(test==expected);
  printf("k=%d n=%d top=%d vertices=%llu edges=%llu starts=%llu unmatched=%llu%s\n",k,n,cap,(unsigned long long)vertices,(unsigned long long)edges,(unsigned long long)test,(unsigned long long)fail,n<=9?" exact":" sufficient");fflush(stdout);
 }
}
