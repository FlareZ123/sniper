#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using V=vector<int>;
struct System {V c; V best;};
void triples(int available,V &cs,set<V>&out){
 if(popcount((unsigned)available)<3){V z=cs;sort(z.begin(),z.end());out.insert(z);return;}
 for(int s=available;s;s=(s-1)&available)if(popcount((unsigned)s)==3){cs.push_back(s);triples(available^s,cs,out);cs.pop_back();}
}
void graphs(int m,int j,int pos,const V&edges,V&chosen,V&deg,set<V>&out){
 if(!j){int a=0;for(int i=0;i<m;i++)if(!deg[i])a|=1<<i;triples(a,chosen,out);return;}
 for(int t=pos;t+j<=(int)edges.size();t++){
  int x=countr_zero((unsigned)edges[t]),y=countr_zero((unsigned)(edges[t]^(1<<x)));
  if(deg[x]>=2||deg[y]>=2)continue;
  deg[x]++;deg[y]++;chosen.push_back(edges[t]);graphs(m,j-1,t+1,edges,chosen,deg,out);chosen.pop_back();deg[x]--;deg[y]--;
 }
}
vector<System> systems(int m,int j){
 V edges,chosen,deg(m);for(int i=0;i<m;i++)for(int k=i+1;k<m;k++)edges.push_back((1<<i)|(1<<k));set<V> all;graphs(m,j,0,edges,chosen,deg,all);
 vector<System> result;for(auto&c:all){V best(1<<m);for(int s=0;s<(1<<m);s++){bool ok=true;for(int t:c)if((s&t)==t){ok=false;break;}if(ok)best[s]=popcount((unsigned)s);else for(int t=s;t;t&=t-1)best[s]=max(best[s],best[s^(t&-t)]);}result.push_back({c,move(best)});}return result;
}
int main(){for(int n:{6,8,10,12}){uint64_t cases=0;for(int nx=(n==12?4:0);nx<=n/2;nx++){int ny=n-nx;array<vector<System>,5> X,Y;for(int j=0;j<=4;j++){X[j]=systems(nx,j);Y[j]=systems(ny,j);}for(int b=0;b<=nx;b++)for(int jx=(n==12?4:0);jx<=4;jx++)for(int jy=(n==12?4:0);jy<=(n==12?4:4-jx);jy++)for(auto&x:X[jx])for(auto&y:Y[jy]){cases++;int mx=0,allx=(1<<nx)-1,ally=(1<<ny)-1,paired=(1<<b)-1;for(int s=0;s<=paired;s++){mx=max(mx,x.best[allx^(paired^s)]+y.best[ally^s]);if(mx>=(n==12?5:n/2))break;}if(mx<(n==12?5:n/2)){cerr<<"FAIL n="<<n<<" nx="<<nx<<" b="<<b<<" j="<<jx<<","<<jy<<"\n";return 1;}}}cout<<n<<" "<<cases<<" PASS\n"<<flush;}}
