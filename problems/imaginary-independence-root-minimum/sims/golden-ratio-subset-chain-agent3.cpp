#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
constexpr int K=7,N=128,R=105;const int bin[]={1,7,21,35,35,21,7,1},fac[]={1,1,2,6,24,120,720,5040};
struct Weight {ll c;ll f[8][R+1];};
vector<Weight> W;int ds[7],lo[N],hi[N],sz[N];bool good[N];ll dp[N][R+1];
void init(int m){int adj[7]={};int p=0;for(int j=1;j<K;j++)for(int i=0;i<j;i++,p++)if(m>>p&1){adj[i]|=1<<j;adj[j]|=1<<i;}good[0]=1;for(int s=1;s<N;s++){int a=s&(s-1);sz[s]=__builtin_popcount(s);good[s]=good[a]&&((adj[__builtin_ctz(s)]&a)==a);}}
void bounds(){lo[0]=hi[0]=0;for(int s=1;s<N;s++){int a=s&(s-1),v=__builtin_ctz(s);lo[s]=max({lo[a],ds[v],sz[s]});hi[s]=hi[a]+ds[v];}}
ll lower(const Weight &w){for(int s=N-1;s>=1;s--){if(!good[s])continue;int j=sz[s],l=lo[s],h=hi[s];for(int d=l;d<=h;d++)dp[s][d]=ll(fac[K-j])*bin[j]*w.f[j][d];for(int a=(N-1)^s;a;a&=a-1){int v=__builtin_ctz(a),t=s|(1<<v);if(!good[t])continue;int q[R+1],head=0,tail=0,pos=lo[t];for(int d=l;d<=h;d++){int L=max({lo[t],d}),H=min(hi[t],d+ds[v]);assert(L<=H);while(pos<=H){while(tail>head&&dp[t][q[tail-1]]>=dp[t][pos])--tail;q[tail++]=pos++;}while(tail>head&&q[head]<L)++head;assert(head<tail);dp[s][d]+=dp[t][q[head]];}}}ll res=w.c*fac[K];for(int v=0;v<K;v++)res+=dp[1<<v][ds[v]];return res;}
int main(int argc,char**argv){assert(argc==3);int m=stoi(argv[1]);init(m);ifstream in("chain-refine-weights.txt");int n;in>>n;assert(in&&n>0);W.resize(n);for(auto&w:W){in>>w.c;for(int s=1;s<=K;s++)for(int d=s;d<=R;d++)in>>w.f[s][d];}assert(in);vector<int> order(n),counts(n);for(int i=0;i<n;i++)order[i]=i;ifstream f(argv[2]);assert(f);int count=0,bad=0;while(f>>ds[0]){for(int j=1;j<7;j++)f>>ds[j];assert(f);for(int j=0;j<K;j++)assert(ds[j]>=1&&ds[j]<=15);bounds();++count;bool ok=false;for(int j:order)if(lower(W[j])>0){++counts[j];ok=true;break;}if(!ok){bad++;for(int j=0;j<K;j++)cout<<ds[j]<<" ";cout<<"\n";}if(count%100==0)stable_sort(order.begin(),order.end(),[&](int a,int b){return counts[a]>counts[b];});}cerr<<m<<" count="<<count<<" residual="<<bad<<"\n";for(int j:order)if(counts[j])cerr<<j<<":"<<counts[j]<<" ";cerr<<"\n";return bad!=0;}
