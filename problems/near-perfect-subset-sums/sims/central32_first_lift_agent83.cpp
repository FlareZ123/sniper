#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
constexpr int M=42,R=32,Q=441;
using A=array<uint16_t,M>;
const long long N=1832624140942590534LL;
int inv(int a,int p){for(int i=1;i<p;i++)if(a*i%p==1)return i;assert(false);return 0;}
bool check(const vector<int>&labs,const A&n,const uint16_t D[M][M],int p){int d=labs.size(),q=p*p;int a[M][M+1]{};for(int y=0;y<M;y++){int x=(N/M%q)*(y%p);for(int j=0;j<d;j++){int i=labs[j];a[y][j]=D[y][j]%p;x-=(D[y][j]%q)*n[i]*(i%p);}x%=q;if(x<0)x+=q;assert(x%p==0);a[y][d]=x/p;}
int k=0;for(int j=0;j<d;j++){int i=k;while(i<M&&!a[i][j])i++;if(i==M)continue;for(int h=j;h<=d;h++)swap(a[k][h],a[i][h]);int z=inv(a[k][j],p);for(int h=j;h<=d;h++)a[k][h]=a[k][h]*z%p;for(i=k+1;i<M;i++)if((z=a[i][j]))for(int h=j;h<=d;h++)a[i][h]=(a[i][h]+p*p-z*a[k][h])%p;k++;}
for(int y=k;y<M;y++)if(a[y][d])return false;return true;}
void add(A&a,const A&b,int x){int y=0;for(;y<x;y++){uint16_t z=a[y]+b[y+M-x];a[y]=z>=Q?z-Q:z;}for(;y<M;y++){uint16_t z=a[y]+b[y-x];a[y]=z>=Q?z-Q:z;}}
A sub(A a,const A&b,int x){int y=0;for(;y<x;y++){int z=a[y]-b[y+M-x];a[y]=z<0?z+Q:z;}for(;y<M;y++){int z=a[y]-b[y-x];a[y]=z<0?z+Q:z;}return a;}
int main(){int ex,b[21];long long t=0,g3=0,g7=0,g=0;while(scanf("%d",&ex)==1){for(int i=0;i<21;i++)assert(scanf("%d",&b[i])==1);A n{};for(int i=0;i<21;i++){int c=3;if(i==0)c=ex?7:4;if(ex&&(i==3||i==6||i==12))c=2;n[i+21*(i%2)]=c-b[i];n[i+21*(1-i%2)]=b[i];}
A a[R+1]{};a[0][0]=1;vector<int>labs;int d=0;for(int x=0;x<M;x++){if(n[x])labs.push_back(x);for(int j=0;j<n[x];j++){d++;for(int k=min(d,R);k>0;k--)add(a[k],a[k-1],x);}}assert(d==64);for(int y=0;y<M;y++)assert(a[R][y]==N/M%Q);uint16_t D[M][M]{};int j=0;for(int x:labs){A s=a[0];for(int k=1;k<R;k++)s=sub(a[k],s,x);for(int y=0;y<M;y++)D[y][j]=s[(y+M-x)%M];j++;}bool p3=check(labs,n,D,3),p7=check(labs,n,D,7);t++;g3+=p3;g7+=p7;if(p3&&p7){g++;printf("%d",ex);for(int i=0;i<21;i++)printf(" %d",b[i]);puts("");}if(t%5000==0)fprintf(stderr,"%lld %lld %lld %lld\n",t,g3,g7,g);}
fprintf(stderr,"FINAL %lld %lld %lld %lld\n",t,g3,g7,g);}
