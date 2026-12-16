#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <sstream>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr int P=13,H=P-1,ALL=(1<<P)-1;
using V=array<int,H>;using R=array<uint16_t,P>;
int mod(int x){x%=P;return x<0?x+P:x;}
uint16_t rot(uint16_t x,int a){return ((x<<a)|(x>>(P-a)))&ALL;}
V orbit(V v){V b=v;for(int u=2;u<P;u++){V z;for(int i=1;i<P;i++)z[i-1]=v[i*u%P-1];b=min(b,z);}return b;}
R ordinary(const V& v){R b{};b[0]=1;for(int a=1;a<P;a++)for(int j=0;j<v[a-1];j++){R c;for(int i=0;i<P;i++)c[i]=b[i]|b[mod(i-a)]|rot(b[i],a);b=c;}return b;}
bool full(const R& b){for(auto x:b)if(x!=ALL)return false;return true;}
vector<pair<int,int>> pairs;
struct Bound{int maxbad=0;bool interval=false;};
Bound evaluate(const R& reach,int mass){Bound ans;int k=mass-P+1;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(!(reach[x]>>y&1))for(int b=1;b<P;b++){
 uint16_t bad=0;for(int t=0;t<P;t++){int xx[8];for(int a=1;a<8;a++)xx[a]=mod((a&1?x:0)+(a&2?y:0)+(a&4?t:0));for(int g=0;g<P;g++){int gg[8];for(int a=1;a<8;a++)gg[a]=mod((a&1?1:0)+(a&2?b:0)+(a&4?g:0));bool ok=false;for(auto [a,c]:pairs)if(gg[a]&&gg[c]&&(reach[xx[a]]>>xx[c]&1)){ok=true;break;}if(!ok){bad|=1<<t;break;}}}
 ans.maxbad=max(ans.maxbad,__builtin_popcount(bad));bool inter=true;for(int u=1;u<P&&inter;u++){uint16_t z=bad;for(int a=1;a<=k;a++)z|=rot(bad,a*u%P);if(__builtin_popcount(z)<P-1)inter=false;}if(inter)ans.interval=true;
 }return ans;}
bool survives(const Bound& b,int mass,int cap){return b.interval||b.maxbad>=min(P,3*P-3-mass-cap+1);}
using Row=array<int,P>;
struct Basis{array<Row,P> rows{};int rank=0;void reduce(Row& a){for(int i=0;i<P;i++)if(a[i]&&rows[i][i]){int c=a[i];for(int j=i;j<P;j++)a[j]=mod(a[j]-c*rows[i][j]);}}void add(Row a){reduce(a);for(int i=0;i<P;i++)if(a[i]){int c=1;while(c*a[i]%P!=1)++c;for(int j=i;j<P;j++)a[j]=mod(c*a[j]);rows[i]=a;rank++;return;}}};
vector<R> universal(const V& v,bool& rigid){vector<int>a;for(int x=1;x<P;x++)for(int j=0;j<v[x-1];j++)a.push_back(x);int n=a.size();assert(n<=P);int sz=1<<n;vector<int>s(sz);Basis W;for(int m=1;m<sz;m++){int i=__builtin_ctz(m);s[m]=mod(s[m^(1<<i)]+a[i]);if(!s[m]){Row r{};for(int j=0;j<n;j++)r[j]=m>>j&1;W.add(r);if(W.rank==n-1){rigid=true;return {ordinary(v)};}}}rigid=false;vector<R> out;for(int i=0;i<n;i++){if(i&&a[i]==a[i-1])continue;int inv=1;while(inv*a[i]%P!=1)++inv;vector<int>ok(sz);for(int m=0;m<sz;m++){Row r{};for(int j=0;j<n;j++)r[j]=m>>j&1;r[i]=mod(r[i]-s[m]*inv);W.reduce(r);ok[m]=none_of(r.begin(),r.end(),[](int x){return x;});}R b{};for(int m=0;m<sz;m++)if(ok[m]){int f=(sz-1)^m;for(int t=f;;t=(t-1)&f){if(ok[t])b[s[m]]|=1<<s[t];if(!t)break;}}out.push_back(b);}return out;}
int main(int argc,char**argv){for(int a=1;a<8;a++)for(int b=a+1;b<8;b++)if(!(a&b))pairs.push_back({a,b});ifstream f(argv[1]);string l;int maxm=17;vector<pair<int,Bound>> g;long long profiles[25]{},orbits[25]{},fulls[25]{},rigid=0,univ=0;
 while(getline(f,l)){replace(l.begin(),l.end(),',',' ');istringstream ss(l);V v;for(int& x:v)ss>>x;int n=0;for(int x:v)n+=x;if(n<13||n>maxm)continue;++profiles[n];if(v!=orbit(v))continue;++orbits[n];if(n==13){bool r;auto masks=universal(v,r);rigid+=r;++univ;bool bad=true;for(auto& reach:masks){if(full(reach)){bad=false;break;}if(!survives(evaluate(reach,n),n,n)){bad=false;break;}}if(bad){cout<<"universal13 survivor ";for(int x:v)cout<<x<<',';cout<<'\n';}continue;}auto reach=ordinary(v);if(full(reach)){++fulls[n];continue;}g.push_back({n,evaluate(reach,n)});}
 for(int n=13;n<=maxm;n++)cerr<<"mass "<<n<<" profiles "<<profiles[n]<<" orbits "<<orbits[n]<<" full "<<fulls[n]<<'\n';cerr<<"univ13 "<<univ<<" rigid "<<rigid<<'\n';
 for(int cap=maxm;cap>=14;cap--){long long stats[25]{};for(auto [n,b]:g)if(n<=cap&&survives(b,n,cap))++stats[n];cerr<<"cap "<<cap;for(int n=14;n<=cap;n++)cerr<<" "<<n<<":"<<stats[n];cerr<<'\n';if(stats[cap])break;}
}
