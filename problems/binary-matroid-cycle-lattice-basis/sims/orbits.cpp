// Enumerate all normalized binary column sets of dimension r<=5 up to GL(r,2).
// Only augmented Walsh column sets of size <=2^(r-1) are needed, by Jacobi.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using U=uint32_t;
using namespace std;
int r,N,m,kmax; U unit;
vector<int> extras;
vector<U> compress_lo,compress_hi;
vector<vector<U>> perm_lo,perm_hi;
int split;
vector<uint64_t> seen;
uint64_t total_marked, orbit_marked, bases, reps;
vector<int> S,chosen;
bool get(U x){return (seen[x>>6]>>(x&63))&1;}
void mark(U x){uint64_t a=uint64_t(1)<<(x&63); auto &w=seen[x>>6];if(!(w&a)){w|=a;++total_marked;++orbit_marked;}}
U compress(U x){return compress_lo[x&65535]|compress_hi[x>>16];}
void mark_permutations(U z){
  if(get(z))return;
  U a=z&((U(1)<<split)-1),b=z>>split;
  for(size_t t=0;t<perm_lo.size();++t)mark(perm_lo[t][a]|perm_hi[t][b]);
}
void process_basis(){
  ++bases;
  int coord[32]={0}, inv[32]={0};
  for(int x=1;x<N;++x){int j=__builtin_ctz(unsigned(x));int y=x&(x-1);inv[x]=inv[y]^chosen[j];coord[inv[x]]=x;}
  U z=0;for(int a:S)z|=U(1)<<coord[a];
  assert((z&unit)==unit);mark_permutations(compress(z));
}
void dfs(int start,U span){
  if(int(chosen.size())==r){process_basis();return;}
  int left=r-int(chosen.size());
  for(int j=start;j+left<=int(S.size());++j){
    int a=S[j];if((span>>a)&1)continue;
    U s=span; for(U b=span;b;b&=b-1)s|=U(1)<<(a^__builtin_ctz(b));
    chosen.push_back(a);dfs(j+1,s);chosen.pop_back();
  }
}
void initialize(int rr){
  r=rr;N=1<<r;unit=0;extras.clear();
  for(int a=1;a<N;++a){if(!(a&(a-1)))unit|=U(1)<<a;else extras.push_back(a);}
  m=int(extras.size());kmax=N/2-1-r;split=m/2;
  vector<int> idx(N,-1);for(int i=0;i<m;++i)idx[extras[i]]=i;
  compress_lo.assign(65536,0);compress_hi.assign(65536,0);
  for(U x=1;x<65536;++x){int j=__builtin_ctz(x);U y=x&(x-1);compress_lo[x]=compress_lo[y]|(j<N&&idx[j]>=0?U(1)<<idx[j]:0);compress_hi[x]=compress_hi[y]|(j+16<N&&idx[j+16]>=0?U(1)<<idx[j+16]:0);}
  vector<int> p(r);for(int i=0;i<r;++i)p[i]=i;
  perm_lo.clear();perm_hi.clear();
  do{
    vector<U> image(m);for(int i=0;i<m;++i){int b=0;for(int j=0;j<r;++j)if((extras[i]>>j)&1)b|=1<<p[j];assert(idx[b]>=0);image[i]=U(1)<<idx[b];}
    vector<U> a(U(1)<<split),b(U(1)<<(m-split));
    for(U x=1;x<a.size();++x)a[x]=a[x&(x-1)]|image[__builtin_ctz(x)];
    for(U x=1;x<b.size();++x)b[x]=b[x&(x-1)]|image[split+__builtin_ctz(x)];
    perm_lo.push_back(move(a));perm_hi.push_back(move(b));
  }while(next_permutation(p.begin(),p.end()));
  seen.assign(((uint64_t(1)<<m)+63)/64,0);total_marked=bases=reps=0;
}
int main(int argc,char**argv){
  int rr=argc>1?atoi(argv[1]):5;assert(rr>=3&&rr<=5);initialize(rr);
  uint64_t expected=0;
  for(U z=0;z<(U(1)<<m);++z){
    if(__builtin_popcount(z)>kmax)continue;
    ++expected;if(get(z))continue;
    U mask=unit;for(U x=z;x;x&=x-1)mask|=U(1)<<extras[__builtin_ctz(x)];
    S.clear();for(U x=mask;x;x&=x-1)S.push_back(__builtin_ctz(x));
    orbit_marked=0;chosen.clear();dfs(0,1);assert(get(z));
    ++reps;printf("%d %u %llu\n",r,mask,(unsigned long long)orbit_marked);
  }
  assert(total_marked==expected);
  fprintf(stderr,"r=%d reps=%llu normalized sets=%llu unordered bases=%llu\n",r,(unsigned long long)reps,(unsigned long long)total_marked,(unsigned long long)bases);
}
