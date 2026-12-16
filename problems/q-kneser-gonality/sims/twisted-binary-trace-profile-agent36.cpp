// Exact rank-five local ownership/trace-score census. No third-party solver.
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
// For each possible trace outdegree z, the maximum ownership c for non-full maps.
array<int,32> profiles(U pi,U delta){U sigbasis[25]{};for(int i=0;i<25;i++)for(U t=1;t<32;t++)sigbasis[i]|=Tr[M[I[t]][ev(1u<<i,I[ev(pi,t)])]]<<(t-1);
 array<int,32> best;best.fill(-1000);U x=0,s=0;
 for(U i=0;i<(1u<<25);i++){if(i){int j=__builtin_ctz(i);x^=1u<<j;s^=sigbasis[j];}if(!x||x==delta)continue;int z=31-__builtin_popcount(s);int c=(1<<(5-rankv[x]))+(1<<(5-rankv[x^delta]))-2;assert(c<=z);best[z]=max(best[z],c);}return best;
}
int maxOwned(array<int,32> profile,int full){int need=496-31*full;vector<int> dp(need+1,-100000),ndp(need+1);dp[0]=0;for(int i=0;i<32-full;i++){fill(ndp.begin(),ndp.end(),-100000);for(int s=0;s<=need;s++)if(dp[s]>-100000)for(int z=0;z<32&&z+s<=need;z++)if(profile[z]>=0)ndp[s+z]=max(ndp[s+z],dp[s]+profile[z]);dp.swap(ndp);}return dp[need]+31*full;}
int main(){init();genrank(0,0,1,0);genpi(1,1,3);assert(normalized==322560&&orbits==10410&&feasible.size()==50&&twists.size()==25);cout<<"normalized "<<normalized<<" orbits "<<orbits<<" feasible "<<twists.size()<<endl;array<int,32> global;global.fill(-1000);int worst=0;for(size_t i=0;i<feasible.size();i+=2){auto[pi,d0]=feasible[i];auto[pi2,d1]=feasible[i+1];assert(pi==pi2);auto a=profiles(pi,d0),b=profiles(pi,d1);for(int z=0;z<32;z++){a[z]=max(a[z],b[z]);global[z]=max(global[z],a[z]);}int m0=496-maxOwned(a,0),m1=496-maxOwned(a,1);worst=max(worst,496-min(m0,m1));cout<<pi<<" "<<d0<<" "<<d1<<" gaps "<<m0<<" "<<m1<<" profile";for(int z=0;z<32;z++)cout<<' '<<a[z];cout<<endl;}
 cout<<"global profile";for(int z=0;z<32;z++)cout<<' '<<global[z];cout<<"\nglobal gaps "<<496-maxOwned(global,0)<<' '<<496-maxOwned(global,1)<<" per twist min "<<496-worst<<endl;
}
