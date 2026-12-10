// Complete residual d=6 multiplicative Frankl certificate (Agent59).
// Exact local inequalities on six/seven points; fixed rational direction,
// all coefficients scaled by 120. No optimization solver is needed for replay.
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

// A rigorous lower bound over all allowed closed families containing M.
// The mandatory family M need not itself be closed (safe relaxation).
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
struct Child{int visible;bool active,inter;};
int nr,t,N,mode;
constexpr int scale=120;
// Rows: direction p is intermediate I or maximal M. Columns: scored child i
// is I or M, then whether their base prerequisites overlap or are disjoint.
constexpr int other[2][2][2]={{{138,180},{180,195}},{{138,165},{180,180}}};
vector<RootBlock> blocks;vector<Child> child;
uint64_t nodes=0,states=0,fails=0;int mn=1000000,printed=0;

void examine(){
 W M=1,A=0;int all=(1<<N)-1,cp=((1<<t)-1)<<nr;
 for(auto b:blocks)if(pc(b.mask)==b.global)M|=bit(b.mask);
 for(int i=0;i<t;i++)if(child[i].active)M|=bit(child[i].visible|(1<<(nr+i)));
 for(int x=0;x<(1<<N);x++){
  bool ok=true;
  for(auto b:blocks)if((x&b.mask)&&(pc(b.mask)!=b.global||(x&b.mask)!=b.mask))ok=false;
  for(int i=0;i<t;i++)if((x>>(nr+i)&1)&&(!child[i].active||(x&child[i].visible)!=child[i].visible))ok=false;
  if(ok)A|=bit(x);
 }
 int basew[7]{};for(auto b:blocks)for(int j=0;j<nr;j++)if(b.mask>>j&1)basew[j]=b.global==1?120:80;
 // A coefficient can depend on the full base-prerequisite intersection.
 // If both cores are incomplete and no overlap is visible, use the smaller
 // (overlap) coefficient. The scored child is inactive, hence its h>=0.
 int coeff[7][7]{};
 for(int p=0;p<t;p++){
  for(int j=0;j<nr;j++)if(!(child[p].visible>>j&1))coeff[p][j]=basew[j];
  for(int j=0;j<t;j++){
   int w;
   if(p==j)w=180;
   else if(child[p].visible>>(nr+j)&1){assert(!child[p].inter);w=60;}
   else if(child[p].inter&&(child[j].visible>>(nr+p)&1)){assert(!child[j].inter);w=315;}
   else{bool overlap=(child[p].visible&child[j].visible&((1<<nr)-1))!=0||(!child[p].active&&!child[j].active);int a=child[p].inter?0:1,b=child[j].inter?0:1;w=other[a][b][overlap?0:1];}
   coeff[p][nr+j]=w;
  }
 }
 auto dir=[&](int p,int mask,int x){int z=0;for(int j=0;j<N;j++)if(mask>>j&1)z+=coeff[p][j]*(1-2*(x>>j&1));return z;};
 auto run=[&](int u){Minimum v;
  for(W q=A;q;q&=q-1){int x=sb(q),z=0;
   // I: repeated child. II: squarefree child group. III: nested correction.
   if(mode==0)z=dir(u,all,x);
   else if(mode==1||mode==2){for(int i=0;i<t;i++)if(!(x>>(nr+i)&1))z+=(mode==2?3:1)*dir(i,all^(1<<(nr+i)),x);if(mode==2&&!(x>>u&1))z+=(7-t)*scale*(t-2*pc(x&cp));}
   // IV: base-only direction plus twice the normalized one-child trace.
   else if(mode==3){assert(t==1);if(!(x>>nr&1))z+=dir(0,all^(1<<nr),x);if(!(x>>u&1))z+=2*scale*(1-2*(x>>nr&1));}
   else assert(false);
   v.co[x]=z;
  }
  int z=v.solve(M,A);nodes+=v.nodes;states++;mn=min(mn,z);
  if(z<0){fails++;if(printed++<8){cout<<"FAIL mode="<<mode<<" t="<<t<<" u="<<u<<" z="<<z<<" blocks=";for(auto b:blocks)cout<<b.global<<":"<<b.mask<<",";cout<<" child=";for(auto c:child)cout<<c.visible<<":"<<c.active<<":"<<c.inter<<",";cout<<endl;}}
 };
 if(mode==0)for(int i=0;i<t;i++)run(i);else if(mode==1)run(-1);else for(int u=0;u<nr;u++)run(u);
}

