// Large complete bags, clique-plus-isolates separators, order <=26.
#include <bits/stdc++.h>
#define main library_main
#include "golden_clique_library12_agent7.cpp"
#undef main
using LL=long long;using D4=array<LL,4>;
struct Ray{int r;LL L;D4 d;};
LL dot(D4 d,R z){LL v=0;for(int i=0;i<4;i++)v+=d[i]*z[i];return v;}
R sub(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
int main(){const vector<Ray> rays={
 {13,1000000,{-216272,31728,87934,-5496}},
 {14,1000000,{-128468,-56816,49294,29018}},
 {15,1000000,{-5697,-85469,0,35893}},
 {16,1000000,{102165,-83784,-40613,31158}},
 {17,1000000,{236459,-21332,-90447,6627}},
 {18,1000000,{305523,60388,-116188,-23700}},
 {19,1649375,{468644,125417,-178288,-47626}},
 {20,12500,{2912,1532,-1111,-580}},
 {21,387500,{74853,54485,-28623,-20724}},
 {22,1937500,{73573,300692,-28267,-114848}},
 {23,1937500,{-164379,237952,62740,-91007}},
 {24,9687500,{-1455577,633682,556078,-242378}},
 {25,9687500,{-1511716,56139,577543,-21465}}
 };const R one={1,0,0,0};array<R,27>K{};K[0]=one;for(int j=1;j<=26;j++)K[j]=add(K[j-1],xm(K[j-1]));
 array<int,13>cnt{};int n,k,kind;R C;U code,extra;set<tuple<int,int,R>>unique;vector<LL>minslack(rays.size(),LLONG_MAX);
 auto test=[&](size_t i,int c,R z){auto a=rays[i];if(c<=26-a.r){LL slack=a.L*c-dot(a.d,z);assert(slack>=0);minslack[i]=min(minslack[i],slack);}};
 while(cin>>n>>k>>C[0]>>C[1]>>C[2]>>C[3]>>kind>>code>>extra){assert(1<=n&&n<=12&&1<=k&&k<=n&&unique.emplace(n,k,C).second);cnt[n]++;for(size_t i=0;i<rays.size();i++){auto a=rays[i];assert(a.L>a.d[1]);for(int q=0;q<=min(k,n-1);q++){int c=max(4,k-q);if(c>n-q||c>26-a.r)continue;R z=sub(C,K[q]);z[1]-=n-q-c;test(i,c,z);}}}
 assert((cnt==array<int,13>{0,1,2,4,9,21,54,152,471,1638,6380,28354,143406}));
 for(int a=1;a<=3;a++)for(int H=0;H<(1<<(a*(a-1)/2));H++){
   vector<int>cl;for(int S=1;S<(1<<a);S++){bool ok=true;int b=0;for(int j=0;j<a;j++)for(int i=0;i<j;i++,b++)if((S>>i&1)&&(S>>j&1)&&!(H>>b&1))ok=false;if(ok)cl.push_back(S);}
   int m=1<<a;vector<int>nc(m),ni(m);array<R,13>X{};X[0]={1,0,0,0};for(int i=1;i<=12;i++)X[i]=xm(X[i-1]);
   auto eval=[&](){R z{};for(int S:cl){int d=0,t=0;for(int i=0;i<m;i++)if((i&S)==S){d+=nc[i];t+=ni[i];}int k=__builtin_popcount((unsigned)S);R p=K[d];for(int j=0;j<k;j++)p=xm(p);z=add(z,p);for(int j=0;j<4;j++)z[j]+=t*X[k+1][j];}for(size_t i=0;i<rays.size();i++)test(i,a,z);};
   auto rec=[&](auto&&self,int i,int left)->void{if(i==2*m){eval();return;}for(int k=0;k<=left;k++){(i<m?nc[i]:ni[i-m])=k;self(self,i+1,left-k);}};rec(rec,0,12-a);
 }
 for(size_t i=0;i<rays.size();i++){auto a=rays[i];for(int j=12;j<a.r;j++)test(i,1,xm(K[j]));LL t=dot(a.d,sub(R{},K[a.r])),gap=t-a.L*(26-a.r);assert(gap>0);cout<<"r "<<a.r<<" minslack "<<minslack[i]<<" target gap "<<gap<<'\n';}assert(K[26]!=R{});cout<<"PASS large complete bags with clique-plus-isolates separators\n";
}
