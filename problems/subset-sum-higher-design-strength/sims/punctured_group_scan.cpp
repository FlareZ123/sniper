// Exhaustive exact finite abelian groups of orders 4,...,70.
// This is the finite exceptional-range certificate for the even-order theorem.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Count=__uint128_t;
vector<vector<int>> groups(int n,int prev=1){
 if(n==1)return {{}};
 vector<vector<int>> out;
 for(int d=2;d<=n;d++)if(n%d==0&&d%prev==0){
  for(auto g:groups(n/d,d)){g.insert(g.begin(),d);out.push_back(g);}
 }
 return out;
}
int main(){
 long long types=0,even_types=0,params=0,even_params=0,designs=0;
 for(int n=4;n<=70;n++)for(auto g:groups(n)){
  ++types; if(n%2==0)++even_types;
  // Invariant factors and canonical mixed-radix encoding.
  vector<vector<int>> add(n,vector<int>(n)),sub(n,vector<int>(n));
  for(int x=0;x<n;x++)for(int y=0;y<n;y++){
   int a=x,b=y,scale=1;
   for(int d:g){int v=a%d,w=b%d;add[x][y]+=(v+w)%d*scale;sub[x][y]+=(v-w+d)%d*scale;scale*=d;a/=d;b/=d;}
   assert(scale==n);
  }
  // U=G minus zero. Every count is below 2^69, hence fits in 128 bits.
  vector<vector<Count>> dp(n,vector<Count>(n));dp[0][0]=1;
  for(int a=1;a<n;a++)for(int k=a;k>=1;k--)for(int x=0;x<n;x++)dp[k][x]+=dp[k-1][sub[x][a]];
  vector<vector<char>> possible(n,vector<char>(n,1));
  vector<vector<Count>> ref(n,vector<Count>(n)); bool first=true;
  for(int a=1;a<n;a++){
   // Polynomial division by (1+z[a]) in the group ring removes a.
   vector<vector<Count>> A(n,vector<Count>(n));A[0]=dp[0];
   for(int k=1;k<n;k++)for(int x=0;x<n;x++){
    assert(dp[k][x]>=A[k-1][sub[x][a]]);
    A[k][x]=dp[k][x]-A[k-1][sub[x][a]];
   }
   for(int b=a+1;b<n;b++){
    vector<vector<Count>> B(n,vector<Count>(n));B[0]=A[0];
    int c=add[a][b];
    for(int k=1;k<n-2;k++)for(int x=0;x<n;x++){
     assert(A[k][x]>=B[k-1][sub[x][b]]);
     B[k][x]=A[k][x]-B[k-1][sub[x][b]];
    }
    for(int k=2;k<n-1;k++)for(int x=0;x<n;x++){
      Count val=B[k-2][sub[x][c]];
      if(first)ref[k][x]=val;else if(val!=ref[k][x])possible[k][x]=0;
    }
    first=false;
   }
  }
  for(int k=3;k<n-1;k++)for(int x=0;x<n;x++)if(dp[k][x]){
   ++params;if(n%2==0)++even_params;
   bool expected=g.back()==2&&x==0&&k<=n-4;
   assert(bool(possible[k][x])==expected);
   if(expected){assert(ref[k][x]>0);++designs;}
  }
 }
 cout<<"PASS groups="<<types<<" even_groups="<<even_types<<" nonempty_parameters="<<params<<" even_parameters="<<even_params<<" binary_zero_sum_designs="<<designs<<"\n";
}
