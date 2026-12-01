#include <climits>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;using ll=long long;
#ifndef K
#define K 7
#endif
constexpr int N=1<<K,R=K*100;int bin[K+1],fac[K+1];
struct Weight{ll c,norm;ll f[K+1][R+1];};vector<Weight> W;int lo[N],hi[N],sz[N],adj[K];bool good[N];ll dp[N][R+1];vector<vector<int>> twins;
using Vec=array<int,K>;int cap;ll scale=1000000,margin;
void init(int m){fill(adj,adj+K,0);twins.clear();int p=0;for(int j=1;j<K;j++)for(int i=0;i<j;i++,p++)if(m>>p&1){adj[i]|=1<<j;adj[j]|=1<<i;}good[0]=1;for(int s=1;s<N;s++){int a=s&(s-1);sz[s]=__builtin_popcount(s);good[s]=good[a]&&((adj[__builtin_ctz(s)]&a)==a);}for(int i=0;i<K;i++){bool found=0;for(auto&g:twins){int j=g[0];if((adj[i]&~(1<<j))==(adj[j]&~(1<<i))){g.push_back(i);found=1;break;}}if(!found)twins.push_back({i});}}
bool bounds(Vec&l,Vec&h){for(auto&g:twins){for(size_t i=1;i<g.size();i++)l[g[i]]=max(l[g[i]],l[g[i-1]]);for(int i=(int)g.size()-2;i>=0;i--)h[g[i]]=min(h[g[i]],h[g[i+1]]);}for(int v=0;v<K;v++)if(l[v]>h[v])return false;lo[0]=hi[0]=0;for(int s=1;s<N;s++){int a=s&(s-1),v=__builtin_ctz(s);lo[s]=max({lo[a],l[v],sz[s]});hi[s]=min(hi[a]+h[v],cap*sz[s]);if(good[s]&&lo[s]>hi[s])return false;}return true;}
ll lower(const Weight&w,const Vec&l,const Vec&h){for(int s=N-1;s>=1;s--){if(!good[s])continue;int j=sz[s],L=lo[s],H=hi[s];for(int d=L;d<=H;d++)dp[s][d]=ll(fac[K-j])*bin[j]*w.f[j][d];for(int a=(N-1)^s;a;a&=a-1){int v=__builtin_ctz(a),t=s|(1<<v);if(!good[t])continue;int q[R+1],head=0,tail=0,pos=lo[t];for(int d=L;d<=H;d++){int u=max(lo[t],d),z=min(hi[t],d+h[v]);assert(u<=z);while(pos<=z){while(tail>head&&dp[t][q[tail-1]]>=dp[t][pos])--tail;q[tail++]=pos++;}while(tail>head&&q[head]<u)++head;assert(head<tail);dp[s][d]+=dp[t][q[head]];}}}ll res=w.c*fac[K];for(int v=0;v<K;v++)res+=*min_element(dp[1<<v]+l[v],dp[1<<v]+h[v]+1);return res;}
int main(int argc,char**argv){assert(argc>=5);cap=stoi(argv[1]);margin=stoll(argv[2]);assert(cap<=100);fac[0]=1;for(int i=1;i<=K;i++)fac[i]=fac[i-1]*i;for(int i=0;i<=K;i++)bin[i]=fac[K]/fac[i]/fac[K-i];ifstream in(argv[3]);int n;in>>n;assert(in&&n>0);W.resize(n);for(auto&w:W){in>>w.c>>w.norm;for(int s=1;s<=K;s++)for(int d=s;d<=cap*s;d++)in>>w.f[s][d];}assert(in);ifstream masks(argv[4]);int m;long long totalnodes=0,totalbad=0;while(masks>>m){init(m);vector<int>order(n),counts(n);for(int i=0;i<n;i++)order[i]=i;Vec l,h;l.fill(1);h.fill(cap);vector<pair<Vec,Vec>>stack={{l,h}};long long nodes=0,bad=0;ll least=LLONG_MAX;while(!stack.empty()){auto [l,h]=stack.back();stack.pop_back();nodes++;if(!bounds(l,h))continue;bool ok=0;for(int j:order){ll val=lower(W[j],l,h);if(val>margin*fac[K]*W[j].norm){++counts[j];ok=1;least=min(least,val/(fac[K]*W[j].norm));break;}}if(ok)continue;int v=0;for(int i=1;i<K;i++)if(h[i]-l[i]>h[v]-l[v])v=i;if(l[v]==h[v]){bad++;cout<<m;for(int i=0;i<K;i++)cout<<" "<<l[i];cout<<"\n";continue;}int mid=(l[v]+h[v])/2;Vec x=l,y=h;y[v]=mid;stack.push_back({x,y});x=l;y=h;x[v]=mid+1;stack.push_back({x,y});if(nodes%100==0)stable_sort(order.begin(),order.end(),[&](int a,int b){return counts[a]>counts[b];});}cerr<<m<<" nodes="<<nodes<<" residual="<<bad<<" margin="<<least<<"\n";totalbad+=bad;totalnodes+=nodes;}cerr<<"total "<<totalnodes<<" "<<totalbad<<"\n";return totalbad!=0;}
