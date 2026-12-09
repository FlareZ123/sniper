#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using ll=long long;using B=boost::multiprecision::cpp_int;
constexpr int K=16;pair<int,int> dirs[K]={{1,0},{-1,0},{0,1},{0,-1},{1,1},{1,-1},{-1,1},{-1,-1},{2,1},{2,-1},{-2,1},{-2,-1},{1,2},{1,-2},{-1,2},{-1,-2}};using Z=array<ll,K>;
int n,r,m,h,C[20][20];Z tab[20][20],lower[20][20][20];vector<int>d;ll tested=0,passed=0;vector<int>sz,sm,mn;int ecap;
void check(){++tested;Z total=tab[0][r];for(int i=0;i<m;i++)for(int k=0;k<K;k++)total[k]+=tab[1][d[i]][k];int sum=accumulate(d.begin(),d.end(),0);if(C[r][2]+sum>ecap)return;
 sm[0]=0;mn[0]=r;for(int S=1;S<(1<<m);S++){int j=__builtin_ctz((unsigned)S),T=S&(S-1),s=sz[S];sm[S]=sm[T]+d[j];mn[S]=min(mn[T],d[j]);if(s==1||s>r)continue;int lo=max(0,sm[S]-(s-1)*r),hi=min(mn[S],r-s);if(lo>hi)continue;for(int k=0;k<K;k++)total[k]+=min(0LL,lower[s][lo][hi][k]);}for(ll v:total)if(v>0)return;++passed;for(int x:d)cout<<x<<" ";cout<<"\n";}
void rec(int i,int l){if(i==m){check();return;}for(int x=l;x<r;x++){d[i]=x;rec(i+1,x);}}
int main(int argc,char**argv){n=atoi(argv[1]);r=atoi(argv[2]);m=n-r;h=atoi(argv[3]);for(int i=0;i<20;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}ll pw[20]={1};for(int i=1;i<=r/2;i++)pw[i]=pw[i-1]*h;for(int s=0;s<=m;s++)for(int a=0;a<=r-s;a++){ll R=0,I=0;for(int j=0;j<=a;j++){int k=s+j;ll z=C[a][j]*pw[r/2-k/2];if(k/2&1)z=-z;(k&1?I:R)+=z;}for(int k=0;k<K;k++)tab[s][a][k]=dirs[k].first*R+dirs[k].second*I;}
 for(int s=1;s<=m;s++)for(int l=0;l<=r-s;l++)for(int u=l;u<=r-s;u++)for(int k=0;k<K;k++){ll v=LLONG_MAX;for(int a=l;a<=u;a++)v=min(v,tab[s][a][k]);lower[s][l][u][k]=v;}
 ecap=C[n][2]-(n-1);d.resize(m);sz.resize(1<<m);sm.resize(1<<m);mn.resize(1<<m);for(int S=1;S<(1<<m);S++)sz[S]=__builtin_popcount((unsigned)S);rec(0,0);cerr<<"n="<<n<<" r="<<r<<" h="<<h<<" tested="<<tested<<" passed="<<passed<<endl;}
