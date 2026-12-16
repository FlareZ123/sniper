#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <set>
#include <utility>
using U=std::uint32_t;
constexpr U full=(1u<<25)-1;
// Index (x,y) = 5*x+y. For A bits, A-s at b.
U xminus(U a){return (a>>5)|((a&31)<<20);}
U xplus(U a){return ((a<<5)&full)|(a>>20);}
constexpr U y0=(1u<<0)|(1u<<5)|(1u<<10)|(1u<<15)|(1u<<20);
constexpr U y4=y0<<4;
U yminus(U a){return ((a&~y0)>>1)|((a&y0)<<4);}
U yplus(U a){return ((a&~y4)<<1)|((a&y4)>>4);}
int main(){
 std::set<std::pair<int,int>> surviving;
 // A noncollinear triple can be sent by an affine map to 0,e1,e2.
 for(int x=0;x<5;++x)for(int y=0;y<5;++y){
  if((x==0&&y==0)||(x==1&&y==0)||(x==0&&y==1))continue;
  std::set<int> sums;
  for(int a=0;a<3;++a)for(int b=0;b<3;++b)for(int c=0;c<3;++c)for(int d=0;d<3;++d)
   if(a+b+c+d==4)sums.insert(5*((b+x*d)%5)+(c+y*d)%5);
  if(sums.size()==19){surviving.insert({x,y});std::cout<<"normalized central-slice survivor "<<x<<","<<y<<'\n';}
 }
 const std::set<std::pair<int,int>> expect={{2,2},{3,4},{4,3},{4,4}};
 if(surviving!=expect)return 2;
 int mx=-100;std::uint64_t total=0;std::array<std::uint64_t,51> hist{};
 // Each survivor has one centroid of the other three, hence is affine
 // equivalent to S={(0,0),(1,0),(0,1),(4,4)}. Translate any nonempty A to contain 0.
 for(U a=1;a<=full;a+=2){auto b0=a,b1=xminus(a),b2=yminus(a),b3=xplus(yplus(a));
  U zero=full&~(b0|b1|b2|b3);
  U privateA=(b0&~(b1|b2|b3)) | xplus(b1&~(b0|b2|b3)) | yplus(b2&~(b0|b1|b3)) | xminus(yminus(b3&~(b0|b1|b2)));
  int score=std::popcount(a)+std::popcount(zero)+std::popcount(privateA)-25;
  if(score < -25 || score >25)return 3;
  ++hist[25+score];++total;if(score>mx)mx=score;
  if(score>0){std::cout<<"WITNESS "<<a<<" "<<score<<'\n';return 1;}
 }
 std::cout<<"normalized masks "<<total<<", max surplus "<<mx<<'\n';
 for(int i=0;i<51;++i)if(hist[i])std::cout<<i-25<<" "<<hist[i]<<'\n';
 return (mx==0 && total==(1u<<24))?0:4;
}
