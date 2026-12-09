#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t;
int main(){
 const int n=25;
 const int rows[5][5]={{3,17,24,12,6},{26,13,22,11,21},{3,17,24,12,6},{26,13,22,11,21},{3,21,24,13,6}};
 std::array<U,n> out{};
 for(int i=0;i<5;i++)for(int x=0;x<5;x++)for(int y=0;y<5;y++){
  int a=5*i+x,b=5*((i+1)%5)+y;
  if(rows[i][x]>>y&1)out[a]|=U(1)<<b;else out[b]|=U(1)<<a;
 }
 std::vector<uint8_t> covered(U(1)<<n,0); size_t cycles=0;
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(out[a]>>b&1)
 for(int c=a+1;c<n;c++)if(c!=b&&(out[b]>>c&1))
 for(int d=a+1;d<n;d++)if(d!=b&&d!=c&&(out[c]>>d&1)&&(out[d]>>a&1)){
  U s=(U(1)<<a)|(U(1)<<b)|(U(1)<<c)|(U(1)<<d);
  assert(!covered[s]); covered[s]=1;++cycles;
 }
 for(int i=0;i<n;i++)for(U low=0;low<(U(1)<<n);low+=U(2)<<i)
  for(U j=0;j<(U(1)<<i);j++)covered[low+(U(1)<<i)+j]|=covered[low+j];
 size_t all13=0,free13=0,free12=0;
 for(U s=0;s<(U(1)<<n);s++){
  int p=__builtin_popcount(s);
  if(p==13){++all13;free13+=!covered[s];}
  if(p==12)free12+=!covered[s];
 }
 assert(all13==5200300 && free13==0 && free12>0);
 std::cout<<"cycles="<<cycles<<" all13="<<all13<<" C4-free13="<<free13<<" C4-free12="<<free12<<"\n";
}
