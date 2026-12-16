#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using U64=uint64_t;
using U8=uint8_t;
#ifndef HBITS
#define HBITS 2
#endif
constexpr int H=1<<HBITS, D=6/HBITS, NM=1<<(6*D), NV=64;
static_assert(HBITS==2||HBITS==3);
constexpr int mkI(){int r=0;for(int j=0;j<D;j++)r|=1<<(6*j+HBITS*j);return r;}
constexpr int I=mkI();
int fmul[H][H], smul[H][64];
vector<array<U8,64>> action(NM);
vector<int> inv(NM,-1), gl;
array<U64,64> orth;
vector<U64> plane(1<<18);
vector<U64> blocks;vector<uint16_t> sid(1<<18);
int pack(int a,int b,int c){return a|(b<<6)|(c<<12);}
int mul(int a,int b){int r=0;for(int j=0;j<D;j++)r|=int(action[a][(b>>(6*j))&63])<<(6*j);return r;}
int trans(int a){int r=0;for(int i=0;i<D;i++)for(int j=0;j<D;j++)r|=((a>>(6*i+HBITS*j))&(H-1))<<(6*j+HBITS*i);return r;}
int tr(int a){int r=0;for(int j=0;j<HBITS;j++){r^=a;a=fmul[a][a];}assert(r<2);return r;}
int dot(int a,int b){int x=0;for(int i=0;i<D;i++)x^=fmul[(a>>(HBITS*i))&(H-1)][(b>>(HBITS*i))&(H-1)];return tr(x);}
int pop(U64 x){return __builtin_popcountll(x);}
U64 support(int z,int a,int b){return plane[pack(z,a,b)];}
void init(){
 for(int a=0;a<H;a++)for(int b=0;b<H;b++){
  int x=0,t=a;for(int j=0;j<HBITS;j++){if(b>>j&1)x^=t;t<<=1;if(t&H)t^=(HBITS==2?7:11);}
  fmul[a][b]=x;
 }
 for(int a=0;a<H;a++)for(int v=0;v<64;v++)for(int j=0;j<D;j++)smul[a][v]|=fmul[a][v>>(HBITS*j)&(H-1)]<<(HBITS*j);
 for(int a=0;a<64;a++)for(int b=0;b<64;b++)if(!dot(a,b))orth[a]|=U64(1)<<b;
 for(int M=0;M<NM;M++){
  bool ok=true;array<int,D> ee;ee.fill(-1);
  for(int z=0;z<64;z++){
   int v=0;for(int j=0;j<D;j++)v^=smul[(z>>(HBITS*j))&(H-1)][(M>>(6*j))&63];action[M][z]=v;
   if(z&&v==0)ok=false;
   for(int j=0;j<D;j++)if(v==(1<<(HBITS*j)))ee[j]=z;
  }
  if(ok){int r=0;for(int j=0;j<D;j++){assert(ee[j]>=0);r|=ee[j]<<(6*j);}inv[M]=r;gl.push_back(M);}
 }
 size_t nGL=1;for(int j=0;j<D;j++)nGL*=64-(1<<(HBITS*j));assert(gl.size()==nGL);for(int m:gl)assert(mul(m,inv[m])==I&&mul(inv[m],m)==I);
 for(int z=1;z<64;z++)for(int a=1;a<64;a++)if(a!=z)for(int b=1;b<64;b++)if(b!=z&&b!=a&&b!=(z^a)){
  U64 m=1;for(int v:{z,a,b,z^a,z^b,a^b,z^a^b})m|=U64(1)<<v;plane[pack(z,a,b)]=m;
 }
 for(U64 m:plane)if(m)blocks.push_back(m);sort(blocks.begin(),blocks.end());blocks.erase(unique(blocks.begin(),blocks.end()),blocks.end());assert(blocks.size()==1395);
 for(int k=0;k<(1<<18);k++)if(plane[k])sid[k]=1+(lower_bound(blocks.begin(),blocks.end(),plane[k])-blocks.begin());
}
vector<pair<int,int>> allowed(const vector<U64>& masks,int z){
 vector<pair<int,int>> out;
 for(U64 m:masks)if(m>>z&1){
  U64 a0=m&~(U64(1)|(U64(1)<<z));
  for(U64 a1=a0;a1;a1&=a1-1){int a=__builtin_ctzll(a1);
   U64 b0=a0&~((U64(1)<<a)|(U64(1)<<(z^a)));
   for(U64 b1=b0;b1;b1&=b1-1)out.emplace_back(a,__builtin_ctzll(b1));
  }
 }
 assert(out.size()<=168);return out;
}
struct Stats{long long raw=0,reps=0,partial=0,compat=0,pairs=0,nodes=0,nonH=0,common=0;}stats;
void compatible(int A,int B,ostream& os){
 vector<U64> all;all.reserve(63);array<int,1396> wanted{},used{};
 for(int z=1;z<64;z++){U64 m=orth[z]&orth[action[A][z]]&orth[action[B][z]];assert(pop(m)==8);all.push_back(m);wanted[1+(lower_bound(blocks.begin(),blocks.end(),m)-blocks.begin())]++;}
 sort(all.begin(),all.end());vector<U64> masks=all;masks.erase(unique(masks.begin(),masks.end()),masks.end());
 array<vector<pair<int,int>>,64> lists;
 for(int z=1;z<64;z++){int ct=0;for(U64 m:all)ct+=int(m>>z&1);assert(ct==7);lists[z]=allowed(masks,z);}
 assert(!lists[1].empty());int p0=lists[1][0].first,q0=lists[1][0].second;
 // Choose a fixed binary basis starting at the anchor. Minimize static local list size.
 array<int,6> basis{1};array<int,64> span{0,1};int N=2;
 for(int d=1;d<6;d++){
  U64 h=0;for(int i=0;i<N;i++)h|=U64(1)<<span[i];int best=0;
  for(int z=1;z<64;z++)if(!(h>>z&1)&&(!best||lists[z].size()<lists[best].size()))best=z;
  assert(best);basis[d]=best;for(int i=0;i<N;i++)span[N+i]=span[i]^best;N*=2;
 }
 array<int,64> pv{},qv{};pv[1]=p0;qv[1]=q0;used[sid[pack(1,p0,q0)]]=1;
 long long before=stats.pairs;
 auto dfs=[&](auto&&self,int d)->void{
  stats.nodes++;
  if(d==6){
   stats.pairs++;bool H=true;for(int z=0;z<64;z++)if(pv[smul[2][z]]!=smul[2][pv[z]]||qv[smul[2][z]]!=smul[2][qv[z]])H=false;
   if(!H)stats.nonH++;
   if(H){
    int P=0,Q=0;for(int j=0;j<D;j++){P|=pv[1<<(HBITS*j)]<<(6*j);Q|=qv[1<<(HBITS*j)]<<(6*j);}
    for(int z=0;z<64;z++){assert(action[P][z]==pv[z]&&action[Q][z]==qv[z]);}
    int L[4]={trans(A),trans(B),P,Q};bool commute=true,irr=false;
    for(int M:L){bool noEigen=true;for(int a=0;a<(1<<HBITS);a++){int S=0;for(int j=0;j<D;j++)S|=smul[a][1<<(HBITS*j)]<<(6*j);if(inv[M^S]<0)noEigen=false;}irr|=noEigen;
     for(int N:L)if(mul(M,N)!=mul(N,M))commute=false;
    }
    stats.common+=commute&&irr;
   }
   os<<A<<' '<<B<<' '<<H;for(int z:{1,2,4,8,16,32})os<<' '<<pv[z];for(int z:{1,2,4,8,16,32})os<<' '<<qv[z];os<<'\n';return;
  }
  int n=1<<d,b=basis[d];
  for(auto [p,q]:lists[b]){
   int ids[32],k=0;
   for(;k<n;k++){
    int z=span[k],w=z^b;int c=p^pv[z],f=q^qv[z];int j=sid[pack(w,c,f)];
    if(!j||used[j]>=wanted[j])break;
    used[j]++;ids[k]=j;pv[w]=c;qv[w]=f;
   }
   if(k==n)self(self,d+1);
   for(int i=0;i<k;i++)used[ids[i]]--;
  }
 };
 dfs(dfs,1);stats.compat+=(stats.pairs>before);
}
int main(int argc,char**argv){
 init();vector<U8> seenA(NM),seenB(NM);ofstream out(argc>1?argv[1]:"pairs.txt");int cls=0;int limit=argc>2?atoi(argv[2]):1000;
 for(int A=0;A<NM;A++)if(inv[A]>=0&&inv[A^I]>=0&&!seenA[A]){
  ++cls;if(cls>limit)break;vector<int> central;
  for(int S:gl){int SA=mul(S,A),AS=mul(A,S);if(SA==AS)central.push_back(S);seenA[mul(SA,inv[S])]=1;}
  fill(seenB.begin(),seenB.end(),0);Stats old=stats;
  // Mark the whole conjugacy-and-basis orbit of B at fixed A. This is
  // sufficient for completeness; extra duplicates across A are harmless.
  for(int B=0;B<NM;B++)if(!seenB[B]&&inv[B]>=0&&inv[B^I]>=0&&inv[B^A]>=0&&inv[B^A^I]>=0){
   int marked=0;
   for(int S:central){int D=mul(mul(S,B),inv[S]);for(int H:{0,I,A,I^A})if(!seenB[D^H]){seenB[D^H]=1;marked++;}}
   stats.raw+=marked;stats.reps++;compatible(A,B,out);
  }
  // Independent raw count per A confirms the orbit marking is exhaustive.
  long long raw=0;for(int B=0;B<NM;B++)if(inv[B]>=0&&inv[B^I]>=0&&inv[B^A]>=0&&inv[B^A^I]>=0){raw++;assert(seenB[B]);}
  assert(raw==stats.raw-old.raw);out.flush();
  fprintf(stderr,"class %d A=%d central=%zu raw=%lld reps=%lld partial=%lld compatible=%lld pairs=%lld\n",cls,A,central.size(),raw,stats.reps-old.reps,stats.partial-old.partial,stats.compat-old.compat,stats.pairs-old.pairs);
 }
 fprintf(stderr,"TOTAL classes=%d raw=%lld reps=%lld partial=%lld compatible=%lld pairs=%lld nodes=%lld nonH=%lld common=%lld\n",cls,stats.raw,stats.reps,stats.partial,stats.compat,stats.pairs,stats.nodes,stats.nonH,stats.common);
}
