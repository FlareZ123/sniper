#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using BS=bitset<256>;
struct Edge{int i,j;vector<pair<int,int>> op;};
vector<int> cuts;array<int,1024> idx;array<vector<int>,10> neigh[256];
int b[10][10],deg[10];vector<Edge> edges;int part,baseB,budget,caseS,caseA;
uint64_t leaves=0,spectral=0,tpositive=0,bpositive=0,capacity=0,cliques=0;
int rep(int c){return __builtin_popcount((unsigned)c)>5?c^1023:c;}
int first(BS const&p){for(int i=0;i<256;i++)if(p[i])return i;return -1;}
bool clique(vector<BS>const&adj,BS P,int k){
 if(k<=0)return true;if((int)P.count()<k)return false;
 vector<int> order,col;BS todo=P;int c=0;
 while(todo.any()){++c;BS avail=todo;while(avail.any()){int v=first(avail);order.push_back(v);col.push_back(c);todo.reset(v);avail.reset(v);avail&=~adj[v];}}
 for(int j=(int)order.size()-1;j>=0;j--){if(col[j]<k)return false;int v=order[j];if(clique(adj,P&adj[v],k-1))return true;P.reset(v);}return false;
}
void check(int B,int U){
 ++leaves; if((U%8+8)%8!=6)return;
 int rem=172-B; bool ce=false;for(int e=0;6*e<=rem;e+=2)if((rem-6*e)%8==0){ce=true;break;}if(!ce)return;
 ++spectral;
 array<int,256> t{};
 for(int z=0;z<256;z++){
  int C=cuts[z],W=0;for(int i=0;i<10;i++)if(C>>i&1){W+=deg[i];for(int j=i+1;j<10;j++)if(C>>j&1)W-=2*b[i][j];}
  int a=18-U+2*W;if(a<4||a%8!=4)return;t[z]=a/4;
 }
 ++tpositive;
 // A={0,1}; dummy is outside A. All dummy choices are retained.
 for(int d=2;d<10;d++){
  array<int,256> r{},v{};for(int x:neigh[idx[0]][d])r[x]++;for(int x:neigh[idx[3]][d])r[x]--;for(int&x:r)if(x<0)x+=3;
  int n1=count(r.begin(),r.end(),1),n2=count(r.begin(),r.end(),2);assert(n1==7&&n2==7);
  bool ok=true;for(int x=0;x<256;x++){int s=t[x]-2*r[x];for(int y:neigh[x][d])s-=r[y];if(s<0||s%3){ok=false;break;}v[x]=s/3;}if(!ok)continue;
  ++bpositive;vector<int> cand;for(int x=0;x<256;x++)if(r[x]==0&&v[x]>=2&&all_of(neigh[x][d].begin(),neigh[x][d].end(),[&](int y){return v[y]>=1;}))cand.push_back(x);
  if(cand.size()<21)continue;++capacity;
  vector<BS> adj(cand.size());for(int i=0;i<(int)cand.size();i++)for(int j=i+1;j<(int)cand.size();j++){
   int x=cand[i],y=cand[j];auto const&nx=neigh[x][d];auto const&ny=neigh[y][d];
   if(find(nx.begin(),nx.end(),y)!=nx.end()&&(v[x]<3||v[y]<3))continue;
   bool bad=false;for(int z:nx)if(v[z]<2&&find(ny.begin(),ny.end(),z)!=ny.end()){bad=true;break;}if(bad)continue;
   adj[i].set(j);adj[j].set(i);
  }
  BS all;for(int i=0;i<(int)cand.size();i++)all.set(i);if(!clique(adj,all,21))continue;
  ++cliques;cout<<"SURVIVOR "<<caseS<<' '<<caseA<<' '<<B<<' '<<d<<' '<<cand.size()<<" b";for(int i=0;i<10;i++)for(int j=i+1;j<10;j++)cout<<' '<<b[i][j];cout<<'\n';
 }
}
void dfs(int pos,int cost,int U,int D0){
 if(pos==45){if((deg[9]%4+4)%4!=((D0+2*((part&1)^((part>>9)&1)))%4))return;check(baseB+cost,U);return;}
 auto const&e=edges[pos];for(auto [v,c]:e.op){if(cost+c>budget)continue;b[e.i][e.j]=b[e.j][e.i]=v;deg[e.i]+=v;deg[e.j]+=v;int D=D0;bool ok=true;
  if(e.j==9){int d=(deg[e.i]%4+4)%4;assert(d%2==0);if(e.i==0)D=d;else if(d!=(D0+2*((part&1)^((part>>e.i)&1)))%4)ok=false;}
  if(ok)dfs(pos+1,cost+c,U+v,D);deg[e.i]-=v;deg[e.j]-=v;
 }
}
void run(int s,int a){
 caseS=s;caseA=a;part=0;for(int i=0;i<a;i++)part|=1<<i;for(int i=2;i<2+s-a;i++)part|=1<<i;
 edges.clear();baseB=0;for(int i=0;i<10;i++)for(int j=i+1;j<10;j++){
  int crossA=(i<2)!=(j<2),crossP=((part>>i)^(part>>j))&1;vector<int> vs;int mn=10000;
  for(int v=-13;v<=13;v++)if((v%2+2)%2==crossP&&(v%3+3)%3==(crossA?2:0)){vs.push_back(v);mn=min(mn,v*v);}
  baseB+=mn;Edge e{i,j,{}};for(int v:vs)e.op.push_back({v,v*v-mn});sort(e.op.begin(),e.op.end(),[](auto x,auto y){return x.second<y.second;});edges.push_back(e);
 }
 budget=172-baseB;if(budget<0){cerr<<"SKIP "<<s<<' '<<a<<' '<<baseB<<'\n';return;}
 leaves=spectral=tpositive=bpositive=capacity=cliques=0;dfs(0,0,0,0);
 cerr<<"CASE "<<s<<' '<<a<<" base "<<baseB<<" leaves "<<leaves<<" spectral "<<spectral<<" tpositive "<<tpositive<<" bpositive "<<bpositive<<" capacity "<<capacity<<" cliques "<<cliques<<'\n';
}
int main(int argc,char**argv){
 idx.fill(-1);for(int c=0;c<1024;c++)if(__builtin_popcount((unsigned)c)%2==0&&__builtin_popcount((unsigned)c)<5){idx[c]=cuts.size();cuts.push_back(c);}assert(cuts.size()==256);
 for(int x=0;x<256;x++)for(int d=0;d<10;d++)for(int j=0;j<10;j++)if(j!=d){int z=idx[rep(cuts[x]^(1<<d)^(1<<j))];assert(z>=0);neigh[x][d].push_back(z);}
 if(argc==3){run(atoi(argv[1]),atoi(argv[2]));return 0;}
 for(int s:{0,2,4})for(int a=0;a<=min(s,2);a++)run(s,a);
}
