#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cassert>
#include <numeric>
using namespace std;
using i64=long long;
using i128=__int128_t;
int pc(unsigned x){return __builtin_popcount(x);}
i64 det(vector<vector<i64>> a){
 int n=a.size(); if(n==0)return 1; i64 prev=1,sgn=1;
 for(int k=0;k<n-1;k++){int p=k;while(p<n&&a[p][k]==0)p++;if(p==n)return 0;if(p!=k){swap(a[p],a[k]);sgn=-sgn;}i64 d=a[k][k];for(int i=k+1;i<n;i++)for(int j=k+1;j<n;j++){i64 x=a[i][j]*d-a[i][k]*a[k][j];assert(x%prev==0);a[i][j]=x/prev;}for(int i=k+1;i<n;i++)a[i][k]=0;prev=d;}
 return sgn*a[n-1][n-1];
}
i128 pow128(i128 x,int k){i128 y=1;while(k--)y*=x;return y;}
int main(){for(int n=3;n<=8;n++){
 vector<pair<int,int>> pairs;for(int u=1;u<n;u++)for(int v=u+1;v<n;v++)pairs.push_back({u,v});
 i64 count=0,maxcuts=0,trees=0;unsigned lim=1u<<pairs.size(),all=(1u<<n)-1;
 for(unsigned mask=0;mask<lim;mask++){
  array<unsigned,8> adj{};int m=0;
  for(unsigned w=mask;w;w&=w-1){auto [u,v]=pairs[__builtin_ctz(w)];adj[u]|=1u<<v;adj[v]|=1u<<u;m++;}
  for(int u=1;u<n;u++)if(pc(adj[u])%2){adj[u]|=1;adj[0]|=1u<<u;m++;}
  if(m%2)continue;
  unsigned seen=1;for(int i=0;i<n;i++){unsigned z=seen;for(int j=0;j<n;j++)if(z>>j&1)seen|=adj[j];}if(seen!=all)continue;
  count++;int cuts=0;
  for(unsigned S=1;S<all;S+=2){int k=pc(S);if(k<3||n-k<3)continue;int c=0,inside=0;for(int j=0;j<n;j++)if(S>>j&1){c+=pc(adj[j]&~S);inside+=pc(adj[j]&S);}if(c==2&&inside%4==0)cuts++;}
  maxcuts=max(maxcuts,(i64)cuts);
  if(n>=8&&(mask%257)!=0)continue;trees++;
  vector<vector<i64>> lap(n-1,vector<i64>(n-1));i64 dp=1; i128 f=1;
  for(int u=0;u<n;u++){int d=pc(adj[u]);dp*=d;f*=d*(d+1);if(u<n-1){lap[u][u]=d;for(int v=0;v<n-1;v++)if(adj[u]>>v&1)lap[u][v]=-1;}}
  i64 tau=det(lap);assert(tau>0);assert((i128)tau*tau*pow128(6,n)>=f);
  auto todo=adj;vector<int> st{0},tour;
  while(!st.empty()){int u=st.back();if(todo[u]){int v=__builtin_ctz(todo[u]);todo[u]^=1u<<v;todo[v]^=1u<<u;st.push_back(v);}else{tour.push_back(u);st.pop_back();}}
  assert((int)tour.size()==m+1);vector<vector<i64>> dl(n-1,vector<i64>(n-1));array<int,8> in{},out{};
  for(int j=0;j<m;j++){int u=tour[j],v=tour[j+1];out[u]++;in[v]++;if(u<n-1){dl[u][u]++;if(v<n-1)dl[u][v]--;}}
  i64 kp=1;for(int u=0;u<n;u++){assert(in[u]==out[u]&&2*out[u]==pc(adj[u]));kp*=out[u];}
  i64 ar=det(dl);assert(ar>0);assert(ar*(1LL<<(n-1))>=tau);
  assert((i128)4*kp*kp*f <= (i128)ar*ar*pow128(6,n)*dp*dp);
 }
 cout<<n<<" even connected Eulerian graphs="<<count<<" max valid two-cuts="<<maxcuts<<" exact tree checks="<<trees<<endl;
}}
