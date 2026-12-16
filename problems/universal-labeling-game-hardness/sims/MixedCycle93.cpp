#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int MAX=12;
struct Bound{int p,a;};
vector<Bound> B;
int ids[MAX+1][4];
using Mask=uint64_t;
using Table=vector<Mask>;
struct Game{
 int n; vector<pair<int,int>> edges; vector<pair<int,int>> external; function<bool(const vector<int>&)> finish; unordered_map<uint64_t,bool> cache;
 uint64_t full;
 Game(int n,vector<pair<int,int>> e,vector<pair<int,int>> ext,function<bool(const vector<int>&)> f):n(n),edges(e),external(ext),finish(f),full((1ull<<e.size())-1){assert(n*4+(int)e.size()<=64);}
 bool play(vector<int>&s,uint64_t m){
  for(auto [u,p]:external)if(s[u]==p)return false;
  for(unsigned i=0;i<edges.size();i++)if(m>>i&1){auto [u,v]=edges[i];if(s[u]==s[v])return false;}
  if(m==full)return finish(s);
  uint64_t key=m;for(int x:s){assert(x>=0&&x<=15);key=(key<<4)|x;}
  auto it=cache.find(key);if(it!=cache.end())return it->second;
  bool ans=false;
  for(unsigned i=0;i<edges.size()&&!ans;i++)if(!(m>>i&1)){
   auto [u,v]=edges[i];uint64_t mm=m|1ull<<i;
   for(int t=3;t>=1;t--){
    s[u]+=t;bool left=play(s,mm);s[u]-=t;if(!left)continue;
    s[v]+=t;bool right=play(s,mm);s[v]-=t;if(right){ans=true;break;}
   }
  }
  cache.emplace(key,ans);return ans;
 }
 bool run(vector<int> s){return play(s,0);}
};
void petal(vector<pair<int,int>>&e,int x,int u,int v){e.push_back({x,u});e.push_back({x,v});e.push_back({u,v});}
bool goodPetal(int p,int a,int b){
 if(a>b)swap(a,b);
 const array<array<int,3>,8> bad={{{3,1,4},{3,2,5},{4,1,3},{4,1,6},{4,3,5},{5,2,3},{5,3,4},{6,1,4}}};
 return p>=0&&p<=12&&a>=0&&a<b&&b<=6&&p!=a&&p!=b&&find(bad.begin(),bad.end(),array<int,3>{p,a,b})==bad.end();
}
int id(int p,int a){assert(p>=0&&p<=MAX&&a>=0&&a<4&&p!=a);return ids[p][a];}
bool member(Mask W,int p,int a){return W>>id(p,a)&1;}
Mask transfer(Mask W){Mask V=0;for(unsigned i=0;i<B.size();i++){
 auto [p,a]=B[i];vector<pair<int,int>>e={{0,1}};petal(e,0,2,3);
 Game g(4,e,{{0,p}},[&](auto&s){return member(W,s[0],s[1])&&goodPetal(s[0],s[2],s[3]);});
 if(g.run({a,0,0,0}))V|=1ull<<i;
 }return V;}
Table base(){Table W;for(auto [q,b]:B){Mask m=0;for(unsigned i=0;i<B.size();i++){
 auto [p,a]=B[i];vector<pair<int,int>>e={{0,1}};petal(e,0,2,3);petal(e,1,4,5);
 Game g(6,e,{{0,p},{1,q}},[](auto&s){return goodPetal(s[0],s[2],s[3])&&goodPetal(s[1],s[4],s[5]);});
 if(g.run({a,b,0,0,0,0}))m|=1ull<<i;
 }W.push_back(m);}return W;}
