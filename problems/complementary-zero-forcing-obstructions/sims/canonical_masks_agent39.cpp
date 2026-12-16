#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <array>
#include <unordered_set>
#include <limits>
using namespace std;
using U=uint64_t;
struct Canon{
 int n,ei[12][12]{},adj[12]{},p[12]{};
 vector<pair<int,int>> edges;
 vector<vector<int>> groups;
 U best;
 void go(int i,int k){
   if(i==(int)groups.size()){
      U m=0;
      for(int j=0;j<(int)edges.size();j++){
        auto [a,b]=edges[j];
        if(adj[p[a]]>>p[b]&1)m|=U(1)<<j;
      }
      best=min(best,m);return;
   }
   auto& g=groups[i];
   do{copy(g.begin(),g.end(),p+k);go(i+1,k+g.size());}while(next_permutation(g.begin(),g.end()));
 }
 U canon(U m){
   fill(adj,adj+12,0);
   for(int j=0;j<(int)edges.size();j++)if(m>>j&1){auto [a,b]=edges[j];adj[a]|=1<<b;adj[b]|=1<<a;}
   vector<int> deg[12];
   for(int a=0;a<n;a++)deg[__builtin_popcount((unsigned)adj[a])].push_back(a);
   groups.clear();for(int d=0;d<n;d++)if(!deg[d].empty())groups.push_back(deg[d]);
   best=numeric_limits<U>::max();go(0,0);return best;
 }
 Canon(int nn):n(nn){for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){ei[i][j]=ei[j][i]=edges.size();edges.push_back({i,j});}}
};
int main(int argc,char**argv){
 if(argc!=2)return 2;int n=atoi(argv[1]);if(n<1||n>11)return 2;Canon c(n);
 unordered_set<U> seen,classes;U m;int nn;
 while(cin>>nn>>m){if(n!=nn)return 2;if(seen.insert(m).second)classes.insert(c.canon(m));}
 vector<U> out(classes.begin(),classes.end());sort(out.begin(),out.end());
 for(U x:out)cout<<hex<<x<<"\n";
 cerr<<dec<<"distinct labels="<<seen.size()<<" classes="<<classes.size()<<"\n";
}
