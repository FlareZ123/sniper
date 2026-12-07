// Literal witness families for all high-sum pair swaps under two external blockers.
// Agent 104, 2026-12-07. Independent of Talmage's source cutoff.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <set>
#include <map>
#include <queue>
#include <unordered_set>
#include <vector>
using namespace std;
using W=vector<int>;using Path=vector<W>;
struct Block { array<int,5> xs{}; int m=0; bool has(int x) const {for(int i=0;i<m;++i)if(xs[i]==x)return true;return false;} Block add(int x)const{assert(!has(x)&&m<5);Block r=*this;r.xs[r.m++]=x;return r;} };
bool valid(int n,const W& w,const Block& f){for(size_t i=0;i<w.size();++i){int x=w[i];if(x<1||x>n||f.has(x))return false;for(size_t j=0;j<i;++j)if(x==w[j])return false;}return !w.empty();}
bool combine(const W&a,const W&b){if(a.size()!=b.size()+1)return false;for(size_t i=0;i+1<a.size();++i){bool ok=true;for(size_t j=0;j<b.size();++j){int want=j<i?a[j]:j==i?a[j]+a[j+1]:a[j+1];if(b[j]!=want){ok=false;break;}}if(ok)return true;}return false;}
void verify(int n,int a,int b,const Block& f,const Path& p){assert(!p.empty());assert((p.front()==W{a,b}&&p.back()==W{b,a}));for(size_t i=0;i<p.size();++i){assert(valid(n,p[i],f));if(i)assert(combine(p[i-1],p[i])||combine(p[i],p[i-1]));}}
Path direct(int n,int a,int b,const Block& f){
 if(a>b){auto p=direct(n,b,a,f);reverse(p.begin(),p.end());return p;}
 if(a+b<=n&&!f.has(a+b))return {{a,b},{a+b},{b,a}};
 for(int x=max(1,a+b-n);2*x<b;++x){int y=b-x;
  if(x==a||y==a||a+x==y||a+y==x||a+x>n||a+y>n)continue;
  if(f.has(x)||f.has(y)||f.has(a+x)||f.has(a+y))continue;
  return {{a,b},{a,x,y},{a+x,y},{x,a,y},{x,a+y},{x,y,a},{b,a}};
 }
 return {};
}
void embed(Path& dst,const Path& p,const W& prefix,const W& suffix){assert(!p.empty());for(size_t i=1;i<p.size();++i){W w=prefix;w.insert(w.end(),p[i].begin(),p[i].end());w.insert(w.end(),suffix.begin(),suffix.end());dst.push_back(move(w));}}
// Split the smaller entry into two, then commute b past both pieces.
Path two(int n,int a,int b,const Block& f){
 for(int x=1;2*x<a;++x){int y=a-x;if(f.has(x)||f.has(y)||x==b||y==b)continue;
  auto p=direct(n,y,b,f.add(x));if(p.empty())continue;
  auto q=direct(n,x,b,f.add(y));if(q.empty())continue;
  Path out={{a,b},{x,y,b}};embed(out,p,{x},{});embed(out,q,{}, {y});out.push_back({b,a});return out;
 }return {};
}
// Split smaller entry into three in two actual splits, then commute b across all.
Path three(int n,int a,int b,const Block& f){
 for(int x=1;x<a;++x){int t=a-x;if(x==t||f.has(x)||f.has(t)||x==b||t==b)continue;
  for(int y=1;2*y<t;++y){int z=t-y;if(y==x||z==x||f.has(y)||f.has(z)||y==b||z==b)continue;
   auto p=direct(n,z,b,f.add(x).add(y));if(p.empty())continue;
   auto q=direct(n,y,b,f.add(x).add(z));if(q.empty())continue;
   auto r=direct(n,x,b,f.add(y).add(z));if(r.empty())continue;
   Path out={{a,b},{x,t,b},{x,y,z,b}};embed(out,p,{x,y},{});embed(out,q,{x},{z});embed(out,r,{}, {y,z});out.push_back({b,x,t});out.push_back({b,a});return out;
  }
 }return {};
}
// Rare fallback: BFS of literal moves in the fixed-sum local graph.
Path bfs(int n,int a,int b,const Block& f){
 W start={a,b},target={b,a};map<W,W> parent;queue<W> q;parent[start]={};q.push(start);
 auto add=[&](const W& from,W to){if(valid(n,to,f)&&!parent.count(to)){parent[to]=from;q.push(move(to));}};
 while(!q.empty()){
  W w=q.front();q.pop();if(w==target){Path p;for(W v=w;!v.empty();v=parent.at(v))p.push_back(v);reverse(p.begin(),p.end());return p;}
  for(size_t i=0;i+1<w.size();++i){W u=w;u[i]+=u[i+1];u.erase(u.begin()+i+1);add(w,move(u));}
  if(w.size()<6)for(size_t i=0;i<w.size();++i)for(int x=1;x<w[i];++x){W u=w;u[i]-=x;u.insert(u.begin()+i,x);add(w,move(u));}
 }
 return {};
}
uint64_t cases=0,steps=0,uses[5]={};
Path witness(int n,int a,int b,const Block& f){assert(a<b);auto p=direct(n,a,b,f);if(!p.empty()){++uses[0];return p;}p=two(n,a,b,f);if(!p.empty()){++uses[1];return p;}p=three(n,a,b,f);if(!p.empty()){++uses[2];return p;}p=bfs(n,a,b,f);if(!p.empty()){++uses[3];return p;}++uses[4];return {};}
// Every possible blocker set either misses the current witness or contains one
// of its temporary values. Recurse only on those values. Memoize unordered sets.
bool cover(int n,int a,int b,const Block& f,int budget,unordered_set<int>& done){
 int key=0;if(f.m==1)key=f.xs[0];else if(f.m==2)key=(n+1)*min(f.xs[0],f.xs[1])+max(f.xs[0],f.xs[1]);
 if(done.count(key))return true;
 ++cases;auto p=witness(n,a,b,f);
 if(p.empty()){fprintf(stderr,"FAIL n=%d a=%d b=%d F=",n,a,b);for(int i=0;i<f.m;++i)fprintf(stderr," %d",f.xs[i]);fprintf(stderr,"\n");return false;}
 verify(n,a,b,f,p);steps+=p.size()-1;
 if(budget){set<int> vals;for(const W&w:p)for(int x:w)if(x!=a&&x!=b&&!f.has(x))vals.insert(x);for(int x:vals)if(!cover(n,a,b,f.add(x),budget-1,done))return false;}
 done.insert(key);return true;
}
int main(int argc,char**argv){assert(argc==3||argc==4);int lo=atoi(argv[1]),hi=atoi(argv[2]),budget=argc==4?atoi(argv[3]):2;assert(lo>=3&&hi>=lo&&budget>=0&&budget<=2);
 for(int n=lo;n<=hi;++n){cases=steps=0;fill(uses,uses+5,0);int64_t pairs=0;for(int a=1;a<n;++a)for(int b=a+1;b<=n;++b)if(a+b>n){++pairs;unordered_set<int> done;if(!cover(n,a,b,Block{},budget,done))return 1;}
  // Number of unordered distinct pairs above diagonal a+b=n.
  assert(pairs==int64_t(n/2)*((n+1)/2));
  printf("n=%d pairs=%lld blocker_nodes=%llu literal_moves=%llu direct=%llu two=%llu three=%llu bfs=%llu failures=%llu\n",n,(long long)pairs,(unsigned long long)cases,(unsigned long long)steps,(unsigned long long)uses[0],(unsigned long long)uses[1],(unsigned long long)uses[2],(unsigned long long)uses[3],(unsigned long long)uses[4]);fflush(stdout);
 }
}
