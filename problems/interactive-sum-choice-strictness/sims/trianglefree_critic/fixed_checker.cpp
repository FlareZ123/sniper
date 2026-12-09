#include <bits/stdc++.h>
using namespace std; using U=unsigned __int128;int pc(int m){return __builtin_popcount(m);}int ceil2(int n){return (n+1)/2;}
int n;int adj[20];vector<int> save,edge,conn,upper;
int target_budget;long long nodes;vector<int>fs;unordered_set<unsigned long long>memo;
int mergecode[20];
unsigned long long key(const array<int,20>&c){unsigned long long x=0;for(int i=0;i<n;i++)x=x*16+c[i];return x;}
bool loser(array<int,20> c){++nodes;auto kk=key(c);if(!memo.insert(kk).second)return false;int N=(1<<n)-1;int bestF=-1,bes=1e9;for(int F:fs){int S=N^F;int e=edge[F];if(e>=bes)continue;bool proper=true;for(int z=F;z&&proper;z&=z-1){int v=__builtin_ctz(z);for(int y=adj[v]&F;y;y&=y-1)if(c[v]==c[__builtin_ctz(y)]){proper=false;break;}}if(!proper)continue;int cost=pc(F)+upper[S];if(cost>target_budget)continue;for(int z=S;z&&cost<=target_budget;z&=z-1){int v=__builtin_ctz(z),colors=0;for(int y=adj[v]&F;y;y&=y-1)colors|=1<<c[__builtin_ctz(y)];cost+=pc(colors);}if(cost<=target_budget){bestF=F;bes=e;if(!bes)return false;}}if(bestF<0)return true;for(int z=bestF;z;z&=z-1){int v=__builtin_ctz(z);for(int y=adj[v]&bestF&~((1<<(v+1))-1);y;y&=y-1){int w=__builtin_ctz(y);auto d=c;int a=min(c[v],c[w]),b=max(c[v],c[w]);for(int i=0;i<n;i++)if(d[i]==b)d[i]=a;if(loser(d))return true;}}return false;}
int treecycle(int S,int h,int e){if(e==h-1)return 3*h/2;if(e==h){return 3*h/2+1;}return 1e6;}
bool bipartite(int S){int c[20];fill(c,c+20,-1);for(int root=0;root<n;root++)if((S>>root&1)&&c[root]<0){queue<int>q;q.push(root);c[root]=0;while(!q.empty()){int u=q.front();q.pop();for(int z=adj[u]&S;z;z&=z-1){int v=__builtin_ctz(z);if(c[v]<0){c[v]=1-c[u];q.push(v);}else if(c[v]==c[u])return false;}}}return true;}
int localUpper(int S,int h,int e){int u=h+e; if(h==1)return 1;if(e==h-1)return 3*h/2;bool bip=bipartite(S);if(e==h)return bip?3*h/2+1:3*(h+1)/2;if(!bip)return u;
 int part=0;int q= S&-S,seen=q;while(q){int nb=0;for(int z=q;z;z&=z-1)nb|=adj[__builtin_ctz(z)]&S;nb&=~seen;part|=q;seen|=nb;if(!nb)break;q=nb;int other=0;for(int z=q;z;z&=z-1)other|=adj[__builtin_ctz(z)]&S;other&=~seen;seen|=other;q=other;}
 int a=pc(part),b=h-a;u=min(u,h+min(a,b)+ceil2(e)-1);
 // If side B max degree two, use Critic 2n-1 and tree bound.
 int d[2]={0,0};for(int z=S;z;z&=z-1){int v=__builtin_ctz(z);d[(part>>v)&1]=max(d[(part>>v)&1],pc(adj[v]&S));}if(min(d[0],d[1])<=2)u=min(u,2*h-1);
 // K3,3 via previous row theorem (SC<=13 by 3,2,2 and 2,2,2).
 if(h==6&&e==9&&a==3&&b==3)u=min(u,12);
 // Known theta upper from C4 plus tree partition is captured by DP.
 return u;}
int main(){string typ,bits;int h,k,target;while(cin>>typ>>h>>k>>target>>n>>bits){U x=0;for(char c:bits)x=x*10+(c-'0');fill(adj,adj+20,0);int z=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,z++)if((x>>z)&1){adj[i]|=1<<j;adj[j]|=1<<i;}int N=1<<n;edge.assign(N,0);save.assign(N,0);conn.assign(N,0);for(int S=1;S<N;S++){int v=__builtin_ctz(S),T=S&(S-1),h0=pc(S);edge[S]=edge[T]+pc(adj[v]&T);int reached=S&-S,front=reached;while(front){int w=__builtin_ctz(front);front&=front-1;int nb=adj[w]&S&~reached;reached|=nb;front|=nb;}conn[S]=(reached==S);if(conn[S])save[S]=h0+edge[S]-localUpper(S,h0,edge[S]);}
 vector<int>dp=save; // Max sum of savings from disjoint connected induced blocks.
 for(int S=1;S<N;S++){int v=S&-S;int rest=S^v;for(int T=rest;;T=(T-1)&rest){int B=T|v;if(save[B]+dp[S^B]>dp[S])dp[S]=save[B]+dp[S^B];if(!T)break;}}
 int ub=n+edge[N-1]-dp[N-1];bool ok=ub<=target;nodes=0;if(!ok){upper.resize(N);fs.clear();for(int F=0;F<N;F++)upper[F]=pc(F)+edge[F]-dp[F];for(int F=1;F<N;F++)if(pc(F)+upper[(N-1)^F]<=target)fs.push_back(F);sort(fs.begin(),fs.end(),[](int a,int b){return edge[a]<edge[b];});target_budget=target;array<int,20>c{};iota(c.begin(),c.end(),0);memo.clear();ok=!loser(c);}cout<<typ<<' '<<h<<' '<<k<<' '<<target<<' '<<n<<' '<<bits<<' '<<ub<<' '<<ok<<' '<<nodes<<'\n';}
}
