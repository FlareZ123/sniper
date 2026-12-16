// Exact scalar moment obstruction: mass <=13, first eight powers vanish.
#include <bits/stdc++.h>
using namespace std;using W=uint64_t;int p[17][12];using A=array<int,10>;
W enc(A a,int d){W n=0;for(int i=0;i<d;i++)n=17*n+a[i];return n;}
int main(){for(int x=1;x<17;x++){p[x][0]=1;for(int j=1;j<=10;j++)p[x][j]=p[x][j-1]*x%17;}
 for(int d:{7,8,9,10}){unordered_map<W,int> L;uint64_t n1=0,n2=0,hit=0;int minmass=14;A zero{};
 auto dfs=[&](auto&&self,int x,int end,int rem,A a,auto&&leaf)->void{if(x==end){leaf(13-rem,a);return;}for(int k=0;k<=rem;k++){self(self,x+1,end,rem-k,a,leaf);for(int j=0;j<d;j++)a[j]=(a[j]+p[x][j+1])%17;}};
 dfs(dfs,1,9,13,zero,[&](int mass,A a){n1++;auto v=enc(a,d);auto it=L.find(v);if(it==L.end()||mass<it->second)L[v]=mass;});
 int minpositive=14;dfs(dfs,1,9,13,zero,[&](int mass,A a){if(mass&&enc(a,d)==0)minpositive=min(minpositive,mass);});
 dfs(dfs,9,17,13,zero,[&](int mass,A a){n2++;for(int j=0;j<d;j++)a[j]=(17-a[j])%17;W key=enc(a,d);auto it=L.find(key);if(it==L.end())return;int z=it->second+mass;if(!z)z=minpositive;if(z&&z<=13){hit++;minmass=min(minmass,z);}});
 cout<<d<<" "<<n1<<" "<<n2<<" keys "<<L.size()<<" hits "<<hit<<" minmass "<<minmass<<endl;
 assert(n1==203490&&n2==203490&&L.size()==203490);
 if(d>=8)assert(hit==0);else assert(hit==2&&minmass==8);
 }
}
