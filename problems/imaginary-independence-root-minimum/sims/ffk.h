// FFK colored colex bounds for flag clique vectors (Frohmader 2008).
vector<vector<int>> ffk_caps(int n,int r){
 assert(n<=22&&r<=n);vector<unsigned> color(r);for(int i=0;i<n;i++)color[i%r]|=1u<<i;
 vector<int> rank(1u<<n),cnt(r+1);vector<vector<int>> need(r+1);for(unsigned m=1;m<(1u<<n);m++){bool ok=true;for(unsigned c:color)if(__builtin_popcount(m&c)>1){ok=false;break;}if(!ok)continue;int k=__builtin_popcount(m);rank[m]=++cnt[k];if(k>=2)need[k-1].push_back(rank[m&(m-1)]);}
 vector<vector<int>> cap(r+1);for(int k=1;k<=r;k++){cap[k].resize(cnt[k]+1);for(int a:need[k])++cap[k][a];for(int a=1;a<=cnt[k];a++)cap[k][a]+=cap[k][a-1];}return cap;
}
