#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <queue>
#include <unordered_map>
#include <vector>
using namespace std;
using V=vector<int>;
bool valid(const V&k,const V&y){int m=k.size();for(int i=0;i<m;i++)for(int j=1;j<m;j++)if(y[i]+k[j]+(i+j)/m<y[(i+j)%m])return false;return true;}
struct H{size_t operator()(const V&a) const {size_t h=0;for(int x:a)h=h*1000003+x+1;return h;}};
bool check(const V&k){int m=k.size();V y(m);vector<V> nodes;unordered_map<V,int,H> index;
auto rec=[&](auto&&self,int i)->void{if(i==m){assert(valid(k,y));index.emplace(y,nodes.size());nodes.push_back(y);return;}for(int a=0;a<=k[i];a++){y[i]=a;bool ok=true;for(int u=0;u<=i&&ok;u++)for(int j=1;j<m;j++){int r=(u+j)%m;if(r<=i&&y[u]+k[j]+(u+j)/m<y[r]){ok=false;break;}}if(ok)self(self,i+1);}};rec(rec,1);
int n=nodes.size();vector<vector<int>> E(n);
for(int id=0;id<n;id++){y=nodes[id];for(int i=1;i<m;i++){if(y[i]==k[i])continue;++y[i];auto it=index.find(y);if(it!=index.end())E[id].push_back(it->second);--y[i];}int a=m;for(int i=1;i<m;i++)a=min(a,i+m*y[i]);V z(m);for(int i=0;i<m;i++){int u=(i?i+m*y[i]:m)-a;z[u%m]=u/m;}auto it=index.find(z);if(it==index.end()){cerr<<"normalization bug\n";exit(1);}E[id].push_back(it->second);}
vector<int>L(n,-1),R(n,-1),dist(n);int size=0;
while(1){queue<int>q;fill(dist.begin(),dist.end(),-1);for(int u=0;u<n;u++)if(L[u]<0){dist[u]=0;q.push(u);}bool found=false;while(!q.empty()){int u=q.front();q.pop();for(int v:E[u])if(R[v]<0)found=true;else if(dist[R[v]]<0){dist[R[v]]=dist[u]+1;q.push(R[v]);}}if(!found)break;auto dfs=[&](auto&&self,int u)->bool{for(int v:E[u])if(R[v]<0||(dist[R[v]]==dist[u]+1&&self(self,R[v]))){L[u]=v;R[v]=u;return true;}dist[u]=-1;return false;};int aug=0;for(int u=0;u<n;u++)if(L[u]<0&&dfs(dfs,u))aug++;size+=aug;if(!aug)break;}
if(size==n){for(int u=0;u<n;u++){assert(L[u]>=0&&R[L[u]]==u);assert(find(E[u].begin(),E[u].end(),L[u])!=E[u].end());}return true;}
cerr<<"FAIL k=";for(int a:k)cerr<<a<<",";cerr<<" size="<<size<<" n="<<n<<"\n";
vector<char> A(n),B(n);queue<int>q;for(int u=0;u<n;u++)if(L[u]<0){A[u]=1;q.push(u);}while(!q.empty()){int u=q.front();q.pop();for(int v:E[u])if(!B[v]){B[v]=1;if(R[v]>=0&&!A[R[v]]){A[R[v]]=1;q.push(R[v]);}}}int a=count(A.begin(),A.end(),1),b=count(B.begin(),B.end(),1);cerr<<"Alternating reachability: left "<<a<<", right "<<b<<"\n";return false;}
int main(int argc,char**argv){int maxg=argc>1?atoi(argv[1]):15;for(int g=1;g<=maxg;g++){long long tested=0;V k{0};auto rec=[&](auto&&self,int rem)->bool{if(!rem){if(valid(k,k)){tested++;return check(k);}return true;}for(int a=1;a<=rem;a++){k.push_back(a);if(!self(self,rem-a))return false;k.pop_back();}return true;};if(!rec(rec,g))return 1;cout<<g<<" "<<tested<<" all passed\n"<<flush;}}
