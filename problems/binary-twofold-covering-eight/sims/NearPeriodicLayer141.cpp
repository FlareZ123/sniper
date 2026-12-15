#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <stdexcept>
using U=uint64_t;
constexpr std::array<unsigned,7> gs={1,2,4,8,16,32,63};
std::array<U,64> nb{};
struct Counts { U all=0, weight=0, defect=0, required=0, possible=0, trial=0, found=0; } c;
// Mode 0: ordinary 15-point layer, opposite layer has at most one unit defect.
// Mode 1: defective 15-point layer, defect at zero, opposite layer ordinary.
// Mode 2: defective 14-point layer, defect at zero, five unit positive excesses.
void completion(int mode,U small,U other){
  ++c.trial; unsigned defects=0;
  for(unsigned v=0;v<64;v++)if(!(small>>v&1)){
    int a=std::popcount(other&nb[v]);
    if(a<2 && (a==0 || mode!=0 || ++defects>1))return;
  }
  ++c.found;
  std::cout<<"WITNESS mode="<<mode<<" small="<<small<<" other="<<other<<" defects="<<defects<<"\n";
}
void extend(int mode,U small,U other,U avail,int left){
  if(!left){completion(mode,small,other);return;}
  while(std::popcount(avail)>=left){U b=avail&(-avail);avail^=b;extend(mode,small,other|b,avail,left-1);}
}
void check(int mode,U O,U small){
  ++c.all;
  if(std::popcount(small)!=(mode==2?14:15))return;
  ++c.weight;
  if(mode && std::popcount(small&nb[0])!=1)return;
  ++c.defect;
  U forced=0;
  if(mode==2){
    for(unsigned v=0;v<64;v++){
      int target=v==0?1:2+int((O>>v)&1);
      int d=target-std::popcount(small&nb[v]);
      if(d!=0&&d!=2)return;
      if(d==2)forced|=U(1)<<v;
    }
    if((forced&1)||std::popcount(forced)!=17)throw std::runtime_error("unexpected forced size");
    ++c.required;++c.possible;completion(mode,small,forced);return;
  }
  for(unsigned v=unsigned(mode);v<64;v++)if(std::popcount(small&nb[v])<2)forced|=U(1)<<v;
  int need=std::popcount(forced);if(need>16)return;
  ++c.required;
  if(need<12-mode)throw std::runtime_error("unexpected forced count");
  for(unsigned v=0;v<64;v++)if(!(small>>v&1)&&std::popcount(forced&nb[v])+16-need<(mode?2:1))return;
  ++c.possible;
  extend(mode,small,forced,~(forced|(mode?U(1):U(0))),16-need);
}
void enumerate(int mode,U avail,int left,U O,U small){
  if(!left){check(mode,O,small);return;}
  while(std::popcount(avail)>=left){U b=avail&(-avail);avail^=b;enumerate(mode,avail,left-1,O|b,small^nb[std::countr_zero(b)]);}
}
void run(int mode,int r,unsigned a){
  c={};
  U seed=1|(mode==2?U(0):(U(1)<<a));
  enumerate(mode,~seed,r-std::popcount(seed),seed,nb[0]^(mode==2?U(0):nb[a]));
  U expect=mode==2?7028847:(r==5?37820:491796152);
  std::cout<<"mode="<<mode<<" r="<<r<<" a="<<a<<" all="<<c.all<<" weight="<<c.weight<<" defect="<<c.defect<<" required="<<c.required<<" possible="<<c.possible<<" trial="<<c.trial<<" found="<<c.found<<"\n";
  if(c.all!=expect||c.found)throw std::runtime_error("census incomplete or witness found");
}
int main(){
  for(unsigned v=0;v<64;v++)for(unsigned g:gs)nb[v]|=U(1)<<(v^g);
  for(unsigned v=0;v<64;v++){
    U back=0;for(unsigned g:gs)back^=nb[v^g];
    if(back!=(U(1)<<v))throw std::runtime_error("adjacency parity identity failed");
    for(unsigned w=0;w<64;w++)if(w!=v&&std::popcount(nb[v]&nb[w])%2)throw std::runtime_error("odd pair overlap");
  }
  for(int mode=0;mode<=1;mode++)for(int r:{5,9})for(unsigned a:{1u,3u,7u})run(mode,r,a);
  run(2,6,0);
  std::cout<<"ALL 13 SUPPORT BRANCHES EXCLUDED\n";
}
