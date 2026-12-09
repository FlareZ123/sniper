#include <array>
#include <iostream>
#include <algorithm>
#include <cstdlib>
using namespace std;
constexpr int ALL=32767;
int bit(int v){return 1<<(v-1);}
int pc(int x){return __builtin_popcount((unsigned)x);}
int main(){
 int R[16]{}; for(int a=0;a<16;a++)for(int v=1;v<16;v++)if(pc(a&v)%2)R[a]|=bit(v);
 bool bad[32768]{}, A[32768]{}, B[32768]{};
 for(int a=1;a<16;a++)for(int v=1;v<16;v++)if(R[a]&bit(v))A[R[a]^bit(v)]=true;
 for(int a=1;a<16;a++)for(int b=a+1;b<16;b++)for(int c=1;c<16;c++)if(c!=a&&c!=b&&c!=(a^b))B[ALL^bit(a)^bit(b)^bit(a^b)^bit(c)]=true;
 int nA=0,nB=0,nBad=0,maxOdd=0,maxEven=0;
 for(int O=0;O<=ALL;O++){
  int best=0;for(int x=O;;x=(x-1)&O){int d=pc(O);for(int a=0;a<16;a++)d=min(d,pc((x^R[a])&O));best=max(best,d);if(!x)break;}
  int delta=pc(O)-2*best;
  if(pc(O)%2){maxOdd=max(maxOdd,delta);bad[O]=delta>3;}else maxEven=max(maxEven,delta);
  if(bad[O]!=(A[O]||B[O])||(A[O]&&B[O]))return 1;
  nA+=A[O]; nB+=B[O]; nBad+=bad[O];
 }
 if(maxOdd!=5||maxEven!=4||nA!=120||nB!=420||nBad!=540)return 2;
 cout<<"all 32768 supports: odd max "<<maxOdd<<", even max "<<maxEven<<", exceptions A "<<nA<<", B "<<nB<<"\n";
 for(int mode=0;mode<2;mode++){
  int O=0;for(int v=mode==0?9:5;v<16;v++)O|=bit(v);
  for(int v=1;v<=(mode==0?7:3);v++){
   bool ok=false;for(int x=O;;x=(x-1)&O){for(int sg:{-2,2}){int mx=-100;for(int a=0;a<16;a++){int w=pc(O)-2*pc((x^R[a])&O)+sg*(pc(a&v)%2?-1:1);mx=max(mx,w);}if(mx<=3)ok=true;}if(!x||ok)break;}
   if(!ok)return 3;
  }
  cout<<"mode "<<mode<<": every forbidden even type repaired\n";
 }
}
