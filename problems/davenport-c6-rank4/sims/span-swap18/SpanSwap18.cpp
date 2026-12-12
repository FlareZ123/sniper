// Exact hereditary prefix obstruction. No suffix reachability, line-capacity
// or total-sum heuristic: every proper prefix of a 13-pair sequence is tested.
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cstdint>
#include <cassert>
using namespace std;
using Mask=array<uint32_t,25>;
const uint32_t ALL=(1u<<25)-1;
int A[625][625],neg[625],outer[625][25],kshift[625],lshift[625];
uint32_t lom[5],him[5];
int add(int a,int b){int x=0,m=1;for(int i=0;i<4;i++){x+=((a%5+b%5)%5)*m;a/=5;b/=5;m*=5;}return x;}
void prep(){
 for(int a=0;a<625;a++)for(int b=0;b<625;b++)A[a][b]=add(a,b);
 for(int a=0;a<625;a++){
  neg[a]=A[A[a][a]][A[a][a]];assert(A[a][neg[a]]==0);
  for(int i=0;i<25;i++)outer[a][i]=A[a-a%25][i*25]/25;
  kshift[a]=5*((a/5)%5);lshift[a]=a%5;
 }
 for(int l=0;l<5;l++){for(int i=0;i<25;i++)if(i%5<5-l)lom[l]|=1u<<i;him[l]=ALL^lom[l];}
}
void setbit(Mask &b,int a){b[a/25]|=1u<<(a%25);}
bool bit(const Mask &b,int a){return (b[a/25]>>(a%25))&1u;}
Mask unir(const Mask&b,const Mask&c){Mask r;for(int i=0;i<25;i++)r[i]=b[i]|c[i];return r;}
Mask shifted(const Mask&b,int a){Mask r{};int k=kshift[a],l=lshift[a];for(int i=0;i<25;i++){
 uint32_t v=b[i];if(l)v=((v&lom[l])<<l)|((v&him[l])>>(5-l));
 if(k)v=((v<<k)&ALL)|(v>>(25-k));r[outer[a][i]]=v;
}return r;}
void checkShift(){for(int a=0;a<625;a++)for(int b=0;b<625;b++){
 Mask x{},y{};setbit(x,b);setbit(y,A[a][b]);assert(shifted(x,a)==y);
}}
struct Case{
 int j,S;vector<int> F,D,forced;Mask r0{};array<uint64_t,13> counts{};
 uint64_t safe(const Mask& R,uint64_t choices)const{
  uint64_t x=choices;while(x){int i=__builtin_ctzll(x);x&=x-1;if(bit(R,D[i]))choices&=~(1ull<<i);}return choices;
 }
 void dfs(const Mask &R,int depth,uint64_t live){
  counts[depth]++;if(depth==12)return;
  while(live){int i=__builtin_ctzll(live);live&=live-1;int a=D[i];
   assert(!bit(R,a));Mask nr=unir(R,shifted(R,neg[a]));
   dfs(nr,depth+1,safe(nr,live|(1ull<<i)));
  }
 }
 void run(){
  assert(D.size()<64&&is_sorted(D.begin(),D.end()));
  setbit(r0,0);setbit(r0,S);for(int f:F)setbit(r0,f);
  for(int a:forced){
   assert(binary_search(D.begin(),D.end(),a));if(bit(r0,a))continue;
   Mask R=unir(r0,shifted(r0,neg[a]));
   dfs(R,1,safe(R,(1ull<<D.size())-1));
  }
  cout<<"case "<<j<<" domain "<<D.size()<<" counts";for(auto c:counts)cout<<" "<<c;cout<<endl;
  assert(counts[12]==0);
 }
};
int main(){prep();checkShift();ifstream f("span_swap_domains.txt");assert(f);int j,S,n,x,cc=0;while(f>>j>>S){
 Case c;c.j=j;c.S=S;f>>n;while(n--){f>>x;c.F.push_back(x);}
 f>>n;while(n--){f>>x;c.D.push_back(x);}f>>n;while(n--){f>>x;c.forced.push_back(x);}
 c.run();cc++;
}assert(cc==6);}
