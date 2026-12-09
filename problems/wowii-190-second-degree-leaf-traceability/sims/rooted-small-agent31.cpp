#include <bits/stdc++.h>
using namespace std; using U=uint32_t;
int n,d,limit,deg[20],m;U a[20],N;long long graphs=0,eligible=0,bad=0;vector<pair<int,int>>edges;U remaining[128][20];vector<U> subs;
int pc(U x){return __builtin_popcount(x);}int ix(U x){return __builtin_ctz(x);}bool cds(U s){U r=1,q=1,dom=s;while(q){U bit=q&-q;q^=bit;U v=a[ix(bit)];dom|=v;U x=v&s&~r;r|=x;q|=x;}return r==s&&dom==N;}
bool path(U s,int v){if(s==N)return 1;for(U t=a[v]&~s;t;t&=t-1){int w=ix(t);if(path(s|(1u<<w),w))return 1;}return 0;}
void eval(){graphs++;if(!cds(N))return;for(U s:subs)if(cds(s))return;eligible++;if(!path(1,0)){bad++;cerr<<"BAD n="<<n<<" d="<<d<<" adj=";for(int i=0;i<n;i++)cerr<<a[i]<<",";cerr<<endl;}}
void gen(int k){if(k==m){eval();return;}auto[i,j]=edges[k];for(int bit=0;bit<=1;bit++){if(bit){if(deg[i]>=(i?d+1:d)||deg[j]>=(j?d+1:d))continue;deg[i]++;deg[j]++;a[i]|=1u<<j;a[j]|=1u<<i;}bool ok=1;for(int v:{i,j})if(deg[v]+pc(remaining[k+1][v])<(v?d:1))ok=0;if(ok)gen(k+1);if(bit){deg[i]--;deg[j]--;a[i]^=1u<<j;a[j]^=1u<<i;}}}
int main(int argc,char**argv){n=atoi(argv[1]);d=atoi(argv[2]);limit=atoi(argv[3]);N=(1u<<n)-1;for(U s=1;s<=N;s+=2)if(pc(s)<n-limit)subs.push_back(s);sort(subs.begin(),subs.end(),[](U a,U b){return pc(a)<pc(b);});for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)edges.push_back({i,j});m=edges.size();for(int k=m-1;k>=0;k--){copy(remaining[k+1],remaining[k+1]+n,remaining[k]);auto[i,j]=edges[k];remaining[k][i]|=1u<<j;remaining[k][j]|=1u<<i;} // root neighbors wlog initial t vertices
for(int t=1;t<=d;t++){for(int j=1;j<n;j++){bool e=j<=t;if(e){a[0]|=1u<<j;a[j]|=1;deg[0]++;deg[j]++;}}gen(n-1);for(int j=1;j<n;j++)if(j<=t){a[0]^=1u<<j;a[j]^=1;deg[0]--;deg[j]--;}}
cout<<"n="<<n<<" d="<<d<<" degree_graphs="<<graphs<<" eligible="<<eligible<<" bad="<<bad<<endl;return bad?1:0;}
