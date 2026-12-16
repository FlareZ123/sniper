// Residual d=6: arbitrary maximal singleton children over a pure-equivalence base.
// Exhaustive exact local inequalities for the unified product-weighted coupling.
// All scores are multiplied by 12. Nontrivial base-block elements have weight
// 2/3; singleton roots and children have weight 1; the child bonus is 1/2.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using W=__uint128_t;
int pc(int x){return __builtin_popcount((unsigned)x);}
int sb(W x){assert(x);uint64_t lo=x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll(uint64_t(x>>64));}
W bit(int x){return W(1)<<x;}

// A rigorous lower bound on the score of every allowed intersection-closed
// family containing M. M need not itself be closed: this is a relaxation.
struct Minimum{
 int co[128]{};vector<int> neg;int best;uint64_t nodes=0;
 void go(size_t i,W F,int score,int rem){
  ++nodes;if(score+rem>=best)return;
  if(i==neg.size()){assert(rem==0);best=score;return;}
  int x=neg[i],c=co[x];
  if(F&bit(x)){go(i+1,F,score,rem);return;}
  W add=bit(x);for(W m=F;m;m&=m-1)add|=bit(x&sb(m));add&=~F;
  int change=0,del=0;for(W m=add;m;m&=m-1){int y=sb(m);change+=co[y];if(co[y]<0)del+=co[y];}
  go(i+1,F|add,score+change,rem-del);go(i+1,F,score,rem-c);
 }
 int solve(W M,W allowed){
  assert((M&~allowed)==0);int score=0,rem=0;
  for(W m=M;m;m&=m-1)score+=co[sb(m)];
  for(W m=allowed&~M;m;m&=m-1)if(co[sb(m)]<0)neg.push_back(sb(m));
  reverse(neg.begin(),neg.end());for(int x:neg)rem+=co[x];
  best=score;go(0,M,score,rem);return best;
 }
};
struct RootBlock{int global,mask;};
struct Type{int visible;bool active;};
int nr,t,N,mode;
constexpr int scale=12,bonus=6;
vector<RootBlock> blocks;vector<Type> types,child;
uint64_t nodes=0,states=0,fails=0;int mn=1000000,printed=0;
int wt[128];

