#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
constexpr int p=17;int mod(int x){x%=17;return x<0?x+17:x;}
int need[17],cap[7][17],a[7],b[7],row[17][7][17];long long nodes;int sol[17][17];
int maxv(int x,int y){int m=2;for(int j=0;j<7;j++)m=min(m,cap[j][row[x][j][y]]);return m;}
int countways(int x){int c[6]={1,0,0,0,0,0};for(int y=0;y<17;y++){int m=maxv(x,y);for(int k=need[x];k>=0;k--)for(int j=1;j<=m&&j<=k;j++)c[k]+=c[k-j];}return c[need[x]];}
bool dfs(unsigned xs);bool pick(unsigned xs,int x,int y,int k){if(!k)return dfs(xs);if(y==17)return false;int m=min(maxv(x,y),k);for(int n=m;n>=0;n--){sol[x][y]=n;for(int j=0;j<7;j++)cap[j][row[x][j][y]]-=n;bool ok=pick(xs,x,y+1,k-n);for(int j=0;j<7;j++)cap[j][row[x][j][y]]+=n;if(ok)return true;}sol[x][y]=0;return false;}
bool dfs(unsigned xs){++nodes;if(!xs)return true;int x=-1,c=1000000000;for(unsigned r=xs;r;r&=r-1){int z=__builtin_ctz(r),n=countways(z);if(n<c){x=z;c=n;if(c<=1)break;}}if(!c)return false;return pick(xs^(1u<<x),x,0,need[x]);}
int main(){while(cin>>need[0]){for(int i=1;i<17;i++)cin>>need[i];for(int j=0;j<7;j++){cin>>a[j]>>b[j];assert(b[j]);for(int r=0;r<17;r++)cin>>cap[j][r];for(int x=0;x<17;x++)for(int y=0;y<17;y++)row[x][j][y]=mod(a[j]*x+b[j]*y);}nodes=0;cout<<dfs((1u<<17)-1)<<" "<<nodes<<endl;}}
