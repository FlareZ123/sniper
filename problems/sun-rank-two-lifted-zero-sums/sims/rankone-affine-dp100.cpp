// Exact cyclic lifted bad-profile enumeration, normalized maximum type to lift 1.
// All zero-residue subsets, not merely those of length <= p, impose zero lift.
// The affine hull of carry rows per residue is a lossless compression.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
#ifndef PRIME
#define PRIME 17
#endif
constexpr int P=PRIME,T=P-1,D=P;
static_assert(P>=5 && P<=31);
using Row=std::array<uint8_t,D>;
using Shape=std::array<uint8_t,T>;
int inv[P]; uint8_t sm[P][P][P];
int mod(int x){ x%=P; return x<0?x+P:x; }
struct Basis {
  std::array<Row,D> row{}; uint32_t mask=0;
  bool insert(Row r){
    for(int i=0;i<D;i++) if(r[i]) {
      int v=r[i];
      if((mask>>i)&1U) { for(int j=i;j<D;j++) r[j]=sm[r[j]][v][row[i][j]]; }
      else { int u=inv[v]; for(int j=i;j<D;j++) r[j]=(r[j]*u)%P; row[i]=r; mask|=1U<<i; return true; }
    }
    return false;
  }
  Row reduce(Row r) const {
    for(int i=0;i<D;i++) if(r[i] && ((mask>>i)&1U)) {
      int v=r[i]; for(int j=i;j<D;j++) r[j]=sm[r[j]][v][row[i][j]];
    }
    return r;
  }
};
Row sum(Row a,const Row&b){for(int i=0;i<D;i++){int v=a[i]+b[i];a[i]=v>=P?v-P:v;}return a;}
Row diff(Row a,const Row&b){for(int i=0;i<D;i++){int v=a[i]-b[i];a[i]=v<0?v+P:v;}return a;}
struct Hull {
  bool present=false; Row base{}; Basis directions;
  void join(const Hull&b,const Row&shift){
    if(!b.present)return;
    Row v=sum(b.base,shift);
    if(!present){present=true;base=v;directions=b.directions;return;}
    directions.insert(diff(v,base));
    uint32_t m=b.directions.mask;
    while(m){int i=__builtin_ctz(m);m&=m-1;directions.insert(b.directions.row[i]);}
  }
  void quotient(const Basis&eq){
    if(!present)return;
    base=eq.reduce(base); Basis q;
    uint32_t m=directions.mask;
    while(m){int i=__builtin_ctz(m);m&=m-1;q.insert(eq.reduce(directions.row[i]));}
    directions=q;
  }
};
struct State{
  Basis eq; std::array<Hull,P> dp;
  bool add(int x){
    // dp was already reduced modulo eq. Translation by a term contributes
    // c_x plus carry floor((r+x)/p); coefficients are always modulo p.
    std::array<Hull,P> next=dp;
    Row shift0{};shift0[x-1]=1; Row shift1=shift0;shift1[T]=1;
    shift0=eq.reduce(shift0);shift1=eq.reduce(shift1);
    for(int r=0;r<P;r++)if(dp[r].present){int s=r+x;next[s%P].join(dp[r],s>=P?shift1:shift0);}
    uint32_t old=eq.mask;
    eq.insert(next[0].base);uint32_t m=next[0].directions.mask;
    while(m){int i=__builtin_ctz(m);m&=m-1;eq.insert(next[0].directions.row[i]);}
    if((eq.mask>>T)&1U)return false; // nonzero constant forced to be zero
    if(eq.mask!=old)for(auto&h:next)h.quotient(eq);
    dp=std::move(next);return true;
  }
};
Shape counts{};std::set<Shape> shapes;uint64_t nodes=0,rejected=0;
std::array<int,P> maxmass{},maxexcess{},maxsupport{};std::array<uint64_t,2*P-1> masshist{};
int cap=2*P-2, maxheight=P-1; bool quiet=false;
void record(int mass,int a){
  ++nodes;++masshist[mass];int exc=0,sup=0;Shape v=counts;
  for(int n:counts){exc+=std::max(0,n-2);sup+=n>0;}
  maxmass[a]=std::max(maxmass[a],mass);maxexcess[a]=std::max(maxexcess[a],exc);maxsupport[a]=std::max(maxsupport[a],sup);
  std::sort(v.begin(),v.end(),std::greater<uint8_t>());shapes.insert(v);
}
void dfs(int first,int mass,int a,const State&state){
  record(mass,a);if(mass==cap)return;
  for(int x=first;x<P;x++){
    State next=state;
    for(int n=1;n<=a && mass+n<=cap;n++){
      if(!next.add(x)){++rejected;break;}
      counts[x-1]=n;dfs(x+1,mass+n,a,next);
    }
    counts[x-1]=0;
  }
}
bool dominates(const Shape&a,const Shape&b){for(int i=0;i<T;i++)if(a[i]<b[i])return false;return true;}
int main(int argc,char**argv){
  if(argc>1)cap=atoi(argv[1]);
  if(argc>2)maxheight=atoi(argv[2]);
  if(argc>3)quiet=atoi(argv[3]);
  if(cap<1||cap>2*P-2||maxheight<1||maxheight>P-1)return 2;
  for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;
  for(int a=0;a<P;a++)for(int b=0;b<P;b++)for(int c=0;c<P;c++)sm[a][b][c]=mod(a-b*c);
  State state;state.dp[0].present=true;Row fix{};fix[0]=1;state.eq.insert(fix); // lift of type 1 is 1
  auto start=std::chrono::steady_clock::now();
  for(int a=1;a<=maxheight && a<=cap;a++){
    bool ok=state.add(1);assert(ok);counts[0]=a;uint64_t before=nodes;dfs(2,a,a,state);
    std::cerr<<"P="<<P<<" maxheight="<<a<<" states="<<nodes-before<<" maxmass="<<maxmass[a]<<" cumulative="<<nodes<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<'\n';
  }
  std::vector<Shape> all(shapes.begin(),shapes.end()),maximal;
  std::sort(all.begin(),all.end(),[](const Shape&a,const Shape&b){int x=0,y=0;for(int v:a)x+=v;for(int v:b)y+=v;return x!=y?x>y:a>b;});
  for(auto&v:all){bool dominated=false;for(auto&w:maximal)if(dominates(w,v)){dominated=true;break;}if(!dominated)maximal.push_back(v);}
  std::cout<<"P="<<P<<" states="<<nodes<<" rejected="<<rejected<<" shapes="<<shapes.size()<<" maximal="<<maximal.size()<<'\n';
  int mm=0,me=0,ms=0;for(int a=1;a<=maxheight;a++){mm=std::max(mm,maxmass[a]);me=std::max(me,maxexcess[a]);ms=std::max(ms,maxsupport[a]);std::cout<<"cap "<<a<<" mass "<<mm<<" excess2 "<<me<<" support "<<ms<<" exactmass "<<maxmass[a]<<'\n';}
  for(int m=1;m<=cap;m++)std::cout<<"hist "<<m<<' '<<masshist[m]<<'\n';
  if(!quiet)for(auto&v:maximal){std::cout<<"shape";for(int n:v)std::cout<<' '<<n;std::cout<<'\n';}
}
