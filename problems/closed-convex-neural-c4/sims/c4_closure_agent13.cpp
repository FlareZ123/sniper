#include <array>
#include <vector>
#include <set>
#include <map>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <numeric>
#include <cstdint>
using namespace std;
const int B[]={30,7,13,25,5,9,6,12,24,4,8,0};
const int O[]={1,2,3,10,14,16,17,18,20,22,26,28};
int pairclosure[4096][12], M[32], ext[4096][32];
bool F[4096];int par1[4096],par2[4096],pt[4096];
int main(){for(int j=0;j<12;j++)M[O[j]]=1<<j;
for(int x=0;x<4096;x++){
 for(int j=0;j<12;j++){int z=0;for(int k=0;k<12;k++)if(x>>k&1)z|=M[O[j]&O[k]];pairclosure[x][j]=z;}
 for(int a=0;a<32;a++){int z=x;for(int b:B)z|=M[a&b];for(int j=0;j<12;j++)if(x>>j&1)z|=M[a&O[j]];ext[x][a]=z;}
}
ifstream f("c4_seeds_band.txt");if(!f)return 1;int x;while(f>>x){if(x<0||x>=4096)return 1;F[x]=1;int tmp;for(int i=0;i<18;i++)if(!(f>>tmp))return 1;}
F[0]=1;for(int x=0;x<4096;x++)if(x&1)F[x]=1;
int count=0;for(bool z:F)count+=z;cerr<<"initial "<<count<<"\n";
for(int round=0;;round++){
 int old=count;
 for(int x=0;x<4096;x+=2)if(F[x]){
  for(int j=1;j<12;j++)if(!(x>>j&1)){int y=x|(1<<j)|pairclosure[x][j];for(int b:B)y|=M[O[j]&b];if(!F[y]){F[y]=1;par1[y]=x;par2[y]=j;pt[y]=1;count++;}}
  for(int a=0;a<32;a++){int y=ext[x][a];if(!F[y]){F[y]=1;par1[y]=x;par2[y]=a;pt[y]=2;count++;}}
 }
 cerr<<"round "<<round<<" count "<<count<<"\n";if(count==old)break;
}
ofstream g("c4_known.txt");for(int x=0;x<4096;x++)if(F[x])g<<x<<" "<<pt[x]<<" "<<par1[x]<<" "<<par2[x]<<"\n";
int p=0,n=0,u=0;for(int x=0;x<4096;x++)if(!(x&(1|16|2048))){bool neg=(x&128)&&!(x&(2|32|512|1024));if(neg&&F[x])return 2;if(neg)n++;else if(F[x])p++;else u++;}
cout<<"residual positive "<<p<<" negative "<<n<<" unresolved "<<u<<"\n";
return count!=3007||p!=201||n!=16||u!=295;
}
