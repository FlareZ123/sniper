#include <bits/stdc++.h>
using namespace std;
using Key=array<int,3>; using Table=map<Key,int>;
int C2(int x){return x*(x-1)/2;}
Table make(int p,int q,bool Acomplete){
 Table T; vector<int>d(p);
 function<void(int,int)> rec=[&](int i,int lo){
  if(i<p){for(int a=lo;a<=q;a++){d[i]=a;rec(i+1,a);}return;}
  int E=accumulate(d.begin(),d.end(),0), L=0;for(int a:d)L+=C2(a);
  vector<int>dp(1,0);
  for(int i=0;i<p;i++)for(int j=i+1;j<p;j++){
   int a=d[i],b=d[j],mn=max(Acomplete?1:0,a+b-q),mx=min(a,b);int extra=0;
   if(!Acomplete&&mn==0)for(int k=0;k<p;k++)if(k!=i&&k!=j){int best=0;for(int u=0;u<=min(a,d[k]);u++)best=max(best,u*min(b,d[k]-u));extra+=best;}
   vector<int>z(dp.size()+mx,-1);for(int c=mn;c<=mx;c++){
     int term=c*(a+b-2*c)+(Acomplete?c*(a-c)*(b-c):(c==0?extra:0));
     for(int k=0;k<(int)dp.size();k++)if(dp[k]>=0)z[k+c]=max(z[k+c],dp[k]+term);
   }
   dp.swap(z);
  }
  for(int C=0;C<(int)dp.size();C++)if(dp[C]>=0){Key k{E,L,C};auto [it,new_]=T.try_emplace(k,dp[C]);if(!new_)it->second=max(it->second,dp[C]);}
 };
 rec(0,1);return T;
}
int main(){const int K[]={0,1,3,6,12,20,33,49,74,105,151,209,303,421,605};for(int n=11;n<=14;n++)for(int r=1;r<=n/2;r++){
 int s=n-r;auto A=make(r,s,1),B=make(s,r,0);int best=0;Key bk{};for(auto [k,v]:A){auto it=B.find({k[0],k[2],k[1]});if(it==B.end())continue;int z=n+k[0]+k[1]+k[2]+min(v,it->second);if(z>best){best=z;bk=k;}}
 assert(best<K[n]);cout<<n<<" "<<r<<","<<s<<" Hcomplete upper "<<best<<" key "<<bk[0]<<","<<bk[1]<<","<<bk[2]<<" states "<<A.size()<<","<<B.size()<<endl;
}}
