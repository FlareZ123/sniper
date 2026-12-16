struct Exact {
 int n,m;vector<pair<int,int>> E;vector<int>d,cap,used,best;vector<vector<pair<int,int>>> adj;int M=-1;
 int disc[MAXN],low[MAXN],timer;uint64_t bridges;
 Exact(int n,vector<pair<int,int>> e):n(n),m(e.size()),E(move(e)),d(n),cap(n),used(n),best(m,-1),adj(n){assert(m<64);for(int i=0;i<m;i++){auto [u,v]=E[i];d[u]++;d[v]++;adj[u].push_back({v,i});adj[v].push_back({u,i});}for(int v=0;v<n;v++)cap[v]=d[v]/2;}
 void dfs(int u,int parent,uint64_t F){disc[u]=low[u]=++timer;for(auto [v,i]:adj[u])if(i!=parent&&!(F>>i&1)){if(!disc[v]){dfs(v,i,F);low[u]=min(low[u],low[v]);if(low[v]>disc[u])bridges|=1ull<<i;}else low[u]=min(low[u],disc[v]);}}
 void evaluate(uint64_t F){memset(disc,0,sizeof(disc));timer=0;bridges=0;int c=0;for(int u=0;u<n;u++)if(!disc[u]){++c;dfs(u,-1,F);}M=max(M,c);for(int i=0;i<m;i++)if(!(F>>i&1)){auto [u,v]=E[i];if(used[u]>cap[u]-(d[u]%2==0)||used[v]>cap[v]-(d[v]%2==0))continue;best[i]=max(best[i],c+int(bridges>>i&1));}}
 void go(int i,uint64_t F){if(i==m){evaluate(F);return;}auto [u,v]=E[i];go(i+1,F);if(used[u]<cap[u]&&used[v]<cap[v]){++used[u];++used[v];go(i+1,F|(1ull<<i));--used[u];--used[v];}}
 bool critical(){for(int i=0;i<m;i++){auto [u,v]=E[i];if(best[i]!=M+(d[u]%2==0&&d[v]%2==0?-1:1))return false;}return true;}
};
