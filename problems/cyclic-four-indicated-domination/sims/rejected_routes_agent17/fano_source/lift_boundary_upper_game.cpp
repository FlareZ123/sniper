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
  int W[26]={}; for(int v=0;v<n;v++) if(ports>>v&1) W[v]=argc>2+(v%13-10)?atoi(argv[2+(v%13-10)]):0;
  vector<uint8_t> dp(size_t(FULL)+1);
  uint64_t canonical=0;auto begin=chrono::steady_clock::now();
  for(Mask U=1;U<=FULL;U++){
    const Mask C=U;
    const Mask low=U&8191,high=U>>13;
    if(low<high){Mask V=(low<<13)|high;dp[U]=dp[V];continue;}
    canonical++;
    int best=104;
    // No free or charged external domination actions in this comparison game.
    int values[n];
    for(int x=0;x<n;x++){
      Mask V=U&~N[x];values[x]=4-W[x]+dp[V];
    }
    for(Mask A=U;A;A&=A-1){int u=__builtin_ctz(A),worst=0;
      for(int j=0;j<deg[u];j++){int x=adj[u][j];worst=max(worst,values[x]);}
      if(ports>>u&1) worst=max(worst,4+int(dp[U^(1u<<u)]));
      best=min(best,worst);
    }
    dp[U]=best;
    if((U&((1u<<23)-1))==0){auto sec=chrono::duration<double>(chrono::steady_clock::now()-begin).count();cerr<<"pattern="<<pattern<<" states="<<U<<" seconds="<<sec<<"\n";}
  }
  double seconds=chrono::duration<double>(chrono::steady_clock::now()-begin).count();
  Mask originals=0; for(int s=0;s<2;s++) for(int v=0;v<4;v++) originals|=1u<<(v+13*s);
  int max_pre=0; Mask witness=0; for(Mask U=originals;U<=FULL;U++) if((U&originals)==originals && dp[U]>max_pre){max_pre=dp[U];witness=U;}
  cout<<"{\"pattern\":"<<pattern<<",\"weights_scaled4\":["<<W[10]<<","<<W[11]<<","<<W[12]<<"],\"value_scaled4\":"<<int(dp[FULL])<<",\"core_value_scaled4\":"<<int(dp[core])<<",\"max_pre_scaled4\":"<<max_pre<<",\"pre_witness\":"<<witness<<",\"seconds\":"<<seconds<<"}\n";
}
