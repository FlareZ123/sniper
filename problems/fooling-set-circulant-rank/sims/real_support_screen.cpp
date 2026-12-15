#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
using namespace std;
constexpr int P=101,N=25,R=8;
int inv[P],root,powz[N];
using Row=array<int,R>;
struct Basis{array<Row,R> b{}; array<bool,R> used{}; int rank=0;};
Basis add(Basis a,Row w,int r){for(int k=0;k<r;++k){if(!w[k])continue;if(a.used[k]){int t=w[k];for(int j=k;j<r;++j)w[j]=(w[j]-t*a.b[k][j]%P+P)%P;}else{int s=inv[w[k]];for(int j=k;j<r;++j)w[j]=w[j]*s%P;a.b[k]=w;a.used[k]=true;++a.rank;return a;}}return a;}
long long support_count=0,deficient=0,nodes=0;
vector<int>S; array<Row,N> rows{};
void dfs(Basis a,int i,int mask,int r){++nodes;if(a.rank==r)return;if(i==13){++deficient;Basis b=add(a,rows[0],r);cout<<"D "<<r<<" "<<mask<<" "<<a.rank<<" "<<b.rank;for(int x:S)cout<<" "<<x;cout<<"\n";return;}dfs(add(a,rows[i],r),i+1,mask,r);dfs(add(a,rows[N-i],r),i+1,mask|(1<<(i-1)),r);}
void choose(int i,int k,int r){if(k==0){array<bool,N> cover{};for(int a:S)for(int b:S)cover[(a+b)%N]=true;if(count(cover.begin(),cover.end(),true)!=N)return;++support_count;for(int x=0;x<N;++x)for(int j=0;j<r;++j)rows[x][j]=powz[x*S[j]%N];dfs(Basis{},1,0,r);return;}for(int j=i;j<=12-k+1;++j){S.push_back(j);S.push_back(N-j);choose(j+1,k-1,r);S.pop_back();S.pop_back();}}
int main(){for(int x=1;x<P;++x)for(int y=1;y<P;++y)if(x*y%P==1){inv[x]=y;break;}root=16;powz[0]=1;for(int i=1;i<N;++i)powz[i]=powz[i-1]*root%P;if(powz[24]*root%P!=1||powz[5]==1){cerr<<"bad root";return 1;}for(int r:{7,8}){if(r%2)S={0};else S.clear();choose(1,r/2,r);cerr<<"r="<<r<<" supports="<<support_count<<" deficient="<<deficient<<" nodes="<<nodes<<"\n";}}
