#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using U=uint32_t;
int n; std::vector<int> r; std::vector<U> adj; U full;
long long graphs, gap, touch; int maxgap;
// A connected proper interval graph is 2-connected iff each i and i+2
// are adjacent. Enumerate r in nondecreasing order with parity l(i).
// l(i) is the smallest j<i having r(j)>=i (or i if none).
int size(U x) { return __builtin_popcount(x); }
bool total(U s) { for(U t=s;t;t&=t-1) if(!(adj[__builtin_ctz(t)]&s))return false; return true; }
bool connected(U s) {
  // In an umbrella ordering an induced subset is connected iff each
  // pair of consecutive selected indices is adjacent.
  int prev=-1; for(U t=s;t;t&=t-1) {int i=__builtin_ctz(t); if(prev>=0 && r[prev]<i)return false; prev=i;} return s!=0;
}
void eval(){
  ++graphs; std::fill(adj.begin(),adj.end(),0);
  for(int i=0;i<n;++i)for(int j=i+1;j<=r[i];++j){adj[i]|=U(1)<<j;adj[j]|=U(1)<<i;}
  for(int i=0;i<n;++i)if(size(adj[i])%2)std::abort();
  // If any first force is legal, doing it cannot spoil eventual success:
  // successful forcing traces remain valid from supersets, skipping
  // already-blue targets. Hence choose the first legal pivot, not OR
  // over all winning successors. Process masks in reverse order.
  std::vector<unsigned char> w(full+1);w[full]=1;
  int z=n,zt=n,zc=n;
  for(U s=full;s;s--){
    if(s!=full){for(U t=s;t;t&=t-1){U a=adj[__builtin_ctz(t)]&~s;if(a && !(a&(a-1))){w[s]=w[s|a];break;}}}
    if(!w[s])continue; int p=size(s);
    if(p<z)z=p; if(p<zt&&total(s))zt=p;if(p<zc&&connected(s))zc=p;
  }
  if(zc>zt){++gap;maxgap=std::max(maxgap,zc-zt);if(n==14){std::printf("14 witness r=");for(int x:r)std::printf("%d,",x);std::printf(" Z=%d Zt=%d Zc=%d\n",z,zt,zc);}}
  if(5*zc+2>6*zt){++touch;std::printf("touch71 n=%d r=",n);for(int x:r)std::printf("%d,",x);std::printf(" Z=%d Zt=%d Zc=%d\n",z,zt,zc);}
}
void rec(int i,int l){
  if(i==n){eval();return;}
  while(l<i && r[l]<i)++l;
  int lower=std::max(i? r[i-1]:0,std::min(i+2,n-1));
  if((lower-l)%2)++lower;
  for(int j=lower;j<n;j+=2){r[i]=j;rec(i+1,l);}
}
int main(int argc,char**argv){
 int last=argc>1?std::atoi(argv[1]):17,first=argc>2?std::atoi(argv[2]):3;
 if(first<3||last>24||first>last)return 2;
 for(n=first;n<=last;++n){r.assign(n,0);adj.resize(n);full=(U(1)<<n)-1;graphs=gap=touch=0;maxgap=0;rec(0,0);std::printf("N %d COUNT %lld GAP %lld TOUCH71 %lld MAX %d\n",n,graphs,gap,touch,maxgap);std::fflush(stdout);}
}
