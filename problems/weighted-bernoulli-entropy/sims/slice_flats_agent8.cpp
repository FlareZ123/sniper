#include <array>
#include <vector>
#include <set>
#include <map>
#include <unordered_set>
#include <iostream>
#include <algorithm>
#include <numeric>
#include <cassert>
#include <cstdint>
using namespace std;
#ifndef NN
#define NN 7
#endif
constexpr int N=NN,D=N-1,P=8191,K=1<<N;
using V=array<int,D>;using B=array<V,D>;
struct Key{uint64_t a=0,b=0,c=0; bool operator==(const Key&)const=default;};
struct Hash{size_t operator()(const Key& h)const{return h.a^(h.b*0x9e3779b97f4a7c15ULL)^(h.c*0x84222325cbf29ce4ULL);}};
int inv[P];int mod(int x){x%=P;return x<0?x+P:x;}
vector<V>rels;
V reduce(V v,B const& b){for(int j=0;j<D;++j)if(b[j][j]&&v[j]){int t=v[j];for(int i=j;i<D;++i)v[i]=mod(v[i]-t*b[j][i]);}return v;}
bool add(B const& b,V v,B &c){v=reduce(v,b);int j=0;while(j<D&&!v[j])++j;if(j==D)return false;int a=inv[v[j]];for(int i=j;i<D;++i)v[i]=mod(v[i]*a);c=b;for(int k=0;k<j;++k)if(c[k][j]){int t=c[k][j];for(int i=j;i<D;++i)c[k][i]=mod(c[k][i]-t*v[i]);}c[j]=v;return true;}
Key key(B const& b){int mask=0;for(int j=0;j<D;++j)if(b[j][j])mask|=1<<j;Key k{(uint64_t)mask,0,0};for(int i=0;i<D;++i)if(b[i][i])for(int j=0;j<D;++j)if(!b[j][j]){k.c=(k.c<<13)|(k.b>>51);k.b=(k.b<<13)|(k.a>>51);k.a=(k.a<<13)|b[i][j];}return k;}
using Counts=array<int,N+1>;using Sig=array<vector<int>,N+1>;
Sig signature(B const& b){array<map<V,int>,N+1>d;for(int mask=0;mask<K;++mask){V v{};for(int i=0;i<D;++i)v[i]=mask>>i&1;auto w=reduce(v,b);++d[__builtin_popcount(mask)][w];}Sig sig;for(int k=0;k<=N;k++){for(auto [v,c]:d[k])sig[k].push_back(c);sort(sig[k].begin(),sig[k].end());}return sig;}
void mark_orbit(B const& b,unordered_set<Key,Hash>&seen){array<int,N> perm{};iota(perm.begin(),perm.end(),0);do{B c{};for(int i=0;i<D;++i)if(b[i][i]){array<int,N> ext{};for(int j=0;j<D;++j)ext[j]=b[i][j];ext[D]=mod(-accumulate(ext.begin(),ext.begin()+D,0));V v{};for(int j=0;j<D;++j)v[j]=ext[perm[j]];B q;bool ok=add(c,v,q);assert(ok);c=q;}seen.insert(key(c));}while(next_permutation(perm.begin(),perm.end()));}
int main(){static_assert(N>=2&&N<=8);for(int i=2;i*i<=P;++i)assert(P%i);inv[1]=1;for(int i=2;i<P;++i)inv[i]=P-(P/i)*inv[P%i]%P;int max=1;for(int i=0;i<N;++i)max*=3;for(int code=0;code<max;++code){V v{};int t=code;int first=0,sum=0;for(int i=0;i<N;++i){int x=t%3-1;t/=3;if(x&&!first)first=x;sum+=x;if(i<D)v[i]=mod(x);}if(first!=1||sum)continue;rels.push_back(v);}cerr<<"relations "<<rels.size()<<'\n';
 vector<B> prev(1),next;set<Sig> all;
 for(int rank=0;rank<=D;++rank){cerr<<"rank "<<rank<<" representatives "<<prev.size()<<'\n';for(auto const& b:prev)all.insert(signature(b));if(rank==D)break;next.clear();unordered_set<Key,Hash> seen;
 for(auto const& b:prev)for(auto v:rels){B c;if(!add(b,v,c))continue;Key k=key(c);if(seen.count(k))continue;next.push_back(c);mark_orbit(c,seen);}cerr<<"labeled flats "<<seen.size()<<'\n';prev.swap(next);}
 cerr<<"signatures "<<all.size()<<'\n';for(auto const& s:all){for(auto const& c:s){cout<<c.size();for(int x:c)cout<<' '<<x;cout<<' ';}cout<<'\n';}}
