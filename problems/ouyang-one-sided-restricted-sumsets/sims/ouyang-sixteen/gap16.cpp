// Exact universal gap-cost minimum for 16-point integer sets of span <=28.
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;
int pc(U v){return __builtin_popcount(v);}
int gap(U b,int g){int z=0;for(int u=1;u<=g;u++)z+=pc(b&((b>>u)|(b<<(g+1-u))));return z;}
int main(){constexpr int D=28,n=16,budget=448;vector<int> best(D,100000);vector<U>wit(D);uint64_t total=0;U a=(1u<<15)-1,lim=1u<<D;while(a<lim){U b=2*a+1;int d=31-__builtin_clz(b);total++;for(int g=1;g<d;g++){int z=gap(b,g);if(z<best[g])best[g]=z,wit[g]=b;}U c=a&-a,r=a+c;a=(((r^a)>>2)/c)|r;}
 assert(total==37442160);const int expected[]={0,3,12,20,28,36,45,48,60,70,70,75,90,105,112,112,112,112,112,112,112,128,144,160,176,192,208,224};
 cout<<"shapes "<<total<<'\n';for(int g=1;g<D;g++){assert(best[g]==expected[g]);assert(pc(wit[g])==n&&gap(wit[g],g)==best[g]);cout<<g<<','<<best[g]<<','<<wit[g]<<'\n';}
 vector<int> dp(budget+1),ndp(budget+1);const int pmax[]={99,100,102,103,104,106,108,109,111};
 for(int m=1;m<=24;m++){for(int k=0;k<=budget;k++){ndp[k]=dp[k];for(int g=1;g<D;g++)if(best[g]<=k)ndp[k]=max(ndp[k],g+dp[k-best[g]]);}dp.swap(ndp);if(m>=16){assert(m+dp[budget]==pmax[m-16]);cout<<"m,pmax,"<<m<<','<<m+dp[budget]<<'\n';}}
}
