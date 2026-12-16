#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=bitset<128>;
const int SHIFT=1<<24, unit[6]={0,0,1<<18,1<<12,1<<6,1};
struct Prof{int p,d;};
struct Component{int base=0,children=0,color=0;bool open=false;};
struct Pattern{int swap;vector<Component> comps;};
struct Transition{int swap,key;bool operator<(const Transition&b)const{return swap<b.swap||(swap==b.swap&&key<b.key);}bool operator==(const Transition&b)const{return swap==b.swap&&key==b.key;}};
struct DSU{array<int,14> parent;DSU(){iota(parent.begin(),parent.end(),0);}int root(int x){while(x!=parent[x])x=parent[x];return x;}bool join(int x,int y){x=root(x);y=root(y);if(x==y)return false;parent[x]=y;return true;}};
vector<Prof> F[16];Mask fm[16];int residue[16];unordered_map<int,int> id;
int n,k,blockId,chosen[8];bool reflection;vector<pair<int,int>> edges;vector<Pattern> patterns;vector<vector<Transition>> cache;vector<char> ready;array<Prof,8> selected;Mask attained;vector<int> targets;uint64_t total,failed;int first=-1;
void buildPatterns(){
 patterns.clear();int m=edges.size();
 for(int color=0;color<(1<<m);++color){
  int sw=color>>(m-k);bool good=true;Pattern pat{sw,{}};
  for(int c=0;c<2&&good;++c){
   DSU uf;array<int,14> deg{};array<bool,14> include{};for(int u=0;u<n;++u)include[u]=true;
   for(int j=0;j<k;++j)include[n+j]=((sw>>j)&1)==c;
   for(int j=0;j<m;++j)if(((color>>j)&1)==c){auto [u,v]=edges[j];++deg[u];++deg[v];if(!uf.join(u,v)){good=false;break;}}
   if(!good)break;
   for(int u=0;u<n+k;++u)if(include[u]){if(u==0&&c==0){if(deg[u]>1)good=false;}else if(deg[u]<1||deg[u]>2)good=false;}
   if(!good)break;
   array<Component,14> parts{};for(int u=0;u<n+k;++u)if(include[u]){int t=uf.root(u);auto &z=parts[t];z.color=c;if(u<n)++z.base;else z.children|=1<<(u-n);if(u==0&&c==0)z.open=true;}
   for(auto z:parts)if(z.base||z.children){assert(z.base);pat.comps.push_back(z);}
  }
  if(good)patterns.push_back(pat);
 }
}
const vector<Transition>& transitions(int index){
 auto &v=cache[index];if(ready[index])return v;ready[index]=1;
 for(const auto &pat:patterns){int key=0,open=0;bool ok=true;
  for(auto z:pat.comps){int s=z.base;for(int j=0;j<k;++j)if(z.children>>j&1)s+=selected[j].p;if(s>5||(!z.open&&s<2)){ok=false;break;}if(z.open){assert(!open);open=s;key+=s*SHIFT;}else key+=(z.color?-1:1)*unit[s];}
  if(ok){assert(open>=1&&open<=5);v.push_back({pat.swap,key});}
 }
 sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());return v;
}
bool complete(){for(int f:targets)if((attained&fm[f])==fm[f])return true;return false;}
bool selectProfiles(int j,int index){
 if(j<k){for(auto p:F[chosen[j]]){selected[j]=p;if(selectProfiles(j+1,index*5+p.p-1))return true;}return false;}
 for(auto t:transitions(index)){int key=t.key;for(int j=0;j<k;++j)key+=(t.swap>>j&1)?-selected[j].d:selected[j].d;auto it=id.find(key);if(it!=id.end())attained.set(it->second);}
 return complete();
}
void familyAssignments(int j,int r){
 if(j<k){for(int f=0;f<16;++f)if(j!=0||first<0||first==f){chosen[j]=f;familyAssignments(j+1,r+residue[f]);}return;}
 if(reflection){for(int i=0;i<k;++i){if(chosen[i]<chosen[k-1-i])break;if(chosen[i]>chosen[k-1-i])return;}}
 ++total;attained.reset();targets.clear();for(int f=0;f<16;++f)if(residue[f]==r%4&&(k||f==(n==5?0:1)))targets.push_back(f);
 if(!selectProfiles(0,0)){++failed;cerr<<"FAIL block "<<blockId<<" tuple ";for(int i=0;i<k;++i)cerr<<chosen[i]<<" ";cerr<<endl;}
}
int main(int argc,char**argv){if(argc>1)first=stoi(argv[1]);int m;cin>>m;assert(m==16);for(int i=0;i<m;++i){int len;cin>>residue[i]>>len;assert(residue[i]==1||residue[i]==3);while(len--){int p;cin>>p;assert(1<=p&&p<=5);int d=0;for(int j=2;j<=5;++j){int a;cin>>a;assert(abs(a)<=2);d+=a*unit[j];}F[i].push_back({p,d});int key=p*SHIFT+d;auto it=id.find(key);if(it==id.end()){int ix=id.size();assert(ix<128);it=id.emplace(key,ix).first;}fm[i].set(it->second);}}
 for(int i=0;i<16;++i){bool closed=false;for(auto a:F[i])for(auto b:F[residue[i]==1?1:0])if(a.p+b.p<=5&&a.d+b.d+unit[a.p+b.p]==0)closed=true;assert(closed);}
 int nb;cin>>nb;uint64_t all=0;while(nb--){int e;cin>>blockId>>n>>k>>e>>reflection;assert(n+k<=14&&k<=6);edges.clear();while(e--){int u,v;cin>>u>>v;edges.push_back({u,v});}for(int j=0;j<k;++j){int u;cin>>u;edges.push_back({u,n+j});}buildPatterns();int size=1;for(int j=0;j<k;++j)size*=5;cache.assign(size,{});ready.assign(size,0);total=failed=0;familyAssignments(0,n);cout<<blockId<<" patterns "<<patterns.size()<<" checks "<<total<<" failed "<<failed<<endl;if(failed)return 1;all+=total;}cout<<"ALL "<<all<<" PASS"<<endl;
}
