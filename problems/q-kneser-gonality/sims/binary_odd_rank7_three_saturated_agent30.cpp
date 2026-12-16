#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
int m[16][16],iv[16],axis[2][8][16],ad[2][8][16];
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&16)a^=19;}return z;}
void extend(int *v,int n,const int *cols){v[0]=0;for(int j=0;j<n;++j)for(int i=0;i<(1<<j);++i)v[i+(1<<j)]=v[i]^cols[j];}
int main(int argc,char**argv){

 for(int x=0;x<16;++x)for(int y=0;y<16;++y){m[x][y]=mul(x,y);if(m[x][y]==1)iv[x]=y;}
 istream &in=cin;for(int j=0;j<2;++j){int a[14],F[16],C[8],G[16],E[8];for(int&i:a)in>>i;extend(F,4,a);extend(C,3,a+4);extend(G,4,a+7);extend(E,3,a+11);for(int x=0;x<8;++x)for(int b=0;b<16;++b){axis[j][x][b]=F[b]^C[x];ad[j][x][b]=G[b]^E[x];}}
 // The input specifies a finite list of F matrices. Completeness of this
 // list or of the search is not required: the Python verifier checks each
 // selected graph and proves feasibility on the resulting finite support.
 vector<array<int,4>> fs;int f;
 while(in>>f){assert(f>=0&&f<65536);array<int,4>a;for(int i=0;i<4;++i)a[i]=(f>>(4*i))&15;int F[16];extend(F,4,a.data());unsigned mask=0,mask2=0;for(int b=0;b<16;++b){mask|=1u<<F[b];mask2|=1u<<(F[b]^b);}assert(mask==65535&&mask2==65535);fs.push_back(a);}
 assert(fs.size()==900);long long count=0,tasks=0;int start=0,num=fs.size(),cap=4096;vector<int> gorder(4096);iota(gorder.begin(),gorder.end(),0);
 for(int fi=start;fi<min(start+num,int(fs.size()));++fi){auto fc=fs[fi];int F[16];extend(F,4,fc.data());int z[8][16][16];for(int x=1;x<8;++x)for(int c=0;c<16;++c)for(int b=0;b<16;++b)z[x][c][b]=m[m[b][F[b]^c]][iv[x]]>>1;
  for(int gi=0;gi<cap;++gi){int gc[4],G[16],g=gorder[gi];for(int i=0;i<4;++i)gc[i]=(g>>(3*i))&7;extend(G,4,gc);++tasks;
   bool ok=true;for(int b=1;b<16&&ok;++b)for(int j=0;j<2;++j)if(F[b]==axis[j][0][b]&&G[b]==ad[j][0][b]){ok=false;break;}if(!ok)continue;
   bool allow[8][128]{};vector<int> list[8];for(int x=1;x<8;++x){for(int c=0;c<16;++c){unsigned bad=1;for(int b=0;b<16&&bad!=255;++b){bad|=1u<<(G[b]^z[x][c][b]);for(int j=0;j<2;++j)if((F[b]^c)==axis[j][x][b])bad|=1u<<(G[b]^ad[j][x][b]);}for(int e=1;e<8;++e)if(!(bad>>e&1)){int p=(c<<3)|e;allow[x][p]=true;list[x].push_back(p);}}if(list[x].empty()){ok=false;break;}}
   if(!ok)continue;
   for(int a:list[1])for(int b:list[2])if(allow[3][a^b])for(int c:list[4])if(allow[5][a^c]&&allow[6][b^c]&&allow[7][a^b^c]){for(int j:fc)cout<<j<<' ';cout<<(a>>3)<<' '<<(b>>3)<<' '<<(c>>3)<<' ';for(int j:gc)cout<<j<<' ';cout<<(a&7)<<' '<<(b&7)<<' '<<(c&7)<<'\n';++count;}
  }

 }
 cerr<<"Generated "<<count<<" candidates from "<<tasks<<" F,G pairs\n";
}
