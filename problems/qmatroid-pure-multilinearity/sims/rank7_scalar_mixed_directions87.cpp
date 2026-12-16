#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <set>
#include <map>
using namespace std;
using U=__uint128_t;
int M[256][256],I[256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
vector<int> span(const vector<int>&B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}return S;}
vector<int> sorted(vector<int>x){sort(x.begin(),x.end());return x;}
vector<vector<int>> spaces(int n,int d){set<vector<int>>S{{0}};for(int k=0;k<d;k++){set<vector<int>>T;for(auto&s:S)for(int b=1;b<(1<<n);b++)if(!binary_search(s.begin(),s.end(),b)){vector<int>v=s;for(int x:s)v.push_back(x^b);T.insert(sorted(v));}S=move(T);}return {S.begin(),S.end()};}
vector<vector<int>> reps(){set<vector<int>>seen;vector<vector<int>>R;for(auto Q:spaces(7,3)){vector<int>P;for(int v:Q){P.push_back(2*v);P.push_back(2*v+1);}if(seen.count(P))continue;R.push_back(P);auto P0=P;for(int j=0;j<8;j++){for(int z:P)if(z){vector<int>S;for(int v:P)S.push_back(M[I[z]][v]);seen.insert(sorted(S));}for(int&v:P)v=M[v][v];P=sorted(P);}assert(P==P0);}return R;}
vector<int> basis(vector<int>P){vector<int>B;set<int>S{0};for(int p:P)if(!S.count(p)){B.push_back(p);auto N=S;for(int x:S)N.insert(x^p);S=move(N);}return B;}
struct Edge{int a,s,k;};
U mask[256][256];
int pop(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=1;a<256;a++)assert(I[a]);
 // Each constraint on pair p,q with r=p/q and x=f(p)+r*f(q): w=0 forbids x in V, w !=0 gives forbidden top coefficient a in (x+V)/w.
 for(int r=2;r<256;r++)for(int x=0;x<256;x++){int V[4]={0,1,r,r^1};if(x==V[0]||x==V[1]||x==V[2]||x==V[3])continue;U allowed=~U(1);for(int i=1;i<4;i++)for(int v:V){int y=M[x^v][I[V[i]]];allowed&=~(U(1)<<(y>>1));}mask[r][x]=allowed;}
 auto Ps=reps();assert(Ps.size()==109);cerr<<"P_ORBITS "<<Ps.size()<<endl;
 int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):Ps.size();uint64_t total=0;int globalmax=0;uint64_t ngap=0;for(int pi=lo;pi<hi;pi++){auto V=span(basis(Ps[pi]));assert(V[1]==1);vector<Edge>es[4];for(int d=1;d<4;d++)for(int s=1;s<(1<<d);s++)for(int a=0;a<(1<<d);a++)if(a<(a^s))es[d].push_back({a,s,M[V[a^(1<<d)]][I[V[s]]]});int F[16]={};uint64_t leaves=0,gap=0;int mx=0;array<uint64_t,129>hist{};
 auto dfs=[&](auto&&self,int d,U A)->void{if(d==4){leaves++;int n=2*pop(A);hist[n]++;if(n>mx)mx=n;if(n>=66){gap++;if(gap==1)cout<<"GAP "<<pi<<" SIZE "<<n<<" BASIS "<<V[2]<<" "<<V[4]<<" "<<V[8]<<" F "<<F[2]<<" "<<F[4]<<" "<<F[8]<<endl;}if(n>=66){cout<<"LARGE "<<pi<<" "<<n<<" "<<(uint64_t)(A>>64)<<" "<<(uint64_t)A<<" "<<F[2]<<" "<<F[4]<<" "<<F[8]<<"\n";}return;}
 for(int f=0;f<256;f+=2){if(d==1&&((f^V[2])&254)<f)continue;U B=A;for(auto e:es[d]){B&=mask[e.k][f^F[e.a]^M[e.k][F[e.s]]];if(!B)break;}if(!B)continue;for(int j=0;j<(1<<d);j++)F[j^(1<<d)]=F[j]^f;self(self,d+1,B);}};
 dfs(dfs,1,~U(1));total+=leaves;globalmax=max(globalmax,mx);ngap+=gap;cout<<"DONE "<<pi<<" LEAF "<<leaves<<" MAX "<<mx<<" GAP "<<gap<<endl;}
 cout<<"TOTAL "<<total<<" MAX "<<globalmax<<" GAP "<<ngap<<endl;}
