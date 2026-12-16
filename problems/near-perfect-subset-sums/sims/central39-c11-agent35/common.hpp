#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using I=__int128_t;
constexpr int M=78,R=39,Q=22;
using Matrix=vector<vector<int>>;
int mod(I a,int q){int x=a%q;return x<0?x+q:x;}
int inv(int a,int q){for(int i=1;i<q;i++)if(a*i%q==1)return i;assert(false);return 0;}
int add(int i,int j){return 2*((i/2+j/2)%11)+(i%2+j%2)%2;}
int neg(int i){return 2*((11-i/2)%11)+i%2;}
int idx(int x,int b){return 2*((x+11)%11)+b;}
I choose(int a,int b){I n=1;for(int i=1;i<=b;i++)n=n*(a-i+1)/i;return n;}
const I N=choose(M,R);
struct Linear {bool ok; vector<int> sol; Matrix ker;};
// Solve A*x=b over Z/q (q a prime power); columns of ker generate the kernel.
Linear solve(Matrix A, vector<int> b,int p,int q,int n){
 int m=A.size();Matrix C(n,vector<int>(n));for(int j=0;j<n;j++)C[j][j]=1;
 vector<int> d;int k=0;
 for(;k<m && k<n;k++){
  int best=q,ii=-1,jj=-1;
  for(int i=k;i<m;i++)for(int j=k;j<n;j++)if(A[i][j]){
   int g=gcd(A[i][j],q);if(g<best){best=g;ii=i;jj=j;}
  }
  if(ii<0)break;
  swap(A[ii],A[k]);swap(b[ii],b[k]);
  for(int i=0;i<m;i++)swap(A[i][jj],A[i][k]);
  for(int i=0;i<n;i++)swap(C[i][jj],C[i][k]);
  int u=inv(A[k][k]/best,q);for(int j=k;j<n;j++)A[k][j]=A[k][j]*u%q;b[k]=b[k]*u%q;
  assert(A[k][k]==best);
  for(int i=k+1;i<m;i++){assert(A[i][k]%best==0);int a=A[i][k]/best;for(int j=k;j<n;j++)A[i][j]=mod(A[i][j]-a*A[k][j],q);b[i]=mod(b[i]-a*b[k],q);}
  for(int j=k+1;j<n;j++){assert(A[k][j]%best==0);int a=A[k][j]/best;for(int i=0;i<m;i++)A[i][j]=mod(A[i][j]-a*A[i][k],q);for(int i=0;i<n;i++)C[i][j]=mod(C[i][j]-a*C[i][k],q);}
  d.push_back(best);
 }
 for(int i=0;i<m;i++){
  if(i<k){if(b[i]%d[i])return {false,{},{}};}else if(b[i])return {false,{},{}};
  for(int j=0;j<n;j++)assert(A[i][j]==(i==j&&i<k?d[i]:0));
 }
 vector<int> y(n),x(n);for(int i=0;i<k;i++)y[i]=b[i]/d[i];for(int i=0;i<n;i++)for(int j=0;j<n;j++)x[i]=mod(x[i]+C[i][j]*y[j],q);
 Matrix K;for(int j=0;j<n;j++){int step=j<k?q/d[j]:1;if(step==q)continue;vector<int> v(n);for(int i=0;i<n;i++)v[i]=C[i][j]*step%q;K.push_back(v);}
 return {true,x,K};
}
array<array<I,Q>,Q> incidence(const array<int,Q>& n){
 static int plus[Q][Q],minus[Q][Q];static bool init=false;if(!init){for(int i=0;i<Q;i++)for(int y=0;y<Q;y++){plus[i][y]=add(i,y);minus[i][y]=add(neg(i),y);}init=true;}
 array<array<I,Q>,R+1>P{};P[0][0]=1;int k=0;
 for(int i=0;i<Q;i++)for(int t=0;t<n[i];t++){k++;for(int j=min(k,R);j>0;j--)for(int y=0;y<Q;y++)P[j][plus[i][y]]+=P[j-1][y];}
 assert(k==M);for(I a:P[R])assert(a==N/Q);
 array<array<I,Q>,Q>D{};for(int i=0;i<Q;i++)if(n[i]){array<I,Q>H{},T{};for(int j=0;j<R;j++){for(int y=0;y<Q;y++)T[y]=P[j][y]-H[minus[i][y]];H=T;}for(int y=0;y<Q;y++)D[plus[i][y]][i]=H[y];}
 return D;
}
