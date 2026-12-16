#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <algorithm>
#include <chrono>
#include <cstdlib>
#include <numeric>
using U=__uint128_t;
struct Block {U mask;int a,b;};
std::vector<Block> blocks;
std::array<U,256> ball;
std::array<int,256> idx;

uint64_t nodes=0;std::vector<int> chosen;
int cnt(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){auto y=(uint64_t)x;return y?__builtin_ctzll(y):64+__builtin_ctzll((uint64_t)(x>>64));}
void prep(){int c=0;for(int x=0;x<256;x++)if(__builtin_popcount(x)%2)idx[x]=c++;
 assert(c==128);for(int x=0;x<256;x++)if(!(__builtin_popcount(x)%2))for(int j=0;j<8;j++)ball[x]|=U(1)<<idx[x^(1<<j)];
 for(int x=0;x<256;x++)if(!(__builtin_popcount(x)%2)){blocks.push_back({ball[x],x,-1});for(int y=x+1;y<256;y++)if(__builtin_popcount(x^y)==2)blocks.push_back({ball[x]|ball[y],x,y});}

 assert(blocks.size()==1920); for(auto b:blocks) assert(cnt(b.mask)==(b.b>=0?14:8));
}
bool dfs(U free,int rp,int rs,int slack,const std::vector<int>& opts){
 nodes++;
 assert(cnt(free)==14*rp+8*rs+slack);
 if(!rp&&!rs)return true;
 std::vector<int> avail;avail.reserve(opts.size());
 std::array<int,128> deg{};U cover=0;int np=0,ns=0;
 for(int i:opts){const auto& b=blocks[i];if((b.b>=0?!rp:!rs)||(b.mask&free)!=b.mask)continue;avail.push_back(i);cover|=b.mask;np+=b.b>=0;ns+=b.b<0;U m=b.mask;while(m){deg[first(m)]++;m&=m-1;}}
 if(np<rp||ns<rs)return false;
 U uncovered=free&~cover;int unc=cnt(uncovered);if(unc>slack)return false;free^=uncovered;slack-=unc;
 int best=-1,bd=9999;for(U m=free;m;m&=m-1){int i=first(m);if(deg[i]<bd){best=i;bd=deg[i];if(bd==1)break;}}
 assert(best>=0&&bd>0);U bit=U(1)<<best;
 for(int i:avail){auto& b=blocks[i];if(!(b.mask&bit))continue;chosen.push_back(i);if(dfs(free^b.mask,rp-(b.b>=0),rs-(b.b<0),slack,avail))return true;chosen.pop_back();}
 if(slack&&dfs(free^bit,rp,rs,slack-1,avail))return true;
 return false;
}
std::vector<int> available(U used){std::vector<int> opts;for(int i=0;i<(int)blocks.size();i++)if(!(blocks[i].mask&used))opts.push_back(i);return opts;}
void check_full(int m){
 int fixed=-1;for(int i=0;i<(int)blocks.size();i++)if(blocks[i].a==0&&blocks[i].b==3)fixed=i;assert(fixed>=0);
 U used=blocks[fixed].mask;auto opts=available(used);
 for(int p=std::max(1,4*m-64);p<=m/2;p++){
  int s=m-2*p,slack=128-14*p-8*s;assert(slack>=0&&s>=0);nodes=0;chosen={fixed};bool ok=dfs(~used,p-1,s,slack,opts);printf("full: m=%d p=%d s=%d slack=%d nodes=%llu ok=%d\n",m,p,s,slack,(unsigned long long)nodes,ok);assert(!ok);
 }
}
void check_defect(){
 int w=1;U lost=U(1)<<idx[w];std::vector<int> special;for(int j=0;j<8;j++)special.push_back(w^(1<<j));
 for(int t=1;t<=3;t++){
  U occ=lost;std::vector<int> fixed(special.begin(),special.begin()+t);for(int x:fixed)occ|=ball[x];
  std::vector<std::pair<int,U>> fix={{-1,occ}};
  if(t<=2)for(int x=0;x<256;x++)if(__builtin_popcount(x)%2==0&&!(ball[x]&lost)){
    int nbr=0;for(int y:fixed)nbr+=__builtin_popcount(x^y)==2;
    if(nbr==1)fix.push_back({x,occ|ball[x]});
  }
  uint64_t total=0;int cases=0;
  for(auto [ext,used]:fix){
   int fcnt=t+(ext>=0),rem=18-fcnt;
   U free=~used;auto opts=available(used);
   for(int p=0;p<=rem/2;p++){
    int s=rem-2*p,slack=cnt(free)-14*p-8*s;if(slack<0)continue;nodes=0;chosen.clear();bool ok=dfs(free,p,s,slack,opts);assert(!ok);total+=nodes;cases++;
   }
  }
  printf("defect: t=%d fixed_options=%zu cases=%d nodes=%llu no packing\n",t,fix.size(),cases,(unsigned long long)total);
  assert(cases==(t==1?43:t==2?62:2));
 }
}
void check_harper(){
 std::vector<int> order(128);std::iota(order.begin(),order.end(),0);
 std::sort(order.begin(),order.end(),[](int a,int b){int wa=__builtin_popcount(a),wb=__builtin_popcount(b);return wa!=wb?wa<wb:a>b;});
 U hood=0;int min5=128,min10=128;for(int m=1;m<=55;m++){int x=order[m-1];hood|=U(1)<<x;for(int j=0;j<7;j++)hood|=U(1)<<(x^(1<<j));int diff=cnt(hood)-m;if(m>=5)min5=std::min(min5,diff);if(m>=10)min10=std::min(min10,diff);}
 printf("Harper: min boundary m=5..55 is %d; m=10..55 is %d\n",min5,min10);assert(min5==21&&min10==28);
}
void check_lower(){
 std::array<bool,256> code{};int c=0;for(int x=0;x<256;x++)if(!(__builtin_popcount(x)%2)){int syndrome=0;for(int j=0;j<8;j++)if((x>>j)&1)syndrome^=j;if(!syndrome){code[x]=true;c++;}}
 assert(c==16);std::array<int,256> indeg{};for(int x=0;x<256;x++)if(!(__builtin_popcount(x)%2))for(int j=0;j<8;j++){int y=x^(1<<j);indeg[code[x]?x:y]++;}
 int high=0;for(int x=0;x<256;x++){assert(indeg[x]==(__builtin_popcount(x)%2?7:code[x]?8:0));high+=indeg[x]>=7;}assert(high==144);printf("lower: %d high vertices by explicit code orientation\n",high);
}
int main(){prep();check_harper();check_full(18);check_full(17);check_defect();check_lower();puts("All exact checks PASS.");}
