// Exact signed (3,2) census on canonical cubic graph files.
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
constexpr int MAXN=20;
vector<int> pal;
unsigned short support[2][4096];
int neg(int m){return ((m&21)<<1)|((m&42)>>1);}
void init(){
 for(int a=0;a<6;a++)for(int b=a+1;b<6;b++)if(a/2!=b/2)pal.push_back((1<<a)|(1<<b));
 assert(pal.size()==12);
 for(int s=0;s<2;s++)for(int mask=0;mask<4096;mask++){
  int out=0;for(int i=0;i<12;i++)if(mask>>i&1)for(int j=0;j<12;j++)
   if(!(pal[i]&(s?pal[j]:neg(pal[j]))))out|=1<<j;
  support[s][mask]=out;
 }
}
struct CSP{
 int n; vector<pair<int,int>> edges; vector<int> sign;
 vector<pair<int,int>> adj[MAXN]; long long nodes=0;
 array<unsigned short,MAXN> sol{};
 CSP(string const&g,int nn):n(nn){
  assert(n<=MAXN&&g.size()==n*(n+1)/2);int k=0;
  for(int i=0;i<n;i++)for(int j=0;j<=i;j++){
   char c=g[k++];assert(c=='0'||(i!=j&&c=='1'));
   if(c=='1')edges.emplace_back(j,i);
  }
  for(int i=0;i<(int)edges.size();i++)for(int j=i+1;j<(int)edges.size();j++)if(edges[j]<edges[i])swap(edges[i],edges[j]);
  sign.resize(edges.size());
  for(int i=0;i<(int)edges.size();i++){auto[u,v]=edges[i];adj[u].push_back({v,i});adj[v].push_back({u,i});}
  for(int i=0;i<n;i++)assert(adj[i].size()==3);
 }
 bool connected(int skip=-1){
  uint32_t seen=1,front=1;while(front){int v=__builtin_ctz(front);front&=front-1;
   for(auto[u,i]:adj[v])if(i!=skip&&!(seen>>u&1)){seen|=1U<<u;front|=1U<<u;}}
  return __builtin_popcount(seen)==n;
 }
 bool bridgeless(){for(int i=0;i<(int)edges.size();i++)if(!connected(i))return false;return true;}
 bool triangle(){for(int v=0;v<n;v++)for(auto[a,i]:adj[v])for(auto[b,j]:adj[v])if(a<b)for(auto[c,k]:adj[a])if(c==b)return true;return false;}
 vector<int> chords(){
  uint32_t seen=1,front=1;vector<bool>tr(edges.size());
  while(front){int v=__builtin_ctz(front);front&=front-1;
   for(auto[u,i]:adj[v])if(!(seen>>u&1)){seen|=1U<<u;front|=1U<<u;tr[i]=true;}}
  assert(__builtin_popcount(seen)==n);vector<int> c;
  for(int i=0;i<(int)edges.size();i++)if(!tr[i])c.push_back(i);return c;
 }
 bool search(array<unsigned short,MAXN>d,uint32_t q){
  nodes++;while(q){int v=__builtin_ctz(q);q&=q-1;
   for(auto[u,s]:adj[v]){auto z=(unsigned short)(d[u]&support[sign[s]][d[v]]);
    if(!z)return false;if(z!=d[u]){d[u]=z;q|=1U<<u;}}}
  int v=-1,sz=13;for(int i=0;i<n;i++){int z=__builtin_popcount(d[i]);if(z>1&&z<sz){v=i;sz=z;}}
  if(v<0){sol=d;return true;}
  int choices=d[v];while(choices){int p=choices&-choices;choices^=p;auto f=d;f[v]=p;if(search(f,1U<<v))return true;}return false;
 }
 bool solve(){
  array<unsigned short,MAXN>d{};for(int i=0;i<n;i++)d[i]=4095;
  d[0]=1;bool ans=search(d,1);
  if(ans){for(int i=0;i<n;i++)assert(__builtin_popcount(sol[i])==1);
   for(int i=0;i<(int)edges.size();i++){auto[a,b]=edges[i];int pa=pal[__builtin_ctz(sol[a])],pb=pal[__builtin_ctz(sol[b])];assert(!(pa&(sign[i]?pb:neg(pb))));}}
  return ans;
 }
};
int main(int argc,char**argv){
 assert(argc==4);init();int lo=stoi(argv[1]),hi=stoi(argv[2]);string prefix=argv[3];
 for(int n=lo;n<=hi;n+=2){
  ifstream f(prefix+to_string(n)+".txt");assert(f);set<string>seen;
  long long simple=0,br=0,sg=0,fail=0,nodes=0,tri_fail=0;string g;
  while(f>>g){assert(seen.insert(g).second);CSP c(g,n);assert(c.connected());simple++;
   if(!c.bridgeless())continue;br++;bool tri=c.triangle();auto ch=c.chords();assert(ch.size()==n/2+1);
   for(int mask=0;mask<(1<<(int)ch.size());mask++){
    for(int k=0;k<(int)ch.size();k++)c.sign[ch[k]]=mask>>k&1;
    sg++;c.nodes=0;bool ok=c.solve();nodes+=c.nodes;
    if(!ok){fail++;tri_fail+=tri;cout<<"FAIL "<<n<<" "<<g<<" signs ";for(int x:c.sign)cout<<x;cout<<"\n";}
   }
  }
  cout<<"n="<<n<<" simple="<<simple<<" bridgeless="<<br<<" signings="<<sg<<" failures="<<fail<<" trianglefail="<<tri_fail<<" nodes="<<nodes<<endl;
  if(n>=4&&n<=14&&prefix=="all"){
   const int counts[6][5]={{1,1,8,1,1},{2,2,32,0,0},{5,5,160,3,2},{19,18,1152,0,0},{85,81,10368,0,0},{509,480,122880,0,0}};
   auto p=counts[n/2-2];assert(simple==p[0]&&br==p[1]&&sg==p[2]&&fail==p[3]&&tri_fail==p[4]);
  }
 }
}
