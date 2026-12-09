#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
// Exact checker of all simple repetitive paths, for any finite three-row strip.
struct Check {
 int n; string s; vector<array<int,4>> adj; vector<int> deg,component,mark,used;
 int cc=0,stamp=0; U visits=0;
 explicit Check(string t):n(t.size()),s(move(t)),adj(n),deg(n),component(n*n),mark(n*n),used(n){
  for(int v=0;v<n;v++)for(int u:{v-3,v+3,v%3?v-1:-1,v%3<2?v+1:-1})if(u>=0&&u<n)adj[v][deg[v]++]=u;
 }
 template<class F> void next(int z,F f){int x=z/n,y=z%n;for(int i=0;i<deg[x];i++)for(int j=0;j<deg[y];j++){int u=adj[x][i],v=adj[y][j];if(u!=v&&s[u]==s[v])f(u*n+v,u,v);}}
 bool dfs(int z,int a){++visits;if(z/n==a)return true;bool bad=false;next(z,[&](int w,int x,int y){if(!bad&&mark[w]==stamp&&!used[x]&&!used[y]){used[x]=used[y]=1;bad=dfs(w,a);used[x]=used[y]=0;}});return bad;}
 bool checkComponent(int seed){++cc;vector<int> q{seed},L,R;vector<char> l(n),r(n);component[seed]=cc;
  for(size_t h=0;h<q.size();h++){int z=q[h],x=z/n,y=z%n;if(!l[x]){l[x]=1;L.push_back(x);}if(!r[y]){r[y]=1;R.push_back(y);}next(z,[&](int w,int,int){if(!component[w]){component[w]=cc;q.push_back(w);}});}
  for(int a:L)for(int j=0;j<deg[a];j++){int b=adj[a][j];if(!r[b])continue;++stamp;vector<int> f;
   for(int y:R)if(y!=b&&component[a*n+y]==cc){f.push_back(a*n+y);mark[a*n+y]=stamp;}
   for(size_t h=0;h<f.size();h++)next(f[h],[&](int w,int x,int y){if(mark[w]!=stamp&&x!=a&&x!=b&&y!=a){mark[w]=stamp;f.push_back(w);}});
   for(int x:L)if(x!=a&&mark[x*n+b]==stamp){used[x]=used[b]=1;bool bad=dfs(x*n+b,a);used[x]=used[b]=0;if(bad)return true;}
  }return false;
 }
 bool bad(int start=0){for(int x=start;x<n;x++)for(int j=0;j<deg[x];j++)if(s[x]==s[adj[x][j]])return true;
  for(int x=start;x<n;x++)for(int y=0;y<n;y++)if(x!=y&&s[x]==s[y]&&!component[x*n+y]&&checkComponent(x*n+y))return true;return false;
 }
};
// Each color pair has a two-bit orientation mask: 1 vertical, 2 horizontal.
struct Census {
 int K,target,mixed=0;array<int,25> mask{};vector<U> counts;U trials=0,rejected=0;
 explicit Census(int k,int t):K(k),target(t),counts(t+1){}
 void go(string&s,int used){int col=s.size()/3;++counts[col];if(col==target)return;int n=s.size();
  for(int a=0;a<min(5,used+1);a++)for(int b=0;b<min(5,max(used,a+1)+1);b++)if(b!=a)for(int c=0;c<min(5,max({used,a+1,b+1})+1);c++)if(c!=b){
   if(n&&(a==s[n-3]-'0'||b==s[n-2]-'0'||c==s[n-1]-'0'))continue;
   int key[5],old[5],k=0,oldmixed=mixed;
   auto add=[&](int x,int y,int t){if(x>y)swap(x,y);int z=5*x+y;if(!(mask[z]&t)){key[k]=z;old[k++]=mask[z];if(mask[z])++mixed;mask[z]|=t;}};
   add(a,b,1);add(b,c,1);if(n){add(a,s[n-3]-'0',2);add(b,s[n-2]-'0',2);add(c,s[n-1]-'0',2);}
   if(mixed<=K){s+=string{char('0'+a),char('0'+b),char('0'+c)};++trials;Check ck(s);if(!ck.bad(n))go(s,max({used,a+1,b+1,c+1}));s.resize(n);}else ++rejected;
   for(int i=k-1;i>=0;i--)mask[key[i]]=old[i];mixed=oldmixed;
  }
 }
};
int mixedCount(const string&s){array<int,25>mask{};auto add=[&](int i,int j,int t){int x=s[i]-'0',y=s[j]-'0';if(x>y)swap(x,y);mask[5*x+y]|=t;};for(int i=0;i<(int)s.size();i++){if(i%3<2)add(i,i+1,1);if(i+3<(int)s.size())add(i,i+3,2);}return count(mask.begin(),mask.end(),3);}
int main(int argc,char**argv){
 if(argc>1){string s;cin>>s;assert(s.size()%3==0);Check ck(s);bool b=ck.bad();cout<<"columns="<<s.size()/3<<" mixed="<<mixedCount(s)<<" bad="<<b<<" dfs="<<ck.visits<<" components="<<ck.cc<<"\n";return b;}
 const vector<vector<U>> expect={{1,2,6,42,28,39,26,31,0},{1,2,6,42,74,97,106,93,0},{1,2,14,66,142,211,222,167,14,0},{1,2,16,132,406,621,598,485,164,79,0}};
 const U trials[]={744,2290,10003,34697}, rejected[]={6613,15529,25540,71505};
 for(int k=0;k<4;k++){Census z(k,expect[k].size()-1);string s;z.go(s,0);assert(z.counts==expect[k]&&z.trials==trials[k]&&z.rejected==rejected[k]);cout<<"K="<<k<<" trials="<<z.trials<<" orientation-rejected="<<z.rejected<<" counts";for(U v:z.counts)cout<<" "<<v;cout<<"\n";}
 const vector<string> small={"010232014323014232010","010232014323414232404313","010232014123404232101323104"};
 for(size_t i=0;i<small.size();i++){Check ck(small[i]);assert(!ck.bad());assert(mixedCount(small[i])==(i?int(i+1):0));}
}
