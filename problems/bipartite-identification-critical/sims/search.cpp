#include <algorithm>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std; using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);} int first(U x){return __builtin_ctzll(x);} U bit(int i){return U(1)<<i;}
struct G{int n,z=-1;vector<U>a;G(int n):n(n),a(n){}void edge(int i,int j){a[i]|=bit(j);a[j]|=bit(i);} G fold(int x,int y)const{if(x>y)swap(x,y);G g(n-1);g.z=x;auto f=[&](int i){return i==y?x:i-(i>y);};for(int i=0;i<n;i++)for(U s=a[i]&~(bit(i)-1);s;s&=s-1){int j=first(s);if(f(i)!=f(j))g.edge(f(i),f(j));}return g;}};
struct Solver{
 const G&g; int k,n,s0,sz,max0,maxz; U all; vector<vector<pair<U,U>>> by; vector<pair<U,U>> chosen,ans; uint64_t nodes=0; bool timeout=false; chrono::steady_clock::time_point end;
 Solver(const G&g,int k,int ms):g(g),k(k),n(g.n),all(bit(n)-1),by(n),end(chrono::steady_clock::now()+chrono::milliseconds(ms)){
  int d=0;for(int i=0;i<n;i++)if(i!=g.z)d=max(d,pc(g.a[i]));
  auto req=[&](int delta){if(k<=3)return 1;if(d<=2)return delta>=k-3?1:n+1;return max(1,(k-3-delta+d-3)/(d-2));};
  s0=req(0);sz=g.z<0?s0:req(max(0,pc(g.a[g.z])-d));max0=n-(k-1)*s0;maxz=max0;if(g.z>=0)max0=n-(k-2)*s0-sz;
 }
 bool expired(){return chrono::steady_clock::now()>end;}
 U nb(U s)const{U r=0;for(;s;s&=s-1)r|=g.a[first(s)];return r;}
 bool conn(U s)const{if(!s)return false;U r=s&-s,t=r;while(t){U u=nb(t)&s&~r;if(!u)break;r|=u;t=u;}return r==s;}
 void build(){
  if(max0<1 || maxz<1)return;
  // Enumerate each connected set exactly once by the smallest vertex and
  // recursive include/exclude frontier. Excluded vertices cannot reenter.
  for(int v=0;v<n;v++){
   U b=bit(v);rec(b,g.a[v],g.a[v]&~(b-1),b-1);if(timeout)return;
  }
  for(auto &l:by)sort(l.begin(),l.end(),[](auto p,auto q){int a=pc(p.first),b=pc(q.first);return a!=b?a<b:p.first<q.first;});
 }
 void rec(U b,U neigh,U front,U forbidden){
  if((++nodes&65535)==0&&expired()){timeout=true;return;}
  bool special=g.z>=0&&(b&bit(g.z));int s=pc(b),maxs=special?maxz:max0,mins=special?sz:s0;
  if(s>=mins&&s<=maxs&&pc(neigh&~b)>=k-1){for(U t=b;t;t&=t-1)by[first(t)].push_back({b,neigh&~b});}
  if(s>=maxs)return;
  while(front){U w=front&-front;front^=w;U ns=neigh|g.a[first(w)];U nf=(front|g.a[first(w)])&~(b|w|forbidden);rec(b|w,ns,nf,forbidden);if(timeout)return;forbidden|=w;}
 }
 bool dfs(U rem,int left){
  if((++nodes&65535)==0&&expired()){timeout=true;return false;}
  if(pc(rem)<left*s0 && !(g.z>=0&&(rem&bit(g.z))))return false;
  for(auto [b,nb]:chosen)if(pc(nb&rem)<left)return false;
  if(left==1){if(conn(rem)){ans=chosen;ans.push_back({rem,nb(rem)&~rem});return true;}return false;}
  int pivot=(g.z>=0&&(rem&bit(g.z)))?g.z:first(rem);
  for(auto [b,nb]:by[pivot]){if((b&rem)!=b)continue;if(pc(rem^b)<(left-1)*s0)continue;bool ok=pc(nb&(rem^b))>=left-1;for(auto [c,nc]:chosen)if(!(nc&b)){ok=false;break;}if(!ok)continue;chosen.push_back({b,nb});if(dfs(rem^b,left-1))return true;chosen.pop_back();if(timeout)return false;}
  return false;
 }
 int run(){if(n<k||max0<1||maxz<1)return 0;int m=0;for(U a:g.a)m+=pc(a);if(m/2 < k*(k-1)/2+n-k)return 0;build();if(timeout)return -1;nodes=0;bool r=dfs(all,k);return timeout?-1:r?1:0;}
};
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int n,m,k,ms;while(cin>>n>>m>>k>>ms){G g(n);for(int i=0,u,v;i<m;i++){cin>>u>>v;g.edge(u,v);}cin>>g.z;Solver sol(g,k,ms);int r=sol.run();cout<<r<<" "<<sol.nodes;for(auto [b,nb]:sol.ans)cout<<" "<<b;cout<<endl;}}
