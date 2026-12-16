// Neighborhood-rewiring search, adapted from Agent30's exact extension transform.
// g++ -O3 -std=c++17 rewire-sparse-agent22.cpp -o rewire
// ./rewire 12 30000 221130 27 32
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using namespace std; using I=int64_t;
struct Eval {
 int n,N,all; vector<int>ec; vector<I>a,g,b,f; vector<pair<int,int>> pairs;
 Eval(int n):n(n),N(1<<n),all(N-1),ec(N),a(N),g(N),b(N),f(N){for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)pairs.emplace_back(i,j);}
 pair<double,int> run(const vector<unsigned>&adj,int m){
  a[0]=1;ec[0]=0; fill(g.begin(),g.end(),0);
  for(int s=1;s<N;s++){int i=__builtin_ctz((unsigned)s),t=s&(s-1);ec[s]=ec[t]+__builtin_popcount(adj[i]&t);a[s]=1LL<<ec[s];g[s]=-a[s];}
  g[0]=1;
  for(int s=1;s<N;s++){
   // Toggling a leaf edge flips the parity of the number of components.
   bool leaf=false;for(unsigned x=s;x;x&=x-1){int i=__builtin_ctz(x);unsigned d=adj[i]&s;if(d && !(d&(d-1))){leaf=true;break;}}
   if(leaf){g[s]=0;continue;}
   I z=g[s];if(!z)continue;
   int t=all^s;for(int u=t;u;u=(u-1)&t)g[s|u]-=z*a[u];
  }
  for(int s=0;s<N;s++)b[s]=g[s]*a[all^s];
  for(int i=1;i<N;i*=2)for(int s=0;s<N;s+=2*i)for(int t=0;t<i;t++)b[s+t+i]+=b[s+t];
  for(int s=0;s<N;s++)f[s]=b[all^s];
  for(int i=1;i<N;i*=2)for(int s=0;s<N;s+=2*i)for(int t=0;t<i;t++)f[s+t+i]+=f[s+t];
  double best=1;int bs=0;
  for(int s=1;s<N;s++){int k=__builtin_popcount((unsigned)s);if(k<2)continue;I z=f[s]-(1LL<<(m+k-1));double q=abs(ldexp((double)z,-m-k));if(q<best){best=q;bs=s;}}
  return {best,bs};
 }
 void show(const vector<unsigned>&adj,int m,int s){int k=__builtin_popcount((unsigned)s);cout<<"n="<<n+1<<" m="<<m+k<<" count="<<f[s]<<" err="<<f[s]-(1LL<<(m+k-1))<<" edges=";for(auto [i,j]:pairs)if(adj[i]>>j&1)cout<<i<<"-"<<j<<",";for(int i=0;i<n;i++)if(s>>i&1)cout<<i<<"-"<<n<<",";cout<<endl;}
};
int main(int argc,char**argv){
 int n=argc>1?atoi(argv[1]):12;int trials=argc>2?atoi(argv[2]):100000;unsigned seed=argc>3?atoi(argv[3]):221130;int minm=argc>4?atoi(argv[4]):27,maxm=argc>5?atoi(argv[5]):32;if(n>16||n<5||minm<1||maxm<minm||maxm>=n*(n+1)/2||maxm+n>=60)return 2;
 Eval E(n);mt19937_64 rng(seed);int nn=n+1;vector<unsigned>G(nn),H(n);vector<pair<int,int>> pairs;for(int i=0;i<nn;i++)for(int j=i+1;j<nn;j++)pairs.emplace_back(i,j);int M=pairs.size();I best=INT64_MAX;
 auto flip=[&](int k){auto [i,j]=pairs[k];G[i]^=1u<<j;G[j]^=1u<<i;};auto has=[&](int k){auto [i,j]=pairs[k];return G[i]>>j&1;};
 for(int t=0;t<trials;t++){
  if(t%100==0){fill(G.begin(),G.end(),0);int target=minm+int(rng()%(maxm-minm+1));while(target){int k=rng()%M;if(!has(k)){flip(k);target--;}}}
  if(t%100!=0 && rng()%3==0){int k=rng()%M,l=rng()%M;while(!has(k))k=rng()%M;while(has(l))l=rng()%M;flip(k);flip(l);}
  int v=rng()%nn;vector<int>map;for(int i=0;i<nn;i++)if(i!=v)map.push_back(i);fill(H.begin(),H.end(),0);int m=0;unsigned low=0,deg2=0;bool bad=false;
  for(int i=0;i<n;i++){for(int j=0;j<n;j++)if(G[map[i]]>>map[j]&1)H[i]|=1u<<j;int d=__builtin_popcount(H[i]);m+=d;if(d==0)bad=true;if(d==1)low|=1u<<i;if(d==2)deg2|=1u<<i;}
  m/=2;if(bad||__builtin_popcount(low)>2||m+2>maxm||m+n<minm){if(t%100!=0)t+=99-t%100;continue;}
  E.run(H,m);vector<pair<I,int>> cand;
  for(int s=1;s<E.N;s++){int k=__builtin_popcount((unsigned)s);if(k<2||m+k<minm||m+k>maxm||(s&low)!=low)continue;if(__builtin_popcount(low)+__builtin_popcount(deg2&~s)+(k==2)>2)continue;
   I e=llabs(E.f[s]-(1LL<<(m+k-1)));if(e<best){best=e;cout<<"trial="<<t<<" absolute="<<e<<" ";E.show(H,m,s);}if(e==0){cout<<"EXACT\n";return 0;}cand.emplace_back(e,s);
  }
  if(cand.empty()){t+=99-t%100;continue;}
  int K=min((int)cand.size(),16);if(K<(int)cand.size())nth_element(cand.begin(),cand.begin()+K,cand.end());sort(cand.begin(),cand.begin()+K);int pick=(rng()%3==0)?0:rng()%K,s=cand[pick].second;
  for(int i=0;i<n;i++){G[map[i]] &= ~(1u<<v);if(s>>i&1)G[map[i]]|=1u<<v;}G[v]=0;for(int i=0;i<n;i++)if(s>>i&1)G[v]|=1u<<map[i];
 }
 cerr<<"best="<<best<<"\n";
}
