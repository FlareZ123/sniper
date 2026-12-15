#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
#include <algorithm>
using U=uint64_t;
constexpr std::array<unsigned,7> gs={1,2,4,8,16,32,63};
std::array<U,64> nb{};
struct Counts { U all=0,weight=0,low=0,extend=0,near=0; } c;
int m0,D0max,D1max;
void completion(U f,U g,U d0,U z0){
 ++c.extend;U d1=0,z1=0;int deficit=0;
 for(unsigned v=0;v<64;v++)if(!(f>>v&1)){
  int a=std::popcount(g&nb[v]);if(a<2){d1|=U(1)<<v;deficit+=2-a;if(!a)z1|=U(1)<<v;if(deficit>D1max||std::popcount(z0)+std::popcount(z1)>1)return;}
 }
 ++c.near;
 std::cout<<"WITNESS f="<<f<<" g="<<g<<" d0="<<d0<<" z0="<<z0<<" d1="<<d1<<" z1="<<z1<<std::endl;
 throw std::runtime_error("near-cover found");
}
void extend(U f,U g,U avail,int left,U d0,U z0){
 if(!left){completion(f,g,d0,z0);return;}
 // Every remaining hit can reduce the deficit on a currently deficient row by at most one.
 U deficient=0;int need=0,unavoidable=0;
 for(unsigned v=0;v<64;v++)if(!(f>>v&1)){
  int a=std::popcount(g&nb[v]);if(a<2){deficient|=U(1)<<v;need+=2-a;unavoidable+=std::max(0,2-a-std::min(left,std::popcount(avail&nb[v])));}
 }
 if(unavoidable>D1max||need>7*left+D1max)return;
 std::array<int,8> gains{};U aa=avail;while(aa){U b=aa&-aa;aa^=b;++gains[std::popcount(nb[std::countr_zero(b)]&deficient)];}
 int maxgain=0,rem=left;for(int k=7;k>=0;k--){int n=std::min(gains[k],rem);maxgain+=k*n;rem-=n;}
 if(need>maxgain+D1max)return;
 while(std::popcount(avail)>=left){U b=avail&(-avail);avail^=b;extend(f,g|b,avail,left-1,d0,z0);}
}
void chooseDef(U f,U R,U low0,U av,U d0,U z0,int budget,int other){
 U forced=R^d0;int left=other-std::popcount(forced);
 if(left>=0)extend(f,forced,~R,left,d0,z0);
 while(av){U b=av&-av;av^=b;int cost=(b&low0)?2:1;if(cost>budget||(cost==2&&z0))continue;chooseDef(f,R,low0,av,d0|b,z0|(b&low0),budget-cost,other);}
}
void check(U f){
 ++c.all;if(std::popcount(f)!=m0)return;++c.weight;
 U R=0,low0=0;
 for(unsigned v=0;v<64;v++){int a=std::popcount(f&nb[v]);if(a<2)R|=U(1)<<v;if(!a)low0|=U(1)<<v;}
 int other=30-m0; if(std::popcount(R)>other+D0max)return;++c.low;
 chooseDef(f,R,low0,R,0,0,D0max,other);
}
void enumerate(U av,int left,U f){if(!left){check(f);return;}while(std::popcount(av)>=left){U b=av&-av;av^=b;enumerate(av,left-1,f^nb[std::countr_zero(b)]);}}
int main(int argc,char**argv){
 if(argc!=6){std::cerr<<"m r a D0max D1max\n";return 2;}m0=std::stoi(argv[1]);int r=std::stoi(argv[2]);unsigned a=std::stoi(argv[3]);D0max=std::stoi(argv[4]);D1max=std::stoi(argv[5]);
 if(!(a==1||a==3||a==7)||!((m0==14&&(r==6||r==10)&&D0max==4&&D1max==4)||(m0==15&&(r==5||r==9)&&D0max==3&&D1max==4)))return 2;
 for(unsigned v=0;v<64;v++)for(unsigned g:gs)nb[v]|=U(1)<<(v^g);
 U seed=1|(U(1)<<a);enumerate(~seed,r-2,nb[0]^nb[a]);
 std::cout<<"m="<<m0<<" r="<<r<<" a="<<a<<" all="<<c.all<<" weight="<<c.weight<<" low="<<c.low<<" extend="<<c.extend<<" near="<<c.near<<std::endl;
 U expect=r==5?37820:r==6?557845:r==9?491796152:3381098545ULL;
 if(c.all!=expect||c.near)return 1;
}
