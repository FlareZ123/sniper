#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std; using Mask=uint32_t;
int main(int argc,char**argv){
 if(argc!=2){cerr<<"usage: generic_fragment_game EDGEFILE\n";return 2;}
 ifstream in(argv[1]);int n,m;in>>n>>m;if(n>28||n<1)return 2;
 vector<vector<int>>adj(n);vector<Mask>N(n);for(int v=0;v<n;v++){adj[v].push_back(v);N[v]=1u<<v;}
 for(int e=0;e<m;e++){int a,b;in>>a>>b;adj[a].push_back(b);adj[b].push_back(a);N[a]|=1u<<b;N[b]|=1u<<a;}
 Mask FULL=(1u<<n)-1,ports=0;for(int v=0;v<n;v++){if(adj[v].size()>4)return 2;if(adj[v].size()<4)ports|=1u<<v;}Mask core=FULL^ports;
 vector<uint8_t>di(size_t(FULL)+1),dr(size_t(FULL)+1);vector<int>vi(n),vr(n);auto begin=chrono::steady_clock::now();
 uint64_t count=0;
 for(Mask U=1;U<=FULL;U++){
  if(!(U&core))continue;count++;
  int bi=n,br=n;
  for(Mask P=U&ports;P;P&=P-1)br=min(br,int(dr[U^(P&-P)]));
  for(int x=0;x<n;x++){Mask V=U&~N[x];vi[x]=1+di[V];vr[x]=1+dr[V];}
  for(Mask A=U;A;A&=A-1){int u=__builtin_ctz(A),wi=0,wr=0;
   for(int x:adj[u]){wi=max(wi,vi[x]);wr=max(wr,vr[x]);}bi=min(bi,wi);br=min(br,wr);
  }
  di[U]=bi;dr[U]=br;
 }
 double seconds=chrono::duration<double>(chrono::steady_clock::now()-begin).count();
 cout<<"{\"n\":"<<n<<",\"ports\":"<<__builtin_popcount(ports)<<",\"states\":"<<size_t(FULL)+1<<",\"nonterminal\":"<<count<<",\"internal_core_value\":"<<int(di[FULL])<<",\"robust_core_value\":"<<int(dr[FULL])<<",\"seconds\":"<<seconds<<"}\n";
}
