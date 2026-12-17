#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int p=47,n=15,H=11;
constexpr U ALL=(1ULL<<p)-1;
int pc(U x){return __builtin_popcountll(x);}
U rot(U x,int d){d=(d+p)%p;return d?((x<<d)|(x>>(p-d)))&ALL:x;}
int ud(int x){return min(x,p-x);}
int z(U b,int d){return pc(b&rot(b,d));}
int ch(int x){return x*(x-1)/2;}
int M(int a,int k){return k*ch(a/k)+(a%k)*(a/k);}
int f(int w){int ans=0;for(int t=1;t<=w;t++)ans=max(ans,w+2-t-2*w/t);return ans;}
using V=vector<int>;
V prefix(int s,int r){V P(r+1);int L=s-13;for(int k=0;k<=r;k++)P[k]=min(k<=s?k*s-ch(k+1):ch(s),ch(s)-(r-k)*L)-k*L;return P;}
int weighted(const V&w,const V&P){int v=0;for(int j=0;j<(int)w.size();j++)v+=w[j]*(P[j+1]-P[j]);return v;}
int bound(const V&w,V lo,V P){sort(lo.rbegin(),lo.rend());int v=0;for(int j=0;j<(int)w.size();j++){v+=lo[j];if(v>P[j+1])return -1;}for(int j=(int)w.size()-1;j>=0;j--)P[j]=min(P[j],P[j+1]-lo[j]);return weighted(w,P);}
int lowerEnergy(int s){return M(15*(s-1),s+11)-105*(s-13);}
// Hist-only test, using direct A/C autocorrelation, no compressed minimum-m assumptions.
bool scalar(int m,const V&w){int r=w.size(),c=36-m;V P=prefix(m,r),Q=prefix(c,r);if(*min_element(P.begin(),P.end())<0||*min_element(Q.begin(),Q.end())<0)return false;V a,b,ww;for(int v:w){a.push_back(max(f(v),v>1?H-Q[v-1]/(v-1):0));b.push_back(max(f(v),v>1?H-P[v-1]/(v-1):0));ww.push_back(ch(v));}return bound(w,a,P)>=lowerEnergy(m)&&bound(w,b,Q)>=lowerEnergy(c)&&bound(ww,a,P)+bound(ww,b,Q)>=H*accumulate(ww.begin(),ww.end(),0);}
// Integer Hungarian maximum matching, complete bipartite graph with zero dummy costs.
int maxMatching(const vector<V>&weight){int n=weight.size();V u(n+1),v(n+1),p(n+1),way(n+1);for(int i=1;i<=n;i++){p[0]=i;int j0=0;V minv(n+1,1000000);vector<bool>used(n+1);do{used[j0]=true;int i0=p[j0],delta=1000000,j1=0;for(int j=1;j<=n;j++)if(!used[j]){int cur=-weight[i0-1][j-1]-u[i0]-v[j];if(cur<minv[j])minv[j]=cur,way[j]=j0;if(minv[j]<delta)delta=minv[j],j1=j;}for(int j=0;j<=n;j++)if(used[j])u[p[j]]+=delta,v[j]-=delta;else minv[j]-=delta;j0=j1;}while(p[j0]!=0);do{int j1=way[j0];p[j0]=p[j1];j0=j1;}while(j0);}int actual=0;vector<bool>seen(n+1);for(int j=1;j<=n;j++){assert(1<=p[j]&&p[j]<=n&&!seen[p[j]]);seen[p[j]]=true;actual+=weight[p[j]-1][j-1];}assert(actual==v[0]);return actual;}
// Shape-specific budget and actual parallelogram support.
bool graph(int m,const V&w,const vector<V>&adj){int r=w.size(),c=36-m;V P=prefix(m,r),Q=prefix(c,r),a(r),b(r),A(r,12),B(r,12);if(P.back()<0||Q.back()<0)return false;for(int i=0;i<r;i++){int k=adj[i].size();a[i]=max(f(w[i]),k?H-Q[k]/k:0);b[i]=max(f(w[i]),k?H-P[k]/k:0);}bool changed=true;while(changed){changed=false;int sa=accumulate(a.begin(),a.end(),0),sb=accumulate(b.begin(),b.end(),0);if(sa>P.back()||sb>Q.back())return false;for(int i=0;i<r;i++){int x=min(A[i],P.back()-sa+a[i]),y=min(B[i],Q.back()-sb+b[i]);if(x<a[i]||y<b[i])return false;if(x!=A[i]||y!=B[i])changed=true;A[i]=x;B[i]=y;}for(int i=0;i<r;i++)for(int j:adj[i]){int x=max(a[i],H-B[j]),y=max(b[i],H-A[j]);if(x>A[i]||y>B[i])return false;if(x!=a[i]||y!=b[i])changed=true;a[i]=x;b[i]=y;}}
 vector<V> demand(r,V(r));for(int i=0;i<r;i++)for(int j:adj[i])demand[i][j]=max(0,H-a[i]-b[j]);if(maxMatching(demand)>P.back()+Q.back()-accumulate(a.begin(),a.end(),0)-accumulate(b.begin(),b.end(),0))return false;
 V ww;for(int v:w)ww.push_back(ch(v));
 if(bound(w,a,P)<lowerEnergy(m)||bound(w,b,Q)<lowerEnergy(c)||bound(ww,a,P)+bound(ww,b,Q)<H*accumulate(ww.begin(),ww.end(),0))return false;
 auto greedy=[&](const V&weight,const V&lo,const V&hi,int budget){int v=0;budget-=accumulate(lo.begin(),lo.end(),0);for(int i=0;i<r;i++){int inc=min(budget,hi[i]-lo[i]);budget-=inc;v+=weight[i]*(lo[i]+inc);}return v;};
 return greedy(w,a,A,P.back())>=lowerEnergy(m)&&greedy(w,b,B,Q.back())>=lowerEnergy(c)&&greedy(ww,a,A,P.back())+greedy(ww,b,B,Q.back())>=H*accumulate(ww.begin(),ww.end(),0);
}
array<int,24> counts{};uint64_t nodes=0,leaves=0,exact=0,scalarCases=0,canonical=0,graphCases=0;map<U,int> candidates;set<U> seen;
U canon(U b,int w){U best=b;for(int d=1;d<p;d++)if(z(b,d)==w){U q=0;int inv=1;while(inv*d%p!=1)++inv;for(U u=b;u;u&=u-1)q|=1ULL<<(__builtin_ctzll(u)*inv%p);for(U u=q;u;u&=u-1){int a=__builtin_ctzll(u);U v=rot(q,-a);if((v&7)==7&&!(v>>(p-1)))best=min(best,v);}}return best;}
map<V,int> scalarMemo;
void leaf(U b){++leaves;int w=counts[1];if(w<8)return;V weights,dirs;for(int d=1;d<=23;d++){if(counts[d]>w)return;if(counts[d])dirs.push_back(d);}++exact;sort(dirs.begin(),dirs.end(),[](int a,int b){return counts[a]>counts[b]||(counts[a]==counts[b]&&a<b);});for(int d:dirs)weights.push_back(counts[d]);int flag=0;auto it=scalarMemo.find(weights);if(it!=scalarMemo.end())flag=it->second;else{for(int m=15;m<=17;m++)if(scalar(m,weights))flag|=1<<(m-15);scalarMemo.emplace(weights,flag);}if(!flag)return;++scalarCases;
 U cb=canon(b,w);if(!seen.insert(cb).second)return;++canonical;
 int r=dirs.size();vector<V> adj(r);for(int i=0;i<r;i++){U S=b&rot(b,-dirs[i]);for(int j=0;j<r;j++)if(z(S,dirs[j]))adj[i].push_back(j);}
 int ok=0;for(int m=15;m<=17;m++)if((flag>>(m-15)&1)&&graph(m,weights,adj))ok|=1<<(m-15);
 if(ok){graphCases+=pc(ok);candidates[cb]=ok;}
}
void dfs(U b,int last,int k){++nodes;int rem=n-k;if(!rem){leaf(b);return;}int maxw=counts[1]+rem;int r=0;for(int d=1;d<=23;d++){r+=counts[d]>0;if(counts[d]>maxw)return;}int need=r>=23?15:r>=22?12:r>=21?10:r>=20?9:8;if(maxw<need)return;
 for(int x=last+1;x<=p-2-(rem-1);x++){if(maxw==need&&x!=last+1)break;for(U v=b;v;v&=v-1)++counts[ud(x-__builtin_ctzll(v))];dfs(b|(1ULL<<x),x,k+1);for(U v=b;v;v&=v-1)--counts[ud(x-__builtin_ctzll(v))];}
}
int main(){counts[1]=2;counts[2]=1;dfs(7,2,3);cerr<<"shape nodes "<<nodes<<" leaves "<<leaves<<" exact max "<<exact<<" scalar "<<scalarCases<<" canonical "<<canonical<<" graph candidates "<<candidates.size()<<" cases "<<graphCases<<"\n";for(auto[b,ok]:candidates)cout<<b<<" "<<ok<<"\n";}
