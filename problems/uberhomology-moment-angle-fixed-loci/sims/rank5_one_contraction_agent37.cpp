// Exhaustive integral unit-pivot test for every rank-two-flat family of
// the six-element dual of a rank-one transversal matroid.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <climits>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
int pc(unsigned n){return __builtin_popcount(n);}
ll max_entry=1;
int unit_test(vector<vector<ll>> A,int nr){
 // The group is Z^nr / row span. Row and column integer operations preserve torsion.
 int m=A.size(),n=nr,k=0;
 while(k<m&&k<n){int i0=-1,j0=-1;for(int i=k;i<m&&i0<0;i++)for(int j=k;j<n;j++)if(A[i][j]==1||A[i][j]==-1){i0=i;j0=j;break;}
  if(i0<0){for(int i=k;i<m;i++)for(int j=k;j<n;j++)if(A[i][j])return -1;return k;}
  swap(A[i0],A[k]);for(int i=0;i<m;i++)swap(A[i][j0],A[i][k]);
  ll a=A[k][k];for(int i=k+1;i<m;i++){ll b=A[i][k];if(b)for(int j=k+1;j<n;j++){__int128 v=(__int128)A[i][j]-(__int128)b*a*A[k][j];if(v>LLONG_MAX||v<-(__int128)LLONG_MAX){cerr<<"OVERFLOW\n";exit(3);}A[i][j]=(ll)v;max_entry=max(max_entry,abs(A[i][j]));}A[i][k]=0;}
  // Use column operations to clear remaining pivot row (no effect below it).
  for(int j=k+1;j<n;j++)A[k][j]=0;k++;
 }
 return k;
}
int main(){for(int s=1;s<=6;s++){
 int C=(1<<s)-1;auto rank=[&](int T){return pc(T)-((T&C)==C);};
 vector<int>L;for(int T=0;T<64;T++)if(rank(T)==2){bool flat=true;for(int i=0;i<6;i++)if(!(T>>i&1)&&rank(T|(1<<i))==2)flat=false;if(flat)L.push_back(T);}
 int m=L.size();uint64_t total=0;int maxrows=0,maxcols=0;
 for(int mask=0;mask<(1<<m);mask++){
  vector<int>F;for(int i=0;i<m;i++)if(mask>>i&1)F.push_back(L[i]);int n=F.size();if(n<3){total++;continue;}
  int idx[16][16]={};int nr=0;for(int i=1;i<n;i++)for(int j=i+1;j<n;j++)idx[i][j]=nr++;
  vector<vector<ll>> A;
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)if(rank(F[i]|F[j]|F[k])<=4){vector<ll>v(nr);v[idx[j][k]]=1;if(i){v[idx[i][k]]=-1;v[idx[i][j]]=1;}A.push_back(v);}
  maxrows=max(maxrows,(int)A.size());maxcols=max(maxcols,nr);
  int z=unit_test(A,nr);if(z<0){cerr<<"NONUNIT residual s="<<s<<" mask="<<mask<<" lines:";for(int f:F)cerr<<' '<<f;cerr<<"\n";return 2;}total++;
 }
 cout<<"s="<<s<<" rank2 flats="<<m<<" families="<<total<<" max boundary "<<maxrows<<"x"<<maxcols<<" all unit pivots PASS; max absolute intermediate="<<max_entry<<"\n";
}}
