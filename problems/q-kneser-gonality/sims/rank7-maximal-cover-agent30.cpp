// Deterministic support proposer for rank-seven maximal-axis symmetry.
// The Python checker verifies every retained graph directly; completeness
// of this enumeration is not a proof dependency.
#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
int m[16][16],iv[16],axis[2][8][16],ad[2][8][16];
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&16)a^=19;}return z;}
void extend(int *v,int n,const int *cols){v[0]=0;for(int j=0;j<n;++j)for(int i=0;i<(1<<j);++i)v[i+(1<<j)]=v[i]^cols[j];}
int main(int argc,char**argv){
 for(int x=0;x<16;++x)for(int y=0;y<16;++y){m[x][y]=mul(x,y);if(m[x][y]==1)iv[x]=y;}
 int axes[2][14]={{6,12,11,5,2,5,14,2,7,1,6,3,2,6},{6,11,12,2,3,1,3,0,3,6,4,5,4,7}};
 for(int j=0;j<2;++j){int *a=axes[j],F[16],C[8],G[16],E[8];extend(F,4,a);extend(C,3,a+4);extend(G,4,a+7);extend(E,3,a+11);for(int x=0;x<8;++x)for(int b=0;b<16;++b){axis[j][x][b]=F[b]^C[x];ad[j][x][b]=G[b]^E[x];}}
 vector<array<int,4>> fs;for(int f=0;f<65536;f++){array<int,4>a;for(int i=0;i<4;i++)a[i]=(f>>(4*i))&15;int F[16];extend(F,4,a.data());unsigned mask=0,mask2=0;for(int b=0;b<16;++b){mask|=1u<<F[b];mask2|=1u<<(F[b]^b);}if(mask==65535&&mask2==65535)fs.push_back(a);}
 mt19937 rng(12345);shuffle(fs.begin(),fs.end(),rng);int start=argc>1?atoi(argv[1]):0,num=argc>2?atoi(argv[2]):100;cerr<<"F count "<<fs.size()<<"\n";long long count=0,tasks=0;
 for(int fi=start;fi<min(start+num,int(fs.size()));++fi){auto fc=fs[fi];int F[16];extend(F,4,fc.data());int z[8][16][16];for(int x=1;x<8;++x)for(int c=0;c<16;++c)for(int b=0;b<16;++b)z[x][c][b]=m[m[b][F[b]^c]][iv[x]]>>1;
  for(int g=0;g<4096;++g){int gc[4],G[16];for(int i=0;i<4;++i)gc[i]=(g>>(3*i))&7;extend(G,4,gc);++tasks;
   bool ok=true;for(int b=1;b<16&&ok;++b)for(int j=0;j<2;++j)if(F[b]==axis[j][0][b]&&G[b]==ad[j][0][b]){ok=false;break;}if(!ok)continue;
   bool allow[8][128]{};vector<int> list[8];for(int x=1;x<8;++x){for(int c=0;c<16;++c){unsigned bad=1;for(int b=0;b<16&&bad!=255;++b){bad|=1u<<(G[b]^z[x][c][b]);for(int j=0;j<2;++j)if((F[b]^c)==axis[j][x][b])bad|=1u<<(G[b]^ad[j][x][b]);}for(int e=1;e<8;++e)if(!(bad>>e&1)){int p=(c<<3)|e;allow[x][p]=true;list[x].push_back(p);}}if(list[x].empty()){ok=false;break;}}
   if(!ok)continue;
   for(int a:list[1])for(int b:list[2])if(allow[3][a^b])for(int c:list[4])if(allow[5][a^c]&&allow[6][b^c]&&allow[7][a^b^c]){for(int j:fc)cout<<j<<' ';cout<<(a>>3)<<' '<<(b>>3)<<' '<<(c>>3)<<' ';for(int j:gc)cout<<j<<' ';cout<<(a&7)<<' '<<(b&7)<<' '<<(c&7)<<'\n';++count;}
  }
 }
 cerr<<"Generated "<<count<<" candidates from "<<tasks<<" F,G pairs\n";
}
