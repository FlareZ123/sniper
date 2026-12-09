#include <boost/graph/adjacency_list.hpp>
#include <boost/graph/boyer_myrvold_planar_test.hpp>
using BG=boost::adjacency_list<boost::vecS,boost::vecS,boost::undirectedS,boost::no_property,boost::property<boost::edge_index_t,int>>;
using BED=boost::graph_traits<BG>::edge_descriptor;
struct Solver{
 int k;vector<vector<P>>labs;vector<vector<int>> paths;vector<P>edges;vector<vector<char>>bad;vector<vector<P>>obs;long long nodes=0;map<vector<int>,bool> memo;
 Solver(){
  edges=H;
  for(auto&u:U){int z=labs.size();vector<P>lab;for(int a:u){lab.emplace_back(a,1);edges.emplace_back(a,n+z);}labs.push_back(lab);}
  vector<P>forbid;
  for(auto[a,b]:L){int ell=D[a][b],prev=a;vector<int>path;for(int x=1;x<ell;x++){int z=labs.size();labs.push_back({{a,x},{b,ell-x}});edges.emplace_back(prev,n+z);prev=n+z;for(int w:path)forbid.emplace_back(w,z);path.push_back(z);}edges.emplace_back(prev,b);paths.push_back(path);}
  k=labs.size();bad.assign(k,vector<char>(k));for(auto[a,b]:forbid)bad[a][b]=bad[b][a]=1;
  for(int i=0;i<k;i++)for(int j=0;j<i;j++)for(auto[a,x]:labs[i])for(auto[b,y]:labs[j])if(D[a][b]>x+y)bad[i][j]=bad[j][i]=1;
  for(int i=0;i<(int)L.size();i++){
   for(int j=0;j<i;j++)if(cross(L[i],L[j])){vector<P>o;for(int a:paths[i])for(int b:paths[j])if(!bad[a][b])o.emplace_back(a,b);obs.push_back(o);}
   for(int j=0;j<(int)U.size();j++){bool cr=false;for(int a:U[j])for(int b:U[j])if(a<b&&cross(L[i],{a,b}))cr=true;if(cr){vector<P>o;for(int a:paths[i])if(!bad[j][a])o.emplace_back(j,a);obs.push_back(o);}}
  }
 }
 bool merge(vector<int>&s,int a,int b){int x=s[a],y=s[b];if(x==y)return true;if(x>y)swap(x,y);for(int i=0;i<k;i++)if(s[i]==x)for(int j=0;j<k;j++)if(s[j]==y&&bad[i][j])return false;for(int i=0;i<k;i++)if(s[i]==y)s[i]=x;return true;}
 bool eval(const vector<int>&s,vector<P>*obsNext,bool &planar,vector<int>*obstruction){
  int nv=n+k;vector<vector<int>>adj(nv);vector<P>e;auto rep=[&](int a){return a<n?a:n+s[a-n];};for(auto[a,b]:edges){a=rep(a);b=rep(b);if(a==b)continue;if(a>b)swap(a,b);e.emplace_back(a,b);}sort(e.begin(),e.end());e.erase(unique(e.begin(),e.end()),e.end());for(auto[a,b]:e){adj[a].push_back(b);adj[b].push_back(a);}
  for(int a=0;a<n;a++){vector<int>d(nv,-1),q{a};d[a]=0;for(int i=0;i<(int)q.size();i++){int x=q[i];if(x<n&&d[x]<D[a][x])return false;for(int y:adj[x])if(d[y]<0){d[y]=d[x]+1;q.push_back(y);}}}
  if(!obsNext)return true;
  obsNext->clear();bool found=false;
  for(auto&o:obs){bool sat=false;for(auto[a,b]:o)if(s[a]==s[b]){sat=true;break;}if(sat)continue;vector<P>o2;for(auto[a,b]:o){int x=s[a],y=s[b];if(x>y)swap(x,y);bool ok=true;for(int i=0;i<k&&ok;i++)if(s[i]==x)for(int j=0;j<k;j++)if(s[j]==y&&bad[i][j]){ok=false;break;}if(ok)o2.emplace_back(x,y);}sort(o2.begin(),o2.end());o2.erase(unique(o2.begin(),o2.end()),o2.end());if(o2.empty())return false;if(!found||o2.size()<obsNext->size()){*obsNext=o2;found=true;}if(o2.size()==1)break;}
  if(found){planar=false;return true;}
  BG g(nv+1);int idx=0;for(auto[a,b]:e){auto z=add_edge(a,b,g).first;put(boost::edge_index,g,z,idx++);}for(int a=0;a<n;a++){auto z=add_edge(a,nv,g).first;put(boost::edge_index,g,z,idx++);}
  vector<BED> kur;planar=boost::boyer_myrvold_planarity_test(boost::boyer_myrvold_params::graph=g,boost::boyer_myrvold_params::kuratowski_subgraph=back_inserter(kur));
  if(planar)return true;
  vector<int>v;for(auto z:kur){int a=source(z,g),b=target(z,g);if(n<=a&&a<nv)v.push_back(a-n);if(n<=b&&b<nv)v.push_back(b-n);}sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());
  for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++){auto ss=s;if(merge(ss,v[i],v[j]))obsNext->emplace_back(v[j],v[i]);}if(obsNext->empty())return false;
  return true;
 }
 int closure(vector<int>&s,vector<P>&next){bool planar=false;while(true){nodes++;if(!eval(s,&next,planar,nullptr))return -1;if(planar)return 1;if(next.size()!=1)return 0;auto[a,b]=next[0];if(!merge(s,a,b))return -1;}}
 bool rec(vector<int>s,bool greedy=false){vector<P>next;int z=closure(s,next);if(z)return z>0;if(!greedy){auto it=memo.find(s);if(it!=memo.end())return it->second;}for(auto[a,b]:next){auto t=s;if(merge(t,a,b)&&rec(t,greedy)){if(!greedy)memo[s]=true;return true;}if(greedy)break;}if(!greedy)memo[s]=false;return false;}
};
