#include <array>
#include <vector>
#include <algorithm>
#include <cassert>
#include <iostream>
using V=std::array<int,10>;
const int p=1009;
int inv[p];
std::vector<V> rows;
std::array<V,10> basis;
std::array<bool,10> used{};
V target{-31,-7,-3,-31,-7,-3,-1,-7,-1,-10};
long long tested=0;
int mod(int x){ x%=p;return x<0?x+p:x; }
int reduce(V &v){
 for(int j=0;j<10;j++) if(v[j]){
  if(!used[j]) return j;
  int t=v[j];for(int k=j;k<10;k++) v[k]=mod(v[k]-t*basis[j][k]);
 }
 return -1;
}
void dfs(int i,int rank){
 if(rank==9){auto a=target; assert(reduce(a)>=0); ++tested; return;}
 for(;i<=24-(9-rank);++i){auto a=rows[i];int j=reduce(a);if(j<0)continue;int t=inv[a[j]];for(auto &u:a)u=mod(u*t);basis[j]=a;used[j]=true;dfs(i+1,rank+1);used[j]=false;}
}
int main(){for(int a=1;a<p;a++)for(int b=1;b<p;b++)if(a*b%p==1){inv[a]=b;break;}
 std::array<int,4> q{0,1,2,3};do{V x{};x[9]=1;for(int i=0;i<3;i++)if(q[i]<3)x[i*3+q[i]]=1;rows.push_back(x);}while(std::next_permutation(q.begin(),q.end()));
 for(auto &x:target)x=mod(x);dfs(0,0);assert(tested==854144);std::cout<<tested<<" independent rank-nine subsets: all pass\n";
}
