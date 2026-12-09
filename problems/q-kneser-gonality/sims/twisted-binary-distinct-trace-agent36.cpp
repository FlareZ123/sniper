// Distinct-signature strengthening of twisted-binary-trace-profile-agent36.cpp.
// Compile standalone with g++ -O3 -std=c++17.
#include <bits/stdc++.h>
using namespace std; using U=uint32_t;
U M[32][32],I[32],Tr[32];
U mul(U a,U b){U c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&32)a^=37;}return c;}
U ev(U mat,U x){U z=0;for(int i=0;i<5;i++)if(x>>i&1)z^=mat>>(5*i)&31;return z;}
void init(){for(U a=0;a<32;a++)for(U b=0;b<32;b++)M[a][b]=mul(a,b);for(U a=1;a<32;a++)for(U b=1;b<32;b++)if(M[a][b]==1)I[a]=b;for(U a=0;a<32;a++){U x=a;for(int j=0;j<5;j++){Tr[a]^=x;x=M[x][x];}assert(Tr[a]<2);}}
vector<uint8_t> rankv(1u<<25);
void genrank(int i,U val,U span,int r){if(i==5){rankv[val]=r;return;}for(U a=0;a<32;a++){U next=span;int rr=r;if(!(span>>a&1)){for(U b=0;b<32;b++)if(span>>b&1)next|=1u<<(a^b);rr++;}genrank(i+1,val|(a<<(5*i)),next,rr);}}
vector<U> twists;int normalized=0,orbits=0;
vector<pair<U,U>> feasible;
void check(U pi){normalized++;for(U t=2;t<32;t++){U p=0;for(int i=0;i<5;i++)p|=M[ev(pi,M[t][1<<i])][I[ev(pi,t)]]<<(5*i);if(p<pi)return;}orbits++;
 U sigbasis[25]{};for(int i=0;i<25;i++)for(U t=1;t<32;t++)sigbasis[i]|=Tr[M[I[t]][ev(1u<<i,I[ev(pi,t)])]]<<(t-1);
 U piv[31]{},pm[31]{};vector<U> ker;for(int i=0;i<25;i++){U s=sigbasis[i],m=1u<<i;while(s){int j=31-__builtin_clz(s);if(!piv[j]){piv[j]=s;pm[j]=m;break;}s^=piv[j];m^=pm[j];}if(!s)ker.push_back(m);}
 vector<U> ds;for(U a=1;a<(1u<<ker.size());a++){U x=0;for(int j=0;j<(int)ker.size();j++)if(a>>j&1)x^=ker[j];if(rankv[x]==5)ds.push_back(x);}
 if(ds.empty())return;assert(ker.size()==2&&ds.size()==2);twists.push_back(pi);for(U d:ds)feasible.emplace_back(pi,d);
}
void genpi(int i,U pi,U span){if(i==5){check(pi);return;}for(U a=1;a<32;a++)if(!(span>>a&1)){U next=span;for(U b=0;b<32;b++)if(span>>b&1)next|=1u<<(a^b);genpi(i+1,pi|(a<<(5*i)),next);}}
using Hist=array<array<int,32>,32>;
Hist hist(U pi,U d0,U d1,bool full,vector<pair<U,int>>* saved=nullptr){
 U sigbasis[25]{};for(int i=0;i<25;i++)for(U t=1;t<32;t++)sigbasis[i]|=Tr[M[I[t]][ev(1u<<i,I[ev(pi,t)])]]<<(t-1);
 U piv[31]{};vector<int> basis;for(int i=0;i<25;i++){U s=sigbasis[i];while(s){int j=31-__builtin_clz(s);if(!piv[j]){piv[j]=s;basis.push_back(i);break;}s^=piv[j];}}
 assert(basis.size()==23);Hist h{};U x=0,s=0;U k[4]={0,d0,d1,d0^d1};
 for(U i=0;i<(1u<<23);i++){if(i){int j=basis[__builtin_ctz(i)];x^=1u<<j;s^=sigbasis[j];}if(full&&!s)continue;int z=31-__builtin_popcount(s),c=-1;for(U u:k){U y=x^u;for(U d:{d0,d1})if(y&&y!=d)c=max(c,(1<<(5-rankv[y]))+(1<<(5-rankv[y^d]))-2);}assert(c>=0&&c<=z);h[z][c]++;if(saved && c>=15)saved->emplace_back(s,c);}
 return h;
}
int maxOwned(Hist h,int full){int need=496-31*full,n=32-full;vector<vector<int>> dp(n+1,vector<int>(need+1,-100000));dp[0][0]=0;for(int z=0;z<32;z++)for(int c=0;c<=z;c++){int lim=min(h[z][c],n);for(int p=1;lim;p*=2){int q=min(p,lim);lim-=q;for(int j=n;j>=q;j--)for(int s=need;s>=q*z;s--)if(dp[j-q][s-q*z]>=0)dp[j][s]=max(dp[j][s],dp[j-q][s-q*z]+q*c);}}return dp[n][need]+31*full;}
int main(){init();genrank(0,0,1,0);genpi(1,1,3);assert(feasible.size()==50);int max0=0,max1=0;for(size_t i=0;i<feasible.size();i+=2){auto[pi,d0]=feasible[i];auto[pi2,d1]=feasible[i+1];assert(pi==pi2);auto h0=hist(pi,d0,d1,false),h1=h0;assert(h1[31][7]==1);h1[31][7]=0;int b0=maxOwned(h0,0),b1=maxOwned(h1,1);max0=max(max0,b0);max1=max(max1,b1);cout<<pi<<" gaps "<<496-b0<<" "<<496-b1<<" highcounts";for(int z=0;z<32;z++)if(h0[z][15]||h0[z][16])cout<<" ("<<z<<","<<h0[z][15]<<","<<h0[z][16]<<")";cout<<endl;}cout<<"global gaps "<<496-max0<<" "<<496-max1<<endl;}
