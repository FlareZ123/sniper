#include <bits/stdc++.h>
using namespace std;using Z=__int128_t;const int R=39,H=50;
Z choose(int n,int k){Z v=1;for(int i=1;i<=k;i++)v=v*(n-i+1)/i;return v;}
int mod(int x,int q){int a=x%q;return a<0?a+q:a;}
bool feasible(vector<vector<int>> A,vector<int>b){int m=A.size(),n=A[0].size(),q=8;auto vp=[](int x){if(!x)return 3;int v=0;while(!(x&1))x>>=1,v++;return v;};int k=0;for(;k<min(m,n);k++){int v=3,i0=-1,j0=-1;for(int i=k;i<m;i++)for(int j=k;j<n;j++)if(vp(A[i][j])<v)v=vp(A[i][j]),i0=i,j0=j;if(v==3)break;swap(A[k],A[i0]);swap(b[k],b[i0]);for(auto&r:A)swap(r[k],r[j0]);int g=1<<v,u=A[k][k]/g;assert(u&1);for(auto&x:A[k])x=x*u%q;b[k]=b[k]*u%q;assert(A[k][k]==g);if(b[k]%g)return false;for(int i=k+1;i<m;i++){int t=A[i][k]/g;for(int j=k;j<n;j++)A[i][j]=mod(A[i][j]-t*A[k][j],q);b[i]=mod(b[i]-t*b[k],q);}for(int j=k+1;j<n;j++){int t=A[k][j]/g;for(int i=0;i<m;i++)A[i][j]=mod(A[i][j]-t*A[i][k],q);}}
for(int i=k;i<m;i++)if(b[i])return false;return true;}
int main(){int a[25];fill(a,a+25,3);a[0]+=2;a[1]++;int b[25],total=0,exact=0,pass=0;Z N=choose(78,39);int target=int(N/50%16);
while(cin>>b[0]){for(int x=1;x<25;x++)cin>>b[x];total++;Z F[40][25]={};F[0][0]=1;int d=0;for(int x=0;x<25;x++)for(int j=0;j<a[x];j++){d++;int s=j<b[x]?-1:1;for(int k=min(d,R);k>0;k--)for(int y=0;y<25;y++)F[k][y]+=s*F[k-1][mod(y-x,25)];}bool ok=true;for(int y=0;y<25;y++)if(F[R][y])ok=false;if(!ok)continue;exact++;
 int n[50]={};for(int x=0;x<25;x++){n[x+25*(x%2)]=a[x]-b[x];n[x+25*(1-x%2)]=b[x];}int G[40][50]={};G[0][0]=1;d=0;for(int x=0;x<50;x++)for(int j=0;j<n[x];j++){d++;for(int k=min(d,R);k>0;k--)for(int y=0;y<50;y++)G[k][y]=(G[k][y]+G[k-1][mod(y-x,50)])%16;}
 vector<int>ids;for(int x=0;x<50;x++)if(n[x])ids.push_back(x);vector<vector<int>> D(50,vector<int>(ids.size()));vector<int>rhs(50);for(int y=0;y<50;y++){assert(G[R][y]==target);rhs[y]=target*(y%2+7)%16;}
 for(int j=0;j<(int)ids.size();j++){int x=ids[j],E[50]={1},V[50];for(int k=1;k<39;k++){for(int y=0;y<50;y++)V[y]=mod(G[k][y]-E[mod(y-x,50)],16);copy(V,V+50,E);}for(int y=0;y<50;y++){int z=E[mod(y-x,50)];D[y][j]=z%8;rhs[y]=mod(rhs[y]-z*n[x]*(x%2),16);}}
 if(any_of(rhs.begin(),rhs.end(),[](int x){return x&1;}))continue;for(int &x:rhs)x/=2;if(!feasible(D,rhs))continue;pass++;for(int x=0;x<25;x++)cout<<b[x]<<(x==24?'\n':' ');
}cerr<<"total "<<total<<" exact "<<exact<<" primary pass "<<pass<<'\n';}
