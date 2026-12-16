#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Sig=array<unsigned short,32>;
struct Shape { Mask rel,canonical; bool sp; };
struct Group {set<Mask> shapes[2]; size_t count[2]={}; Mask first[2]={};};
int main(){for(int n=1;n<=6;n++){
 vector<array<int,6>> perms; array<int,6> p{};for(int i=0;i<n;i++)p[i]=i;do{perms.push_back(p);}while(next_permutation(p.begin(),p.begin()+n));
 vector<pair<int,int>> pairs;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)pairs.push_back({i,j});
 set<Mask> seen;map<Sig,Group> classes;map<Mask,bool> shapes;size_t nat[2]={},lab[2]={};
 for(unsigned b=0;b<(1u<<pairs.size());b++){
  Mask r=0;vector<pair<int,int>> rel;
  for(size_t k=0;k<pairs.size();k++)if(b>>k&1){auto [i,j]=pairs[k];r|=1ull<<(i*n+j);rel.push_back(pairs[k]);}
  auto has=[&](int i,int j){return (r>>(i*n+j))&1;};
  bool valid=true;for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(has(i,j))for(int k=0;k<n;k++)if(has(j,k)&&!has(i,k))valid=false;
  if(!valid)continue;
  // Independent literal induced-N test using ordered quadruples.
  bool sp=true;for(auto q:perms){if(n<4)break;int a=q[0],b=q[1],c=q[2],d=q[3];if(!has(a,b)||!has(c,b)||!has(c,d))continue;
   int count=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)count+=has(q[i],q[j]);if(count==3){sp=false;break;}}
  ++nat[sp];
  vector<Mask> images;Mask canon=~Mask(0);
  for(auto q:perms){Mask t=0;for(auto [i,j]:rel)t|=1ull<<(q[i]*n+q[j]);images.push_back(t);canon=min(canon,t);}
  if(shapes.count(canon)){assert(shapes[canon]==sp);continue;}shapes[canon]=sp;
  vector<array<int,6>> exts;for(auto e:perms){array<int,6> inv{};for(int i=0;i<n;i++)inv[e[i]]=i;bool ok=true;for(auto [a,b]:rel)if(inv[a]>inv[b]){ok=false;break;}if(ok)exts.push_back(e);}
  for(size_t k=0;k<perms.size();k++){
   if(!seen.insert(images[k]).second)continue;lab[sp]++;auto q=perms[k];Sig s{};for(auto e:exts){unsigned mask=0;for(int j=0;j<n-1;j++)if(q[e[j]]>q[e[j+1]])mask|=1u<<j;++s[mask];}
   auto &g=classes[s];g.shapes[sp].insert(canon);g.count[sp]++;if(g.count[sp]==1)g.first[sp]=images[k];
  }
 }
 size_t mixed=0,pairsMixed=0;map<pair<Mask,Mask>,size_t> cross;
 for(auto &[sig,g]:classes)if(g.count[0]&&g.count[1]){mixed++;pairsMixed+=g.count[0]*g.count[1];for(auto a:g.shapes[0])for(auto b:g.shapes[1])++cross[{a,b}];if(n<=6){cout<<"MIXED "<<n<<" counts "<<g.count[0]<<" "<<g.count[1]<<" first "<<g.first[0]<<" "<<g.first[1]<<" sig";for(int i=0;i<(1<<(n-1));i++)cout<<" "<<sig[i];cout<<"\n";}}
 cout<<"ORDER "<<n<<" natural "<<nat[0]<<" "<<nat[1]<<" labelled "<<lab[0]<<" "<<lab[1]<<" shapes "<<shapes.size()<<" signatures "<<classes.size()<<" mixed "<<mixed<<" pairs "<<pairsMixed<<" shapePairs "<<cross.size()<<"\n";
 for(auto &[pair,c]:cross)cout<<"SHAPES "<<pair.first<<" "<<pair.second<<" "<<c<<"\n";
 if(n<6)assert(mixed==0);else assert(mixed>0);
 }}
