#include <array>
#include <iostream>
#include <map>
#include <vector>
#include <cassert>
using namespace std;using P=array<int,6>;
int pc(int x){return __builtin_popcount((unsigned)x);}int low(int x){return __builtin_ctz((unsigned)x);}
struct R{int n;vector<P>p;vector<char>cl;R(vector<int> g):n(g.size()),p(1<<n),cl(1<<n){p[0][0]=1;cl[0]=1;for(int s=1;s<(1<<n);++s){int v=low(s),t=s^(1<<v);cl[s]=cl[t]&&!(t&~g[v]);int N=t&g[v];for(int b=N;;b=(b-1)&N){if(cl[b]){int k=pc(b);for(int j=0;j+k<=5;++j)p[s][j+k]+=p[t^b][j];}if(!b)break;}}}};
P extend(R&r,int N){P p{};int f=(1<<r.n)-1;for(int S=N;;S=(S-1)&N){if(r.cl[S]){int k=pc(S);for(int j=0;j+k<=5;++j)p[j+k]+=r.p[f^S][j];}if(!S)break;}return p;}
vector<int> add(vector<int> g,int N){int n=g.size();for(int i=0;i<n;++i)if(N>>i&1)g[i]|=1<<n;g.push_back(N);return g;}
int main(){vector<int>a(7);map<array<P,4>,array<int,4>> pairs;int id=0;while(cin>>a[0]){for(int i=1;i<7;++i)cin>>a[i];R r(a);P q=r.p[127];assert(q[3]&&q[4]==0);P P1[128];for(int N=0;N<128;++N)P1[N]=extend(r,N);for(int N=0;N<128;++N){R t(add(a,N));for(int M=0;M<=N;++M)for(int d=0;d<2;++d){P p=extend(t,M+(d<<7));pairs.emplace(array<P,4>{q,P1[N],P1[M],p},array<int,4>{id,N,M,d});}}++id;}cerr<<id<<" bases, "<<pairs.size()<<" pairs\n";assert(id==7&&pairs.size()==31671);for(auto&kv:pairs){for(auto&a:kv.first)for(int v:a)cout<<v<<' ';for(int x:kv.second)cout<<x<<' ';cout<<'\n';}}
