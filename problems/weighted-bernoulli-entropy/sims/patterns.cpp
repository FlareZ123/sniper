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
#define NN 6
#endif
constexpr int N=NN, P=8191, K=1<<N;
using V=array<int,N>;using B=array<V,N>;using Key=__uint128_t;
struct Hash{size_t operator()(Key h)const{return uint64_t(h)^(uint64_t(h>>64)*0x9e3779b97f4a7c15ULL);}};
int inv[P];int mod(int x){x%=P;return x<0?x+P:x;}
vector<V>rels;vector<V>positive;
V reduce(V v,B const& b){for(int j=0;j<N;++j)if(b[j][j]&&v[j]){int t=v[j];for(int i=j;i<N;++i)v[i]=mod(v[i]-t*b[j][i]);}return v;}
bool add(B const& b,V v,B &c){v=reduce(v,b);int j=0;while(j<N&&!v[j])++j;if(j==N)return false;int a=inv[v[j]];for(int i=j;i<N;++i)v[i]=mod(v[i]*a);c=b;for(int k=0;k<j;++k)if(c[k][j]){int t=c[k][j];for(int i=j;i<N;++i)c[k][i]=mod(c[k][i]-t*v[i]);}c[j]=v;return true;}
Key key(B const& b){int mask=0;for(int j=0;j<N;++j)if(b[j][j])mask|=1<<j;Key k=mask;for(int i=0;i<N;++i)if(b[i][i])for(int j=0;j<N;++j)if(!b[j][j])k=(k<<13)|b[i][j];return k;}
using Counts=array<int,N+1>;using Sig=vector<Counts>;
Sig signature(B const& b){map<V,Counts> d;for(int mask=0;mask<K;++mask){V v{};for(int i=0;i<N;++i)v[i]=mask>>i&1;auto w=reduce(v,b);++d[w][__builtin_popcount(mask)];}Sig sig;for(auto [v,c]:d)sig.push_back(c);sort(sig.begin(),sig.end());return sig;}
pair<int,int>rat[P];
bool feasible(B const& b,int r){
 int d=N-r;
 if(d>=4){for(auto a:positive)if(reduce(a,b)==V{})return false;return true;}
 vector<int> free;for(int j=0;j<N;++j)if(!b[j][j])free.push_back(j);assert(int(free.size())==d);
 using W=array<int64_t,3>;array<W,N>A{};
 for(int i=0;i<N;++i)if(b[i][i]){int L=1;for(int j:free){auto [a,c]=rat[b[i][j]];assert(c>0);L=lcm(L,c);}assert(L<=56);for(int k=0;k<d;++k){auto[a,c]=rat[b[i][free[k]]];A[i][k]=-int64_t(a)*(L/c);}}else{int k=find(free.begin(),free.end(),i)-free.begin();A[i][k]=1;}
 int mask=0;
 auto test=[&](W w){if(w==W{})return;for(int sign:{1,-1}){int m=0;bool ok=true;for(int j=0;j<N;++j){int64_t dot=sign*inner_product(A[j].begin(),A[j].end(),w.begin(),int64_t(0));if(dot<0){ok=false;break;}if(dot>0)m|=1<<j;}if(ok)mask|=m;}};
 if(d==1)test({1,0,0});else if(d==2)for(auto a:A)test({a[1],-a[0],0});else for(int i=0;i<N;++i)for(int j=i+1;j<N;++j){auto a=A[i],c=A[j];test({a[1]*c[2]-a[2]*c[1],a[2]*c[0]-a[0]*c[2],a[0]*c[1]-a[1]*c[0]});}
 return mask==K-1;
}
void mark_orbit(B const& b,unordered_set<Key,Hash>&seen){V perm{};iota(perm.begin(),perm.end(),0);do{B c{};for(int i=0;i<N;++i)if(b[i][i]){V v{};for(int j=0;j<N;++j)v[j]=b[i][perm[j]];B q;bool ok=add(c,v,q);assert(ok);c=q;}seen.insert(key(c));}while(next_permutation(perm.begin(),perm.end()));}
int main(){static_assert(N>=2 && N<=6);for(int i=2;i*i<=P;++i)assert(P%i);inv[1]=1;for(int i=2;i<P;++i)inv[i]=P-(P/i)*inv[P%i]%P;for(int a=-56;a<=56;++a)for(int b=1;b<=56;++b)if(gcd(abs(a),b)==1){int x=mod(a*inv[b]);assert(rat[x].second==0);rat[x]={a,b};}
 int max=1;for(int i=0;i<N;++i)max*=3;for(int code=0;code<max;++code){V v{};int t=code;int first=0,neg=0,pos=0;for(int i=0;i<N;++i){int x=t%3-1;t/=3;if(x&&!first)first=x;neg+=x<0;pos+=x>0;v[i]=mod(x);}if(first!=1)continue;if(neg&&pos)rels.push_back(v);else positive.push_back(v);}cerr<<"relations "<<rels.size()<<" positive "<<positive.size()<<'\n';
 vector<B> prev(1),next;set<Sig> all;
 for(int rank=0;rank<N;++rank){cerr<<"rank "<<rank<<" representatives "<<prev.size()<<'\n';for(auto const& b:prev)all.insert(signature(b));if(rank==N-1)break;next.clear();unordered_set<Key,Hash> seen,bad;
 for(auto const& b:prev)for(auto v:rels){B c;if(!add(b,v,c))continue;Key k=key(c);if(seen.count(k)||bad.count(k))continue;if(!feasible(c,rank+1)){bad.insert(k);continue;}next.push_back(c);mark_orbit(c,seen);}cerr<<"accepted labeled flats "<<seen.size()<<" rejected raw flats "<<bad.size()<<'\n';prev.swap(next);}
 cerr<<"signatures "<<all.size()<<'\n';assert(all.size()==(N==2?2:N==3?5:N==4?23:N==5?216:6767));for(auto const& s:all){cout<<s.size();for(auto const& c:s)for(auto x:c)cout<<' '<<x;cout<<'\n';}}
