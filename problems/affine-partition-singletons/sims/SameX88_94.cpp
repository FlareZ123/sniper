#include <array>
#include <cstdint>
#include <iostream>
using namespace std;
constexpr int p=11;int pw[p][5],inv[p],y[p],L[3][3],trip[p][p][p][3];
long long choices=0,quadok=0,cubicok=0,valid[3]={};
int mod(int x){x%=p;return x<0?x+p:x;}
void rec(int x,int s1,int s2,int s3){
 if(x==8){++choices;int S[3]={s1,s2,s3};for(int i=0;i<3;++i)y[i+8]=mod(-L[i][0]*S[0]-L[i][1]*S[1]-L[i][2]*S[2]);
  int u1=0,u2=0,u3=0;for(int u=1;u<p;++u){u1+=u*pw[y[u]][2];u2+=pw[u][2]*pw[y[u]][2];u3+=u*pw[y[u]][3];}if(u1%p||u2%p)return;++quadok;if(u3%p)return;++cubicok;
  int m[5]={};for(int u=1;u<p;++u)for(int j=1;j<=4;++j)m[j]+=pw[y[u]][j];
  for(int g=0;g<3;++g){int S1=mod(-m[1]),S2=mod(2*g-m[2]),S3=mod(-m[3]);const auto &tr=trip[S1][S2][S3];if(tr[0]<0)continue;if(mod(m[4]+pw[tr[0]][4]+pw[tr[1]][4]+pw[tr[2]][4]-2*g*g))continue;
   int pts[13]={tr[0],tr[1],tr[2]};for(int u=1;u<p;++u)pts[u+2]=11*u+y[u];bool ok=true;
   for(int d=0;d<12;++d){int cnt[p]={};for(int P:pts){int z=d==11?P%11:(P/11+d*(P%11))%11;if(++cnt[z]>8)ok=false;}}if(!ok)continue;
   ++valid[g];cout<<g;for(int P:pts)cout<<' '<<P;cout<<'\n';
  }return;
 }
 for(int z=0;z<p;++z){y[x]=z;rec(x+1,s1+x*z,s2+pw[x][2]*z,s3+pw[x][3]*z);}
}
int main(){for(int i=0;i<p;++i){pw[i][0]=1;for(int j=1;j<=4;++j)pw[i][j]=pw[i][j-1]*i%p;for(int j=1;j<p;++j)if(i*j%p==1)inv[i]=j;for(int j=0;j<p;++j)for(int k=0;k<p;++k)trip[i][j][k][0]=-1;}
 // Invert the 3x3 matrix [x^i] at x=8,9,10, i=1,2,3.
 int A[3][6]={};for(int i=0;i<3;++i){for(int j=0;j<3;++j)A[i][j]=pw[j+8][i+1];A[i][i+3]=1;}
 for(int i=0;i<3;++i){int k=i;while(k<3&&A[k][i]==0)++k;if(k==3)return 2;for(int j=0;j<6;++j)swap(A[k][j],A[i][j]);int z=inv[A[i][i]];for(int j=0;j<6;++j)A[i][j]=mod(A[i][j]*z);for(int h=0;h<3;++h)if(h!=i){z=A[h][i];for(int j=0;j<6;++j)A[h][j]=mod(A[h][j]-z*A[i][j]);}}
 for(int i=0;i<3;++i)for(int j=0;j<3;++j)L[i][j]=A[i][j+3];
 for(int a=0;a<p;++a)for(int b=a+1;b<p;++b)for(int c=b+1;c<p;++c){int s1=(a+b+c)%p,s2=(pw[a][2]+pw[b][2]+pw[c][2])%p,s3=(pw[a][3]+pw[b][3]+pw[c][3])%p;auto &tr=trip[s1][s2][s3];if(tr[0]>=0)return 3;tr[0]=a;tr[1]=b;tr[2]=c;}
 rec(1,0,0,0);cerr<<"choices="<<choices<<" quad="<<quadok<<" cubic="<<cubicok<<" valid="<<valid[0]<<","<<valid[1]<<","<<valid[2]<<'\n';}
