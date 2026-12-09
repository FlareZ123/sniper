#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=unsigned __int128; using V=uint64_t;
int pc(U x){return __builtin_popcountll((V)x)+__builtin_popcountll((V)(x>>64));}
int pc64(V x){return __builtin_popcountll(x);}
std::vector<int>A,B,typ[5];std::array<U,56> N{};std::array<V,70> M{};std::vector<std::array<int,24>> perms;
std::array<int,256> ai{},bi{};
U full;V all;uint64_t nodes=0,leaves=0,under=0,closed=0,orbits=0;int target,cap;
void check(V a,U sh,int e){
  ++leaves; assert(e==5*target-pc(sh)); int b=70-pc(sh);if(target+b>25)return; ++under;
  V shadow=0;for(int j=0;j<70;++j)if(!(sh&(U(1)<<j)))shadow|=M[j];
  if((all^shadow)==a){++closed;std::cout<<"COUNTEREXAMPLE "<<target<<" "<<b<<" "<<std::hex<<a<<std::dec<<"\n";}
}
void dfs1(int i,int rem,V a,U sh,int e){
  ++nodes;if(e>cap||rem<0||rem>24-i)return;if(!rem){check(a,sh,e);return;}
  for(int j=i;j<=24-rem;++j){int k=typ[1][j];int delta=pc(sh&N[k]);if(e+delta<=cap)dfs1(j+1,rem-1,a|(V(1)<<k),sh|N[k],e+delta);}
}
bool canonical(unsigned mask){
  for(const auto&p:perms){unsigned x=mask,y=0;while(x){int i=__builtin_ctz(x);x&=x-1;y|=1u<<p[i];}if(y<mask)return false;}return true;
}
int main(){
 for(int x=0;x<256;++x){if(__builtin_popcount((unsigned)x)==3){ai[x]=A.size();A.push_back(x);}if(__builtin_popcount((unsigned)x)==4){bi[x]=B.size();B.push_back(x);}}
 assert(A.size()==56&&B.size()==70);full=(U(1)<<70)-1;all=(V(1)<<56)-1;
 for(int i=0;i<56;++i){typ[__builtin_popcount((unsigned)(A[i]&15))].push_back(i);for(int j=0;j<70;++j)if((A[i]&B[j])==A[i]){N[i]|=U(1)<<j;M[j]|=V(1)<<i;}}
 assert(typ[0].size()==4&&typ[1].size()==24&&typ[2].size()==24&&typ[3].size()==4);
 std::array<int,4> p={0,1,2,3};do{std::array<int,4> q={4,5,6,7};do{std::array<int,24> act{};for(int i=0;i<24;++i){int x=A[typ[2][i]],y=0;for(int v=0;v<8;++v)if(x&(1<<v))y|=1<<(v<4?p[v]:q[v-4]);auto it=std::find(typ[2].begin(),typ[2].end(),ai[y]);assert(it!=typ[2].end());act[i]=it-typ[2].begin();}perms.push_back(act);}while(std::next_permutation(q.begin(),q.end()));}while(std::next_permutation(p.begin(),p.end()));assert(perms.size()==576);
 V start=0;U init=0;for(int i:typ[3]){start|=V(1)<<i;init|=N[i];}assert(pc(init)==17);
 for(target=13;target<=14;++target){cap=4*target+25-70;nodes=leaves=under=closed=orbits=0;
  // all 24-bit masks of weight at most (cap-3)/2; each stabilizer orbit has a minimum.
  for(unsigned s=0;s<(1u<<24);++s){int k=__builtin_popcount(s);if(k>(cap-3)/2||!canonical(s))continue;++orbits;
   V a=start;U sh=init;for(int i=0;i<24;++i)if(s>>i&1){int v=typ[2][i];a|=V(1)<<v;sh|=N[v];}int e=5*(4+k)-pc(sh);if(e>cap)continue;
   for(int t=0;t<16;++t){V aa=a;U ss=sh;for(int i=0;i<4;++i)if(t>>i&1){int v=typ[0][i];aa|=V(1)<<v;ss|=N[v];}int ne=5*pc64(aa)-pc(ss);dfs1(0,target-pc64(aa),aa,ss,ne);}
  }
  std::cout<<"a="<<target<<" cap="<<cap<<" orbits="<<orbits<<" dfs_nodes="<<nodes<<" leaves="<<leaves<<" m<=25="<<under<<" closed="<<closed<<"\n";assert(closed==0);
 }

 // Exact witness masks; solver used only to discover them, not in this checker.
 const std::pair<int,V> witness[]={
  {26, 0x20a4129408002bULL},
  {27, 0x90828022162221ULL},
  {28, 0x2204995102c483ULL},
  {29, 0x0a0067b0008523ULL},
  {30, 0x88140011a6cc85ULL},
  {31, 0x00842e71a82245ULL},
  {32, 0x04004f714d82c9ULL},
  {33, 0x00004fb91e9229ULL},
  {34, 0x00004fb9be924dULL},
  {35, 0x000007b9eed347ULL},
  {36, 0x000007b94ed343ULL},
  {37, 0x00000fb91ec733ULL},
  {38, 0x000027b94ed249ULL},
  {39, 0x000027b94e9249ULL},
  {40, 0x000027b84e9249ULL},
  {41, 0x000017b82c8a25ULL},
  {42, 0x000007b00c8a01ULL},
  {43, 0x000027304c9249ULL},
  {44, 0x000007300c8841ULL},
  {45, 0x000007300c8801ULL},
  {46, 0x0005088a02875dULL},
  {47, 0x000007300c0001ULL},
  {48, 0x00000730280001ULL},
  {49, 0x00000730080001ULL},
  {50, 0xfffffffffc2be7ULL},
  {51, 0x00000720080001ULL},
  {52, 0x0300a000000041ULL},
  {53, 0x00000620080001ULL},
  {54, 0x10802000004001ULL},
  {55, 0x00090100000001ULL},
  {56, 0x00000620000001ULL},
  {57, 0x00000021000003ULL},
  {58, 0x00002008400001ULL},
  {59, 0x01000000000021ULL},
  {60, 0x00020000000021ULL},
  {61, 0x00002000001001ULL},
  {62, 0x00008000000001ULL},
  {63, 0x00000000100001ULL},
  {66, 0x00000000000001ULL},
  {70, 0x00000000000000ULL},
 };
 int count=0;
 for(auto [m,a]:witness){assert((a&~all)==0);U sh=0;for(int i=0;i<56;++i)if(a>>i&1)sh|=N[i];V bs=0;for(int j=0;j<70;++j)if(!(sh&(U(1)<<j)))bs|=M[j];assert((all^bs)==a);assert(pc64(a)+70-pc(sh)==m);++count;}
 assert(count==40);std::cout<<"40 explicit maximal antichain witnesses PASS (26..63,66,70)\n";
 // Kruskal-Katona lower-shadow calculation for complement 5-families.
 auto binom=[](int n,int k){if(k<0||k>n||n<0)return 0;int x=1;for(int j=1;j<=k;++j)x=x*(n-j+1)/j;return x;};
 for(int a=2;a<=56;++a){int r=a,t=8,shadow=0;for(int k=5;k>=1&&r;--k){while(binom(t,k)>r)--t;assert(t>=k);r-=binom(t,k);shadow+=binom(t,k-1);--t;}assert(r==0&&shadow-a>=7);}
 std::cout<<"55 exact Kruskal-Katona shadow inequalities PASS\n";
}
