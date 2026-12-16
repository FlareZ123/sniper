#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <queue>
#include <string>
#include <vector>
using namespace std;
int main(int argc,char**argv){
 int n=argc>1?stoi(argv[1]):5;
 if(n<3||n>6){cerr<<"require 3<=n<=6 (dense ternary-state verifier)\n";return 2;}
 int m=n*(n-1)/2;
 vector<pair<int,int>>edges;int eid[8][8];
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){eid[i][j]=eid[j][i]=edges.size();edges.push_back({i,j});}
 vector<uint32_t>pow3(m+1,1);for(int i=1;i<=m;++i)pow3[i]=pow3[i-1]*3;
 vector<uint8_t>dist(pow3[m],255);vector<uint32_t>q;dist[0]=0;q.push_back(0);
 vector<array<uint8_t,2>>triangle[21];
 for(int e=0;e<m;++e){auto[u,v]=edges[e];for(int w=0;w<n;++w)if(w!=u&&w!=v)triangle[e].push_back({uint8_t(eid[u][w]),uint8_t(eid[v][w])});}
 map<int,uint64_t>hist;vector<int>maxByTarget(m+1,-1);vector<uint32_t>witness(m+1,0);vector<int>badEdits(m+1,-1);
 uint64_t traversed=0;
 for(size_t p=0;p<q.size();++p){uint32_t x=q[p],y=x;uint8_t c[21];int zero=0;for(int e=0;e<m;++e){c[e]=y%3;y/=3;zero+=c[e]==0;}
  int dx=dist[x];hist[dx]++;
  if(dx>maxByTarget[zero]){maxByTarget[zero]=dx;witness[zero]=x;}
  for(int e=0;e<m;++e)for(int b=0;b<3;++b)if(b!=c[e]){
   bool ok=true;for(auto t:triangle[e])if(c[t[0]]!=c[t[1]]&&b!=c[t[0]]&&b!=c[t[1]]){ok=false;break;}
   if(ok){uint32_t z=x+(b-int(c[e]))*int(pow3[e]);traversed++;if(dist[z]==255){dist[z]=dx+1;q.push_back(z);}}
  }
 }
 cerr<<"BFS n="<<n<<" reached="<<q.size()<<" directed_valid_moves="<<traversed<<"\n";
 cout<<"n "<<n<<" edges "<<m<<" states "<<q.size()<<"\n";
 for(auto[d,k]:hist)cout<<"distance "<<d<<" states "<<k<<"\n";
 for(int z=0;z<=m;++z){cout<<"target_edges "<<z<<" max_distance "<<maxByTarget[z]<<" witness "<<witness[z]<<"\n";}
 uint64_t enumerated=0;uint8_t assigned[21]={0};
 auto enumerate=[&](auto&&self,int e,uint32_t x)->void{
  if(e==m){enumerated++;if(dist[x]==255){cerr<<"MISSED VALID COLOURING "<<x<<"\n";exit(3);}return;}
  for(int c=0;c<3;++c){bool ok=true;for(auto t:triangle[e])if(t[0]<e&&t[1]<e&&assigned[t[0]]!=assigned[t[1]]&&c!=assigned[t[0]]&&c!=assigned[t[1]]){ok=false;break;}
   if(ok){assigned[e]=c;self(self,e+1,x+c*pow3[e]);}}
 };
 enumerate(enumerate,0,0);
 cout<<"independent_backtracking_count "<<enumerated<<" all_reached "<<(enumerated==q.size())<<"\n";
 int maxEdit=0,maxGap=-999;uint32_t maxEditMask=0;uint64_t cases=0,unequal=0;map<pair<int,int>,uint64_t>joint;
 for(uint32_t bits=0;bits<(1u<<m);++bits){
  int dp[128];dp[0]=0;
  for(int S=1;S<(1<<n);++S){if(!(S&(S-1))){dp[S]=0;continue;}int best=m;int first=S&-S;
   for(int A=(S-1)&S;A;A=(A-1)&S)if(A&first){int B=S^A;if(!B)continue;int red=0,blue=0;
    for(int u=0;u<n;++u)if(A>>u&1)for(int v=0;v<n;++v)if(B>>v&1){if(bits>>eid[u][v]&1)red++;else blue++;}
    best=min(best,dp[A]+dp[B]+min(red,blue));
   }dp[S]=best;
  }
  int ed=dp[(1<<n)-1];uint32_t x=0;for(int e=0;e<m;++e)x+=(1+((bits>>e)&1))*pow3[e];int d=dist[x];
  if(ed>maxEdit){maxEdit=ed;maxEditMask=bits;}
  if(d!=m+ed){unequal++;if(unequal<=5)cout<<"inequality bits "<<bits<<" distance "<<d<<" editing "<<ed<<"\n";}
  maxGap=max(maxGap,d-m-ed);joint[{ed,d-m}]++;cases++;
 }
 cout<<"two_colour_cases "<<cases<<" max_cograph_edit "<<maxEdit<<" witness_bits "<<maxEditMask<<" unequal_to_m_plus_edit "<<unequal<<" max_signed_gap "<<maxGap<<"\n";
 for(auto[k,v]:joint)cout<<"edit_overhead "<<k.first<<" "<<k.second<<" count "<<v<<"\n";
 if(argc>2){ofstream f(argv[2],ios::binary);f.write(reinterpret_cast<char*>(dist.data()),dist.size());}
}
