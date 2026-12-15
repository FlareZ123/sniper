// Exact cyclic lifted bad-profile enumeration, normalized maximum type to lift 1.
// Here only zero-residue subsets of length <= K impose zero lift.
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
constexpr int K=9;
struct State{
  Basis eq; std::array<std::array<Hull,P>,K+1> dp;
  int len=0;
  bool add(int x){
    Row shift0{};shift0[x-1]=1; Row shift1=shift0;shift1[T]=1;
    shift0=eq.reduce(shift0);shift1=eq.reduce(shift1);
    for(int l=std::min(len,K-1);l>=0;l--)for(int r=0;r<P;r++)if(dp[l][r].present){int s=r+x;dp[l+1][s%P].join(dp[l][r],s>=P?shift1:shift0);}
    len++;
    uint32_t old=eq.mask;
    for(int l=1;l<=std::min(len,K);l++)if(dp[l][0].present){eq.insert(dp[l][0].base);uint32_t m=dp[l][0].directions.mask;
      while(m){int i=__builtin_ctz(m);m&=m-1;eq.insert(dp[l][0].directions.row[i]);}}
    if((eq.mask>>T)&1U)return false;
    if(eq.mask!=old)for(auto&layer:dp)for(auto&h:layer)h.quotient(eq);
    return true;
  }
};
Shape counts{};uint64_t nodes=0,rejected=0;int maxmass=0,actualcap=18;Shape best{};
int weight(int c){return c==K?actualcap:c;}
void dfs(int first,int mass,int a,const State&state){
 ++nodes;if(mass>maxmass){maxmass=mass;best=counts;}
 if(mass+(P-first)*weight(a)<=maxmass)return;
 for(int x=first;x<P;x++){
   if(mass+(P-x)*weight(a)<=maxmass)break;
   State next=state;
   for(int n=1;n<=a;n++){
    if(!next.add(x)){++rejected;break;}
    counts[x-1]=n;dfs(x+1,mass+weight(n),a,next);
   }
   counts[x-1]=0;
 }
}
int main(int argc,char**argv){
 if(argc>1)actualcap=atoi(argv[1]);if(actualcap<K)return 2;
 for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;
 for(int a=0;a<P;a++)for(int b=0;b<P;b++)for(int c=0;c<P;c++)sm[a][b][c]=mod(a-b*c);
 State state;state.dp[0][0].present=true;Row fix{};fix[0]=1;state.eq.insert(fix);
 auto start=std::chrono::steady_clock::now();
 for(int a=1;a<=K;a++){
  bool ok=state.add(1);assert(ok);counts[0]=a;uint64_t before=nodes;dfs(2,weight(a),a,state);
  std::cerr<<"effective cap "<<a<<" states "<<nodes-before<<" maxmass "<<maxmass<<" sec "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<'\n';
 }
 std::cout<<"P="<<P<<" K="<<K<<" actualcap="<<actualcap<<" nodes="<<nodes<<" rejected="<<rejected<<" maxmass="<<maxmass<<" best";for(int x:best)std::cout<<' '<<x;std::cout<<'\n';
}
