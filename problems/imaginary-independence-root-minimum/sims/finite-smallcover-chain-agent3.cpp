#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;using ll=long long;
#ifndef COVER_K
#define COVER_K 7
#endif
constexpr int K=COVER_K,N=1<<K,R=17-K;
constexpr auto fac=[](){array<int,K+1>a{};a[0]=1;for(int i=1;i<=K;i++)a[i]=a[i-1]*i;return a;}();
constexpr auto bin=[](){array<int,K+1>a{};for(int i=0;i<=K;i++)a[i]=fac[K]/(fac[i]*fac[K-i]);return a;}();
struct Weight{ll c;ll f[K+1][R+1];};vector<Weight> W;int lo[N],hi[N],sz[N],adj[K];bool good[N];ll dp[N][R+1];vector<vector<int>> twins;vector<int> cs;ll mins[100][K+1][R+1][R+1];int HROOT;
using Vec=array<int,K>;int cap;
void init(int m){fill(adj,adj+K,0);twins.clear();cs.clear();int p=0;for(int j=1;j<K;j++)for(int i=0;i<j;i++,p++)if(m>>p&1){adj[i]|=1<<j;adj[j]|=1<<i;}good[0]=1;for(int s=1;s<N;s++){int a=s&(s-1);sz[s]=__builtin_popcount(s);good[s]=good[a]&&((adj[__builtin_ctz(s)]&a)==a);if(good[s])cs.push_back(s);}for(int i=0;i<K;i++){bool found=0;for(auto&g:twins){int j=g[0];if((adj[i]&~(1<<j))==(adj[j]&~(1<<i))){g.push_back(i);found=1;break;}}if(!found)twins.push_back({i});}}
bool bounds(Vec&l,Vec&h){for(auto&g:twins){for(size_t i=1;i<g.size();i++)l[g[i]]=max(l[g[i]],l[g[i-1]]);for(int i=(int)g.size()-2;i>=0;i--)h[g[i]]=min(h[g[i]],h[g[i+1]]);}for(int v=0;v<K;v++)if(l[v]>h[v])return false;lo[0]=hi[0]=0;int tlo=1,thi=1;for(int s=1;s<N;s++){int a=s&(s-1),v=__builtin_ctz(s);lo[s]=max({lo[a],l[v],sz[s]});hi[s]=min(hi[a]+h[v],cap);if(good[s]){if(lo[s]>hi[s])return false;if(lo[s]==sz[s])++thi;if(hi[s]==sz[s])++tlo;}}return (tlo+HROOT-1)/HROOT<=thi/HROOT;}
bool modfirst(){unsigned reach=1;int h=HROOT;if(h>=6)return true;
for(int s:cs){unsigned nxt=0;int szs=sz[s];for(int a=0;a<h;a++)for(int b=0;b<h;b++)if(reach>>(a*h+b)&1){if(lo[s]==szs)nxt|=1u<<(((a+1)%h)*h+(b+8*h-szs)%h);if(lo[s]<=szs+1&&hi[s]>=szs+1)nxt|=1u<<(a*h+(b+1)%h);if(hi[s]>=szs+2)nxt|=1u<<(a*h+b);}reach=nxt;if(reach==(1u<<(h*h))-1)return true;}return reach>>((h-1)*h)&1;}
ll lower(const Weight&w,const Vec&l,const Vec&h){for(auto it=cs.rbegin();it!=cs.rend();it++){int s=*it;int j=sz[s],L=lo[s],H=hi[s];for(int d=L;d<=H;d++)dp[s][d]=ll(fac[K-j])*bin[j]*w.f[j][d];for(int a=(N-1)^s;a;a&=a-1){int v=__builtin_ctz(a),t=s|(1<<v);if(!good[t])continue;int q[R+1],head=0,tail=0,pos=lo[t];for(int d=L;d<=H;d++){int u=max(lo[t],d),z=min(hi[t],d+h[v]);assert(u<=z);while(pos<=z){while(tail>head&&dp[t][q[tail-1]]>=dp[t][pos])--tail;q[tail++]=pos++;}while(tail>head&&q[head]<u)++head;assert(head<tail);dp[s][d]+=dp[t][q[head]];}}}ll res=w.c*fac[K];for(int v=0;v<K;v++)res+=*min_element(dp[1<<v]+l[v],dp[1<<v]+h[v]+1);return res;}
int main(int argc,char**argv){assert(argc==5);HROOT=stoi(argv[1]);assert(2<=HROOT&&HROOT<=40);ifstream in(argv[2]),mi(argv[3]);int n;in>>n;assert(in&&mi&&n>0&&n<=100);W.resize(n);for(auto&w:W){in>>w.c;for(int s=1;s<=K;s++)for(int d=s;d<=R;d++)in>>w.f[s][d];}assert(in);for(int j=0;j<n;j++)for(int s=1;s<=K;s++)for(int l=s;l<=R;l++){mins[j][s][l][l]=W[j].f[s][l];for(int h=l+1;h<=R;h++)mins[j][s][l][h]=min(mins[j][s][l][h-1],W[j].f[s][h]);}cap=stoi(argv[4]);assert(K<=cap&&cap<=R);int m;long long totalbad=0;while(mi>>m){init(m);vector<int>order(n),counts(n);for(int i=0;i<n;i++)order[i]=i;Vec l,h;l.fill(1);h.fill(cap);vector<pair<Vec,Vec>>stack={{l,h}};long long nodes=0,bad=0;while(!stack.empty()){auto [l,h]=stack.back();stack.pop_back();nodes++;if(!bounds(l,h)||!modfirst())continue;bool ok=0;for(int j:order){ll z=W[j].c;for(int s:cs)z+=mins[j][sz[s]][lo[s]][hi[s]];if(z>0){++counts[j];ok=1;break;}}if(ok)continue;for(int j:order)if(lower(W[j],l,h)>0){++counts[j];ok=1;break;}if(ok)continue;int v=0;for(int i=1;i<K;i++)if(h[i]-l[i]>h[v]-l[v])v=i;if(l[v]==h[v]){bad++;cout<<m;for(int i=0;i<K;i++)cout<<" "<<l[i];cout<<"\n";continue;}int mid=(l[v]+h[v])/2;Vec x=l,y=h;y[v]=mid;stack.push_back({x,y});x=l;y=h;x[v]=mid+1;stack.push_back({x,y});if(nodes%100==0)stable_sort(order.begin(),order.end(),[&](int a,int b){return counts[a]>counts[b];});}cerr<<m<<" nodes="<<nodes<<" residual="<<bad<<"\n";totalbad+=bad;}cerr<<"total "<<totalbad<<"\n";return totalbad!=0;}
