// Exact BFS-label enumeration and matching prefilter. C++17.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
int n,A[21][21],r[21],N[21][3],masks[21],ALL,stamp=0;
vector<int> seen;vector<signed char> val;int bad[21][21];long long graphs=0,fc=0,cand=0;int perm[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
bool pm(int m){if(!m)return true;if(seen[m]==stamp)return val[m];seen[m]=stamp;int u=__builtin_ctz(m),d=4;for(int z=m;z;z&=z-1){int v=__builtin_ctz(z),a=__builtin_popcount(m&masks[v]);if(a<d){u=v;d=a;if(d<=1)break;}}int rest=m^(1<<u),t=masks[u]&rest;for(;t;t&=t-1){int b=t&-t;if(pm(rest^b))return val[m]=1;}return val[m]=0;}
bool pairable(int m){if(!m)return true;int v=__builtin_ctz(m);m^=1<<v;for(int z=m;z;z&=z-1){int w=__builtin_ctz(z);if(bad[v][w]&&pairable(m^(1<<w)))return true;}return false;}
void visit(){++graphs;++stamp;for(int i=0;i<n;++i){int d=0;int m=0;for(int j=0;j<n;++j)if(A[i][j]){m|=1<<j;for(int k=0;k<A[i][j];++k)N[i][d++]=j;}masks[i]=m;if(__builtin_popcount(m)<2)return;}
for(int i=0;i<n;++i)if(!pm(ALL^(1<<i)))return;++fc;
for(int v=1;v<n;++v){for(int w=v+1;w<n;++w){bad[v][w]=0;if(A[v][w])continue;bool ok[3][3];for(int i=0;i<3;++i)for(int j=0;j<3;++j){int a=N[v][i],b=N[w][j];ok[i][j]=(a==b)||(!pm(ALL^((1<<a)|(1<<w)|(1<<b)))&&!pm(ALL^((1<<b)|(1<<v)|(1<<a))));}for(int k=0;k<6;++k)if(ok[0][perm[k][0]]&&ok[1][perm[k][1]]&&ok[2][perm[k][2]]){bad[v][w]=1;break;}}}
if(!pairable(ALL^1))return;++cand;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)cout<<A[i][j];cout<<'\n';}
void row(int i,int k);
void fillrow(int i,int k,int k2,int start,int d,int lastnew){if(d==0){if(k2<=i+1&&k2!=n)return;int sm=0,mx=0;for(int j=i+1;j<n;++j){sm+=r[j];mx=max(mx,r[j]);}if(mx>sm-mx)return;row(i+1,k2);return;}for(int j=start;j<n&&j<=k2;++j){if(!r[j])continue;bool newv=j>=k;int mult=A[i][j];if(newv&&j>k&&mult>=A[i][j-1])continue;int kk=max(k2,j+1);++A[i][j];++A[j][i];--r[j];fillrow(i,k,kk,j,d-1,lastnew);++r[j];--A[i][j];--A[j][i];}}
void row(int i,int k){if(i==n){if(k==n)visit();return;}if(i>=k)return;int d=r[i];r[i]=0;fillrow(i,k,k,i+1,d,-1);r[i]=d;}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):15;if(n<3||n>17||n%2==0)return 2;ALL=(1<<n)-1;seen.resize(1<<n);val.resize(1<<n);for(int i=1;i<n;++i)r[i]=3;r[1]=r[2]=2;A[0][1]=A[1][0]=A[0][2]=A[2][0]=1;row(1,3);cerr<<n<<" generated "<<graphs<<" FC labelled "<<fc<<" candidate labelled "<<cand<<endl;}
