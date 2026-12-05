#include <array>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
int mul(int a,int b,int mod){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&32)a^=mod;}return c;}
int rank2(const vector<int>& a){array<int,5> piv{};int r=0;for(int z:a){for(int j=4;j>=0;j--)if(z&(1<<j)){if(piv[j])z^=piv[j];else{piv[j]=z;++r;break;}}}return r;}
void check(vector<vector<int>> G,int mod,int block){int k=G.size(),n=G[0].size();array<array<int,32>,32> t{};for(int a=0;a<32;a++)for(int b=0;b<32;b++)t[a][b]=mul(a,b,mod);map<int,long long> hist;long long cnt=0;for(int first=0;first<k;first++){int lim=1<<(5*(k-first-1));for(int u=0;u<lim;u++){vector<int>x(k),y(n);x[first]=1;for(int j=first+1;j<k;j++)x[j]=(u>>(5*(j-first-1)))&31;for(int j=0;j<k;j++)for(int i=0;i<n;i++)y[i]^=t[x[j]][G[j][i]];int w=rank2(vector<int>(y.begin(),y.begin()+block));for(int i=block;i<n;i++)w+=y[i]!=0;hist[w]++;cnt++;}}cout<<"mod="<<mod<<" k="<<k<<" n="<<n<<" normalized="<<cnt<<" histogram:";for(auto [w,c]:hist)cout<<" "<<w<<":"<<c;cout<<"\n";if(hist.begin()->first!=n-k+1)exit(1);}
int main(){check({{2,1,0,0,0,6,18,15},{4,0,1,0,0,20,9,31},{8,0,0,1,0,2,6,22},{16,0,0,0,1,29,11,18}},37,5);int mod=41; // x^5+x^3+1; reciprocal of x^5+x^2+1
vector<vector<int>> M(5,vector<int>(5));for(int j=0;j<5;j++){M[j][0]=1<<j;for(int s=1;s<5;s++)M[j][s]=mul(M[j][s-1],M[j][s-1],mod);}for(int omit=1;omit<5;omit++){vector<vector<int>> G(4,vector<int>(8));for(int j=1;j<5;j++){G[j-1][0]=1<<j;G[j-1][j]=1;int col=5;for(int s=1;s<5;s++)if(s!=omit)G[j-1][col++]=M[j][s]^M[j][0];}cout<<"omit="<<omit<<" ";check(G,mod,5);}vector<vector<int>> G(4,vector<int>(9));for(int j=1;j<5;j++){G[j-1][0]=1<<j;G[j-1][j]=1;for(int s=1;s<5;s++)G[j-1][s+4]=M[j][s]^M[j][0];}check(G,mod,5);}
