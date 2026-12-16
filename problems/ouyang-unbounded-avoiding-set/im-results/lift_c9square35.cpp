#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using U=__uint128_t;
using D=uint64_t;
U onebit(int x){return U(1)<<x;}
int low(U x){return uint64_t(x)?__builtin_ctzll(uint64_t(x)):64+__builtin_ctzll(uint64_t(x>>64));}
int pop(U x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
int add(int x,int y){return (x%9+y%9)%9+9*((x/9+y/9)%9);}
int sub(int x,int y){return (x%9-y%9+9)%9+9*((x/9-y/9+9)%9);}
const vector<int> targets={0,3,26,72,73};
const U all=(onebit(81)-1);
U nb[2][81],pointmask[27],part[27][64][2];
bool local_ok[64];
vector<int> neighbors[27];
D compatible[27][27][64];
long long nodes,cap=1000000;bool aborted;U witness[2];
bool legal(U a,U v){
 for(U m=a;m;m&=m-1)if(pop(nb[0][low(m)]&v)>1)return false;
 for(U m=v;m;m&=m-1)if(pop(nb[1][low(m)]&a)>1)return false;
 return true;
}
struct State{D domain[27];};
bool propagate(State& z){
 for(;;){
  bool changed=false;
  for(int q=0;q<27;++q)for(int r:neighbors[q]){
   D keep=0;
   for(D m=z.domain[q];m;m&=m-1){int c=__builtin_ctzll(m);if(compatible[q][r][c]&z.domain[r])keep|=D(1)<<c;}
   if(!keep)return false;
   if(keep!=z.domain[q]){z.domain[q]=keep;changed=true;}
  }
  U yes[2]={0,0},no[2]={0,0};
  for(int q=0;q<27;++q)for(int side=0;side<2;++side){
   U intersection=pointmask[q],united=0;
   for(D m=z.domain[q];m;m&=m-1){int c=__builtin_ctzll(m);intersection&=part[q][c][side];united|=part[q][c][side];}
   yes[side]|=intersection;no[side]|=pointmask[q]&~united;
  }
  for(;;){
   U old0=no[0],old1=no[1];
   for(int side=0;side<2;++side){
    for(U m=all&~no[side];m;m&=m-1){
     int x=low(m);U adjacent=nb[side][x]&yes[side^1];
     if(pop(adjacent)>1)no[side]|=onebit(x);
     else if(adjacent&&(yes[side]&onebit(x)))no[side^1]|=nb[side][x]&~adjacent;
    }
   }
   if((yes[0]&no[0])||(yes[1]&no[1]))return false;
   if(old0==no[0]&&old1==no[1])break;
  }
  for(int q=0;q<27;++q){
   D keep=0;
   for(D m=z.domain[q];m;m&=m-1){
    int c=__builtin_ctzll(m);bool good=true;
    for(int side=0;side<2;++side)
     if((part[q][c][side]&no[side])||((yes[side]&pointmask[q])&~part[q][c][side]))good=false;
    if(good)keep|=D(1)<<c;
   }
   if(!keep)return false;
   if(keep!=z.domain[q]){z.domain[q]=keep;changed=true;}
  }
  if(!changed)return true;
 }
}
bool dfs(State z){
 if(++nodes>cap){aborted=true;return false;}
 if(!propagate(z))return false;
 int branch=-1,size=65;
 for(int q=0;q<27;++q){int k=__builtin_popcountll(z.domain[q]);if(k>1&&k<size){size=k;branch=q;}}
 if(branch<0){
  U a=0,v=0;
  for(int q=0;q<27;++q){int c=__builtin_ctzll(z.domain[q]);a|=part[q][c][0];v|=part[q][c][1];}
  assert(pop(a)+pop(v)==82);
  if(!legal(a,v))return false;
  witness[0]=a;witness[1]=v;return true;
 }
 for(D m=z.domain[branch];m;m&=m-1){State next=z;next.domain[branch]=D(1)<<__builtin_ctzll(m);if(dfs(next))return true;if(aborted)return false;}
 return false;
}
int main(int argc,char**argv){
 if(argc<2)return 2;
 if(argc>2)cap=atoll(argv[2]);
 for(int x=0;x<81;++x)for(int s:targets){nb[0][x]|=onebit(sub(x,s));nb[1][x]|=onebit(add(x,s));}
 for(int q=0;q<27;++q){
  for(int h=0;h<3;++h)pointmask[q]|=onebit(q%3+3*h+9*(q/3));
  for(int c=0;c<64;++c)for(int side=0;side<2;++side)for(int h=0;h<3;++h)
   if((c>>(3*side+h))&1)part[q][c][side]|=onebit(q%3+3*h+9*(q/3));
 }
 for(int c=0;c<64;++c)local_ok[c]=legal(part[0][c][0],part[0][c][1]);
 for(int q=0;q<27;++q)for(int r=0;r<27;++r)if(q!=r){
  bool adjacent=false;
  for(U m=pointmask[q];m;m&=m-1)if((nb[0][low(m)]|nb[1][low(m)])&pointmask[r])adjacent=true;
  if(!adjacent)continue;
  neighbors[q].push_back(r);
  for(int c=0;c<64;++c)if(local_ok[c])for(int d=0;d<64;++d)if(local_ok[d])
   if(legal(part[q][c][0]|part[r][d][0],part[q][c][1]|part[r][d][1]))compatible[q][r][c]|=D(1)<<d;
 }
 ifstream input(argv[1]);if(!input)return 2;
 uint64_t a,v;int cases=0;long long totalnodes=0;
 while(input>>a>>v){
  ++cases;State z{};
  for(int q=0;q<27;++q)for(int c=0;c<64;++c)if(local_ok[c]){
   int left=__builtin_popcount(c&7),right=__builtin_popcount((c>>3)&7);
   bool I=left==3||(left==2&&right>=1),J=right==3||(right==2&&left>=1);
   if(left+right>=2&&I==bool((a>>q)&1)&&J==bool((v>>q)&1))z.domain[q]|=D(1)<<c;
  }
  // The chosen quotient zero edge makes fiber0 double-selected. Its three
  // internal matching states are transitive under translation by K=<3>.
  assert((a&1)&&(v&1)&&(z.domain[0]&(D(1)<<29)));
  z.domain[0]=D(1)<<29;
  nodes=0;aborted=false;bool yes=dfs(z);totalnodes+=nodes;
  cout<<"case="<<cases<<" result="<<(yes?"SAT":aborted?"UNKNOWN":"UNSAT")<<" nodes="<<nodes<<"\n";
  if(yes){for(int side=0;side<2;++side){for(U m=witness[side];m;m&=m-1)cout<<low(m)<<",";cout<<"\n";}return 1;}
  if(aborted)return 3;
 }
 cout<<"ALL UNSAT cases="<<cases<<" total_nodes="<<totalnodes<<"\n";
 return 0;
}
