// Independent exact simple-path replay for thin-grid five-color cutoff.
// Direct globally vertex-disjoint pair-state DFS, not the author's conflict solver.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
#include <functional>
using namespace std;
using U=uint64_t;
struct Solver {
 int W,V,cur=0,stamp=0,cs=0,ds=0;
 vector<vector<int>> adj; vector<int> color,seen,comp,dseen,dist;
 vector<U> am;
 long long proper=0, dfsCalls=0, middle=0;
 vector<long long> count;
 Solver(int w,int v):W(w),V(v),adj(v),color(v,-1),seen(v*v),comp(v*v),dseen(v*v),dist(v*v),am(v),count(v+1){assert(v<=64);for(int i=0;i<V;i++)for(int j=0;j<V;j++)if((abs(i-j)==1 && i/W==j/W)||abs(i-j)==W){adj[i].push_back(j);am[i]|=U(1)<<j;}}
 template<class F> void moves(int z,F f){int a=z/V,b=z%V;for(int x:adj[a])if(x<=cur)for(int y:adj[b])if(y<=cur&&x!=y&&color[x]==color[y])f(x*V+y);}
 U mask(int z){return (U(1)<<(z/V))|(U(1)<<(z%V));}
 bool dfs(int z,U used,int a,int b){
  ++dfsCalls;
  if(z/V==a)return true;
  array<int,16> t;int k=0;
  moves(z,[&](int w){if(dseen[w]==ds&&!(used&mask(w)))t[k++]=w;});
  sort(t.begin(),t.begin()+k,[&](int x,int y){return dist[x]<dist[y];});
  for(int j=0;j<k;j++)if(dfs(t[j],used|mask(t[j]),a,b))return true;
  return false;
 }
 bool middleTest(vector<int>const& C,int a,int b){
  ++middle; ++ds;vector<int> q;
  for(int z:C)if(z/V==a&&z%V!=a){dseen[z]=ds;dist[z]=0;q.push_back(z);}
  for(size_t i=0;i<q.size();i++)moves(q[i],[&](int w){if(dseen[w]!=ds&&comp[w]==cs&&w/V!=b&&w%V!=a){dseen[w]=ds;dist[w]=dist[q[i]]+1;q.push_back(w);}});
  vector<int> S;for(int z:C)if(z%V==b&&dseen[z]==ds)S.push_back(z);
  sort(S.begin(),S.end(),[&](int x,int y){return dist[x]<dist[y];});
  for(int z:S)if(dfs(z,mask(z),a,b))return true;
  return false;
 }
 bool bad(int v){cur=v;++stamp;
  for(int j=0;j<v;j++)if(color[j]==color[v]&&seen[v*V+j]!=stamp){
   ++cs;vector<int>C{v*V+j};seen[C[0]]=stamp;comp[C[0]]=cs;U A=0,B=0;
   for(size_t i=0;i<C.size();i++){
    int z=C[i];A|=U(1)<<(z/V);B|=U(1)<<(z%V);
    moves(z,[&](int w){if(seen[w]!=stamp){seen[w]=stamp;comp[w]=cs;C.push_back(w);}});
   }
   for(U q=A;q;q&=q-1){int a=__builtin_ctzll(q);for(U t=am[a]&B;t;t&=t-1){int b=__builtin_ctzll(t);if(middleTest(C,a,b))return true;}}
  }
  return false;
 }
 void enumerate(int v,int k){++count[v];if(v==V)return;
  for(int x=0;x<=min(k,4);x++){
   bool ok=true;for(int j:adj[v])if(j<v&&color[j]==x){ok=false;break;}if(!ok)continue;
   ++proper;color[v]=x;if(!bad(v))enumerate(v+1,max(k,x+1));
  }
 }
 bool witness(string const&s){for(int v=0;v<(int)s.size();v++){color[v]=s[v]-'0';for(int j:adj[v])if(j<v&&color[j]==color[v])return false;if(bad(v))return false;}return true;}
};
int main(int argc,char**argv){int which=argc>1?stoi(argv[1]):0;for(int W:{4,5,6})if(!which||which==W){int V=W==4?52:W==5?40:41;Solver x(W,V);x.enumerate(0,0);cout<<"width "<<W<<" tested "<<x.proper<<" middle "<<x.middle<<" dfs "<<x.dfsCalls<<" depths ";for(auto a:x.count)cout<<a<<",";cout<<endl;assert(x.count.back()==0);assert(x.proper==(W==4?523526:W==5?451954:1005574));if(W==4)assert(x.witness("010220301424034114043212402332420310412120340401"));if(W==5)assert(x.witness("01021203100424113402241433203110402"));if(W==6)assert(x.witness("010232203420040212121343314031101323"));}}
