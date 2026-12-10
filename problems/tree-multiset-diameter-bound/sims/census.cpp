#include <bits/stdc++.h>
using namespace std; using U=__uint128_t;
int n,d,k; vector<int> G[26]; int dista[26][26]; U bits[26][26],pr[26]; vector<int> freev,fixv; uint32_t mask,ans; long long tested=0;
bool resolves(){for(int i=0;i<n;++i)for(int j=0;j<i;++j)if(pr[i]==pr[j])return false;return true;}
void add(int a){for(int i=0;i<n;++i)pr[i]+=bits[a][i]; mask|=1u<<a;}
void rem(int a){for(int i=0;i<n;++i)pr[i]-=bits[a][i]; mask^=1u<<a;}
bool dfs(int pos,int m){if(m==0){++tested;if(resolves()){ans=mask;return true;}return false;}for(int j=pos;j+m<=int(freev.size());++j){add(freev[j]);if(dfs(j+1,m-1))return true;rem(freev[j]);}return false;}
void bfs(int s){int q[26],l=0,r=0;fill(dista[s],dista[s]+n,-1);q[r++]=s;dista[s][s]=0;while(l<r){int u=q[l++];for(int v:G[u])if(dista[s][v]<0)dista[s][v]=dista[s][u]+1,q[r++]=v;}}
int search(){
 d=0;for(int i=0;i<n;++i){bfs(i);for(int j=0;j<n;++j)d=max(d,dista[i][j]);}
 k=n-d+1;if(d<=2)return n==3?1:-1;
 freev.clear();fixv.clear();mask=ans=0;fill(pr,pr+n,0);vector<int> f(n,0);
 for(int i=0;i<n;++i){vector<int> le;for(int j:G[i])if(G[j].size()==1)le.push_back(j);if(le.size()>2)return -1;if(le.size()==2){f[le[0]]=1;f[le[1]]=-1;}}
 int b=0;while((1<<b)<=n)++b;if(b*(d+1)>128)abort();
 for(int i=0;i<n;++i)for(int j=0;j<n;++j)bits[i][j]=U(1)<<(b*dista[i][j]);
 for(int i=0;i<n;++i)if(f[i]==1){fixv.push_back(i);add(i);}else if(f[i]==0)freev.push_back(i);
 int nf=fixv.size();for(int m=max(1,nf);m<=n-nf;++m){if(m==2)continue;if(dfs(0,m-nf))return m;}return -1;
}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);long long count=0,finite=0;int last=0,maxdelta=-100;while(cin>>n){if(n<3||n>25)abort();for(int i=0;i<n;++i)G[i].clear();vector<pair<int,int>>edges;for(int e=1;e<n;++e){int u,v;cin>>u>>v;G[u].push_back(v);G[v].push_back(u);edges.emplace_back(u,v);}if(last!=n){cerr<<"finished n="<<last<<" count="<<count<<" finite="<<finite<<" tested="<<tested<<" maxdelta="<<maxdelta<<endl;last=n;count=finite=0;maxdelta=-100;}
 k=0;int m=search();++count;if(m>=0){++finite;maxdelta=max(maxdelta,m-k);if(m>k){cout<<"COUNTEREXAMPLE n="<<n<<" d="<<d<<" bound="<<k<<" min="<<m<<" S="<<ans<<" edges=";for(auto [u,v]:edges)cout<<u<<","<<v<<" ";cout<<endl;return 0;}}if(count%10000==0)cerr<<"n="<<n<<" count="<<count<<" finite="<<finite<<" tested="<<tested<<" maxdelta="<<maxdelta<<endl;
 }cerr<<"finished n="<<last<<" count="<<count<<" finite="<<finite<<" tested="<<tested<<" maxdelta="<<maxdelta<<endl;}
