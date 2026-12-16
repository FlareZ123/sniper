// Exact degree-seven Newton coefficients for the two exceptional paths.
#include <cassert>
#include <cstring>
#include <iostream>
#include <vector>
#include <utility>
#include <cstdlib>
using namespace std;
using I=long long; using T=pair<int,int>;
vector<T> ts; vector<int> m; I f[8];
I coeff(){
 I dp[8][8]={}; for(int i=0;i<8;i++)dp[i][0]=1;
 I den=1;
 for(int z=0;z<(int)ts.size();z++){
  den*=f[m[z]]; auto [l,r]=ts[z];
  for(int c=0;c<m[z];c++){
   I old[8][8]; memcpy(old,dp,sizeof(dp));
   for(int i=1;i<=7;i++)for(int k=1;k<=7;k++)
    dp[i][k]=dp[i-1][k]+old[i][k]-old[i-1][k]+(l<i&&i<=r?old[i-1][k-1]:0);
  }
 }
 I out=0; for(int k=0;k<=7;k++)out+=(k%2?-1:1)*f[k]*f[7-k]*dp[7][k];
 assert(out%den==0); return out/den;
}
void rec(int i,int rem){
 if(i+1==(int)m.size()){
  m[i]=rem; I c=coeff(); if(c){for(int x:m)cout<<x;cout<<" "<<c<<"\n";} return;
 }
 for(int x=0;x<=rem;x++){m[i]=x;rec(i+1,rem-x);}
}
int main(int argc,char**argv){
 assert(argc==2); int p=atoi(argv[1]); assert(p==0||p==1);
 f[0]=1; for(int i=1;i<8;i++)f[i]=f[i-1]*i;
 ts={{0,0}}; for(int i=1;i<=6;i++)ts.push_back({0,i});
 ts.push_back(p?T{1,6}:T{0,7}); for(int i=1;i<=6;i++)ts.push_back({i,7});
 m.resize(ts.size()); rec(0,7);
}
