// Exact all-neighborhood extension transform and stochastic host search.
// g++ -O3 -std=c++17 extend-search-agent30.cpp -o extend
// ./extend 10 150000 283147; ./extend 11 250000 283147
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using I=int64_t;
struct Eval {
 int n,N,all; vector<int> ec;vector<I>a,g,b,f;vector<pair<int,int>> pairs;
 Eval(int n):n(n),N(1<<n),all(N-1),ec(N),a(N),g(N),b(N),f(N){for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)pairs.emplace_back(i,j);}
 pair<double,int> run(const vector<unsigned>&adj,int m){
  a[0]=g[0]=1;ec[0]=0;for(int s=1;s<N;s++){int i=__builtin_ctz((unsigned)s),t=s&(s-1);ec[s]=ec[t]+__builtin_popcount(adj[i]&t);a[s]=1LL<<ec[s]; I z=0;for(int u=(s-1)&s;;u=(u-1)&s){z-=g[u]*a[s^u];if(!u)break;}g[s]=z;}
  for(int s=0;s<N;s++)b[s]=g[s]*a[all^s];
  for(int i=1;i<N;i*=2)for(int s=0;s<N;s+=2*i)for(int t=0;t<i;t++)b[s+t+i]+=b[s+t];
  for(int s=0;s<N;s++)f[s]=b[all^s];
  for(int i=1;i<N;i*=2)for(int s=0;s<N;s+=2*i)for(int t=0;t<i;t++)f[s+t+i]+=f[s+t];
  double best=1;int bs=0;for(int s=1;s<N;s++){int k=__builtin_popcount((unsigned)s);if(k<2)continue; I z=f[s]-(1LL<<(m+k-1));double q=abs(ldexp((double)z,-m-k));if(q<best){best=q;bs=s;}}return {best,bs};
 }
 void show(const vector<unsigned>&adj,int m,int s){int k=__builtin_popcount((unsigned)s);cout<<"n="<<n+1<<" m="<<m+k<<" count="<<f[s]<<" err="<<f[s]-(1LL<<(m+k-1))<<" edges=";for(auto [i,j]:pairs)if(adj[i]>>j&1)cout<<i<<"-"<<j<<",";for(int i=0;i<n;i++)if(s>>i&1)cout<<i<<"-"<<n<<",";cout<<endl;}
};
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):10;int trials=argc>2?atoi(argv[2]):10000;unsigned seed=argc>3?atoi(argv[3]):74839; if(n>14||n<5)return 2;Eval E(n);mt19937_64 rng(seed);int M=E.pairs.size();vector<unsigned>x(n),y(n);int m=0;double err=1,best=1;for(int t=0;t<trials;t++){
 auto flip=[&](vector<unsigned>&v,int k){auto [i,j]=E.pairs[k];v[i]^=1u<<j;v[j]^=1u<<i;}; auto has=[&](const vector<unsigned>&v,int k){auto [i,j]=E.pairs[k];return v[i]>>j&1;};
 if(t%120==0){fill(x.begin(),x.end(),0);m=0;int target=min(M-1,n*2-3+int(rng()%8));while(m<target){int k=rng()%M;if(!has(x,k)){flip(x,k);m++;}}err=E.run(x,m).first;}
 y=x;int mm=m;if(rng()%5==0 || m==0 || m==M){int k=rng()%M;mm+=has(y,k)?-1:1;flip(y,k);}else{int k=rng()%M,l=rng()%M;while(!has(y,k))k=rng()%M;while(has(y,l))l=rng()%M;flip(y,k);flip(y,l);}
 if(mm<n-1||mm+n>=60)continue;auto [e,s]=E.run(y,mm);if(e<best){best=e;cout<<"trial="<<t<<" normalized="<<e<<" ";E.show(y,mm,s);}if(e==0){cout<<"EXACT\n";return 0;}
 double temp=0.0004*pow(0.01,(t%120)/120.0); if(e<err || generate_canonical<double,53>(rng)<exp((err-e)/temp)){x=y;m=mm;err=e;}
 } cerr<<"best="<<best<<"\n";
}
