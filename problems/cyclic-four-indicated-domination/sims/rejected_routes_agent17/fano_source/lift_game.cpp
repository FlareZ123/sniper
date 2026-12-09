#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Result { int value0, valueHalf; uint64_t states, canonical; double seconds; };
int main(int argc,char**argv){
  int pattern=argc>1?atoi(argv[1]):1;
  vector<pair<int,int>> E;
  vector<pair<int,int>> pairs;
  for(int a=0;a<4;a++)for(int b=a+1;b<4;b++) pairs.push_back({a,b});
  for(int i=0;i<6;i++){E.push_back({pairs[i].first,4+i}); E.push_back({pairs[i].second,4+i});}
  const int matching[3][2]={{0,5},{1,4},{2,3}};
  for(int p=0;p<3;p++)for(int j=0;j<2;j++) E.push_back({10+p,4+matching[p][j]});
  vector<int> flip(E.size());
  // pattern < 0: a single negative edge, indexed by -pattern-1.
  // nonnegative: voltage assignments on the six chords of deterministic BFS tree.
  if(pattern<0)flip[-pattern-1]=1;
  else {
    vector<int> seen(13);seen[0]=1;int changed=1;
    vector<int> tree(18);while(changed){changed=0;for(int e=0;e<18;e++){auto[a,b]=E[e];if(seen[a]!=seen[b]){tree[e]=1;seen[a]=seen[b]=1;changed=1;}}}
    int j=0;for(int e=0;e<18;e++)if(!tree[e])flip[e]=(pattern>>j++)&1;
    if(j!=6){cerr<<"cycle rank mismatch\n";return 2;}
  }
  constexpr int n=26; const Mask FULL=(1u<<n)-1;
  array<Mask,n> N;array<array<int,4>,n> adj;array<int,n> deg{};
  for(int v=0;v<n;v++){N[v]=1u<<v;adj[v][0]=v;deg[v]=1;}
  for(int e=0;e<18;e++){auto[a,b]=E[e];for(int s=0;s<2;s++){int u=a+13*s,v=b+13*(s^flip[e]);N[u]|=1u<<v;N[v]|=1u<<u;adj[u][deg[u]++]=v;adj[v][deg[v]++]=u;}}
  Mask ports=0;for(int v=0;v<n;v++)if(deg[v]==3)ports|=1u<<v;
  const Mask core=FULL^ports;
  vector<uint8_t> d0(size_t(FULL)+1),dh(size_t(FULL)+1);
  uint64_t canonical=0;auto begin=chrono::steady_clock::now();
  for(Mask U=1;U<=FULL;U++){
    const Mask C=U&core;if(!C)continue;
    const Mask low=U&8191,high=U>>13;
    if(low<high){Mask V=(low<<13)|high;d0[U]=d0[V];dh[U]=dh[V];continue;}
    canonical++;
    int b0=52,bh=52;
    for(Mask P=U&ports;P;P&=P-1){Mask bit=P&-P;b0=min(b0,int(d0[U^bit]));bh=min(bh,int(dh[U^bit])+1);}
    int v0[n],vh[n];
    for(int x=0;x<n;x++){
      Mask V=U&~N[x];v0[x]=2+d0[V];vh[x]=(ports>>x&1?1:2)+dh[V];
    }
    for(Mask A=U;A;A&=A-1){int u=__builtin_ctz(A),m0=0,mh=0;
      for(int j=0;j<deg[u];j++){int x=adj[u][j];m0=max(m0,v0[x]);mh=max(mh,vh[x]);}
      b0=min(b0,m0);bh=min(bh,mh);
    }
    d0[U]=b0;dh[U]=bh;
    if((U&((1u<<23)-1))==0){auto sec=chrono::duration<double>(chrono::steady_clock::now()-begin).count();cerr<<"pattern="<<pattern<<" states="<<U<<" seconds="<<sec<<"\n";}
  }
  double seconds=chrono::duration<double>(chrono::steady_clock::now()-begin).count();
  cout<<"{\"pattern\":"<<pattern<<",\"n\":26,\"ports\":6,\"states\":67108864,\"canonical_nonterminal\":"<<canonical<<",\"value_w0_scaled2\":"<<int(d0[FULL])<<",\"value_whalf_scaled2\":"<<int(dh[FULL])<<",\"core_w0_scaled2\":"<<int(d0[core])<<",\"core_whalf_scaled2\":"<<int(dh[core])<<",\"seconds\":"<<seconds<<",\"flip_edges\":[";
  bool comma=false;for(int e=0;e<18;e++)if(flip[e]){if(comma)cout<<",";cout<<e;comma=true;}cout<<"]}\n";
}
