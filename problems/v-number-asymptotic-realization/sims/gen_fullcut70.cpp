// Unlabeled triangle-free links, exact canonical extension. Agent 70.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;using U=uint64_t;using M=uint16_t;
using G=array<M,9>;int pc(M a){return __builtin_popcount(a);}int bit(M a){return __builtin_ctz(a);}M one(int i){return M(1)<<i;}
U enc(const G&g,int n){U b=0;int k=0;for(int i=1;i<n;++i)for(int j=0;j<i;++j,++k)if(g[i]&one(j))b|=U(1)<<k;return b;}
G dec(U b,int n){G g{};int k=0;for(int i=1;i<n;++i)for(int j=0;j<i;++j,++k)if(b>>k&1){g[i]|=one(j);g[j]|=one(i);}return g;}
// Canonical ordered partition from iterative degree/color-neighbor counts.
vector<vector<int>> colors(const G&g,int n){array<int,9> c{},nc{};for(int i=0;i<n;++i)c[i]=pc(g[i]);while(true){vector<pair<array<int,11>,int>> sig;for(int i=0;i<n;++i){array<int,11> x{};x[0]=c[i];for(M s=g[i];s;s&=s-1)++x[1+c[bit(s)]];sig.push_back({x,i});}sort(sig.begin(),sig.end());int k=0;for(int i=0;i<n;++i){if(i&&sig[i].first!=sig[i-1].first)++k;nc[sig[i].second]=k;}int old=*max_element(c.begin(),c.begin()+n);c=nc;if(k==old||k==n-1)break;}
 int k=*max_element(c.begin(),c.begin()+n);vector<vector<int>> p(k+1);for(int i=0;i<n;++i)p[c[i]].push_back(i);return p;}
U canon(const G&g,int n){auto col=colors(g,n);array<int,9> per{},group{};int z=0;for(int j=0;j<(int)col.size();++j)for(int x:col[j])group[z++]=j;U best=~U(0);auto rec=[&](auto&&self,int k,M rem,U code)->void{if(k==n){best=min(best,code);return;}int j=group[k];M used=0;for(int x:col[j])if(rem&one(x)){bool twin=false;for(M t=used;t;t&=t-1){int y=bit(t);if(((g[x]^g[y])&~(one(x)|one(y)))==0){twin=true;break;}}if(twin)continue;used|=one(x);U c=code;int e=k*(k-1)/2;for(int a=0;a<k;++a)if(g[x]&one(per[a]))c|=U(1)<<(e+a);per[k]=x;self(self,k+1,rem^one(x),c);}};rec(rec,0,(one(n)-1),0);return best;}
int edges(const G&g,M S){int e=0;for(M t=S;t;t&=t-1)e+=pc(g[bit(t)]&S);return e/2;}
int comps(const G&g,M S){int c=0;while(S){++c;M q=one(bit(S));S^=q;while(q){int x=bit(q);q&=q-1;M a=g[x]&S;S^=a;q|=a;}}return c;}
bool forest(const G&g,M S){return edges(g,S)==pc(S)-comps(g,S);}
int triangles(const G&g,int n){int t=0;for(int x=0;x<n;++x)t+=edges(g,g[x]);return t/3;}
bool triangleFree(const G&g,M S){for(M t=S;t;t&=t-1)if(edges(g,g[bit(t)]&S)>0)return false;return true;}
bool hereditary(const G&g,int n){for(int x=0;x<n;++x)for(int y=x+1;y<n;++y)if(!(g[x]&one(y))&&!forest(g,g[x]&g[y]))return false;M S=one(n)-1;return triangles(g,n)<=edges(g,S)-n+comps(g,S);}
int main(){vector<U> prev={0};for(int n=1;n<=7;++n){set<U> keys;U count=0;for(U code:prev){G a=dec(code,n-1);for(M s=0;s<one(n-1);++s){if(!triangleFree(a,s))continue;G g=a;g[n-1]=s;for(M t=s;t;t&=t-1)g[bit(t)]|=one(n-1);if(!hereditary(g,n))continue;++count;keys.insert(canon(g,n));}}prev.assign(keys.begin(),keys.end());cerr<<"n="<<n<<" generated="<<count<<" reps="<<prev.size()<<endl;if(n>=5){int ca=0,cc=0;for(U b:prev){G g=dec(b,n);M S=one(n)-1;int e=edges(g,S),t=triangles(g,n);if(n==6){cout<<"A A"<<ca++<<" "<<n;for(int i=0;i<n;++i)cout<<" "<<g[i];cout<<endl;}if(comps(g,S)==1&&e>=n&&e-t>=n-1){cout<<"C C"<<n<<"-"<<cc++<<" "<<n;for(int i=0;i<n;++i)cout<<" "<<g[i];cout<<endl;}}cerr<<"A="<<ca<<" C="<<cc<<endl;}}}
