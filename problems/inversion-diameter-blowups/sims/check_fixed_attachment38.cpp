// Exhaustive fixed-centre attachment feasibility at t=2 in four rows.
// A frame is packed as (column 1 | (column 2 << 4)).
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int gram(int U,int V){int ans=0;for(int j=0;j<2;j++)for(int i=0;i<2;i++)ans|=(__builtin_popcount(((U>>(4*i))&15)&((V>>(4*j))&15))&1)<<(i+2*j);return ans;}
bool full4(int U){return (U&15)&&(U>>4)&&((U&15)!=(U>>4));}
bool full2(int M){return (M&3)&&(M>>2)&&((M&3)!=(M>>2));}
bool rank1(int M){return M && !full2(M);}
int apply(int M,int w){return ((w&1)?M&3:0)^((w&2)?M>>2:0);}
int diag(int M){return (M&1)|((M>>2)&2);}
int inverse2(int M){for(int X=0;X<16;X++)if(apply(M,apply(X,1))==1&&apply(M,apply(X,2))==2)return X;return -1;}
int main(){
 vector<int> F;for(int U=0;U<256;U++)if(full4(U))F.push_back(U);
 int count=0;
 for(int V:F){if((V&12)||(V&192))continue; // coordinate two-space; both cols in bits 0,1
 int w=diag(inverse2(gram(V,V)));assert(w>0);
 array<bool,65536> seen{};
 for(int U=0;U<256;U++){
  int M=gram(U,V);
  for(int X:F){int C=gram(U,X);for(int Y:F){int N=gram(U,Y),H=gram(X,Y);seen[M|(C<<4)|(N<<8)|(H<<12)]=true;}}
 }
 int bad=0;
 for(int M=0;M<16;M++)for(int C=0;C<16;C++)for(int N=0;N<16;N++)for(int H=0;H<16;H++){
  int B=(C==0?N:C); bool expected=full2(M)&&H==0&&((C==0&&rank1(N))||(N==0&&rank1(C)))&&((B&3)?(B&3):(B>>2))==apply(M,w);
  if(seen[M|(C<<4)|(N<<8)|(H<<12)]==expected){cerr<<"mismatch V="<<V<<" w="<<w<<" M="<<M<<" C="<<C<<" N="<<N<<" H="<<H<<" expected obstruction="<<expected<<"\n";return 1;}
  bad+=expected;
 }
 cout<<"V="<<V<<" characteristic="<<w<<" impossible="<<bad<<" of 65536; PASS\n";assert(bad==36);count++;
 }
 assert(count==6);
 cout<<"ALL "<<count*65536<<" label/frame cases passed, actual full-rank X,Y enumeration.\n";
}
