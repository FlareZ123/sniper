// Exact independent SPD verifier. Floating-point Cholesky proposes an integer
// congruence; only exact integer strict diagonal dominance or exact Bareiss
// elimination can accept a matrix.
#include <array>
#include <iostream>
#include <cmath>
#include <cstdint>
#include <algorithm>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
constexpr int N=27; using A=array<array<int64_t,N>,N>;
using I=__int128_t;
bool congruence(const A&a){
 long double L[N][N]={},V[N][N]={};int64_t C[N][N]={};
 long double scale=0;for(auto&r:a)for(auto x:r)scale=max(scale,fabsl((long double)x));if(scale==0)return false;
 for(int i=0;i<N;i++)for(int j=0;j<=i;j++){
  long double s=a[i][j]/scale;for(int k=0;k<j;k++)s-=L[i][k]*L[j][k];
  if(i==j){if(!(s>0))return false;L[i][j]=sqrtl(s);}else L[i][j]=s/L[j][j];
 }
 for(int i=0;i<N;i++){
  long double m=0;for(int j=i;j>=0;j--){long double s=(i==j);for(int k=j+1;k<=i;k++)s-=V[i][k]*L[k][j];V[i][j]=s/L[j][j];m=max(m,fabsl(V[i][j]));}
  if(!isfinite(m)||m==0)return false;for(int j=0;j<=i;j++){long double v=V[i][j]/m*10000000000.0L;if(!isfinite(v)||fabsl(v)>10000000001.0L)return false;C[i][j]=llroundl(v);}
 }
 I T[N][N]={},D[N][N]={};for(int i=0;i<N;i++)for(int j=0;j<N;j++)for(int k=0;k<=i;k++)T[i][j]+=(I)C[i][k]*a[k][j];
 for(int i=0;i<N;i++)for(int j=0;j<=i;j++){I s=0;for(int k=0;k<=j;k++)s+=T[i][k]*C[j][k];D[i][j]=D[j][i]=s;}
 // Bound on all sums: 27^3*(10^12+27)*(10^10+1)^2 < 2^127.
 for(int i=0;i<N;i++){I s=0;for(int j=0;j<N;j++)if(i!=j)s+=D[i][j]>=0?D[i][j]:-D[i][j];if(D[i][i]<=s)return false;}return true;
}
bool bareiss(const A&a){
 cpp_int b[N][N];for(int i=0;i<N;i++)for(int j=0;j<N;j++)b[i][j]=a[i][j];cpp_int prev=1;
 for(int k=0;k<N;k++){cpp_int p=b[k][k];if(p<=0)return false;for(int i=k+1;i<N;i++)for(int j=i;j<N;j++){cpp_int v=p*b[i][j]-b[i][k]*b[j][k];if(v%prev!=0){cerr<<"Nonexact division"<<endl;exit(3);}b[i][j]=b[j][i]=v/prev;}prev=p;}
 return true;
}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int count;if(!(cin>>count)||count<0)return 3;int dd=0,bb=0;for(int c=0;c<count;c++){A a{};for(int i=0;i<N;i++)for(int j=i;j<N;j++){int64_t x;if(!(cin>>x)||x< -1000000000027LL||x>1000000000027LL)return 3;a[i][j]=a[j][i]=x;}if(congruence(a))dd++;else if(bareiss(a))bb++;else{cout<<"FAIL control "<<c<<" dd "<<dd<<" bareiss "<<bb<<"\n";return 2;}}cout<<"PASS "<<count<<" exact DD "<<dd<<" bareiss "<<bb<<"\n";}
