#include <algorithm>
#include <array>
#include <iostream>
#include <vector>
using namespace std;
// Graph bipartition p and n-p; fix a square on vertices 0,1,p,p+1.
// Find graphs with gated base square and exactly 3 medico vertices, all on square.
int main(){for(int n=4;n<=10;n++){long long total=0;bool found=false;for(int p=2;p<=n/2;++p){int q=n-p;unsigned sq=3u|(3u<<q),max=1u<<(p*q);for(unsigned m=0;m<max;++m){if((m&sq)!=sq || __builtin_popcount(m)<n-1)continue;int d[10][10];for(int i=0;i<n;++i)for(int j=0;j<n;++j)d[i][j]=(i==j?0:n+1);for(int i=0;i<p;++i)for(int j=0;j<q;++j)if((m>>(i*q+j))&1)d[i][p+j]=d[p+j][i]=1;for(int k=0;k<n;++k)for(int i=0;i<n;++i)for(int j=0;j<n;++j)d[i][j]=min(d[i][j],d[i][k]+d[k][j]);bool conn=true;for(int i=0;i<n;++i)conn&=d[0][i]<=n-1;if(!conn)continue;int S[]={0,1,p,p+1};bool gated=true;for(int x=0;x<n&&gated;++x){int count=0;for(int g:S){bool ok=true;for(int s:S)ok&=(d[x][s]==d[x][g]+d[g][s]);count+=ok;}gated=(count==1);}if(!gated)continue;++total;int rmask=0;for(int r=0;r<n;++r){bool ok=true;for(int a=0;a<n&&ok;++a)for(int b=a+1;b<n&&ok;++b){int count=0;for(int c=0;c<n;++c)count+=(d[r][c]+d[c][a]==d[r][a]&&d[r][c]+d[c][b]==d[r][b]&&d[a][c]+d[c][b]==d[a][b]);ok=count==1;}if(ok)rmask|=1<<r;}int smask=(1<<0)|(1<<1)|(1<<p)|(1<<(p+1));if(__builtin_popcount(rmask)==3&&(rmask&~smask)==0){cout<<"FOUND n="<<n<<" p="<<p<<" roots="<<rmask<<" edges=";for(int i=0;i<p;++i)for(int j=0;j<q;++j)if((m>>(i*q+j))&1)cout<<i<<"-"<<p+j<<",";cout<<"\n";found=true;break;}}
if(found)break;}cout<<"n="<<n<<" gated candidates="<<total<<"\n";if(found)break;}}
