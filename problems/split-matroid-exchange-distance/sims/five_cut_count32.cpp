#include <algorithm>
#include <array>
#include <bit>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
const int N=5;
using R=array<int,N>;
using M=array<R,N>;
vector<R> rows[N];
vector<R> perms;
M mat{};
R col{};
long long total,canon;
vector<pair<int,int>>edges;
void rowgen(int i,int j,int k,R&r){
 if(j==N){rows[i].push_back(r);return;}
 for(int v=0;v<=min(k,i==j?0:2);v++){r[j]=v;rowgen(i,j+1,k-v,r);}
}
void process(){
 for(int s=0;s<(1<<N)-1;s++){
  int k=popcount((unsigned)s);if(k<2)continue;
  int a=0;for(int i=0;i<N;i++)if(s>>i&1)for(int j=0;j<N;j++)if(s>>j&1)a+=mat[i][j];
  if(a>3*k-3)return;
 }
 total++;
 for(auto&p:perms){
  M m;for(int i=0;i<N;i++)for(int j=0;j<N;j++)m[i][j]=mat[p[i]][p[j]];
  if(m<mat)return;
  for(int i=0;i<N;i++)for(int j=0;j<N;j++)m[i][j]=mat[p[j]][p[i]];
  if(m<mat)return;
 }
 canon++;
 for(auto&r:mat)for(auto x:r)cout<<x;cout<<"\n";
}
void gen(int i,int cnt){
 if(i==N){if(cnt==13)process();return;}
 for(auto&r:rows[i]){
  int k=accumulate(r.begin(),r.end(),0);
  if(cnt+k>13||cnt+k+3*(N-i-1)<13)continue;
  bool ok=true;for(int j=0;j<N;j++)if(col[j]+r[j]>3||(j<i&&r[j]+mat[j][i]>3)){ok=false;break;}
  if(!ok)continue;
  mat[i]=r;for(int j=0;j<N;j++)col[j]+=r[j];gen(i+1,cnt+k);for(int j=0;j<N;j++)col[j]-=r[j];
 }
}
int main(){for(int i=0;i<N;i++){R r{};rowgen(i,0,3,r);}R p{};iota(p.begin(),p.end(),0);do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));gen(0,0);cerr<<"total "<<total<<" canon "<<canon<<"\n";}
