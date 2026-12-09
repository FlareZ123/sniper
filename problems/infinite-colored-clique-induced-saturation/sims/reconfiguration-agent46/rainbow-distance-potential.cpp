#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
struct Cut{uint8_t a,b;uint32_t edges;};
int main(int argc,char**argv){int n=argc>1?stoi(argv[1]):6,m=n*(n-1)/2;if(n<3||n>6||argc<3){cerr<<"require 3<=n<=6 and matching distance binary file\n";return 2;}int eid[7][7];vector<pair<int,int>>es;
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){eid[i][j]=eid[j][i]=es.size();es.push_back({i,j});}
 vector<uint32_t>p3(m+1,1);for(int e=1;e<=m;++e)p3[e]=3*p3[e-1];
 vector<uint8_t>dist(p3[m],255),pot(p3[m],255);ifstream f(argv[2],ios::binary);f.read((char*)dist.data(),dist.size());if(!f){cerr<<"bad input";return 1;}
 vector<Cut>cuts[64];
 for(int S=1;S<(1<<n);++S){int first=S&-S;for(int A=(S-1)&S;A;A=(A-1)&S)if(A&first){int B=S^A;if(!B)continue;uint32_t E=0;for(int i=0;i<n;++i)if(A>>i&1)for(int j=0;j<n;++j)if(B>>j&1)E|=1u<<eid[i][j];cuts[S].push_back({uint8_t(A),uint8_t(B),E});}}
 uint64_t count=0;
 for(uint32_t x=0;x<p3[m];++x)if(dist[x]!=255){uint32_t y=x,R=0,B=0;for(int e=0;e<m;++e){int c=y%3;y/=3;if(c==1)R|=1u<<e;if(c==2)B|=1u<<e;}int dp[64]={0};for(int S=1;S<(1<<n);++S)if(S&(S-1)){dp[S]=m;for(Cut c:cuts[S])dp[S]=min(dp[S],dp[c.a]+dp[c.b]+min(__builtin_popcount(c.edges&R),__builtin_popcount(c.edges&B)));}pot[x]=dp[(1<<n)-1];count++;}
 uint64_t erasures=0,bad=0,monotoneTight=0;int maxdiff=-1;uint32_t maxWitness=0;
 for(uint32_t x=0;x<p3[m];++x)if(dist[x]!=255){uint32_t y=x;int cols[15],zero=0;for(int e=0;e<m;++e){cols[e]=y%3;y/=3;zero+=cols[e]==0;}
  if(dist[x]==m-zero+pot[x])monotoneTight++;
  if(dist[x]-(m-zero+pot[x])>maxdiff){maxdiff=dist[x]-(m-zero+pot[x]);maxWitness=x;}
  for(int e=0;e<m;++e)if(cols[e]){auto[u,v]=es[e];int other=3-cols[e];bool ok=true;for(int w=0;w<n;++w)if(w!=u&&w!=v)if((cols[eid[u][w]]==other)!=(cols[eid[v][w]]==other)){ok=false;break;}
   if(ok){uint32_t z=x-cols[e]*p3[e];erasures++;if(pot[z]!=pot[x]){bad++;if(bad<=20){cout<<"COUNTEREXAMPLE state "<<x<<" erased "<<e<<" color "<<cols[e]<<" old_potential "<<int(pot[x])<<" new_potential "<<int(pot[z])<<" next "<<z<<"\n";}}}
  }
 }
 cout<<"states "<<count<<" legal_erasures "<<erasures<<" erasure_changes "<<bad<<" distance_equals_nonzero_plus_potential "<<monotoneTight<<" maximum_distance_surplus "<<maxdiff<<" witness "<<maxWitness<<"\n";
}
