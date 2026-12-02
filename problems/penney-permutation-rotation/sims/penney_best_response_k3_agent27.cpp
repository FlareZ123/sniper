
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using Z=boost::multiprecision::cpp_int;
int main(int argc,char**argv){
 int N=stoi(argv[1]);
 vector<array<int,3>> pats; array<int,3> a={0,1,2};
 do{pats.push_back(a);}while(next_permutation(a.begin(),a.end()));
 vector<Z> fac(N+1);fac[0]=1;for(int n=1;n<=N;n++)fac[n]=fac[n-1]*n;
 for(int x=0;x<3;x++){
   vector<Z> lo(6),hi(6);
   for(int y=0;y<6;y++)if(y!=x){
     vector<vector<Z>> dp(2,vector<Z>(2));
     dp[0][1]=dp[1][0]=1;
     Z wins=0;
     for(int n=2;n<N;n++){
       vector<vector<Z>> ndp(n+1,vector<Z>(n+1));
       Z b=0;
       for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(dp[i][j]!=0)
         for(int r=0;r<=n;r++){
           int u=i+(i>=r),v=j+(j>=r);
           array<int,3> p={(u>v)+(u>r),(v>u)+(v>r),(r>u)+(r>v)};
           if(p==pats[y])b+=dp[i][j];
           else if(p!=pats[x])ndp[v][r]+=dp[i][j];
         }
       wins+=b*(fac[N]/fac[n+1]);dp=move(ndp);
     }
     Z surv=0;for(auto&r:dp)for(Z&c:r)surv+=c;
     lo[y]=wins;hi[y]=wins+surv;
     cout<<x<<" "<<y<<" "<<wins<<" "<<surv<<" / "<<fac[N]<<"\n";
   }
   for(int y=0;y<6;y++)if(y!=x){
     bool good=true;for(int z=0;z<6;z++)if(z!=x&&z!=y&&lo[y]<=hi[z])good=false;
     if(good)cout<<"S "<<x<<" "<<y<<"\n";
   }
 }
}
