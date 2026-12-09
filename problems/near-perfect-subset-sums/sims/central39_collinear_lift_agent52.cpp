#include <array>
#include <vector>
#include <iostream>
#include <sstream>
#include <string>
#include <algorithm>
#include <cassert>
using namespace std;
constexpr int H=50,R=39;
int idx(int x,int y,int p){return (x*5+y)*2+p;}
int sh[H][H];
int v2(int x){return x==0?3:x%2?0:x%4?1:2;}
bool solve(int A[H][H],int b[H],int n){int k=0;
 for(;k<min(H,n);k++){
  int v=3,ii=-1,jj=-1;
  for(int i=k;i<H;i++)for(int j=k;j<n;j++)if(v2(A[i][j])<v){v=v2(A[i][j]);ii=i;jj=j;if(v==0)goto found;}
  found: if(v==3)break;
  for(int j=0;j<n;j++)swap(A[k][j],A[ii][j]);swap(b[k],b[ii]);for(int i=0;i<H;i++)swap(A[i][k],A[i][jj]);
  int g=1<<v, u=A[k][k]/g;assert(u&1);
  for(int j=k;j<n;j++)A[k][j]=(A[k][j]*u)&7;b[k]=(b[k]*u)&7;
  if(b[k]%g)return false;
  for(int i=k+1;i<H;i++){int t=A[i][k]/g;if(t){for(int j=k;j<n;j++)A[i][j]=(A[i][j]-t*A[k][j])&7;b[i]=(b[i]-t*b[k])&7;}}
  // Clearing remaining pivot-row entries by column operations does not affect the residual matrix.
 }
 for(int i=k;i<H;i++)if(b[i])return false;
 return true;
}
bool lift(array<int,25> b){int n[H];for(int i=0;i<25;i++){int a=3+((i%5==0)&&(i/5<=2));n[2*i]=a-b[i];n[2*i+1]=b[i];}
 int F[R+1][H]={};F[0][0]=1;int m=0;
 for(int a=0;a<H;a++)for(int j=0;j<n[a];j++){m++;for(int k=min(R,m);k>=1;k--)for(int y=0;y<H;y++)F[k][y]=(F[k][y]+F[k-1][sh[a][y]])&15;}
 assert(m==78);int A[H][H]={},rhs[H];int col=0;for(int y=0;y<H;y++){assert(F[R][y]==8);rhs[y]=(y%2?0:8);}
 for(int a=0;a<H;a++)if(n[a]){int E[H]={},T[H];E[0]=1;for(int k=1;k<R;k++){for(int y=0;y<H;y++)T[y]=(F[k][y]-E[sh[a][y]])&15;copy(T,T+H,E);}for(int y=0;y<H;y++){int x=E[sh[a][y]];A[y][col]=x&7;rhs[y]=(rhs[y]-(a%2)*n[a]*x)&15;}col++;}
 for(int y=0;y<H;y++){if(rhs[y]&1)return false;rhs[y]>>=1;}
 return solve(A,rhs,col);
}
int main(){for(int a=0;a<H;a++)for(int y=0;y<H;y++)sh[a][y]=idx((y/10-a/10+5)%5,(y/2%5-a/2%5+5)%5,(y%2)^(a%2));
 string line;long long total[2]={},surv[2]={},totrep[2]={},survrep[2]={};while(getline(cin,line)){if(line.rfind("REP ",0)!=0)continue;istringstream ss(line);string k;int B,s;array<int,25>b;ss>>k>>B>>s;for(int&i:b)ss>>i;int t=(B==31);total[t]+=s;totrep[t]++;if(lift(b)){surv[t]+=s;survrep[t]++;cout<<line<<"\n";}}for(int t=0;t<2;t++)cerr<<(t?31:15)<<" total "<<total[t]<<" reps "<<totrep[t]<<" survive "<<surv[t]<<" reps "<<survrep[t]<<"\n";}
