#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint16_t;
using Key=__uint128_t;
struct Hash {size_t operator()(Key x) const {return std::hash<uint64_t>{}(uint64_t(x))^(std::hash<uint64_t>{}(uint64_t(x>>64))*0x9e3779b97f4a7c15ULL);}};
using I=__int128_t;
constexpr int N=12;
struct G {array<Mask,N> adj{},par{};};
int pc(Mask x){return __builtin_popcount((unsigned)x);}
int first(Mask x){return __builtin_ctz((unsigned)x);}
struct Part {array<Mask,N> cell{}; int size=0;};
// Ordered equitable refinement. For each cell, sort by vector of neighbour counts
// into current cells; encode the vector in 4-bit digits (n<=12).
Part refine(const G&g,Part p){
  while(1){
    Part q;
    for(int i=0;i<p.size;i++){
      array<pair<Key,Mask>,N> sig{};int k=0;
      for(Mask s=p.cell[i];s;s&=s-1){int v=first(s);Key h=0;for(int j=0;j<p.size;j++)h=(h<<4)|pc(g.adj[v]&p.cell[j]);sig[k++]={h,Mask(1<<v)};}
      sort(sig.begin(),sig.begin()+k);
      for(int j=0;j<k;j++){
        if(j==0||sig[j].first!=sig[j-1].first)q.cell[q.size++]=sig[j].second;
        else q.cell[q.size-1]|=sig[j].second;
      }
    }
    if(q.size==p.size)return q;
    p=q;
  }
}
Key canonical_rec(const G&g,Part p,int n){
  p=refine(g,p);
  if(p.size==n){
    Key k=0;
    for(int i=0;i<n;i++)for(int j=0;j<i;j++)k=(k<<1)|bool(g.adj[first(p.cell[i])]&p.cell[j]);
    return k;
  }
  int t=-1,best=100;
  for(int i=0;i<p.size;i++){int c=pc(p.cell[i]);if(c>1&&c<best){best=c;t=i;}}
  assert(t>=0);
  Key ans=~Key(0);Mask done=0;
  for(Mask s=p.cell[t];s;s&=s-1){
    int v=first(s);Mask bv=Mask(1<<v);bool twin=false;
    for(Mask d=done;d;d&=d-1){int w=first(d);Mask bw=Mask(1<<w);if((g.adj[v]&~bw)==(g.adj[w]&~bv)){twin=true;break;}}
    if(twin)continue;done|=bv;
    Part q;for(int i=0;i<p.size;i++){if(i==t){q.cell[q.size++]=bv;q.cell[q.size++]=p.cell[i]^bv;}else q.cell[q.size++]=p.cell[i];}
    ans=min(ans,canonical_rec(g,q,n));
  }
  return ans;
}
Key canonical(const G&g,int n){
  Part p;for(int d=0;d<n;d++){Mask c=0;for(int v=0;v<n;v++)if(pc(g.adj[v])==d)c|=1<<v;if(c)p.cell[p.size++]=c;}
  return canonical_rec(g,p,n);
}
G extend(const G&g,Mask s,int n){G H=g;H.adj[n]=s;H.par[n]=s;for(Mask t=s;t;t&=t-1)H.adj[first(t)]|=1<<n;return H;}
void moments(const G&g,int n,int h,I*out){
  out[0]=h;
  for(int i=1;i<n;i++){
    Mask N0=g.par[i];int d=pc(N0),sz=1<<i;
    for(int m=0;m<sz;m++)if(__builtin_parity((unsigned)m)){
      I z=0;for(Mask s=N0;s;s&=s-1)z+=out[m^(s&-s)];out[m|sz]=-z;
    }
    for(int m=0;m<sz;m++)if(!__builtin_parity((unsigned)m))out[m]*=h-d;
  }
}
void printg(const G&g,int n,int mark){printf("PEO [");for(int i=0;i<n;i++)printf("%s%d",i?",":"",g.par[i]);printf("] mark %d\n",mark);}
int main(int argc,char**argv){
  int maxn=argc>1?atoi(argv[1]):10;assert(maxn>=1&&maxn<=N);vector<int> hs;for(int i=2;i<argc;i++)hs.push_back(atoi(argv[i]));if(hs.empty())hs={16,24};
  for(int h:hs)assert(h>=4&&h<=1024&&h%2==0);
  vector<G> layer(1);I out[1<<N];
  const size_t expected[]={0,1,1,2,5,14,53,234,1265,8015,58490,475455,4204270};
  for(int n=1;n<=maxn;n++){
    assert(layer.size()==expected[n]);printf("n=%d canonical_count=%zu\n",n,layer.size());fflush(stdout);
    for(int h:hs){if(n==12&&h==24)continue;uint64_t zc=0,ac=0,graphs=0;bool show=true,showall=true;
      for(const G&g:layer){moments(g,n,h,out);bool has=false;for(int m=0;m<(1<<n);m++)if(!__builtin_parity((unsigned)m)&&out[m]==0){++zc;has=true;if(show){printf("h=%d first mark zero ",h);printg(g,n,m);show=false;}}
        if(has)graphs++;if(n%2==0&&out[(1<<n)-1]==0){ac++;if(showall){printf("h=%d first all zero ",h);printg(g,n,(1<<n)-1);showall=false;}}
      }
      if(h==16){assert(ac==0);if(n<=11)assert(zc==0&&graphs==0);else assert(zc==224&&graphs==28);}
      if(h==24){assert(ac==0);if(n<=10)assert(zc==0&&graphs==0);else assert(zc==64&&graphs==8);}
      printf("h=%d marked-zero-masks=%llu marked-zero-graphs=%llu all-zero-graphs=%llu\n",h,(unsigned long long)zc,(unsigned long long)graphs,(unsigned long long)ac);fflush(stdout);
    }
    if(n==maxn)break;
    unordered_map<Key,G,Hash> next;next.reserve(layer.size()*10);
    for(const G&g:layer){
      auto push=[&](Mask s){G H=extend(g,s,n);Key k=canonical(H,n+1);next.try_emplace(k,H);};
      for(int a=0;a<n;a++){
        push(1<<a);
        for(int b=a+1;b<n;b++)if(g.adj[a]&(1<<b)){
          push((1<<a)|(1<<b));
          for(int c=b+1;c<n;c++)if((g.adj[a]&g.adj[b])&(1<<c))push((1<<a)|(1<<b)|(1<<c));
        }
      }
    }
    layer.clear();layer.reserve(next.size());for(auto&kv:next)layer.push_back(kv.second);
  }
}
