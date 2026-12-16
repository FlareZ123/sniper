#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
using namespace std;
using ll=long long;
vector<vector<int>> adj; vector<int> color;
vector<vector<int>> graph; vector<int> comp;
vector<array<int,2>> uv; vector<unsigned char> used;
ll nodes=0,starts=0,components=0,eligible=0; int maxwidth=0;
int N;
bool dfs(int z,int target){
 ++nodes;
 int u=uv[z][0];
 if(find(adj[u].begin(),adj[u].end(),target)!=adj[u].end())return true;
 for(int w:graph[z]){auto [x,y]=uv[w];if(used[x]||used[y])continue;used[x]=used[y]=1;if(dfs(w,target))return true;used[x]=used[y]=0;}
 return false;
}
void setup(string s){
 N=s.size();adj.assign(N,{});color.resize(N);
 for(int i=0;i<N;i++){color[i]=s[i]-'0';for(int j:{i^1,i-2,i+2})if(j>=0&&j<N)adj[i].push_back(j);}
}
bool check(string s,bool exhaustive){
 setup(s);uv.clear();vector<int> index(N*N,-1);
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(color[i]==color[j]){index[i*N+j]=uv.size();uv.push_back({i,j});index[j*N+i]=uv.size();uv.push_back({j,i});}
 graph.assign(uv.size(),{});comp.assign(uv.size(),-1);
 for(int k=0;k<(int)uv.size();k++){auto [u,v]=uv[k];for(int x:adj[u])for(int y:adj[v])if(index[x*N+y]>=0)graph[k].push_back(index[x*N+y]);}
 for(int k=0;k<(int)uv.size();k++)if(comp[k]<0){
  ++components;vector<int> q={k};comp[k]=k;vector<unsigned char> left(N),right(N);
  for(size_t h=0;h<q.size();h++){int z=q[h];left[uv[z][0]]=right[uv[z][1]]=1;for(int w:graph[z])if(comp[w]<0){comp[w]=k;q.push_back(w);}}
  bool ok=false;for(int i=0;i<N;i++)if(left[i])for(int j:adj[i])if(right[j])ok=true;if(!ok)continue;++eligible; int lo=N,hi=-1;for(int i=0;i<N;i++)if(left[i]||right[i]){lo=min(lo,i/8);hi=max(hi,i/8);}maxwidth=max(maxwidth,hi-lo+1);assert(hi-lo+1<=9);if(!exhaustive)continue;
  for(int z:q){auto [u,v]=uv[z];bool target=false;for(int x:adj[v])if(left[x])target=true;if(!target)continue;++starts;used.assign(N,0);used[u]=used[v]=1;if(dfs(z,v))return false;}
 }
 return true;
}
bool partial_ok(const string& s){
 int n=s.size();vector<vector<int>> a(n);for(int i=0;i<n;i++)for(int j:{i^1,i-2,i+2})if(j>=0&&j<n)a[i].push_back(j);
 vector<int> path;bool bad=false;
 auto visit=[&](auto&& self,int i,unsigned mask)->void{
  path.push_back(i);mask|=1u<<i;int len=path.size();
  if(len%2==0){bool same=true;for(int j=0;j<len/2;j++)if(s[path[j]]!=s[path[j+len/2]]){same=false;break;}if(same)bad=true;}
  if(!bad)for(int j:a[i])if(!(mask>>j&1)){self(self,j,mask);if(bad)break;}
  path.pop_back();
 };
 for(int i=0;i<n&&!bad;i++)visit(visit,i,0);
 return !bad;
}
void lower(int n,int k){vector<string> a={""};cout<<"prefix "<<n<<" "<<k<<": 1";for(int i=0;i<n;i++){vector<string>b;for(string s:a){int m=-1;for(char c:s)m=max(m,c-'0');for(int c=0;c<k&&c<=m+1;c++){string t=s+char('0'+c);if(partial_ok(t))b.push_back(t);}}a.swap(b);cout<<","<<a.size();}cout<<"\n";assert(a.empty());}
int main(int argc,char** argv){
 assert(argc==2);int L=stoi(argv[1]);assert(L==9||L==26);
 lower(6,3);lower(18,4);assert(partial_ok("0112"));assert(partial_ok("0112312003123110"));
 string C[3]={"01123024","02214213","30412443"};string f;int count=0;
 while(cin>>f){string s;for(char c:f)s+=C[c-'0'];assert((int)f.size()==L);if(!check(s,L==9)){cerr<<"REPETITION "<<f<<"\n";return 1;}count++;if(count%30==0)cerr<<count<<" nodes "<<nodes<<"\n";}
 cout<<"maximum eligible component width "<<maxwidth<<"\n";cout<<"PASS "<<count<<" factors; components "<<components<<" eligible "<<eligible<<" starts "<<starts<<" DFS nodes "<<nodes<<"\n";assert(count==(L==9?75:150));
}
