#include <bits/stdc++.h>
using namespace std;
using ll=long long;
using ull=unsigned long long;
int h,N,addt[32][32],subt[32][32],a[11],u[8],v[8];
vector<int> dims; vector<pair<int,int>> edges; vector<int> adj[8]; int U=0,V=1;
ll base[32][32], row[32][32][32], col[32][32][32], both[32][32][32][32];
ll ok=0;
int sumv(int x){int s=0; for(int i:adj[x]) s=addt[s][a[i]];return s;}
void run(int i){if(i<11){for(a[i]=1;a[i]<h;a[i]++)run(i+1);return;}int s[8]; for(int x=0;x<8;x++)s[x]=sumv(x);for(auto [x,y]:edges)if(x!=U&&y!=U&&x!=V&&y!=V&&s[x]==s[y])return;ok++;int b=s[U],d=s[V],ra[2],ca[2];for(int j=0;j<2;j++){auto [x,y]=edges[adj[U][j]];int other=x+y-U;ra[j]=subt[s[other]][b];auto [z,w]=edges[adj[V][j]];other=z+w-V;ca[j]=subt[s[other]][d];}base[b][d]++;for(int j=0;j<2;j++)if(ra[j]&&(!j||ra[j]!=ra[0])){row[b][d][ra[j]]++;for(int k=0;k<2;k++)if(ca[k]&&(!k||ca[k]!=ca[0]))both[b][d][ra[j]][ca[k]]++;}for(int k=0;k<2;k++)if(ca[k]&&(!k||ca[k]!=ca[0]))col[b][d][ca[k]]++;}
int rankmod(vector<vector<ll>> a,ll p){int n=a.size(),m=a[0].size(),r=0;auto mod=[&](ll x){x%=p;return x<0?x+p:x;};for(auto& x:a)for(auto& v:x)v=mod(v);auto inv=[&](ll x){ll a=1,e=p-2;while(e){if(e&1)a=a*x%p;x=x*x%p;e>>=1;}return a;};for(int c=0;c<m&&r<n;c++){int k=r;while(k<n&&!a[k][c])k++;if(k==n)continue;swap(a[r],a[k]);ll z=inv(a[r][c]);for(int j=c;j<m;j++)a[r][j]=a[r][j]*z%p;for(int i=r+1;i<n;i++)if(a[i][c]){ll z=a[i][c];for(int j=c;j<m;j++)a[i][j]=mod(a[i][j]-z*a[r][j]);}r++;}return r;}
int main(int argc,char**argv){h=1;for(int i=1;i<argc;i++){dims.push_back(atoi(argv[i]));h*=dims.back();}if(h>32||h<2)return 1;for(int i=0;i<h;i++)for(int j=0;j<h;j++){int x=i,y=j,base=1;for(int d:dims){int a=x%d,b=y%d;x/=d;y/=d;addt[i][j]+=base*((a+b)%d);subt[i][j]+=base*((a-b+d)%d);base*=d;}}
for(int x=0;x<8;x++)for(int k=0;k<3;k++){int y=x^(1<<k);if(x<y&&!(x==U&&y==V)){int i=edges.size();edges.push_back({x,y});adj[x].push_back(i);adj[y].push_back(i);}}
run(0); N=h*(h-1);vector<vector<ll>> M(N,vector<ll>(N));for(int a=1;a<h;a++)for(int b=0;b<h;b++)for(int c=1;c<h;c++)for(int d=0;d<h;d++)M[(a-1)*h+b][(c-1)*h+d]=base[b][d]-row[b][d][a]-col[b][d][c]+both[b][d][a][c];
// Symmetric since the bit-0 flip swaps terminal vertices.
for(int i=0;i<N;i++)for(int j=0;j<N;j++)assert(M[i][j]==M[j][i]);cerr<<"group";for(int d:dims)cerr<<" "<<d;cerr<<" valid internal "<<ok<<" N "<<N<<" rank mod "<<rankmod(M,1000000007)<<" "<<rankmod(M,1000000009)<<"\n";for(auto&r:M){for(auto x:r)cout<<x<<" ";cout<<"\n";}}
