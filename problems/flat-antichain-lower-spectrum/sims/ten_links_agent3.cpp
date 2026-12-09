#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
int n,adj[10],col[10],perm[10];
vector<vector<int>>groups; U best;
int pc(U x){return __builtin_popcountll(x);}
int bit(int a,int b){if(a>b)swap(a,b);return b*(b-1)/2+a;}
// Enumerate orders in each equitable color class, modulo twin transpositions.
void order(int g,int at,int pos,int mask){
 if(g==(int)groups.size()){
  U v=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(adj[perm[i]]>>perm[j]&1)v|=1ull<<bit(i,j);
  best=min(best,v);return;
 }
 auto &a=groups[g];
 if(pos==(int)a.size()){order(g+1,at+pos,0,0);return;}
 int prior=0;
 for(int i=0;i<(int)a.size();++i)if(!(mask>>i&1)){
  int v=a[i];bool skip=false;
  for(int j=0;j<i;++j)if(prior>>j&1){int w=a[j];if((adj[v]&~(1<<w))==(adj[w]&~(1<<v))){skip=true;break;}}
  if(skip)continue;
  prior|=1<<i;perm[at+pos]=v;order(g,at,pos+1,mask|1<<i);
 }
}
U canon(U x,int nn){
 n=nn;fill(adj,adj+n,0);
 for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(x>>bit(i,j)&1){adj[i]|=1<<j;adj[j]|=1<<i;}
 for(int i=0;i<n;++i)col[i]=pc(adj[i]);
 while(true){
  vector<pair<array<int,11>,int>> sig;
  for(int i=0;i<n;++i){array<int,11>s{};s[0]=col[i];for(int j=0;j<n;++j)if(adj[i]>>j&1)++s[1+col[j]];sig.push_back({s,i});}
  sort(sig.begin(),sig.end());int k=0,newc[10];
  for(int i=0;i<n;++i){if(i&&sig[i].first!=sig[i-1].first)++k;newc[sig[i].second]=k;}
  bool done=equal(newc,newc+n,col);copy(newc,newc+n,col);if(done)break;
 }
 groups.assign(1+*max_element(col,col+n),{});
 for(int i=0;i<n;++i)groups[col[i]].push_back(i);
 best=~0ull;order(0,0,0,0);return best;
}
int main(){
 vector<U>g{0};
 for(int nn=2;nn<=9;++nn){
  unordered_set<U> next;
  for(U x:g)for(U s=0;s<(1ull<<(nn-1));++s)if(pc(x)+pc(s)<=11)next.insert(canon(x|(s<<((nn-1)*(nn-2)/2)),nn));
  g.assign(next.begin(),next.end());cerr<<nn<<" "<<g.size()<<"\n";
 }
 sort(g.begin(),g.end());for(U x:g)cout<<x<<"\n";
}
