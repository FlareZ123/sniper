#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t; using C=uint32_t;
const C ALL=(1u<<19)-1;
vector<int> em,ew,cm; vector<U> cov;
U w4=0;
int pc(U x){return __builtin_popcountll(x);} int bit(U x){return __builtin_ctzll(x);} int wt(U x){return 3*pc(x)+pc(x&w4);}
int first(C x){return __builtin_ctz(x);} int cp(C x){return __builtin_popcount(x);}
C take(C x,int n){C a=0;while(n--){if(!x)return 0;C b=x&-x;a|=b;x-=b;}return a;}
struct Solver{
 array<U,45> adj{}; array<C,45> color{}; vector<U> cuts; U active=0,core=0; uint64_t nodes=0,limit=1000000; bool capped=false; vector<int> stack;
 Solver(U subset){while(subset){int k=bit(subset);subset&=subset-1;U m=cov[k];cuts.push_back(m);active|=m;for(U z=m;z;z&=z-1)adj[bit(z)]|=m;}}
 C avail(int i){C a=ALL;for(U z=adj[i];z;z&=z-1)a&=~color[bit(z)];return a;}
 bool dfs(U left){if(!left)return true;if(++nodes>limit){capped=true;return false;}int v=-1,sl=100,deg=-1;C av=0;for(U z=left;z;z&=z-1){int i=bit(z);C a=avail(i);int s=cp(a)-ew[i];if(s<0)return false;int d=wt(adj[i]&left);if(s<sl||(s==sl&&d>deg)){v=i;sl=s;deg=d;av=a;}}
  U rest=left&~(1ULL<<v);if(!sl){color[v]=av;bool ok=dfs(rest);if(!ok)color[v]=0;return ok;}
  // Equivalent available colors have identical forbidden sets on remaining vertices.
  vector<pair<U,C>> groups;
  for(C z=av;z;z&=z-1){C b=z&-z;U forbidden=0;for(U t=rest;t;t&=t-1){int i=bit(t);if(!(avail(i)&b))forbidden|=1ULL<<i;}auto it=find_if(groups.begin(),groups.end(),[&](auto q){return q.first==forbidden;});if(it==groups.end())groups.push_back({forbidden,b});else it->second|=b;}
  sort(groups.begin(),groups.end(),[&](auto a,auto b){return wt(a.first&adj[v])>wt(b.first&adj[v]);});
  // Enumerate all distinct count vectors (a positive certificate is sufficient).
  auto rec=[&](auto&& self,int g,int need,C chosen)->bool{if(!need){color[v]=chosen;bool ok=dfs(rest);if(!ok)color[v]=0;return ok;}if(g==(int)groups.size()||capped)return false;int cap=min(need,cp(groups[g].second));for(int a=cap;a>=0;--a){if(self(self,g+1,need-a,chosen|take(groups[g].second,a)))return true;}return false;};
  return rec(rec,0,ew[v],0);
 }
 bool solve(){U a=active;while(a){int v=-1;for(U z=a;z;z&=z-1){int i=bit(z);if(wt(adj[i]&a)<=19){v=i;break;}}if(v<0)break;stack.push_back(v);a^=1ULL<<v;}core=a;
  if(core){U q=0;for(U m:cuts)if(wt(m&core)>wt(q))q=m&core;C avail=ALL;for(U z=q;z;z&=z-1){int i=bit(z);color[i]=take(avail,ew[i]);avail^=color[i];}if(!dfs(core&~q))return false;}
  for(auto it=stack.rbegin();it!=stack.rend();++it){int i=*it;color[i]=take(avail(i),ew[i]);if(cp(color[i])!=ew[i])return false;}
  // Verify exact cover assignment: each minimum cut contains every bin once.
  for(U m:cuts){C seen=0;for(U z=m;z;z&=z-1){int i=bit(z);if(cp(color[i])!=ew[i]||(color[i]&seen))return false;seen|=color[i];}if(seen!=ALL)return false;}return true;
 }
};
U choose[46][46];
U rankmask(U a){U r=0;int j=1;for(;a;a&=a-1)r+=choose[bit(a)][j++];return r;}
vector<array<int,45>> action;
void init(){for(int s=0;s<256;++s){int a=pc(s&7),b=pc(s&248);int w=(a==0&&b==3)?4:(a==1&&b==2)||(a==3&&b==1)?3:0;if(w){if(w==4)w4|=1ULL<<em.size();em.push_back(s);ew.push_back(w);}}assert(em.size()==45);
 for(int s=0;s<128;++s){U m=0;for(int i=0;i<45;++i)if((em[i]&s)==0||(em[i]&s)==em[i])m|=1ULL<<i;if(wt(m)==19){cm.push_back(s);cov.push_back(m);}}assert(cm.size()==45);
 for(int i=0;i<=45;++i){choose[i][0]=choose[i][i]=1;for(int j=1;j<i;++j)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];}
 array<int,3>A={0,1,2};do{array<int,5>B={3,4,5,6,7};do{array<int,8>p;copy(A.begin(),A.end(),p.begin());copy(B.begin(),B.end(),p.begin()+3);array<int,45>act;for(int i=0;i<45;++i){int s=0;for(int j=0;j<8;++j)if(cm[i]>>j&1)s|=1<<p[j];s=min(s,255^s);act[i]=find(cm.begin(),cm.end(),s)-cm.begin();assert(act[i]<45);}action.push_back(act);}while(next_permutation(B.begin(),B.end()));}while(next_permutation(A.begin(),A.end()));assert(action.size()==720);
}
void run(int k){U total=choose[45][k];vector<U> seen((total+63)/64);U a=(1ULL<<k)-1, reps=0,complex=0,coremax=0,dfsmax=0,checked=0,bad=0;while(a<(1ULL<<45)){
  if(!(seen[checked>>6]>>(checked&63)&1)){
   ++reps;Solver s(a);if(!s.solve()){++bad;cerr<<"FAIL k="<<k<<" cuts=";for(U z=a;z;z&=z-1)cerr<<cm[bit(z)]<<",";cerr<<" core="<<pc(s.core)<<" nodes="<<s.nodes<<" capped="<<s.capped<<"\n";}if(s.core)++complex;coremax=max(coremax,(U)pc(s.core));dfsmax=max(dfsmax,s.nodes);
   for(auto const& p:action){U t=0;for(U z=a;z;z&=z-1)t|=1ULL<<p[bit(z)];U r=rankmask(t);seen[r>>6]|=1ULL<<(r&63);}
  }
  ++checked;U c=a&-a,r=a+c;a=(((r^a)>>2)/c)|r;
 }
 assert(checked==total);cout<<"k="<<k<<" subsets="<<total<<" orbits="<<reps<<" core_cases="<<complex<<" core_max="<<coremax<<" dfs_max="<<dfsmax<<" bad="<<bad<<"\n"<<flush;
}
int main(int argc,char**argv){init();int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):lo;for(int k=lo;k<=hi;++k)run(k);}
