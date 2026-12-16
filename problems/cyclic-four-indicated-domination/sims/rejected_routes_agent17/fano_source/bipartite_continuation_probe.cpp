#include <algorithm>
#include <iostream>
#include <vector>
using namespace std;
int main(){for(int n=2;n<=8;n++){for(int a=1;a<=n/2;a++){vector<pair<int,int>>E;for(int u=0;u<a;u++)for(int v=a;v<n;v++)E.push_back({u,v});for(unsigned G=0;G<(1u<<E.size());G++){vector<unsigned>N(n);for(int i=0;i<n;i++)N[i]=1u<<i;for(int e=0;e<(int)E.size();e++)if(G>>e&1){auto[u,v]=E[e];N[u]|=1u<<v;N[v]|=1u<<u;}vector<int>F(1u<<n);for(unsigned U=1;U<(1u<<n);U++){int best=n;for(int u=0;u<n;u++)if(U>>u&1){int worst=0;for(int x=0;x<n;x++)if(N[u]>>x&1)worst=max(worst,F[U&~N[x]]);best=min(best,1+worst);}F[U]=best;for(int u=0;u<n;u++)if(U>>u&1)if(F[U^(1u<<u)]>F[U]){cout<<"counter n="<<n<<" a="<<a<<" G="<<G<<" U="<<U<<" removed="<<u<<" Fsmall="<<F[U^(1u<<u)]<<" Fbig="<<F[U]<<"\n";return 0;}}}}cout<<"none n="<<n<<"\n";}}
