#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cmath>
#include <set>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
using G=vector<U>;
int K;
int pc(U s){return popcount(s);} int idx(U s){return countr_zero(s);} U low(U s){return s&(-s);}
using Part=vector<vector<int>>;
Part refine(const G&g,Part p){
 while(true){
  vector<U> cells;for(auto&c:p){U z=0;for(int u:c)z|=1ull<<u;cells.push_back(z);}
  Part q;bool change=false;
  for(auto&c:p){
   if(c.size()==1){q.push_back(c);continue;}
   map<vector<int>,vector<int>> groups;
   for(int u:c){vector<int> s;for(U z:cells)s.push_back(pc(g[u]&z));groups[s].push_back(u);}
   if(groups.size()>1)change=true;
   for(auto &[s,c2]:groups)q.push_back(move(c2));
  }
  p=move(q);if(!change)return p;
 }
}
string canonRec(const G&g,Part p){
 p=refine(g,move(p));int chosen=-1,bestn=1000;
 for(int i=0;i<(int)p.size();i++)if(p[i].size()>1&&p[i].size()<bestn){chosen=i;bestn=p[i].size();}
 if(chosen<0){string s;int n=g.size();s.reserve(n*(n-1)/2);for(int j=1;j<n;j++)for(int i=0;i<j;i++)s.push_back(((g[p[i][0]]>>p[j][0])&1)?'1':'0');return s;}
 string best;auto cell=p[chosen];vector<int> seen;
 for(int v:cell){
  bool skip=false;for(int u:seen)if(((g[u]^g[v])&~((1ull<<u)|(1ull<<v)))==0){skip=true;break;}if(skip)continue;seen.push_back(v);
  Part q=p;q[chosen].erase(find(q[chosen].begin(),q[chosen].end(),v));q.insert(q.begin()+chosen,vector<int>{v});
  string s=canonRec(g,move(q));if(best.empty()||s<best)best=move(s);
 }
 return best;
}
string canon(const G&g){map<int,vector<int>> d;for(int i=0;i<(int)g.size();i++)d[pc(g[i])].push_back(i);Part p;for(auto &[a,b]:d)p.push_back(move(b));return canonRec(g,move(p));}
G fromkey(string s){int n=1;while(n*(n-1)/2<(int)s.size())n++;assert(n*(n-1)/2==(int)s.size());G g(n);int at=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(s[at++]=='1'){g[i]|=1ull<<j;g[j]|=1ull<<i;}return g;}
void independent(const G&g,U avail,U curr,vector<U>&out){if(curr)out.push_back(curr);if(pc(curr)==K+1)return;while(avail){U b=low(avail);avail^=b;independent(g,avail&~g[idx(b)],curr|b,out);}}
int forest(const G&g,U s,array<U,64>&comps){int m=0;U todo=s;while(todo){U queue=low(todo),vis=queue;int degsum=0;while(queue){U b=low(queue);queue^=b;U nb=g[idx(b)]&s;degsum+=pc(nb);U add=nb&~vis;vis|=add;queue|=add;}if(degsum!=2*(pc(vis)-1))return -1;comps[m++]=vis;todo&=~vis;}return m;}
vector<U> filter_extensions(const G&g,vector<U> cand){
 int n=g.size();U avail=0;for(int i=0;i<n;i++)if(pc(g[i])<K+1)avail|=1ull<<i;
 cand.erase(remove_if(cand.begin(),cand.end(),[&](U s){return bool(s&~avail);}),cand.end());int k=K+2;
 if(n<k||cand.empty())return cand;
 array<U,64> comps;
 // A new induced (K+3)-tree has a (K+2)-vertex forest after deleting the new vertex.
 // Reject exactly when the new vertex has one neighbor in every component.
 U s=(1ull<<k)-1,lim=1ull<<n;
 while(s<lim&&!cand.empty()){
  int nc=forest(g,s,comps);
  if(nc>0){for(size_t i=0;i<cand.size();){bool bad=true;for(int j=0;j<nc;j++)if(pc(cand[i]&comps[j])!=1){bad=false;break;}if(bad){cand[i]=cand.back();cand.pop_back();}else i++;}}
  U a=low(s),b=s+a;s=b+((b^s)/a>>2);
 }
 return cand;
}
vector<U> extensions(const G&g){U avail=0;for(int i=0;i<(int)g.size();i++)if(pc(g[i])<K+1)avail|=1ull<<i;vector<U> cand;independent(g,avail,0,cand);return filter_extensions(g,move(cand));}
G add(const G&g,U s){G h=g;int n=g.size();h.push_back(s);for(U t=s;t;t^=low(t))h[idx(low(t))]|=1ull<<n;return h;}
// A colour-preserving key: distinguish the chosen old vertex, old vertices, and new vertices.
string colour_key(const G&g,int oldn,int v){Part p{{v},{},{}};for(int u=0;u<oldn;u++)if(u!=v)p[1].push_back(u);for(int u=oldn;u<(int)g.size();u++)p[2].push_back(u);if(p[2].empty())p.pop_back();return canonRec(g,move(p));}
void complete_vertex(const G&g,vector<U> cand,int q,map<int,set<string>>&levels,size_t&gen,int v){
 int oldn=g.size();vector<G> curr{g};
 for(int j=0;j<q;j++){
  vector<G> next;set<string> seen;
  for(const G&h:curr){
   auto c=filter_extensions(h,cand);
   for(U x:c){G f=add(h,x);if(j+1==q){levels[f.size()].insert(canon(f));gen++;}else if(seen.insert(colour_key(f,oldn,v)).second)next.push_back(move(f));}
  }
  curr=move(next);
 }
}
bool connected_after(const G&g,U rem){U todo=((1ull<<g.size())-1)&~rem;if(!todo)return true;U vis=low(todo),q=vis;while(q){U b=low(q);q^=b;U a=g[idx(b)]&todo&~vis;vis|=a;q|=a;}return vis==todo;}
bool kconn(const G&g){for(U s=0;s<(1ull<<g.size());s++)if(pc(s)<K&&!connected_after(g,s))return false;return true;}
bool ham(const G&g){int n=g.size();vector<U> dp(1ull<<n);for(int i=0;i<n;i++)dp[1ull<<i]=1ull<<i;for(U s=1;s<(1ull<<n);s++){U p=dp[s],adj=0;while(p){U b=low(p);p^=b;adj|=g[idx(b)];}adj&=~s;while(adj){U b=low(adj);adj^=b;dp[s|b]|=b;}}return dp.back();}
int alpha(const G&g){int a=0;for(U s=1;s<(1ull<<g.size());s++){if(pc(s)<=a)continue;bool good=true;for(U t=s;t;t^=low(t))if(g[idx(low(t))]&s){good=false;break;}if(good)a=pc(s);}return a;}
int main(int argc,char**argv){K=stoi(argv[1]);int maxn=argc>2?stoi(argv[2]):40;G cycle(5);for(int i=0;i<5;i++){cycle[i]|=1ull<<((i+1)%5);cycle[(i+1)%5]|=1ull<<i;}map<int,set<string>> levels;levels[5].insert(canon(cycle));auto start=chrono::steady_clock::now();size_t total=0;while(!levels.empty()){
 int n=levels.begin()->first;auto lev=move(levels.begin()->second);levels.erase(levels.begin());if(n>maxn||n>=63){cerr<<"INCOMPLETE: level limit reached\n";return 2;}
 size_t qual=0,gen=0,pruned=0;for(const string &key:lev){G g=fromkey(key);assert(g.size()==n);if(all_of(g.begin(),g.end(),[](U a){return pc(a)>=K;})&&kconn(g)){qual++;bool h=ham(g);cout<<"qual "<<n<<" "<<key<<" alpha "<<alpha(g)<<" ham "<<h<<" deg";for(U x:g)cout<<" "<<pc(x);cout<<endl;assert(h);}
  auto cand=extensions(g);int v=-1;double best=1e100;vector<U> bestC;bool fail=false;
  for(int i=0;i<n;i++)if(pc(g[i])<K){vector<U> c;for(U s:cand)if(s>>i&1)c.push_back(s);if(c.empty()){fail=true;break;}int q=K-pc(g[i]);double score=0;for(int j=1;j<=q;j++)score+=log(double(c.size()+j-1)/j);if(score<best){best=score;bestC=move(c);v=i;}}
  if(fail){pruned++;continue;}
  if(v<0){for(U s:cand){G h=add(g,s);levels[h.size()].insert(canon(h));gen++;}}
  else complete_vertex(g,move(bestC),K-pc(g[v]),levels,gen,v);
 }
 total+=lev.size();size_t future=0;for(auto &[n,s]:levels)future+=s.size();cout<<"level "<<n<<" count "<<lev.size()<<" qual "<<qual<<" extensions "<<gen<<" pruned "<<pruned<<" future "<<future<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }cout<<"complete total "<<total<<endl;
}
