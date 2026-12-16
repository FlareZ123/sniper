#include <bits/stdc++.h>
using namespace std;const int n=17,a=11,m=6,R=8,cap=237,ld=1,lp=6,INF=100000;using H=array<int,6>;
int C2(int x){return x*(x-1)/2;}
int star[12][6][6][3][3][6];
void prep(){for(int h=3;h<=a;h++)for(int c1=0;c1<m;c1++)for(int c2=0;c1+c2<m;c2++)for(int k4=1;k4<=2;k4++)for(int k5=1;k5<=k4;k5++)for(int u=0;u<=5;u++){
 int L=0;for(int r=0;r<a;r++){vector<int>w={2*(r-ld),2*(r-h)};for(int s=0;s<a;s++)if(s!=r)w.push_back(r+s-lp);for(int i=0;i<c1;i++)w.push_back(2*(r-1));for(int i=0;i<c2;i++)w.push_back(2*(r-2));sort(w.begin(),w.end());int p=0;for(int v:w)p-=min(v,0);int b=INF;int top=min(u,r<k5?5:r<k4?4:3);for(int k=0;k<=min(top,(int)w.size());k++){if(k||r>=h)b=min(b,p);if(k<(int)w.size())p+=w[k];}L+=b;}star[h][c1][c2][k4][k5][u]=L;
}}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);prep();H g[6];long long T=0,ex=0,cnt[6]={},byweak[3]={};while(cin>>g[0][0]){for(int j=1;j<36;j++)cin>>g[j/6][j%6];int M=0,c1=0,c2=0,k4=1,k5=1;for(int b=0;b<m;b++){for(int z:g[b])M+=C2(z);if(b){c1+=g[b][0]==1;c2+=g[b][0]==2;k4+=g[b][b]<=4;k5+=g[b][b]<=3;}}assert(k4<=2&&k5<=2);T++;int h=0;for(;h<=5;h++)if(star[g[0][0]][c1][c2][k4][k5][h]<=2*(cap-M))break;if(h>5){ex++;byweak[k4]++;}else{cnt[h]++;for(int b=0;b<m;b++)for(int z=0;z<m;z++)cout<<g[b][z]<<(b==m-1&&z==m-1?'\n':' ');}}
 cerr<<"FINAL T="<<T<<" ex="<<ex<<" minstar ";for(int s=0;s<6;s++)cerr<<s<<":"<<cnt[s]<<",";cerr<<" byweak "<<byweak[1]<<","<<byweak[2]<<endl;}
