#include <bits/stdc++.h>
using namespace std; using U=__uint128_t;
int n; vector<int> G[26]; int D[26][26]; U bits[26][26],P[26];
bool ok(int r,int s){for(int i=0;i<n;++i)for(int j=0;j<i;++j)if(D[r][i]==D[r][j] && P[i]-bits[r][i]-(s<0?0:bits[s][i])==P[j]-bits[r][j]-(s<0?0:bits[s][j]))return false;return true;}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);long long count=0,all=0,leaf_fail=0,child_fail=0;int last=0;while(cin>>n){if(n<2||n>25)abort();for(int i=0;i<n;++i)G[i].clear();vector<pair<int,int>>edges;for(int e=1;e<n;++e){int u,v;cin>>u>>v;G[u].push_back(v);G[v].push_back(u);edges.emplace_back(u,v);}if(last!=n){cerr<<"finished "<<last<<" trees="<<count<<" all="<<all<<" leaf_fail="<<leaf_fail<<" child_fail="<<child_fail<<endl;last=n;count=all=leaf_fail=child_fail=0;}
 ++count;bool twin=false;for(int i=0;i<n;++i){int le=0;for(int j:G[i])if(G[j].size()==1)++le;if(le>=3)twin=true;}if(twin)continue;
 int b=0;while((1<<b)<=n)++b;for(int s=0;s<n;++s){int q[26],l=0,r=0;fill(D[s],D[s]+n,-1);q[r++]=s;D[s][s]=0;while(l<r){int u=q[l++];for(int v:G[u])if(D[s][v]<0)D[s][v]=D[s][u]+1,q[r++]=v;}}
 for(int i=0;i<n;++i){P[i]=0;for(int j=0;j<n;++j){if(b*(D[i][j]+1)>128)abort();bits[j][i]=U(1)<<(b*D[i][j]);P[i]+=bits[j][i];}}
 for(int r=0;r<n;++r){if(!ok(r,-1))continue;++all;bool any=false,leaf=false,child=false;for(int s=0;s<n;++s)if(s!=r&&ok(r,s)){any=true;if(G[s].size()==1)leaf=true;if(D[r][s]==1)child=true;}
 if(!any||!leaf||!child){if(!leaf)++leaf_fail;if(!child)++child_fail;if(!any||(!leaf&&leaf_fail==1)||(!child&&child_fail==1)){cout<<"case n="<<n<<" r="<<r<<" any="<<any<<" leaf="<<leaf<<" child="<<child<<" edges=";for(auto [u,v]:edges)cout<<u<<","<<v<<" ";cout<<endl;}if(!any)return 0;}}
 }cerr<<"finished "<<last<<" trees="<<count<<" all="<<all<<" leaf_fail="<<leaf_fail<<" child_fail="<<child_fail<<endl;}
