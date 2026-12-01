#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using G=vector<int>;using P=array<int,5>;
int pc(int x){return __builtin_popcount((unsigned)x);}int low(int x){return __builtin_ctz((unsigned)x);}
int canon(const G&g){int n=g.size();vector<int> p(n);for(int i=0;i<n;++i)p[i]=i;sort(p.begin(),p.end(),[&](int a,int b){return pc(g[a])<pc(g[b])||(pc(g[a])==pc(g[b])&&a<b);});int best=1<<(n*(n-1)/2);auto rec=[&](auto&&self,int a)->void{if(a==n){int z=0;for(int i=1;i<n;++i)for(int j=0;j<i;++j)z=2*z+((g[p[i]]>>p[j])&1);best=min(best,z);return;}int b=a+1;while(b<n&&pc(g[p[b]])==pc(g[p[a]]))++b;do{self(self,b);}while(next_permutation(p.begin()+a,p.begin()+b));};rec(rec,0);return best;}
struct R{int n;vector<P>p;vector<char>cl;R(const G&g):n(g.size()),p(1<<n),cl(1<<n){p[0][0]=1;cl[0]=1;for(int m=1;m<(1<<n);++m){int i=low(m),s=m^(1<<i);cl[m]=cl[s]&&!(s&~g[i]);int N=s&g[i];for(int t=N;;t=(t-1)&N){if(cl[t]){int k=pc(t);for(int j=0;j+k<=4;++j)p[m][j+k]+=p[s^t][j];}if(!t)break;}}}};
G add(G g,int N){int n=g.size();for(int i=0;i<n;++i)if(N>>i&1)g[i]|=1<<n;g.push_back(N);return g;}
int main(){vector<G>gs(1);set<pair<P,P>> pairs;int expected[]={1,1,2,4,11,33,121,377};int ep[]={1,1,4,12,45,208,1138,4815};for(int n=0;n<=7;++n){int start=pairs.size(),f=(1<<n)-1;assert((int)gs.size()==expected[n]);for(const G&g:gs){R r(g);P q=r.p[f];assert(q[4]==0);for(int N=0;N<=f;++N){P p{};for(int S=N;;S=(S-1)&N){if(r.cl[S]){int k=pc(S);for(int j=0;j+k<=4;++j)p[j+k]+=r.p[f^S][j];}if(!S)break;}pairs.emplace(q,p);}}cerr<<n<<" graphs "<<gs.size()<<" new pencils "<<pairs.size()-start<<"\n";assert((int)pairs.size()-start==ep[n]);if(n==7)break;map<int,G>next;for(auto&g:gs)for(int N=0;N<=f;++N){G h=add(g,N);R r(h);if(r.p[(1<<(n+1))-1][4])continue;next.emplace(canon(h),move(h));}gs.clear();for(auto&kv:next)gs.push_back(move(kv.second));}assert(pairs.size()==6224);for(auto&[q,p]:pairs){for(int i=0;i<4;++i)cout<<q[i]<<' ';for(int x:p)cout<<x<<' ';cout<<'\n';}}