Table advance(const Table&W){Table V;unordered_map<Mask,Mask> c;for(auto w:W){auto it=c.find(w);if(it==c.end())it=c.emplace(w,transfer(w)).first;V.push_back(it->second);}return V;}
long mass(const Table&W){long s=0;for(auto m:W)s+=__builtin_popcountll(m);return s;}
bool initial(const Table&W,int p,int a,bool rootPetal){vector<pair<int,int>>e={{0,1},{0,2}};int n=3;if(rootPetal){petal(e,0,3,4);n=5;}vector<pair<int,int>>ext;if(p>=0)ext.push_back({0,p});Game g(n,e,ext,[&](auto&s){return member(W[id(s[0],s[2])],s[0],s[1])&&(!rootPetal||goodPetal(s[0],s[3],s[4]));});vector<int>s(n);s[0]=a;return g.run(s);}
bool initial2(const Table&W,int p,int a,bool rootPetal){vector<pair<int,int>>e={{0,1},{0,2},{1,3}};petal(e,1,4,5);int n=6;if(rootPetal){petal(e,0,6,7);n=8;}vector<pair<int,int>>ext;if(p>=0)ext.push_back({0,p});Game g(n,e,ext,[&](auto&s){return member(W[id(s[0],s[2])],s[1],s[3])&&goodPetal(s[1],s[4],s[5])&&(!rootPetal||goodPetal(s[0],s[6],s[7]));});vector<int>s(n);s[0]=a;return g.run(s);}
bool lowWin(int a,int p,int q,int c,Mask allowed){
 vector<pair<int,int>> e,ext={{0,p}};if(q>=0)ext.push_back({0,q});
 if(c==1)e.push_back({0,1});if(c==2)petal(e,0,1,2);
 Game g(c+1,e,ext,[&](auto&s){return (allowed>>s[0]&1)&&(c!=2||goodPetal(s[0],s[1],s[2]));});
 vector<int>s(c+1);s[0]=a;return g.run(s);
}
bool pairOrder(int p,int a,int b,int c,int d){Mask m=0;for(int q=0;q<=12;q++)if(lowWin(b,p,q,d,8191))m|=1ull<<q;return lowWin(a,p,b,c,m);}
void lowClosure(){int count=0;for(auto[p,a]:B)for(int c=0;c<=2;c++)assert(lowWin(a,p,-1,c,8191));
 for(int p=0;p<=12;p++)for(int a=0;a<=6;a++)for(int b=a+1;b<=6;b++)if(goodPetal(p,a,b)){
 count++;for(int c=0;c<=2;c++)for(int d=0;d<=2;d++)assert(pairOrder(p,a,b,c,d)||pairOrder(p,b,a,d,c));}
 assert(count==223);cout<<"low closure: 48 bridge states, "<<count<<" triangle states PASS"<<endl;}
int main(){for(int p=0;p<=MAX;p++)for(int a=0;a<4;a++)if(p!=a){ids[p][a]=B.size();B.push_back({p,a});}assert(B.size()==48);lowClosure();vector<Table>seq;seq.push_back(base());cout<<"W0 mass="<<mass(seq[0])<<endl;int first=-1,last=-1;for(int j=1;j<=20;j++){seq.push_back(advance(seq.back()));cout<<"W"<<j<<" mass="<<mass(seq[j])<<endl;for(int i=0;i<j;i++)if(seq[i]==seq[j]){first=i;last=j;break;}if(first>=0)break;}cout<<"cycle first="<<first<<" last="<<last<<endl;assert(first==2&&last==4);
 for(int j=1;j<(int)seq.size();j++){
  int fail=0,extra=0;for(auto [p,a]:B){if(initial(seq[j],p,a,false))continue;if(initial2(seq[j-1],p,a,false))extra++;else{cout<<"FAIL bridge j="<<j<<" p,a="<<p<<","<<a<<endl;fail++;}}
  bool root=initial(seq[j],-1,0,true),root2=root||initial2(seq[j-1],-1,0,true);
  cout<<"j="<<j<<" fails="<<fail<<" extra="<<extra<<" root="<<root<<","<<root2<<endl;assert(fail==0&&root2);
 }
}