void examine(){
 W M=1,A=0;int all=(1<<N)-1,cp=((1<<t)-1)<<nr;
 for(auto b:blocks)if(pc(b.mask)==b.global)M|=bit(b.mask);
 for(int i=0;i<t;i++)if(child[i].active)M|=bit(child[i].visible|(1<<(nr+i)));
 // The complete-block and prerequisite implications are necessary for every
 // member of the actual section on the local union of at most seven labels.
 for(int x=0;x<(1<<N);x++){
  bool ok=true;
  for(auto b:blocks)if((x&b.mask)&&(pc(b.mask)!=b.global||(x&b.mask)!=b.mask))ok=false;
  for(int i=0;i<t;i++)if((x>>(nr+i)&1)&&(!child[i].active||(x&child[i].visible)!=child[i].visible))ok=false;
  if(ok)A|=bit(x);
 }
 int w[7];for(auto b:blocks)for(int j=0;j<nr;j++)if(b.mask>>j&1)w[j]=b.global==1?scale:8;
 for(int j=nr;j<N;j++)w[j]=scale;
 wt[0]=0;for(int x=1;x<(1<<N);x++)wt[x]=wt[x&(x-1)]+w[__builtin_ctz((unsigned)x)];
 auto phi=[&](int i,int mask,int x){int k=mask&~child[i].visible;return wt[k]-2*wt[k&x];};
 auto score=[&](int i,int mask,int x){return phi(i,mask,x)+bonus*(pc(mask&cp)-2*pc(x&mask&cp));};
 auto report=[&](int z,int i){states++;if(z<0){fails++;if(printed++<8){cout<<"FAIL t="<<t<<" mode="<<mode<<" u="<<i<<" z="<<z<<" blocks=";for(auto b:blocks)cout<<b.global<<":"<<b.mask<<",";cout<<" child=";for(auto p:child)cout<<p.visible<<":"<<p.active<<",";cout<<endl;}}mn=min(mn,z);};
 // Mode 0: a repeated child monomial, with six labels total.
 if(mode==0){for(int i=0;i<t;i++){Minimum v;for(W q=A;q;q&=q-1){int x=sb(q);v.co[x]=score(i,all,x);}int z=v.solve(M,A);nodes+=v.nodes;report(z,i);}}
 // Mode 1: the sum of omitted-child directions on all t six-sections.
 else if(mode==1){Minimum v;for(W q=A;q;q&=q-1){int x=sb(q);for(int i=0;i<t;i++)if(!(x>>(nr+i)&1))v.co[x]+=score(i,all^(1<<(nr+i)),x);}int z=v.solve(M,A);nodes+=v.nodes;report(z,-1);}
 // Mode 2: three times mode 1 plus (7-t) times the child sum on the
 // six-section obtained by omitting a distinguished base point u.
 else if(mode==2){for(int u=0;u<nr;u++){Minimum v;for(W q=A;q;q&=q-1){int x=sb(q);for(int i=0;i<t;i++)if(!(x>>(nr+i)&1))v.co[x]+=3*score(i,all^(1<<(nr+i)),x);if(!(x>>u&1))v.co[x]+=(7-t)*scale*(t-2*pc(x&cp));}int z=v.solve(M,A);nodes+=v.nodes;report(z,u);}}
 // Mode 3: root-only excluded-prerequisite score plus twice the normalized
 // child trace deficit for a nested five-subset of the six base points.
 else if(mode==3){assert(t==1);for(int u=0;u<nr;u++){Minimum v;for(W q=A;q;q&=q-1){int x=sb(q);if(!(x>>nr&1))v.co[x]+=phi(0,all^(1<<nr),x);if(!(x>>u&1))v.co[x]+=2*scale*(1-2*(x>>nr&1));}int z=v.solve(M,A);nodes+=v.nodes;report(z,u);}}
 else assert(false);
}
void childgen(int i,int low){if(i==t){examine();return;}for(int k=low;k<(int)types.size();k++){child.push_back(types[k]);childgen(i+1,k);child.pop_back();}}
void rootdone(){
 // An incomplete prerequisite of size at most two has zero or one visible
 // element, which is a singleton or the sole visible member of a twin pair.
 types={{0,false}};
 for(auto b:blocks)if(b.global==1||(b.global==2&&pc(b.mask)==1))types.push_back({b.mask,false});
 for(int R=1;R<(1<<nr);R++)if(pc(R)<=2){bool ok=true;for(auto b:blocks)if((R&b.mask)&&(pc(b.mask)!=b.global||(R&b.mask)!=b.mask))ok=false;if(ok)types.push_back({R,true});}
 childgen(0,0);
}
// All multisets of (global block size, local visible size), up to relabeling.
void rootgen(int left,int index,int pos){if(!left){rootdone();return;}for(int b=1;b<=4;b++)for(int k=1;k<=min(b,left);k++){int ix=4*b+k;if(ix<index)continue;blocks.push_back({b,((1<<k)-1)<<pos});rootgen(left-k,ix,pos+k);blocks.pop_back();}}
int main(){
 const array<uint64_t,6> expected0={680,1748,1947,904,145,6};
 const array<uint64_t,6> expected1={2559,2713,1552,394,37,1};
 const array<uint64_t,5> expected2={12795,10852,4656,788,37};
 uint64_t totalStates=0,totalNodes=0;
 for(mode=0;mode<4;mode++){
  int lo=mode==0||mode==3?1:2,hi=mode==1?7:mode==3?1:6;
  for(t=lo;t<=hi;t++){
   N=mode==0?6:7;nr=N-t;states=fails=nodes=0;mn=1000000;printed=0;
   rootgen(nr,0,0);
   uint64_t expected=mode==0?expected0[t-1]:mode==1?expected1[t-2]:mode==2?expected2[t-2]:9282;
   cout<<"mode="<<mode<<" t="<<t<<" states="<<states<<" nodes="<<nodes<<" min="<<mn<<" fails="<<fails<<endl;
   assert(states==expected&&fails==0&&mn>=0);totalStates+=states;totalNodes+=nodes;
  }
 }
 cout<<"PASS states="<<totalStates<<" nodes="<<totalNodes<<endl;
}
