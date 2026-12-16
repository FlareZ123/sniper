// Exact weighted-slot alignment certificate generator. No external libraries.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <queue>
#include <stdexcept>
#include <vector>
using namespace std;
using U=uint64_t;
struct DSU{vector<int> p,sz;DSU(int n):p(n),sz(n,1){iota(p.begin(),p.end(),0);}int root(int x){while(p[x]!=x){p[x]=p[p[x]];x=p[x];}return x;}bool join(int x,int y){x=root(x);y=root(y);if(x==y)return false;if(sz[x]<sz[y])swap(x,y);p[y]=x;sz[x]+=sz[y];return true;}};
struct Edge{int l,r;U code;};
struct Group{int a,b,c;U offset;vector<Edge> alloc;};
struct Step{int v;U code;};
void genCounts(int left,int k,int pos,int code,const vector<int>&pow,vector<int>&out){if(pos==k-1){out.push_back(code);return;}for(int x=0;x<=left;x++)genCounts(left-x,k,pos+1,code+x*pow[pos],pow,out);}
void genSorted(int left,int k,int pos,int lo,int code,const vector<int>&pow,vector<int>&out){if(pos==k-1){if(left>=lo)out.push_back(code);return;}for(int x=lo;x*(k-pos)<=left;x++)genSorted(left-x,k,pos+1,x,code+x*pow[pos],pow,out);}
U mul(U a,U b){if(b&&a>numeric_limits<U>::max()/b)throw runtime_error("slot-code overflow");return a*b;}
void genAlloc(int left,int k,int pos,int code,int assigned,U digitcode,const vector<int>&pow,const vector<U>&pows,Group&g){
 if(pos==k-1){for(int j=assigned;j<g.c;j++)digitcode+=mul(pos,pows[j]);g.alloc.push_back({code*g.a,code*g.b,mul(digitcode,g.offset)});return;}
 U acc=digitcode;
 for(int x=0;x<=left;x++){
  genAlloc(left-x,k,pos+1,code+x*pow[pos],assigned+x,acc,pow,pows,g);
  if(x<left)acc+=mul(pos,pows[assigned+x]);
 }
}
struct Test{
 int k,N,W;vector<int>pow,reps;vector<Group>groups;DSU d;vector<vector<Step>> tree;U leaves=0;bool finished=false;
 Test(int K,const array<int,16>&mat):k(K),N(0),W(1),d(0){
  for(int j=0;j<16;j++)N+=(j/4+1)*mat[j];pow.resize(k);pow[0]=1;
  for(int i=1;i<k;i++){if((int64_t)pow[i-1]*(N+1)>100000000)throw runtime_error("content encoding too large");pow[i]=pow[i-1]*(N+1);}
  W=pow[k-1];d=DSU(2*W);tree.resize(2*W);genSorted(N,k,0,0,0,pow,reps);
  U off=1;
  for(int j=0;j<16;j++)if(mat[j]){Group g={j/4+1,j%4+1,mat[j],off,{}};vector<U>pows(g.c+1,1);for(int i=1;i<=g.c;i++)pows[i]=mul(pows[i-1],k);genAlloc(g.c,k,0,0,0,0,pow,pows,g);off=mul(off,pows[g.c]);groups.push_back(move(g));}
  sort(groups.begin(),groups.end(),[](auto&a,auto&b){return a.alloc.size()>b.alloc.size();});
 }
 bool all(){for(int x:reps)if(d.root(x)!=d.root(x+W))return false;return true;}
 void dfs(int i,int l,int r,U code){
  if(finished)return;
  if(i==(int)groups.size()){
   d.join(l,r+W);tree[l].push_back({r+W,code});tree[r+W].push_back({l,code});
   ++leaves;return;
  }
  for(auto e:groups[i].alloc){dfs(i+1,l+e.l,r+e.r,code+e.code);if(finished)return;}
 }
 void print(){
  dfs(0,0,0,0);if(!all()){cout<<"null\n"<<flush;return;}
  // Deduplicate literal endpoints, retain one witnessing slot code.
  for(auto &A:tree){sort(A.begin(),A.end(),[](auto &a,auto &b){return a.v<b.v||(a.v==b.v&&a.code<b.code);});A.erase(unique(A.begin(),A.end(),[](auto &a,auto &b){return a.v==b.v;}),A.end());}
  vector<int> par0(2*W),par1(2*W),seen0(2*W),seen1(2*W);vector<U> e0(2*W),e1(2*W);int id=0;
  cout<<"[";bool first=true;
  for(int x:reps){
   ++id;int goal=x+W;vector<int>q0{x},q1{goal};seen0[x]=seen1[goal]=id;par0[x]=x;par1[goal]=goal;int meet=-1;
   while(meet<0){
    bool side=q0.size()>q1.size();auto &q=side?q1:q0;auto &seen=side?seen1:seen0;auto &other=side?seen0:seen1;auto &par=side?par1:par0;auto &edge=side?e1:e0;
    if(q.empty())throw runtime_error("no path");vector<int>next;
    for(int u:q){for(auto e:tree[u]){if(seen[e.v]==id)continue;seen[e.v]=id;par[e.v]=u;edge[e.v]=e.code;if(other[e.v]==id){meet=e.v;break;}next.push_back(e.v);}if(meet>=0)break;}
    q=move(next);
   }
   vector<U>a,b;for(int u=meet;u!=x;u=par0[u])a.push_back(e0[u]);reverse(a.begin(),a.end());for(int u=meet;u!=goal;u=par1[u])a.push_back(e1[u]);
   if(!first)cout<<",";first=false;cout<<"[";for(size_t i=0;i<a.size();i++){if(i)cout<<",";cout<<a[i];}cout<<"]";
  }
  cout<<"]\n"<<flush;
 }
};
int main(int argc,char**argv){if(argc!=2)return 2;int k=stoi(argv[1]);array<int,16>M;while(cin>>M[0]){for(int j=1;j<16;j++)if(!(cin>>M[j]))return 2;Test t(k,M);t.print();}}
