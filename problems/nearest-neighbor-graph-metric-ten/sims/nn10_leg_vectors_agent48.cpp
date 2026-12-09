#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
constexpr int N=10;
int l[N],a[N],pref[N+1];
long long counts[19][8];
void test(int W){
 int T=min(W/2,18); if(T<10)return;
 counts[T][0]++;
 copy(l,l+N,a); sort(a,a+N,greater<int>());
 if(a[0]*2>T)return;
 for(int k=1;k<N;k++){
   int s=0;for(int j=k;j<min(2*k,N);j++)s+=a[j];if(2*s>T)return;
 }
 for(int k=2;k<=a[0];k++){
   int m=count_if(a,a+N,[&](int t){return t>=k;});if(m>=2&&m*k>T)return;
 }
 counts[T][1]++;
 // A geodesic from i to i+1 has only previously visited internal points.
 for(int i=1;i<N-1;i++){
   int vals[N],limits[N],m=l[i]-1;
   if(!m)continue;
   copy(l,l+i,vals); sort(vals,vals+i);
   for(int h=1;h<=m;h++)limits[h-1]=min(h,m+1-h);
   sort(limits,limits+m);
   for(int j=0;j<m;j++)if(vals[j]>limits[j])return;
 }
 {int vals[N],m=l[N-1]-1;copy(l+1,l+N-1,vals);sort(vals,vals+N-2);for(int j=0;j<m;j++)if(vals[j]>j+1)return;}
 counts[T][2]++;
 pref[0]=0;for(int i=0;i<N;i++)pref[i+1]=pref[i]+l[i];
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
   int z=(i==0&&j==N-1)?max(l[0],l[N-1]):l[i];
   int p=pref[j]-pref[i];if(min(p,W-p)<z)return;
 }
 counts[T][3]++;
 int D[N][N];for(int i=0;i<N;i++)for(int j=0;j<N;j++){
   if(i==j)D[i][j]=0;else{int u=min(i,j),v=max(i,j);D[i][j]=((u==0&&v==N-1)?max(l[u],l[N-1]):l[u])==1?1:99;}
 }
 for(int k=0;k<N;k++)for(int i=0;i<N;i++)for(int j=0;j<N;j++)D[i][j]=min(D[i][j],D[i][k]+D[k][j]);
 for(int i=0;i<N;i++)if(D[i][(i+1)%N]>l[i])return;
 counts[T][4]++;
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
   int lower=(i==0&&j==N-1)?max(l[i],l[N-1]):l[i];D[i][j]=D[j][i]=max(D[i][j],lower);
 }
 // Cheapest Hamilton cycle of lower matrix, ignoring triangle inequalities.
 int dp[1<<(N-1)][N]; for(auto &row:dp)fill(row,row+N,999); dp[0][0]=0;
 for(int m=0;m<(1<<(N-1));m++)for(int v=0;v<N;v++)if(dp[m][v]<999){
   for(int u=1;u<N;u++)if(!(m&(1<<(u-1)))){int &x=dp[m|(1<<(u-1))][u];x=min(x,dp[m][v]+D[v][u]);}
 }
 int b=999;for(int v=1;v<N;v++)b=min(b,dp[(1<<(N-1))-1][v]+D[v][0]);
 if(b>T)return;
 counts[T][5]++;
 for(int i=0;i<N;i++)cout<<l[i]<<' ';cout<<W<<' '<<T<<' '<<b<<'\n';
}
void rec(int i,int W){if(i==N){test(W);return;}for(int k=1;k<=min(9,i+1);k++){l[i]=k;rec(i+1,W+k);}}
int main(){rec(0,0);for(int t=10;t<=18;t++){cerr<<t;for(int j=0;j<6;j++)cerr<<' '<<counts[t][j];cerr<<'\n';}}
