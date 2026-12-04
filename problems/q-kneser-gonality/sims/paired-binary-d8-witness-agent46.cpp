#include <array>
#include <cassert>
#include <iostream>
using namespace std;
int m[16][16],p[256][256],ell[256],delta,rho;
int mul(int a,int b){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&16)a^=19;}return x;}
int trace(int a){int r=0;for(int j=0;j<4;j++){r^=a;a=m[a][a];}assert(r<2);return r;}
int kmul(int a,int b){int u=a&15,v=a>>4,x=b&15,y=b>>4;return (m[u][x]^m[delta][m[v][y]])|((m[u][y]^m[v][x]^m[v][y])<<4);}
int main(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)m[a][b]=mul(a,b);for(int rep=0;rep<3;rep++){int ds[3]={8,9,8},rs[3]={8,11,9};delta=ds[rep];rho=rs[rep];assert(trace(delta)==1&&trace(rho)==1);for(int a=0;a<256;a++){ell[a]=trace(m[rho][a&15]);for(int b=0;b<256;b++)p[a][b]=kmul(a,b);if(a){int count=0;for(int b=1;b<256;b++)if(p[a][b]==1)count++;assert(count==1);}}
 // L=F2[z]/(z^4+z+1), K=L[theta]/(theta^2+theta+delta).
 // t=u+v theta encoded as u+16v. ell(t)=Tr_L(rho*u).
 int x[8]={1,2,4,8,16,32,64,128};
 int ys[3][8]={{1,237,123,21,93,114,68,246},{1,178,233,39,216,141,21,119},{1,150,234,132,118,174,230,102}};int* y=ys[rep];
 int T[256],C[256],wq[256];for(int i=0;i<256;i++)T[i]=C[i]=-1;bool seenT[256]={0};
 for(int i=0;i<256;i++){int u=0,v=0;for(int j=0;j<8;j++)if(i>>j&1){u^=x[j];v^=y[j];}assert(T[u]==-1&&!seenT[v]&&ell[u]==ell[v]);T[u]=v;seenT[v]=1;if(!ell[u]){assert(C[u^v]==-1);C[u^v]=u;}}
 assert(T[1]==1);for(int u=1;u<256;u++)assert((p[u][T[u]]&15)!=0);
 for(int w=0;w<256;w++){int v=w;for(int j=0;j<4;j++)v=p[v][v];wq[w]=v;assert((p[w][v]>>4)==0);}
 // Four cosets with representatives zero, (I,theta w^16),
 // (C,2 theta w^16), and their sum. Check each graph evaluation directly.
 long long tests=0;for(int x=0;x<256;x++)if(!ell[x])for(int w=0;w<256;w++)if(x||w){bool seen[65536]={0};for(int j=0;j<4;j++)for(int a=0;a<256;a++){int aw=p[a][w],high=aw^ell[aw],low=p[a][x]^p[p[a][a]][w];if(j&1){high^=x;low^=p[16][wq[w]];}if(j&2){high^=C[x];low^=p[32][wq[w]];}assert(!ell[high]);int v=high+256*low;assert(!seen[v]);seen[v]=1;tests++;}}
 assert(tests==32767LL*1024);cout<<"PASS delta="<<delta<<" rho="<<rho<<" direct evaluations="<<tests<<" cosets=4 isolates=512\n"; }
}
