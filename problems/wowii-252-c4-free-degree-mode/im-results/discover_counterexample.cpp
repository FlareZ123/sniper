// Deterministic heuristic discovery. Build: g++ -O3 -std=c++17
// Run: ./a.out 1000 1000000. Verification does not depend on this search.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
const int K=8,N=44; U adj[N]; int deg[N],freq[20]; vector<pair<int,int>> pairs; mt19937_64 rng(20261202);
void add(int a,int b){adj[a]|=1ull<<b;adj[b]|=1ull<<a; if(a>=K){--freq[deg[a]];++freq[++deg[a]];}else ++deg[a];if(b>=K){--freq[deg[b]];++freq[++deg[b]];}else ++deg[b];}
void rem(int a,int b){adj[a]&=~(1ull<<b);adj[b]&=~(1ull<<a);if(a>=K){--freq[deg[a]];++freq[--deg[a]];}else --deg[a];if(b>=K){--freq[deg[b]];++freq[--deg[b]];}else --deg[b];}
bool allowed(int a,int b){if((adj[a]>>b)&1)return false; if(deg[a]>=K||deg[b]>=K)return false;for(U x=adj[a];x;x&=x-1){int c=__builtin_ctzll(x);if(adj[c]&adj[b])return false;}return true;}
void init(){fill(adj,adj+N,0);fill(deg,deg+N,0);fill(freq,freq+20,0);freq[0]=N-K;for(int a=0;a<K;a+=2)add(a,a+1);int c=K;for(int a=0;a<K;a++)for(int b=a+1;b<K;b++){add(c,a);add(c,b);c++;}for(int a=0;a<K;a++)add(c++,a);}
int score(){int s=0;for(int d=1;d<=K;d++){int e=max(0,freq[d]-(K-1));s+=e*e;}return s;}
void dump(int sc){ofstream f("wowii252_best.txt"); f<<K<<" "<<N<<" "<<sc<<"\n";for(int d=0;d<=K+1;d++)f<<d<<":"<<freq[d]<<" ";f<<"\n";for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(adj[i]>>j&1)f<<i<<" "<<j<<"\n";}
int main(int argc,char**argv){int restarts=argc>1?atoi(argv[1]):1000;int len=argc>2?atoi(argv[2]):1000000;for(int i=K;i<N;i++)for(int j=i+1;j<N;j++)pairs.push_back({i,j});int best=100000;uniform_real_distribution<double> un(0,1);for(int r=0;r<restarts;r++){init();shuffle(pairs.begin(),pairs.end(),rng);for(auto [a,b]:pairs)if(allowed(a,b)&&un(rng)<0.6)add(a,b);int cur=score();for(int it=0;it<len;it++){auto[a,b]=pairs[rng()%pairs.size()];bool exist=(adj[a]>>b)&1;if(exist)rem(a,b);else if(allowed(a,b))add(a,b);else continue;int ns=score();double T=3.0*pow(0.03,(double)it/len);if(ns<=cur||un(rng)<exp((cur-ns)/T)){cur=ns;}else{if(exist)add(a,b);else rem(a,b);}if(cur<best){best=cur;cerr<<"r="<<r<<" it="<<it<<" score="<<best<<" freq ";for(int d=1;d<=K;d++)cerr<<freq[d]<<",";cerr<<"\n";dump(best);if(!best)return 0;}}if(r%50==0)cerr<<"restart "<<r<<" best="<<best<<"\n";}}
