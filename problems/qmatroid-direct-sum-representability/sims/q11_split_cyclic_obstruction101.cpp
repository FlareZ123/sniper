#include <algorithm>
#include <cassert>
#include <cstdio>
#include <vector>
using namespace std;
constexpr int q=11,Q=121;
int A[Q][Q],M[Q][Q],N[Q],I[Q],C[Q],P[Q][11];
int mod(int x){ x%=q; return x<0?x+q:x; }
int code(int a,int b){return mod(a)+q*mod(b);}
int mul(int x,int y){return code((x%q)*(y%q)-(x/q)*(y/q),(x%q)*(y/q)+(x/q)*(y%q));}
int main(){
 for(int x=0;x<Q;x++)for(int y=0;y<Q;y++){A[x][y]=code(x%q+y%q,x/q+y/q);M[x][y]=mul(x,y);}
 for(int x=0;x<Q;x++){N[x]=code(-x%q,-(x/q));C[x]=code(x%q,-(x/q));for(int y=1;y<Q;y++)if(M[x][y]==1)I[x]=y;P[x][0]=1;for(int j=1;j<=10;j++)P[x][j]=M[P[x][j-1]][x];}
 vector<int> H;bool isH[Q]={};for(int x=1;x<Q;x++)isH[P[x][5]]=true;for(int x=1;x<Q;x++)if(isH[x])H.push_back(x);assert(H.size()==24);
 long long count=0;
 int ev[3][Q][Q];
 for(int t=1;t<Q;t++)for(int x=0;x<Q;x++)for(int j=0;j<3;j++)ev[j][t][x]=A[M[x][P[t][j]]][M[C[x]][P[t][5-j]]];
 for(int d=1;d<q;d++){
  bool bad[Q][Q]={}; vector<int> ts;
  for(int t=1;t<Q;t++)if(t<=I[C[t]]){ts.push_back(t);for(int h:H)bad[t][N[A[M[M[d][P[t][5]]][h]][I[h]]]]=true;}
  sort(ts.begin(),ts.end(),[&](int a,int b){int x=0,y=0;for(int z=0;z<Q;z++)x+=bad[a][z],y+=bad[b][z];return x>y;});
  long long tried=0,pass=0;
  for(int c0=1;c0<Q;c0++){if(isH[N[I[c0]]]||isH[N[M[C[c0]][I[d]]]])continue;
   for(int c1=0;c1<Q;c1++)for(int c2=0;c2<Q;c2++){
    tried++;bool ok=true;for(int t:ts){int f=A[A[ev[0][t][c0]][ev[1][t][c1]]][ev[2][t][c2]];if(bad[t][f]){ok=false;break;}}
    if(ok){pass++;printf("ANTI d=%d c=%d,%d,%d,%d,%d,%d\n",d,c0,c1,c2,C[c2],C[c1],C[c0]);}
   }
  }
  count+=tried;fprintf(stderr,"anti d=%d tried=%lld pass=%lld total=%lld\n",d,tried,pass,count);
  assert(tried==((d==1||d==10)?1405536:1054152));assert(pass==((d==1||d==10)?0:120));
 }
 assert(count==11244288);
 for(int d=1;d<q;d++){
  long long tried=0,pass=0;
  for(int b=1;b<Q;b++){
   if(isH[N[I[b]]]||isH[N[M[C[b]][I[d]]]])continue;
   bool bad[Q][Q]={};vector<int> ts;
   for(int t=1;t<Q;t++)if(t<=C[t]){ts.push_back(t);for(int h:H)bad[t][N[A[M[b][h]][M[M[C[b]][P[t][5]]][I[h]]]]]=true;}
   sort(ts.begin(),ts.end(),[&](int a,int c){int x=0,y=0;for(int z=0;z<Q;z++)x+=bad[a][z],y+=bad[c][z];return x>y;});
   int base[Q];for(int t:ts)base[t]=A[1][M[d][P[t][5]]];
   for(int c1=0;c1<q;c1++)for(int c2=0;c2<q;c2++)for(int c3=0;c3<q;c3++)for(int c4=0;c4<q;c4++){
    tried++;bool ok=true;for(int t:ts){int f=A[A[A[A[base[t]][M[c1][t]]][M[c2][P[t][2]]]][M[c3][P[t][3]]]][M[c4][P[t][4]]];if(bad[t][f]){ok=false;break;}}
    if(ok){pass++;printf("DIAG d=%d b=%d c=%d,%d,%d,%d\n",d,b,c1,c2,c3,c4);}
   }
  }
  fprintf(stderr,"diag d=%d tried=%lld pass=%lld\n",d,tried,pass);
  assert(tried==((d==1||d==10)?1405536:1054152));assert(pass==((d==1||d==10)?0:12));
 }
}
