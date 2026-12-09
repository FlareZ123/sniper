// Exhaustive rooted Hamilton-path block minima (fixed labeled G, variable H).
// G uses the vertex order 0,1,...,n-1; ports 0,n-1.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
using Graph=vector<Mask>;
struct Search{
 int n,best;Graph h,g;vector<pair<int,int>> opt;vector<vector<int>> rem;vector<pair<int,Mask>> cand;uint64_t nodes=0,feasible=0,minimal=0,pruned=0;vector<int>d;
 Search(int n):n(n),best(n),h(n),g(n),d(n){
  for(int i=0;i+1<n;++i){g[i]|=1u<<(i+1);g[i+1]|=1u<<i;}
  h=g;for(int i=0;i<n;++i)d[i]=pc(h[i]);
  for(int i=0;i<n;++i)for(int j=i+2;j<n;++j)opt.push_back({i,j});
  rem.assign(opt.size()+1,vector<int>(n));for(int i=opt.size()-1;i>=0;--i){rem[i]=rem[i+1];++rem[i][opt[i].first];++rem[i][opt[i].second];}
  for(Mask t=0;t<(1u<<(n-2));++t){Mask s=1u|(1u<<(n-1))|(t<<1);Mask b=((s<<1)|(s>>1))&((1u<<n)-1)&~s;cand.push_back({pc(b),s});}
  sort(cand.rbegin(),cand.rend());
 }
 int req(int u){return 4-(u==0||u==n-1);}
 bool conn(Mask s){Mask c=s&-s,t=c;while(t){int i=__builtin_ctz(t);t&=t-1;Mask a=h[i]&s&~c;c|=a;t|=a;}return c==s;}
 bool admissible(){for(int i=0;i<n;++i)if(d[i]<req(i))return false;return true;}
 bool isminimal(){for(auto [i,j]:opt)if((h[i]>>j&1)&&d[i]>req(i)&&d[j]>req(j))return false;return true;}
 void evaluate(){++feasible;if(!isminimal())return;++minimal;for(auto [b,s]:cand){if(b>=best&&conn(s))return; if(b<best&&conn(s)){best=b;cout<<"n="<<n<<" new minimum="<<best<<" optional=";for(auto [i,j]:opt)if(h[i]>>j&1)cout<<i<<"-"<<j<<",";cout<<endl;return;}}abort();}
 void dfs(int i){++nodes;for(int v=0;v<n;++v)if(d[v]+rem[i][v]<req(v)){++pruned;return;}if(i==(int)opt.size()){assert(admissible());evaluate();return;}auto [u,v]=opt[i];dfs(i+1); // skip this optional edge
 // If both endpoints already meet their lower degrees, adding their edge
 // cannot lead to an inclusion-minimal completion.
 if(d[u]>=req(u)&&d[v]>=req(v))return;
 ++d[u];++d[v];h[u]|=1u<<v;h[v]|=1u<<u;dfs(i+1);--d[u];--d[v];h[u]&=~(1u<<v);h[v]&=~(1u<<u);
 }
};
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):9;for(int n=5;n<=maxn;++n){Search s(n);s.dfs(0);cout<<"DONE n="<<n<<" min="<<s.best<<" nodes="<<s.nodes<<" feasible="<<s.feasible<<" minimal="<<s.minimal<<" pruned="<<s.pruned<<endl;}}
