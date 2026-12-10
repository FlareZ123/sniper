// Exact diameter-anchor search, tested for unlabeled trees of order 3..19.
// Input: n followed by n-1 zero-based edges for each tree; grouped by n.
// Generate input with enum.py using networkx.nonisomorphic_trees.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using U=__uint128_t;
int n, D, d[32][32], parent[32][32]; vector<int> g[32]; U unit[32][32], hist[32]; uint64_t all;
void bfs(int s){int q[32],l=0,r=0;fill(d[s],d[s]+n,-1);q[r++]=s;d[s][s]=0;parent[s][s]=-1;while(l<r){int u=q[l++];for(int v:g[u])if(d[s][v]<0)d[s][v]=d[s][u]+1,parent[s][v]=u,q[r++]=v;}}
bool resolves(){for(int i=0;i<n;++i)for(int j=0;j<i;++j)if(hist[i]==hist[j])return false;return true;}
void add(int s){for(int i=0;i<n;++i)hist[i]+=unit[i][s];}
void sub(int s){for(int i=0;i<n;++i)hist[i]-=unit[i][s];}
uint64_t sol; int pathmarks; long long checked;
bool checkpath(int a,int b, int limit){vector<int> p;uint64_t pm=0;for(int u=b;u>=0;u=parent[a][u])p.push_back(u),pm|=1ull<<u;vector<int> off;for(int u=0;u<n;++u)if(!(pm>>u&1))off.push_back(u);int c=off.size();vector<pair<int,int>> local;vector<int> proj(n),dep(n);for(int u=0;u<n;++u){dep[u]=n;for(int j=0;j<(int)p.size();++j)if(d[u][p[j]]<dep[u])dep[u]=d[u][p[j]],proj[u]=j;}for(int i=0;i<n;++i)for(int j=0;j<i;++j)if(proj[i]==proj[j]&&dep[i]==dep[j])local.emplace_back(i,j);
fill(hist,hist+n,0);add(a);add(b);for(int u:off)add(u);uint64_t bm=all^pm;uint64_t prev=0;
for(uint64_t j=0;j<(1ull<<c);++j){uint64_t k=j^(j>>1);if(j){uint64_t bit=k^prev;int s=off[__builtin_ctzll(bit)];if(k&bit)sub(s),bm^=1ull<<s;else add(s),bm^=1ull<<s;}prev=k;bool ok=true;for(auto [x,y]:local)if(hist[x]==hist[y]){ok=false;break;}if(!ok)continue;checked++;
if(resolves()){sol=bm|(1ull<<a)|(1ull<<b);pathmarks=2;return true;}
if(limit>=3&&k){for(int s:p)if(s!=a&&s!=b){add(s);bool good=resolves();sub(s);if(good){sol=bm|(1ull<<a)|(1ull<<b)|(1ull<<s);pathmarks=3;return true;}}}
if(limit>=4&&__builtin_popcountll(k)>=2){for(int s:p)if(s!=a&&s!=b){add(s);for(int t:p)if(t>s&&t!=a&&t!=b){add(t);bool good=resolves();sub(t);if(good){sub(s);sol=bm|(1ull<<a)|(1ull<<b)|(1ull<<s)|(1ull<<t);pathmarks=4;return true;}}sub(s);}}
}return false;}
bool finite(){for(uint64_t m=1,pr=0;m<(1ull<<n);++m){uint64_t k=m^(m>>1),bt=k^pr;int s=__builtin_ctzll(bt);if(k&bt)add(s);else sub(s);pr=k;if(resolves()){sol=k;return true;}}return false;}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);long long trees=0,finitecnt=0,no3=0,no4=0,two=0,three=0,four=0;int last=0;while(cin>>n){assert(n>=3&&n<=20);if(n!=last){if(last)cout<<"n "<<last<<" trees "<<trees<<" finite "<<finitecnt<<" 2 "<<two<<" 3 "<<three<<" 4 "<<four<<" no3 "<<no3<<" no4 "<<no4<<" checks "<<checked<<endl;last=n;trees=finitecnt=no3=no4=two=three=four=checked=0;}trees++;for(int i=0;i<n;++i)g[i].clear();vector<pair<int,int>> edges;for(int i=1,a,b;i<n;++i){cin>>a>>b;g[a].push_back(b);g[b].push_back(a);edges.emplace_back(a,b);}bool bad=false;for(int i=0;i<n;++i){int leaves=0;for(int j:g[i])leaves+=(g[j].size()==1);if(leaves>=3)bad=true;}if(bad)continue;D=0;for(int i=0;i<n;++i){bfs(i);for(int j=0;j<n;++j)D=max(D,d[i][j]);}if(D==n-1){finitecnt++;two++;continue;}int bits=0;while((1<<bits)<=n)bits++;assert(bits*(D+1)<=128);for(int i=0;i<n;++i)for(int j=0;j<n;++j)unit[i][j]=U(1)<<(bits*d[i][j]);all=(1ull<<n)-1;bool ok=false;for(int a=0;a<n&&!ok;++a)for(int b=a+1;b<n&&!ok;++b)if(d[a][b]==D)ok=checkpath(a,b,3);if(ok){finitecnt++;if(pathmarks==2)two++;else three++;continue;}fill(hist,hist+n,0);if(!finite())continue;finitecnt++;no3++;auto ordinary=sol;for(int a=0;a<n&&!ok;++a)for(int b=a+1;b<n&&!ok;++b)if(d[a][b]==D)ok=checkpath(a,b,4);if(ok)four++;else no4++;
cout<<"OBSTRUCTION n="<<n<<" D="<<D<<" no3; no4="<<!ok<<" ordinary="<<ordinary<<" edges=";for(auto[a,b]:edges)cout<<a<<"-"<<b<<",";cout<<endl;
if(no3>=10)return 0;}
if(last)cout<<"n "<<last<<" trees "<<trees<<" finite "<<finitecnt<<" 2 "<<two<<" 3 "<<three<<" 4 "<<four<<" no3 "<<no3<<" no4 "<<no4<<" checks "<<checked<<endl;
}
