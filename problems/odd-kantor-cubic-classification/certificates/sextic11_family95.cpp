#include <array>
#include <cassert>
#include <vector>
#include <iostream>
#include <map>
using namespace std;
using A=array<int,11>;
struct Opt{int e,g;};
vector<Opt> opts[11];
int pw[11][11];
int mod(int x){x%=11;return x<0?x+11:x;}
map<array<int,3>,long long> counts;
map<array<int,3>,array<int,11>> examples;
long long total=0;
A d;int dc[4];
void visit(int x,A& e,A& g){
 if(x==11){
  for(int j=0;j<=5;j++){int s=0;for(int t=0;t<11;t++)s+=e[t]*pw[t][j];if(s%11)return;}
  for(int j=0;j<=4;j++){int s=0;for(int t=0;t<11;t++)s+=g[t]*pw[t][j];if(s%11)return;}
  int ec=0,gc=0;for(int t=0;t<11;t++){ec-=e[t]*pw[t][6];gc-=g[t]*pw[t][5];}
  array<int,3> key={dc[3],mod(ec),mod(gc)};
  for(int t=1;t<11;t++){assert(d[t]==d[0]&&e[t]==e[0]&&g[t]==g[0]);}
  counts[key]++;total++;
  return;
 }
 for(auto o:opts[d[x]]){e[x]=o.e;g[x]=o.g;visit(x+1,e,g);}
}
int main(){for(int x=0;x<11;x++){pw[x][0]=1;for(int k=1;k<11;k++)pw[x][k]=pw[x][k-1]*x%11;}
 int npp=0;
 for(int a=0;a<11;a++)for(int b=0;b<11;b++)for(int c=0;c<11;c++)for(int g=0;g<11;g++){
  int seen=0;for(int t=0;t<11;t++)seen|=1<<mod(pw[t][6]+a*pw[t][4]+b*pw[t][3]+c*pw[t][2]+g*t);
  if(seen==2047){assert(a==0);opts[b].push_back({c,g});npp++;}
 }
 assert(npp==24);
 A e,g;
 for(int k=0;k<14641;k++){int z=k;for(int j=0;j<4;j++){dc[j]=z%11;z/=11;}for(int x=0;x<11;x++){d[x]=0;for(int j=0;j<4;j++)d[x]+=dc[j]*pw[x][j];d[x]%=11;}visit(0,e,g);}
 assert(total==24 && counts.size()==1);
 cout<<"total "<<total<<" top triples "<<counts.size()<<"\n";
 for(auto [k,v]:counts)cout<<k[0]<<" "<<k[1]<<" "<<k[2]<<": "<<v<<"\n";
}
