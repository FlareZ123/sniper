#include <array>
#include <vector>
#include <cassert>
#include <algorithm>
#include <iostream>
#include <chrono>
#include <cstdint>
using namespace std;
using Mask=array<uint64_t,4>;
const int N=243;
int p3[]={1,3,9,27,81,243};
int add[N][N],neg[N],twice[N],mul[27][27],inv[27];
int trace(int a);
int power(int a,int e){int r=1;while(e){if(e&1)r=mul[r][a];a=mul[a][a];e/=2;}return r;}
int trace(int a){return add[add[a][power(a,3)]][power(a,9)];}
int F(int a,int w){int a3=power(a,3),ws=power(w,3),ws2=power(w,9);return add[add[mul[a3][w]][mul[mul[power(6,9)][power(power(a,9),3)]][ws]]][add[mul[mul[14][a3]][ws2]][mul[mul[10][a3]][ws]]];}
int R(int a,int x,int w){return add[mul[a][x]][F(a,w)]+27*(mul[a][w]/3);}
int E[2];
vector<Mask> forb[5];
vector<array<int,5>> solutions;
uint64_t nodes[6]={};
Mask full={~0ull,~0ull,~0ull,(1ull<<51)-1};
int cols[5];
int eval[6][N];
bool complete(const Mask& m){return m==full;}
void dfs(int j){++nodes[j];if(j==5){solutions.push_back({cols[0],cols[1],cols[2],cols[3],cols[4]});return;}Mask m={};int sz=p3[j];for(int z=0;z<sz;z++){auto &f=forb[j][z*N+eval[j][z]];for(int u=0;u<4;u++)m[u]|=f[u];if(complete(m))return;}for(int k=0;k<4;k++){uint64_t ok=full[k]&~m[k];while(ok){int bit=__builtin_ctzll(ok);ok&=ok-1;int c=64*k+bit;if(j==0&&c%27!=0)continue;cols[j]=c;for(int z=0;z<sz;z++){eval[j+1][z]=eval[j][z];eval[j+1][z+sz]=add[eval[j][z]][c];eval[j+1][z+2*sz]=add[eval[j][z]][twice[c]];}dfs(j+1);}}}
int main(){for(int a=0;a<N;a++){int c=0;for(int j=0;j<5;j++)c+=((3-a/p3[j]%3)%3)*p3[j];neg[a]=c;twice[a]=c;for(int b=0;b<N;b++){int s=0;for(int j=0;j<5;j++)s+=((a/p3[j]+b/p3[j])%3)*p3[j];add[a][b]=s;}}for(int a=0;a<27;a++)for(int b=0;b<27;b++){int c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]=(c[i+j]+a/p3[i]%3*(b/p3[j]%3))%3;for(int j=4;j>=3;j--){c[j-3]=(c[j-3]+2*c[j])%3;c[j-2]=(c[j-2]+c[j])%3;}mul[a][b]=c[0]+3*c[1]+9*c[2];if(mul[a][b]==1)inv[a]=b;}for(int a=1;a<27;a++)assert(inv[a]);vector<int> X;for(int a=0;a<27;a++)if(trace(a)==0)X.push_back(a);assert(X.size()==9);E[0]=X[1];E[1]=0;for(int a:X)if(a!=0&&a!=E[0]&&a!=twice[E[0]]){E[1]=a;break;}assert(E[1]);cerr<<"E basis "<<E[0]<<","<<E[1]<<"\n";
for(int j=0;j<5;j++){int sz=p3[j];forb[j].resize(sz*N);for(int z=0;z<sz;z++){int v=z+sz;int x=add[mul[v%3][E[0]]][mul[v/3%3][E[1]]],w=v/9;vector<int> S;for(int a=0;a<27;a++)S.push_back(R(a,x,w));sort(S.begin(),S.end());assert(unique(S.begin(),S.end())==S.end());for(int y=0;y<N;y++)for(int s:S){int t=add[s][neg[y]];forb[j][z*N+y][t/64]|=1ull<<(t%64);}}}
// all R_a are additive over F3, so every compatible matrix translation orbit has
// exactly one first column with top component zero.
dfs(0);cerr<<"nodes";for(int j=0;j<6;j++)cerr<<" "<<nodes[j];cerr<<"\n";cerr<<"normalized "<<solutions.size()<<" full "<<27*solutions.size()<<"\n";
int holes=0,firstv=-1,firstw=-1;for(int j=0;j<5;j++)for(int z=0;z<p3[j];z++){int v=z+p3[j],x=add[mul[v%3][E[0]]][mul[v/3%3][E[1]]],w=v/9;bool seen[N]={};vector<int>S;for(int a=0;a<27;a++){int r=R(a,x,w);S.push_back(r);seen[r]=true;}for(auto&c:solutions){int y=0;for(int i=0;i<5;i++){int b=v/p3[i]%3;if(b)y=add[y][b==1?c[i]:twice[c[i]]];}for(int s:S)seen[add[y][s]]=true;}for(int y=0;y<N;y++)if(!seen[y]){if(firstv<0){firstv=v;firstw=y;}holes++;}}
cerr<<"holes "<<holes<<" first "<<firstv<<","<<firstw<<"\n";
for(auto &c:solutions){for(int i=0;i<5;i++)cout<<c[i]<<(i==4?'\n':' ');}
}
