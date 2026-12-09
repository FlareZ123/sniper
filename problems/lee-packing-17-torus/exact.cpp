#include <bits/stdc++.h>
using namespace std; using U=__uint128_t;
constexpr int N=17,F=(1<<N)-1,goal=19;
vector<int> P,sz;U compat[5][128],sizeMask[4];int id[1<<N];int dist(int a,int b){int d=abs(a-b);return min(d,N-d);}int spread(int m,int d){int s=m;for(int i=1;i<=d;i++)s|=((m<<i)|(m>>(N-i)))&F,s|=((m>>i)|(m<<(N-i)))&F;return s;}
void init(){fill(id,id+(1<<N),-1);for(int m=0;m<=F;m++){int k=__builtin_popcount(m);if(k>3)continue;bool ok=1;for(int i=1;i<=4;i++)if(m&(((m<<i)|(m>>(N-i)))&F))ok=0;if(!ok)continue;id[m]=P.size();P.push_back(m);sz.push_back(k);sizeMask[k]|=U(1)<<id[m];}cerr<<"patterns "<<P.size()<<"\n";assert(P.size()==120);for(int i=0;i<(int)P.size();i++)for(int j=0;j<(int)P.size();j++)for(int d=1;d<=4;d++)if(!(spread(P[i],4-d)&P[j]))compat[d][i]|=U(1)<<j;}
int pop(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}int bit(U x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
uint64_t nodes=0;int selected[N],best=0;
bool dfs(array<U,N> dom,int count,int assigned){nodes++;if(!(nodes%10000000))cerr<<"nodes "<<nodes<<" best "<<best<<"\n";int mx[N],mn[N],upper=0,minsum=0;int v=-1,score=INT_MAX;
 for(int i=0;i<N;i++){if(!dom[i])return 0;mx[i]=3;while(!(dom[i]&sizeMask[mx[i]]))mx[i]--;mn[i]=0;while(!(dom[i]&sizeMask[mn[i]]))mn[i]++;upper+=mx[i];minsum+=mn[i];if(!(assigned>>i&1)){int s=pop(dom[i]);if(s<score){score=s;v=i;}}}
 if(upper<goal)return 0;
 for(int i=0;i<N;i++){int coeff[5]={1,3,5,3,1},load=0;for(int j=-2;j<=2;j++)load+=coeff[j+2]*mn[(i+j+N)%N];if(load>17)return 0;for(int j=-2;j<=2;j++){int r=(i+j+N)%N;int up=mn[r]+(17-load)/coeff[j+2];if(up<mx[r]){upper-=mx[r]-up;mx[r]=up;}}}
 if(upper<goal)return 0;
 int need=upper-goal;int deficit[N],D=0;for(int i=0;i<N;i++){int l=5*mx[i]+3*(mx[(i+1)%N]+mx[(i+N-1)%N])+mx[(i+2)%N]+mx[(i+N-2)%N];deficit[i]=max(0,l-17);D+=deficit[i];}if(D>13*need)return 0;
 if(v<0){if(count>best){best=count;cerr<<"best "<<best<<"\n";}if(count>=goal){for(int i=0;i<N;i++)cout<<P[selected[i]]<<" ";cout<<"\n";return 1;}return 0;}
 U avail=dom[v];for(int k=3;k>=0;k--){if(k>mx[v])continue;U x=avail&sizeMask[k];while(x){int p=bit(x);x&=x-1;auto dd=dom;dd[v]=U(1)<<p;for(int j=0;j<N;j++){int d=dist(v,j);if(d>=1&&d<=4)dd[j]&=compat[d][p];}selected[v]=p;if(dfs(dd,count+k,assigned|(1<<v)))return 1;}}
 return 0;
}
int main(){init();for(int k=2;k<=3;k++){vector<int> starts;for(int p=0;p<(int)P.size();p++)if(sz[p]==k){int m=P[p],best=m;for(int i=1;i<N;i++){int a=((m<<i)|(m>>(N-i)))&F;best=min(best,a);}if(best==m)starts.push_back(p);}for(int p:starts){array<U,N> dom;U all=0;for(int i=0;i<=k;i++)all|=sizeMask[i];dom.fill(all);dom[0]=U(1)<<p;for(int i=1;i<N;i++){int d=dist(0,i);if(d<=4)dom[i]&=compat[d][p];}selected[0]=p;cerr<<"start "<<k<<" "<<P[p]<<"\n";if(dfs(dom,k,1)){cout<<"FOUND\n";return 0;}cerr<<"done "<<nodes<<"\n";}}cout<<"EXCLUDED "<<nodes<<"\n";assert(nodes==82333306);}
