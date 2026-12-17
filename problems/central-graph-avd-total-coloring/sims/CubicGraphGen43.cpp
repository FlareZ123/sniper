#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
constexpr int MAXN=14;
struct Graph{
 int n; array<array<unsigned char,MAXN>,MAXN> a{};
 explicit Graph(int n):n(n){}
 void add(int u,int v,int d=1){assert(a[u][v]+d>=0);a[u][v]+=d;if(u!=v)a[v][u]+=d;}
 vector<pair<int,int>> edges()const{vector<pair<int,int>> E;for(int u=0;u<n;++u)for(int v=u;v<n;++v)for(int k=0;k<a[u][v];++k)E.emplace_back(u,v);return E;}
 int defect()const{int s=0;for(int u=0;u<n;++u){s+=a[u][u];for(int v=u+1;v<n;++v)s+=max(0,int(a[u][v])-1);}return s;}
 bool valid()const{for(int u=0;u<n;++u){int d=a[u][u];for(int v=0;v<n;++v)d+=a[u][v];if(d!=3)return false;}vector<int> seen(n);seen[0]=1;for(int k=0;k<n;++k)for(int u=0;u<n;++u)if(seen[u])for(int v=0;v<n;++v)if(a[u][v])seen[v]=1;return all_of(seen.begin(),seen.end(),[](int x){return x;});}
};
using Part=vector<vector<int>>;
Part refine(const Graph&g,Part p){
 for(;;){Part q;for(auto& C:p){map<uint32_t,vector<int>> groups;for(int u:C){uint32_t sig=0;for(auto&D:p){int cnt=0;for(int v:D)cnt+=g.a[u][v]*(u==v?2:1);assert(cnt<=3);sig=(sig<<2)|cnt;}groups[sig].push_back(u);}for(auto& kv:groups)q.push_back(move(kv.second));}if(q.size()==p.size())return q;p=move(q);}
}
bool twins(const Graph&g,int u,int v){if(g.a[u][u]!=g.a[v][v])return false;for(int w=0;w<g.n;++w)if(w!=u&&w!=v&&g.a[u][w]!=g.a[v][w])return false;return true;}
void canonical_rec(const Graph&g,Part p,string&best){
 p=refine(g,move(p));
 if(int(p.size())==g.n){string s;for(int i=0;i<g.n;++i)for(int j=i;j<g.n;++j)s+=char('0'+g.a[p[i][0]][p[j][0]]);if(best.empty()||s<best)best=move(s);return;}
 int idx=-1;for(int i=0;i<(int)p.size();++i)if(p[i].size()>1&&(idx<0||p[i].size()<p[idx].size()))idx=i;
 vector<int> tried;
 for(int u:p[idx]){bool skip=false;for(int v:tried)if(twins(g,u,v)){skip=true;break;}if(skip)continue;tried.push_back(u);Part q=p;auto& C=q[idx];C.erase(find(C.begin(),C.end(),u));q.insert(q.begin()+idx,vector<int>{u});canonical_rec(g,move(q),best);}
}
string canonical(const Graph&g){Part p(1);for(int u=0;u<g.n;++u)p[0].push_back(u);string s;canonical_rec(g,move(p),s);return s;}
Graph decode(int n,const string&s){Graph g(n);int k=0;for(int u=0;u<n;++u)for(int v=u;v<n;++v)g.add(u,v,s[k++]-'0');return g;}
void add_candidate(const Graph&g,int target,unordered_set<string>&out){if(g.defect()>target-g.n)return;assert(g.valid());out.insert(canonical(g));}
int main(int argc,char**argv){int target=argc>1?stoi(argv[1]):14;assert(target>=4&&target<=MAXN&&target%2==0);unordered_set<string> cur;
 Graph triple(2);triple.add(0,1,3);cur.insert(canonical(triple));Graph dumbbell(2);dumbbell.add(0,0);dumbbell.add(1,1);dumbbell.add(0,1);cur.insert(canonical(dumbbell));
 for(int n=2;n<=target;n+=2){vector<string> simple;for(auto&s:cur){Graph g=decode(n,s);assert(g.valid());if(g.defect()==0)simple.push_back(s);}sort(simple.begin(),simple.end());cout<<"n="<<n<<" multigraphs="<<cur.size()<<" simple="<<simple.size()<<endl;ofstream f("cubic-"+to_string(n)+".txt");for(auto&s:simple)f<<s<<'\n';f.close();if(n==target)break;
 unordered_set<string> next;for(auto&s:cur){Graph g=decode(n,s);auto E=g.edges();int u=n,v=n+1;g.n+=2;
 for(int i=0;i<(int)E.size();++i){auto [a,b]=E[i];if(i>0&&E[i]==E[i-1])continue;
  Graph h=g;h.add(a,b,-1);h.add(a,u);h.add(u,v,2);h.add(v,b);add_candidate(h,target,next);
  h=g;h.add(a,b,-1);h.add(a,v);h.add(v,b);h.add(u,v);h.add(u,u);add_candidate(h,target,next);
  for(int j=i+1;j<(int)E.size();++j){if(j>i+1&&E[j]==E[j-1])continue;auto[c,d]=E[j];h=g;h.add(a,b,-1);h.add(c,d,-1);h.add(a,u);h.add(u,b);h.add(c,v);h.add(v,d);h.add(u,v);add_candidate(h,target,next);}
 }
 }cur.swap(next);}
}
