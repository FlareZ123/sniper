#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Profile=array<int,5>; // p, d2,...,d5
struct Mask {uint64_t l=0,h=0;void set(int i){if(i<64)l|=1ull<<i;else h|=1ull<<(i-64);}bool includes(Mask b)const{return (l&b.l)==b.l&&(h&b.h)==b.h;}};
struct PH {size_t operator()(Profile const&p)const{size_t x=0;for(int v:p)x=x*131+v;return x;}};
struct Part{int base=0,child=0;}; // child bitmask
struct Pattern {int sign;Part open;vector<Part> r,b;};
struct Trans{int sign;Profile p;};
int m,k,n,port,N;vector<int> rs,ports;vector<vector<Profile>> cs;vector<Mask> masks;unordered_map<Profile,int,PH> ids;vector<vector<Trans>> ts;vector<bool> ready;vector<Pattern> pat;vector<pair<int,int>> edges;
array<int,8> ii;array<Profile,8> pp;Mask found;vector<int> targets;

void patterns(){
 pat.clear();int e=edges.size();for(int w=0;w<(1<<e);++w){
  Pattern z{};z.sign=w>>(e-k);bool ok=true;
  for(int c=0;c<2&&ok;++c){
   vector<vector<int>> adj(N);vector<bool> seen(N,false);
   for(int j=0;j<e;++j)if(((w>>j)&1)==c){auto [u,v]=edges[j];adj[u].push_back(v);adj[v].push_back(u);}
   for(int j=0;j<k;++j)if(((z.sign>>j)&1)!=c)seen[n+j]=true;
   for(int v=0;v<N;++v)if(!seen[v]){int d=adj[v].size();if(v==port&&c==0){if(d>1)ok=false;}else if(d<1||d>2)ok=false;}
   if(!ok)break;
   for(int v=0;v<N;++v)if(!seen[v]){vector<int> todo{v};seen[v]=true;int degsum=0,count=0;bool open=false;Part part;
    while(!todo.empty()){int u=todo.back();todo.pop_back();++count;degsum+=adj[u].size();if(u<n)++part.base;else part.child|=1<<(u-n);if(u==port&&c==0)open=true;for(int a:adj[u])if(!seen[a]){seen[a]=true;todo.push_back(a);}}
    if(degsum!=2*(count-1)){ok=false;break;}
    if(open)z.open=part;else(c==0?z.r:z.b).push_back(part);
   }
  }
  if(ok)pat.push_back(z);
 }
}
int eval(Part a){int x=a.base;for(int j=0;j<k;++j)if(a.child&(1<<j))x+=pp[j][0];return x;}
vector<Trans> &trans(int ind){if(ready[ind])return ts[ind];ready[ind]=true;auto &out=ts[ind];for(auto const &z:pat){Profile p{};p[0]=eval(z.open);if(p[0]>5)continue;bool ok=true;for(auto const &a:z.r){int t=eval(a);if(t<2||t>5){ok=false;break;}++p[t-1];}if(!ok)continue;for(auto const &a:z.b){int t=eval(a);if(t<2||t>5){ok=false;break;}--p[t-1];}if(ok)out.push_back({z.sign,p});}sort(out.begin(),out.end(),[](auto &a,auto &b){return tie(a.sign,a.p)<tie(b.sign,b.p);});out.erase(unique(out.begin(),out.end(),[](auto&a,auto&b){return a.sign==b.sign&&a.p==b.p;}),out.end());return out;}
bool recurse(int l,int ind){
 if(l==k){
  for(auto t:trans(ind)){auto p=t.p;for(int j=0;j<k;++j)for(int h=1;h<5;++h)p[h]+=(t.sign&(1<<j)?-pp[j][h]:pp[j][h]);auto it=ids.find(p);if(it==ids.end())continue;found.set(it->second);}
  for(int i:targets)if(found.includes(masks[i]))return true;
  return false;
 }
 for(auto p:cs[ii[l]]){pp[l]=p;if(recurse(l+1,ind*5+p[0]-1))return true;}
 return false;
}
long long total=0,fail=0;int prefix=-1;bool reverseSym=false;
void check(int l,int r){
 if(l==k){
  if(reverseSym){for(int j=0;j<k;++j){if(ii[j]<ii[k-1-j])break;if(ii[j]>ii[k-1-j])return;}}
  ++total;found={};targets.clear();for(int j=0;j<m;++j)if(rs[j]==r%4&&(k>0||j==(n==5?0:1)))targets.push_back(j);
  sort(targets.begin(),targets.end(),[](int a,int b){return cs[a].size()<cs[b].size();});
  if(!recurse(0,0)){++fail;if(fail<=100){cout<<"FAIL";for(int j=0;j<k;++j)cout<<' '<<ii[j];cout<<endl;}}
  return;
 }
 for(int j=0;j<m;++j){if(l==0&&prefix>=0&&j!=prefix)continue;ii[l]=j;check(l+1,r+rs[j]);}
}
int main(int argc,char**argv){if(argc>1)prefix=stoi(argv[1]);cin>>m;rs.resize(m);cs.resize(m);masks.resize(m);for(int i=0;i<m;++i){int c;cin>>rs[i]>>c;for(int j=0;j<c;++j){Profile p;for(auto&x:p)cin>>x;assert(p[0]>=1&&p[0]<=5);cs[i].push_back(p);if(!ids.count(p)){int id=ids.size();assert(id<128);ids[p]=id;}masks[i].set(ids[p]);}}
 assert(rs[0]==1&&rs[1]==3);
 for(int i=0;i<m;++i){
  assert(rs[i]==1||rs[i]==3);
  bool close=false;
  for(auto a:cs[i])for(auto b:cs[rs[i]==1?1:0]){
   int p=a[0]+b[0];if(p>5)continue;bool ok=true;
   for(int h=1;h<5;++h)if(a[h]+b[h]+(h==p-1)!=0)ok=false;
   close|=ok;
  }
  assert(close);
 }
 int nb;cin>>nb;while(nb--){string name;int e;cin>>name>>n>>port>>k>>e>>reverseSym;N=n+k;edges.clear();while(e--){int u,v;cin>>u>>v;edges.emplace_back(u,v);}for(int i=0;i<k;++i){int v;cin>>v;edges.emplace_back(v,n+i);}patterns();int z=1;for(int j=0;j<k;++j)z*=5;ts.assign(z,{});ready.assign(z,false);total=fail=0;cout<<name<<" patterns "<<pat.size()<<endl;check(0,n);cout<<name<<" total "<<total<<" failed "<<fail<<endl;if(fail)return 1;}
}
