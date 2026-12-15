#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using U=uint64_t;
constexpr std::array<unsigned,7> gs={1,2,4,8,16,32,63};
std::array<U,64> nb{};
struct Counts { U all=0,weight=0,low=0,extend=0,near=0; } c;
constexpr unsigned maxd=2;
void completion(U f,U g,U D0){
 ++c.extend;U D1=0;
 for(unsigned v=0;v<64;v++)if(!(f>>v&1)){
  unsigned a=std::popcount(g&nb[v]);if(!a)return;if(a==1){D1|=U(1)<<v;if(std::popcount(D1)>int(maxd))return;}
 }
 ++c.near;
 std::cout<<"WITNESS f="<<f<<" g="<<g<<" D0="<<D0<<" D1="<<D1<<std::endl;
 throw std::runtime_error("near-cover found");
}
void extend(U f,U g,U avail,int left,U D0){
 if(!left){completion(f,g,D0);return;}
 while(std::popcount(avail)>=left){U b=avail&(-avail);avail^=b;extend(f,g|b,avail,left-1,D0);}
}
void chooseDef(U f,U R,U low1,U D0,unsigned maxleft,int other){
  U forced=R^D0;int left=other-std::popcount(forced);
  if(left>=0){
   bool ok=true;for(unsigned v=0;v<64;v++)if(!(f>>v&1)&&std::popcount(forced&nb[v])+left<1){ok=false;break;}
   if(ok)extend(f,forced,~R,left,D0);
  }
  if(!maxleft)return;
  while(low1){U b=low1&-low1;low1^=b;chooseDef(f,R,low1,D0|b,maxleft-1,other);}
}
void check(int m,U f){
 ++c.all;if(std::popcount(f)!=m)return;++c.weight;
 U R=0,low1=0;
 for(unsigned v=0;v<64;v++){int a=std::popcount(f&nb[v]);if(a<2)R|=U(1)<<v;if(a==1)low1|=U(1)<<v;}
 int other=30-m; if(std::popcount(R)>other+int(maxd))return;++c.low;
 chooseDef(f,R,low1,0,maxd,other);
}
void enumerate(int m,U avail,int left,U f){
 if(!left){check(m,f);return;}
 while(std::popcount(avail)>=left){U b=avail&(-avail);avail^=b;enumerate(m,avail,left-1,f^nb[std::countr_zero(b)]);}
}
int main(){
 for(unsigned v=0;v<64;v++)for(unsigned g:gs)nb[v]|=U(1)<<(v^g);
 for(int m:{14,15})for(int r:(m==14?std::vector<int>{6}:std::vector<int>{5,9}))for(unsigned a:{1u,3u,7u}){
  c={};U seed=1|(U(1)<<a);enumerate(m,~seed,r-2,nb[0]^nb[a]);
  U expected=r==5?37820:r==6?557845:491796152;
  std::cout<<"m="<<m<<" r="<<r<<" a="<<a<<" all="<<c.all<<" weight="<<c.weight<<" low="<<c.low<<" extend="<<c.extend<<" near="<<c.near<<std::endl;
  if(c.all!=expected||c.near)throw std::runtime_error("census failed");
 }
 std::cout<<"ALL NINE TWO-DEFICIT LAYER BRANCHES EXCLUDED\n";
}
