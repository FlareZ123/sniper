// Independent exhaustive bit-column checker for MinDArm90.lean.
// g++ -O3 -std=c++17 min_d_arm90.cpp -o check && ./check
#include <cassert>
#include <iostream>
#include <algorithm>
using namespace std;
int bit(int x,int i){return (x>>i)&1;}
int cost(int a,int b){return 10-__builtin_popcount((unsigned)(a|b));}
bool pairOK(int pe,int e,int ne,int pf,int f,int nf,int offset){
 if(!e||!f)return true;
 return pe+ne+pf+nf==1 && pe+nf==offset;
}
bool equalOK(int a,int b,int c){
 if(a&b&c)return false;
 for(int i=0;i<5;i++)if(bit(b,i))for(int j=0;j<5;j++)if(i!=j&&bit(b,j+5)){
  int dist=min((i+5-j)%5,(j+5-i)%5);
  if(!pairOK(bit(a,i),1,bit(c,i),bit(a,j+5),1,bit(c,j+5),dist==2))return false;
 }
 return true;
}
bool shiftedOK(int a,int b,int c,int d){
 for(int i=0;i<5;i++)if(bit(c,i))for(int j:{(i+1)%5,(i+4)%5})if(bit(b,j+5))
  if(!pairOK(bit(b,i),1,bit(d,i),bit(a,j+5),1,bit(c,j+5),1))return false;
 for(int i=0;i<5;i++)if(bit(b,i))for(int j:{(i+2)%5,(i+3)%5})if(bit(c,j+5))
  if(!pairOK(bit(a,i),1,bit(c,i),bit(b,j+5),1,bit(d,j+5),0))return false;
 return true;
}
int main(){
 int nx=0, nxy=0, nxyz=0;
 for(int x=0;x<1024;x++)if(cost(0,x)<=6){
  bool seen=false;
  for(int y=0;y<1024;y++)if(cost(0,x)+cost(x,y)<=6 && equalOK(0,x,y)){
   seen=true; ++nxy;
   for(int z=0;z<1024;z++)if(equalOK(x,y,z)&&shiftedOK(0,x,y,z))++nxyz;
  }
  nx+=seen;
 }
 cout << nx << " " << nxy << " " << nxyz << "\n";
 assert(nx==42 && nxy==594 && nxyz==0);
}
