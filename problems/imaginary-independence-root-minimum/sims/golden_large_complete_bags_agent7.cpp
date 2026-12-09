// Any mixed clique/independent separator decomposition of an N<=26 witness
// must contain a noncomplete bag of size >=13. Input: complete cap12 library.
#include <bits/stdc++.h>
#define main library_main
#include "golden_clique_library12_agent7.cpp"
#undef main
using LL=long long;using D4=array<LL,4>;
struct Ray{int r;LL L;D4 d;};
LL dot(D4 d,R z){LL v=0;for(int i=0;i<4;i++)v+=d[i]*z[i];return v;}
R sub(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
int main(){const vector<Ray> rays={
 {13,21411,{-4400,-1989,1800,900}},
 {14,7451387,{-1125774,-1082893,428172,478413}},
 {15,32059823,{-1393385,-6352593,432379,2563755}},
 {16,24692881,{-569551,-4937979,155886,1863966}},
 {17,59912707,{7959650,-10084893,-3068688,3722277}},
 {18,96603950,{26798618,-7150755,-10185083,2636211}},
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
 while(cin>>n>>k>>C[0]>>C[1]>>C[2]>>C[3]>>kind>>code>>extra){assert(1<=n&&n<=12&&1<=k&&k<=n&&unique.emplace(n,k,C).second);cnt[n]++;for(size_t i=0;i<rays.size();i++){for(int s=0;s<=min(k,n-1);s++)test(i,n-s,sub(C,K[s]));if(n>2&&k<n)test(i,n-2,sub(C,R{1,2,0,0}));if(n==12&&kind==1)test(i,9,sub(C,R{1,3,0,0}));}}
 assert((cnt==array<int,13>{0,1,2,4,9,21,54,152,471,1638,6380,28354,143406}));
 // The remaining independent separators have private core m<=8.
 // Exact maximization over all neighbor subsets of that core, independently for each old vertex.
 vector<U>prev{0};const size_t known[]={1,1,2,4,11,34,156,1044,12346};R v[256];int om[256];bool ind[256];
 for(int m=0;m<=8;m++){assert(prev.size()==known[m]);unordered_set<U,Hash>next;unsigned full=(1u<<m)-1;for(U g:prev){auto A=decode(g,m);dp(A,m,v,om,ind,false);if(m>0)for(size_t i=0;i<rays.size();i++){auto a=rays[i];if(m>26-a.r)continue;LL mx=0;for(unsigned S=0;S<=full;S++)mx=max(mx,dot(a.d,xm(sub(v[S],one))));LL slack=a.L*m-dot(a.d,sub(v[full],one))-(12-m)*mx;assert(slack>=0);minslack[i]=min(minslack[i],slack);}if(m<8)for(unsigned S=0;S<=full;S++)next.insert(canon(append(A,m,S),m+1));}if(m<8){prev.assign(next.begin(),next.end());sort(prev.begin(),prev.end());}}
 for(size_t i=0;i<rays.size();i++){auto a=rays[i];for(int j=12;j<a.r;j++)test(i,1,xm(K[j]));LL t=dot(a.d,sub(R{},K[a.r])),gap=t-a.L*(26-a.r);assert(gap>0);cout<<"r "<<a.r<<" minslack "<<minslack[i]<<" target gap "<<gap<<'\n';}assert(K[26]!=R{});cout<<"PASS large complete bags through order26\n";
}
