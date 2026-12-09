// Exact root-component recurrence for Q_d and Q_d plus one generator.
#include <iostream>
#include <vector>
#include <cstdint>
using namespace std;
using u64=uint64_t;
int main(){for(int d=1;d<=4;d++) for(int k=0;k<=d;k++) {
 if(k==1)continue;
 int n=1<<d; unsigned N=1u<<n; vector<unsigned>adj(n,0);
 for(int u=0;u<n;u++){
  for(int j=0;j<d;j++)adj[u]|=1u<<(u^(1<<j));
  if(k)adj[u]|=1u<<(u^((1<<k)-1));
 }
 vector<int>m(N);vector<u64>c(N);
 for(unsigned S=1;S<N;S++){
  unsigned p=S&-S;int v=__builtin_ctz(p);
  m[S]=m[S^p]+__builtin_popcount(adj[v]&(S^p));
  u64 z=1ULL<<m[S];unsigned U=S^p;
  for(unsigned T=U;;T=(T-1)&U){
   if(T!=U)z-=c[T|p]<<(m[U^T]);
   if(!T)break;
  }
  c[S]=z;
 }
 cout<<d<<' '<<k<<' '<<m[N-1]<<' '<<c[N-1]<<' '<<(double)c[N-1]/(1ULL<<m[N-1])<<'\n';
 if(d==1){if(c[N-1]!=(1ULL<<(m[N-1]-1)))return 1;}
 else if(k){if(c[N-1]<=(1ULL<<(m[N-1]-1)))return 1;}
 else if(c[N-1]>=(1ULL<<(m[N-1]-1)))return 1;
}}
