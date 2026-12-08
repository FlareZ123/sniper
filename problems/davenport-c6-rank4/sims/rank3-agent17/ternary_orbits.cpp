#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
constexpr int P=5,N=3125,NN=N*N;
using Vec=array<int,3>; using Mat=array<Vec,3>; using Tens=array<int,10>;
int idx[3][3][3]; array<array<int,3>,10> trip;
int mod(int x){return (x%5+5)%5;}
void init(){int t=0;for(int a=0;a<3;a++)for(int b=a;b<3;b++)for(int c=b;c<3;c++){trip[t]={a,b,c};for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++){auto v=array<int,3>{i,j,k};sort(v.begin(),v.end());if(v==trip[t])idx[i][j][k]=t;}t++;}assert(t==10);}
Tens decode(int x){Tens a{};for(auto&v:a){v=x%5;x/=5;}return a;}
int encode(Tens a){int r=0;for(int i=9;i>=0;i--)r=r*5+mod(a[i]);return r;}
Tens transform(const Tens& t,const Mat& m){Tens o{};for(int s=0;s<10;s++){auto [a,b,c]=trip[s];int z=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++)z+=m[a][i]*m[b][j]*m[c][k]*t[idx[i][j][k]];o[s]=mod(z);}return o;}
int tensorRank(Tens t){int a[3][6]{};for(int i=0;i<3;i++){int c=0;for(int j=0;j<3;j++)for(int k=j;k<3;k++)a[i][c++]=t[idx[i][j][k]];}int r=0;for(int c=0;c<6&&r<3;c++){int k=r;while(k<3&&!a[k][c])k++;if(k==3)continue;for(int j=0;j<6;j++)swap(a[k][j],a[r][j]);int inv=1;while(mod(inv*a[r][c])!=1)inv++;for(int j=c;j<6;j++)a[r][j]=mod(a[r][j]*inv);for(int i=0;i<3;i++)if(i!=r){int d=a[i][c];for(int j=c;j<6;j++)a[i][j]=mod(a[i][j]-d*a[r][j]);}r++;}return r;}
struct Gen{array<int,N> l{},h{}; Gen(Mat m){for(int i=0;i<N;i++){l[i]=encode(transform(decode(i),m));h[i]=encode(transform(decode(i*N),m));}}};
int main(){init();vector<uint16_t> plus(N*N);for(int i=0;i<N;i++)for(int j=0;j<N;j++){int a=i,b=j,c=0,m=1;for(int k=0;k<5;k++){c+=((a%5+b%5)%5)*m;a/=5;b/=5;m*=5;}plus[i*N+j]=c;}
// cycle, transvection, primitive coordinate scaling generate GL(3,5).
vector<Gen> gs;gs.emplace_back(Mat{Vec{0,1,0},Vec{0,0,1},Vec{1,0,0}});gs.emplace_back(Mat{Vec{1,1,0},Vec{0,1,0},Vec{0,0,1}});gs.emplace_back(Mat{Vec{2,0,0},Vec{0,1,0},Vec{0,0,1}});
vector<uint8_t> seen(NN);vector<int> q;q.reserve(1500000);int num=0;array<int,4> count{};long long total=0;
for(int root=0;root<NN;root++)if(!seen[root]){q.clear();q.push_back(root);seen[root]=1;for(size_t h=0;h<q.size();h++){int v=q[h],a=v%N,b=v/N;for(auto&g:gs){int x=g.l[a],y=g.h[b];int w=plus[(x%N)*N+(y%N)]+N*plus[(x/N)*N+(y/N)];if(!seen[w]){seen[w]=1;q.push_back(w);}}}int r=tensorRank(decode(root));num++;count[r]++;total+=q.size();cout<<root<<' '<<r<<' '<<q.size()<<'\n';assert(1488000%q.size()==0);}
cerr<<"orbits "<<num<<" total "<<total<<" rank counts ";for(int v:count)cerr<<v<<' ';cerr<<'\n';assert(total==NN);return 0;}