// Disjoint visible child modules: generic singleton (0), intermediate with
// at least one visible chain descendant (1), full strict twin pair (2), and
// intermediate without visible chain descendants (3). A module's root mask
// R is zero for an absent singleton parent. Generic children may instead
// have a complete pure-base prerequisite ideal of size one or two.
struct Module{int kind,size,R;bool active;};
vector<Module> mods,chosen;
void modulegen(int left,int low){
 if(!left){
  int pos=nr;
  for(auto m:chosen){
   if(m.kind==0||m.kind==3)child.push_back({m.R,m.active,m.kind==3});
   else if(m.kind==1){child.push_back({m.R,m.active,true});for(int k=1;k<m.size;k++)child.push_back({m.R|(1<<pos),m.active,false});}
   else{assert(m.kind==2&&m.size==2);child.push_back({m.R|(1<<(pos+1)),m.active,false});child.push_back({m.R|(1<<pos),m.active,false});}
   pos+=m.size;
  }
  assert(pos==N&&(int)child.size()==t);examine();child.clear();return;
 }
 for(int k=low;k<(int)mods.size();k++){auto m=mods[k];if(m.size>left)continue;chosen.push_back(m);modulegen(left-m.size,k);chosen.pop_back();}
}
void rootdone(){
 mods={{0,1,0,false}};vector<int> roots={0};
 // Incomplete generic prerequisites have zero or one visible base point.
 for(auto b:blocks){if(b.global==1){mods.push_back({0,1,b.mask,false});roots.push_back(b.mask);}else if(b.global==2&&pc(b.mask)==1)mods.push_back({0,1,b.mask,false});}
 // Complete generic prerequisites are unions of complete pure-base blocks.
 for(int R=1;R<(1<<nr);R++)if(pc(R)<=2){bool ok=true;for(auto b:blocks)if((R&b.mask)&&(pc(b.mask)!=b.global||(R&b.mask)!=b.mask))ok=false;if(ok)mods.push_back({0,1,R,true});}
 for(int R:roots){mods.push_back({3,1,R,R!=0});for(int k=2;k<=t;k++)mods.push_back({1,k,R,R!=0});if(t>=2)mods.push_back({2,2,R,R!=0});}
 modulegen(t,0);
}
// All multisets of (global pure-block size, local visible size).
void rootgen(int left,int index,int pos){if(!left){rootdone();return;}for(int b=1;b<=4;b++)for(int k=1;k<=min(b,left);k++){int ix=4*b+k;if(ix<index)continue;blocks.push_back({b,((1<<k)-1)<<pos});rootgen(left-k,ix,pos+k);blocks.pop_back();}}
int main(){
 const array<uint64_t,6> expected0={982,3940,7170,6416,2420,282};
 const array<uint64_t,6> expected1={5393,8720,8563,4432,1026,73};
 const array<uint64_t,5> expected2={26965,34880,25689,8864,1026};
 for(int a=0;a<2;a++)for(int b=0;b<2;b++)assert(other[a][b][0]<=other[a][b][1]);
 uint64_t totalStates=0,totalNodes=0;
 for(mode=0;mode<4;mode++){
  int lo=mode==0||mode==3?1:2,hi=mode==1?7:mode==3?1:6;
  for(t=lo;t<=hi;t++){
   N=mode==0?6:7;nr=N-t;states=fails=nodes=0;mn=1000000;printed=0;
   rootgen(nr,0,0);
   uint64_t expected=mode==0?expected0[t-1]:mode==1?expected1[t-2]:mode==2?expected2[t-2]:13128;
   cout<<"mode="<<mode<<" t="<<t<<" states="<<states<<" nodes="<<nodes<<" min="<<mn<<" fails="<<fails<<endl;
   assert(states==expected&&fails==0&&mn>=0);totalStates+=states;totalNodes+=nodes;
  }
 }
 cout<<"PASS states="<<totalStates<<" nodes="<<totalNodes<<endl;
}
