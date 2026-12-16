// Exhaustive gap-cost certificate for 15-point integer sets of span <=26.
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;
int pc(U v){return __builtin_popcount(v);}
int gap(U b,int g){int z=0;for(int u=1;u<=g;u++)z+=pc(b&((b>>u)|(b<<(g+1-u))));return z;}
int main(){constexpr int D=26,n=15,budget=390;vector<int> best(D,100000);vector<U>wit(D);uint64_t total=0;U a=(1u<<14)-1,lim=1u<<D;while(a<lim){U b=2*a+1;int d=31-__builtin_clz(b);total++;for(int g=1;g<d;g++){int z=gap(b,g);if(z<best[g])best[g]=z,wit[g]=b;}U c=a&-a,r=a+c;a=(((r^a)>>2)/c)|r;}
 assert(total==9657700);const int expected[]={0,3,12,18,26,30,42,45,60,60,60,75,90,98,98,98,98,98,98,105,120,135,150,165,180,195};
 cout<<"shapes "<<total<<'\n';for(int g=1;g<D;g++){assert(best[g]==expected[g]);assert(pc(wit[g])==n&&gap(wit[g],g)==best[g]);cout<<g<<','<<best[g]<<','<<wit[g]<<'\n';}
 vector<int> dp(budget+1),ndp(budget+1);const int pmax[]={90,92,93,94,96,97,99,100,102};
 for(int m=1;m<=23;m++){for(int k=0;k<=budget;k++){ndp[k]=dp[k];for(int g=1;g<D;g++)if(best[g]<=k)ndp[k]=max(ndp[k],g+dp[k-best[g]]);}dp.swap(ndp);if(m>=15){assert(m+dp[budget]==pmax[m-15]);cout<<"m,pmax,"<<m<<','<<m+dp[budget]<<'\n';}}
}
