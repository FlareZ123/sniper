#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=__int128_t; using L=int64_t;
int T[8][32][20], C[32][32], U[20], M[20][10000], r,n,m=20,a;
int choose(int n,int k){return n>=0&&k>=0&&k<=n?C[n][k]:0;}
I pw(I x,int k){I a=1;while(k--)a*=x;return a;}
int kk(int a,int k){int b=0;for(int j=k;j>=1&&a;j--){int t=j-1;while(C[t+1][j]<=a)t++;if(t<j)break;a-=C[t][j];b+=C[t][j+1];}return b;}
int ffk(int a,int k,int r){int b=0;for(;k>=1&&a;k--,r--){int t=k;while(T[r][t+1][k]<=a){++t;assert(t<30);}assert(T[r][t][k]>0);a-=T[r][t][k];b+=T[r][t][k+1];}assert(!a);return b;}
void prep(int R){r=R;fill(U,U+20,0);U[0]=1;for(int i=0;i<r;i++){int s=n/r+(i<n%r);for(int k=r;k>=1;k--)U[k]+=s*U[k-1];}
 for(int k=1;k<r;k++)for(int x=C[r][k];x<=U[k];x++){
  int b=min({U[k+1],(n-k)*x/(k+1),kk(x,k),ffk(x,k,r)});
  while(b>0&&pw(b,k)*pw(C[r][k],k+1)>pw(x,k+1)*pw(C[r][k+1],k))b--;
  M[k][x]=min(b,C[r][k+1]+(n-k)*(x-C[r][k])/k);
 }
}
int ceildiv(L x,L y){return x<=0?0:(x+y-1)/y;}
int lowerRec(int n,int k,int prev,int cur){return prev?ceildiv((L)k*k*cur*cur-(L)n*prev*cur,(L)(k*k-1)*prev):0;}
// To lower-bound c_{k+1} given c_k>=cur and c_{k-1}<=prev, use monotonicity on the positive branch.
// convex lower bound for N cliques with sum of nonnegative excess missing degrees <= D.
L mixed(int N,int D,int R,int k){if(N<=0)return 0;int q=min(R,D/N),rem=q==R?0:D%N;return (L)(N-rem)*choose(R-q,k)+(L)rem*choose(R-q-1,k);}
int c3min=0,c3max=10000;
int lower[21][20]; uint32_t allow[20][10000],all; int v[20]; uint64_t total,bad;
void prepLower(){int t=n-r;all=0;for(int e=0;e<=m&&e<=choose(t,2);e++){
 int cross=m-e;if(cross<t||cross>t*r)continue;
 int h=choose(t,2)-e;int E[20]{1,t,h},V[20]{1,t,h};
 for(int j=3;j<=r;j++){V[j]=min(choose(t,j),kk(V[j-1],j-1));E[j]=max(choose(t,j)-e*choose(t-2,j-2),lowerRec(t,j-1,V[j-2],E[j-1]));}
 all|=1u<<e;
 for(int k=3;k<=r;k++){
   L L0=choose(r,k);for(int j=1;j<=k&&j<=t;j++){
    int N=E[j]; if(j==k){L0+=N;continue;}
    // Every exterior vertex misses at least one core neighbor, and the total excess is cross-t.
    L0+=mixed(N,(cross-t)*choose(t-1,j-1),r-j,k-j);
   }
   lower[e][k]=L0;
 }
 }
 for(int k=3;k<=r;k++)for(int x=0;x<10000;x++){allow[k][x]=0;for(int e=0;e<=m;e++)if((all>>e&1)&&lower[e][k]<=x)allow[k][x]|=1u<<e;}
}
bool stable6(){L a=v[2],b=v[3],c=v[4],d=v[5],e=v[6];L A=d*c-e*b,B=d*a-e*n;if(A<=0)return false;L D=A*b-d*B,E=A*n-d*d;if(D<=0)return false;I FN=(I)D*B-(I)A*E; assert(FN%d==0); I F=FN/d;if(F<=0)return false;return F*E>(I)D*D;}
bool stable7(){L a=v[2],b=v[3],c=v[4],d=v[5],e=v[6],f=v[7];L A=e*d-f*c,B=e*b-f*a,C0=e*n-f;if(A<=0)return false;L D=A*c-e*B,E=A*a-e*C0;if(D<=0)return false;I FN=(I)D*B-(I)A*E,GN=(I)D*C0-(I)A*A; assert(FN%e==0&&GN%e==0); I F=FN/e,G=GN/e;if(F<=0)return false;I H=F*E-(I)D*G;if(H<=0)return false;assert(H%A==0);H/=A;return H*G>F*F;}
void rec(int k,uint32_t mask){if(k>r){++total;if(r==6?stable6():stable7())return;++bad;for(int i=0;i<=r;i++)cout<<v[i]<<',';cout<<" mask="<<mask<<'\n';return;}
 int lo=max(C[r][k],lowerRec(n,k-1,v[k-2],v[k-1]));for(int x=(k==3?max(lo,c3min):lo);x<=min(M[k-1][v[k-1]],k==3?c3max:10000);x++){uint32_t mask2=mask&allow[k][x];if(!mask2)continue;v[k]=x;rec(k+1,mask2);}}
int main(int argc,char**argv){for(int i=0;i<32;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 for(int q=1;q<=7;q++)for(int j=0;j<32;j++){T[q][j][0]=1;for(int i=0;i<q;i++){int p=j/q+(i<j%q);for(int k=q;k>=1;k--)T[q][j][k]+=p*T[q][j][k-1];}}
 assert(argc==3||argc==5); n=atoi(argv[1]);r=atoi(argv[2]);if(argc==5){c3min=atoi(argv[3]);c3max=atoi(argv[4]);assert(0<=c3min&&c3min<=c3max);}assert(n>=13&&n<=17&&(r==6||r==7));a=choose(n,2)-m;prep(r);prepLower();v[0]=1;v[1]=n;v[2]=a; if(a<=M[1][n])rec(3,all);cout<<"n="<<n<<" r="<<r<<" c3range="<<c3min<<":"<<c3max<<" total="<<total<<" bad="<<bad<<endl;}
