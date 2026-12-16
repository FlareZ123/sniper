#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <queue>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Face=vector<int>;using Faces=vector<Face>;
struct Poly{int n;Faces F;};
vector<Poly> P[10];unordered_set<string> seen[10];
string canon(const Poly&p){int n=p.n;int next[9][9],prev[9][9],deg[9]={};for(auto&f:p.F){int z=f.size();for(int k=0;k<z;k++){int u=f[(k+z-1)%z],v=f[k],w=f[(k+1)%z];next[v][u]=w;prev[v][w]=u;deg[v]++;}}
 string best;bool has=false;for(auto&f:p.F)for(int k=0;k<(int)f.size();k++){
  int root=f[k],second=f[(k+1)%f.size()];for(int refl=0;refl<2;refl++){
   int label[9],verts[9],parent[9];fill(label,label+n,-1);int tail=1;label[root]=0;verts[0]=root;parent[root]=second;string code;code.reserve(40);
   for(int h=0;h<tail;h++){int v=verts[h],u=parent[v];code.push_back(char(deg[v]));for(int j=0;j<deg[v];j++){
     if(label[u]<0){label[u]=tail;verts[tail++]=u;parent[u]=v;}code.push_back(char(label[u]));u=refl?prev[v][u]:next[v][u];}}
   assert(tail==n);if(!has||code<best){has=true;best=code;}
  }}return best;
}
void add(Poly p){if(p.n>9)return;string c=canon(p);if(seen[p.n].insert(c).second)P[p.n].push_back(move(p));}
void subdiv(Faces&F,int u,int v,int w){int count=0;for(auto&f:F){int z=f.size();for(int k=0;k<z;k++){int a=f[k],b=f[(k+1)%z];if((a==u&&b==v)||(a==v&&b==u)){f.insert(f.begin()+k+1,w);count++;break;}}}assert(count==2);}
void split(Faces&F,int j,int u,int v){auto f=F[j];int n=f.size();int a=find(f.begin(),f.end(),u)-f.begin(),b=find(f.begin(),f.end(),v)-f.begin();assert(a<n&&b<n&&a!=b);if(a>b)swap(a,b);Face x(f.begin()+a,f.begin()+b+1),y(f.begin()+b,f.end());y.insert(y.end(),f.begin(),f.begin()+a+1);assert(x.size()>=3&&y.size()>=3);F[j]=move(x);F.push_back(move(y));}
int pc(int m){return __builtin_popcount((unsigned)m);}
bool rigid(const Poly&p){int n=p.n,adj[9]={};for(auto&f:p.F)for(int k=0;k<(int)f.size();k++){int a=f[k],b=f[(k+1)%f.size()];adj[a]|=1<<b;adj[b]|=1<<a;}
 vector<int>R;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(adj[a]>>b&1)R.push_back((1<<a)|(1<<b));
 bool changed=true;while(changed){changed=false;
  for(int&i:R){for(int v=0;v<n;v++)if(!(i>>v&1)&&pc(adj[v]&i)>=2){i|=1<<v;changed=true;}if(i==(1<<n)-1)return true;}
  sort(R.begin(),R.end());R.erase(unique(R.begin(),R.end()),R.end());
  for(int i=0;i<(int)R.size();i++)for(int j=i+1;j<(int)R.size();j++)if(pc(R[i]&R[j])>=2){int u=R[i]|R[j];if(u!=R[i]||u!=R[j]){R[i]=u;R.erase(R.begin()+j);j--;changed=true;}if(u==(1<<n)-1)return true;}
 }return false;
}
int main(){add({4,{{0,1,2},{0,3,1},{1,3,2},{2,3,0}}});for(int n=4;n<=9;n++){
 for(size_t t=0;t<P[n].size();t++){
  Poly p=P[n][t];int adj[9]={};for(auto&f:p.F)for(int k=0;k<(int)f.size();k++){int a=f[k],b=f[(k+1)%f.size()];adj[a]|=1<<b;adj[b]|=1<<a;}
  for(int j=0;j<(int)p.F.size();j++){auto f=p.F[j];int m=f.size();
   for(int a=0;a<m;a++)for(int b=a+1;b<m;b++)if(!(adj[f[a]]>>f[b]&1)){Poly q=p;split(q.F,j,f[a],f[b]);add(move(q));}
   if(n<9)for(int a=0;a<m;a++)for(int b=0;b<m;b++)if(b!=a&&b!=(a+1)%m){Poly q=p;q.n++;subdiv(q.F,f[a],f[(a+1)%m],n);split(q.F,j,n,f[b]);add(move(q));}
   if(n<8)for(int a=0;a<m;a++)for(int b=a+1;b<m;b++){Poly q=p;q.n+=2;subdiv(q.F,f[a],f[(a+1)%m],n);subdiv(q.F,f[b],f[(b+1)%m],n+1);split(q.F,j,n,n+1);add(move(q));}
  }
 }
 int k=0;for(auto&p:P[n])if(!rigid(p))k++;cout<<n<<" total "<<P[n].size()<<" retained "<<k<<"\n"<<flush;
 }
 ofstream out("planar112.dat");assert(out);for(int n=6;n<=9;n++)for(auto&p:P[n])if(!rigid(p)){out<<n<<" "<<p.F.size()<<"\n";for(auto&f:p.F){out<<f.size();for(int x:f)out<<" "<<x;out<<"\n";}}
}
