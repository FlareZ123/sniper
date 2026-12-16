#include <array>
#include <algorithm>
#include <cstdio>
#include <cassert>
#include <set>
#include <vector>
using namespace std;
using T=array<int,5>; // c00,c10,c20,c12,c21
int m[64][64],p[3][64],tr[64],iv[64],cf[4]={0,1,58,59};
int mul(int a,int b){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&64)a^=67;}return x;}
int powr(int a,int e){e=(e%63+63)%63;int z=1;while(e){if(e&1)z=m[z][a];a=m[a][a];e>>=1;}return z;}
int exponent[5]={-1,2,14,-13,11},sc[64][5];
T action(T t,int r,int j,int dual){if(dual){int b=t[3];t[3]=p[2][t[4]];t[4]=p[1][b];}for(int i=0;i<5;i++)t[i]=m[sc[r][i]][p[j][t[i]]];return t;}
bool canonical(const T&t){for(int j=0;j<3;j++)for(int dual=0;dual<2;dual++)for(int r=1;r<64;r++)if(action(t,r,j,dual)<t)return false;return true;}
int main(){for(int a=0;a<64;a++)for(int b=0;b<64;b++)m[a][b]=mul(a,b);for(int a=1;a<64;a++)for(int b=1;b<64;b++)if(m[a][b]==1)iv[a]=b;for(int a=0;a<64;a++){p[0][a]=a;p[1][a]=m[m[a][a]][m[a][a]];p[2][a]=m[m[p[1][a]][p[1][a]]][m[p[1][a]][p[1][a]]];tr[a]=a^p[1][a]^p[2][a];}for(int r=1;r<64;r++)for(int i=0;i<5;i++)sc[r][i]=powr(r,exponent[i]);
 vector<int> proj;set<int> seen;for(int a=1;a<64;a++)if(!seen.count(a)){proj.push_back(a);for(int c:cf)seen.insert(m[a][c]);}assert(proj.size()==21);
 int v[4][64][21];int ex[4]={-1,2,14,11};for(int i=0;i<4;i++)for(int c=0;c<64;c++)for(int j=0;j<21;j++)v[i][c][j]=tr[m[c][powr(proj[j],ex[i])]];
 int profiles=0,reps=0;long total=0;
 for(int a=0;a<64;a++)for(int b=0;b<64;b++)for(int c=0;c<64;c++)for(int d=0;d<64;d++){
  bool ok=true;for(int j=0;j<21;j++)if(!(v[0][a][j]^v[1][b][j]^v[2][c][j]^v[3][d][j])){ok=false;break;}if(!ok)continue;profiles++;
  for(int e=0;e<64;e++){T t={a,b,c,e,d^p[1][e]};
   // cheap scale filter: first nonzero coefficient except c20 has full multiplicative orbit.
   if(a>1||(a==0&&b>1))continue;
   if(!canonical(t))continue;
   set<T> orbit;for(int j=0;j<3;j++)for(int dual=0;dual<2;dual++)for(int r=1;r<64;r++)orbit.insert(action(t,r,j,dual));
   total+=orbit.size();reps++;printf("%d %d %d %d %d\n",a,b,c,e,d^p[1][e]);
  }
 }
 fprintf(stderr,"profiles %d reps %d covered %ld\n",profiles,reps,total);assert(profiles==39717);assert(total==2541888);
}
