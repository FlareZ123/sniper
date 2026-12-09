// Exact interpolation test for a one-pair deletion retaining the period line.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
constexpr int K=15; using Row=array<int8_t,K+1>;
int av[125][125],neg[125],mv[5][125],qval[125],Y[12]={17,17,23,23,55,55,80,80,68,68,93,93};
vector<int> masks; int sumY[4096]; int inv[5]={0,1,3,2,4};
int mod(int x){return (x%5+5)%5;}
int add(int a,int b){int r=0,m=1;for(int j=0;j<3;j++){r+=(a%5+b%5)%5*m;m*=5;a/=5;b/=5;}return r;}
int mul(int a,int t){int r=0,m=1;for(int j=0;j<3;j++){r+=(a%5*t)%5*m;m*=5;a/=5;}return r;}
struct Aff {array<Row,K> a{};array<bool,K> used{};int rank=0;
 bool add(Row v){for(int j=0;j<K;j++)if(v[j]){if(used[j]){int z=v[j];for(int k=j;k<=K;k++)v[k]=mod(v[k]-z*a[j][k]);}else{int s=inv[v[j]];for(int k=j;k<=K;k++)v[k]=mod(s*v[k]);a[j]=v;used[j]=true;rank++;return true;}}return v[K]==0;}};
Row mon[125]; int integ[125],pw[5][5];
void init(){for(int a=0;a<125;a++){for(int k=0;k<5;k++)mv[k][a]=mul(a,k);neg[a]=mv[4][a];for(int b=0;b<125;b++)av[a][b]=add(a,b);}for(int a=0;a<125;a++){int v=av[a][1],x=v%5,y=v/5%5,z=v/25;qval[a]=mod(x*x*x+2*x*x*y+3*x*z*z+y*y*y+y);}for(int m=0;m<4096;m++){int t=0,s=0;for(int i=0;i<12;i++)if(m>>i&1){t^=i+4;s=av[s][Y[i]];}sumY[m]=s;if(!t)masks.push_back(m);}assert(masks.size()==256);for(int x=0;x<5;x++){pw[x][0]=1;for(int j=1;j<5;j++)pw[x][j]=mod(pw[x][j-1]*x);}}
void coords(int a){int b=0,c=0;array<bool,125> space{};for(int j=0;j<5;j++)space[mv[j][a]]=true;for(int x=1;x<125;x++)if(!space[x]){b=x;break;}auto old=space;for(int x=0;x<125;x++)if(old[x])for(int j=1;j<5;j++)space[av[x][mv[j][b]]]=true;for(int x=1;x<125;x++)if(!space[x]){c=x;break;}assert(b&&c);for(int r=0;r<5;r++)for(int s=0;s<5;s++){int v=av[mv[r][b]][mv[s][c]],t=v,z=0;for(int k=0;k<5;k++){if(k)z=mod(z+qval[t]);integ[t]=z;int j=0;for(int i=0;i<=4;i++)for(int l=0;l<=4-i;l++)mon[t][j++]=mod(pw[r][i]*pw[s][l]);t=av[t][a];}assert(mod(z+qval[v])==0);}}
bool test(Aff&L,int v,int val){Row r=mon[v];r[K]=mod(val-integ[v]);return L.add(r);}
int main(){init();int origpass=0,n=0;for(int a=1;a<125;a++){coords(a);Aff base;bool ok=true;for(int m:masks){int z=neg[sumY[m]];if(!test(base,z,m==0)){ok=false;break;}}if(!ok)continue;origpass++;for(int g:{0,2,4,6,8,10})for(int u=0;u<125;u++){int v=av[a][neg[u]];if(u>v)continue;Aff L=base;bool ok=true;for(int m:masks){int z=neg[sumY[m^(1<<g)]];if(!test(L,av[z][neg[u]],0)||!test(L,av[z][neg[v]],0)){ok=false;break;}}if(ok){cout<<"PASS "<<a<<' '<<g<<' '<<u<<' '<<v<<" null "<<K-L.rank<<'\n';n++;}}}cerr<<"origpass "<<origpass<<" finalpass "<<n<<'\n';assert(origpass==13&&n==6);}
