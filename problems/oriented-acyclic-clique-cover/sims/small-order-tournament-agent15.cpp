// Exact exhaustive TT5-free tournament augmentation and suborientation exclusion.
// g++ -O3 -std=c++20 small-order-tournament-agent15.cpp -o /tmp/tt5
// /tmp/tt5 enum | /tmp/tt5 sub
// No external solver or data required.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std; using U=uint32_t; using K=__uint128_t;
const int N=14;
struct T{int n=0; array<U,N> out{};};
int low(U x){return __builtin_ctz(x);} int pc(U x){return __builtin_popcount(x);}
using Part=vector<U>;
Part refine(const T&t,Part p){
 bool changed=true;
 while(changed){changed=false;Part q;
  for(U cell:p){map<uint64_t,U> groups;for(U s=cell;s;s&=s-1){int v=low(s);uint64_t code=0;for(U b:p)code=(code<<4)|pc(t.out[v]&b);groups[code]|=1u<<v;} // n<=14, 14 nibbles fit
   if(groups.size()>1)changed=true;for(auto [k,b]:groups)q.push_back(b);
  }
  p=move(q);
 }
 return p;
}
K canonical(const T&t,Part p){
 p=refine(t,move(p));int chosen=-1;for(int i=0;i<int(p.size());i++)if(pc(p[i])>1){chosen=i;break;}
 if(chosen<0){K code=0;for(int i=0;i<t.n;i++)for(int j=i+1;j<t.n;j++){code<<=1;code|=!!(t.out[low(p[i])]&p[j]);}return code;}
 K best=~K(0);U c=p[chosen];for(U s=c;s;s&=s-1){U b=s&-s;Part q=p;q[chosen]=b;q.insert(q.begin()+chosen+1,c^b);best=min(best,canonical(t,move(q)));}return best;
}
T decode(int n,K code){T t;t.n=n;int bit=n*(n-1)/2;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){bool e=(code>>--bit)&1;t.out[e?i:j]|=1u<<(e?j:i);}return t;}
bool transitive(const T&t,U s){while(s){U a=s;for(;a;a&=a-1){int v=low(a);if((t.out[v]&s)==(s^(1u<<v))){s^=1u<<v;break;}}if(!a)return false;}return true;}
vector<pair<U,U>> forbid(const T&t){vector<pair<U,U>> f;U all=(1u<<t.n)-1;for(U s=0;s<=all;s++)if(pc(s)==4&&transitive(t,s)){// bit 1 means new vertex beats old v, so suffix after insertion
 U q=s;while(true){f.push_back({s,q});if(!q)break;int src=-1;for(U a=q;a;a&=a-1){int v=low(a);if((t.out[v]&q)==(q^(1u<<v))){src=v;break;}}assert(src>=0);q^=1u<<src;}}
 return f;}
string hex(K x){string s;do{int d=x&15;s.push_back("0123456789abcdef"[d]);x>>=4;}while(x);reverse(s.begin(),s.end());return s;}
int enumerate(){set<K> cur{0};for(int n=1;n<=14;n++){cerr<<"n="<<n<<" classes="<<cur.size()<<"\n";for(K c:cur)cout<<n<<" "<<hex(c)<<"\n";if(n==14){assert(cur.empty());break;}set<K> next;for(K c:cur){T t=decode(n,c);auto f=forbid(t);for(U x=0;x<(1u<<n);x++){bool ok=true;for(auto [s,b]:f)if((x&s)==b){ok=false;break;}if(!ok)continue;T q=t;q.n++;q.out[n]=x;for(int i=0;i<n;i++)if(!(x>>i&1))q.out[i]|=1u<<n;next.insert(canonical(q,{(1u<<(n+1))-1}));}}cur=move(next);} return 0;}
#include <functional>
using Clause=vector<K>;
struct Solver{
 T t; int n,E; vector<pair<int,int>> arcs; int id[N][N]{}; vector<Clause> cls; uint64_t nodes=0; K witness=0; bool found=false; int limit=3;
 Solver(T t):t(t),n(t.n){for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(t.out[i]>>j&1){id[i][j]=arcs.size();arcs.push_back({i,j});}E=arcs.size();
  U all=(1u<<n)-1;
  for(U s=0;s<=all;s++)if(pc(s)==5){Clause cyc; for(U b=s;b;b&=b-1){int v=low(b);dfs_cycle(v,v,s&~((1u<<(v+1))-1),0,1,cyc);}assert(!cyc.empty());cls.push_back(move(cyc));}
 }
 void dfs_cycle(int start,int v,U rem,K path,int len,Clause& cyc){
  if(len>=3 && (t.out[v]>>start&1))cyc.push_back(path|(K(1)<<id[v][start]));
  for(U b=rem&t.out[v];b;b&=b-1){int w=low(b);dfs_cycle(start,w,rem^(1u<<w),path|(K(1)<<id[v][w]),len+1,cyc);}
 }
 bool color(const array<U,N>& g,U left,array<U,3>& col,int used){if(!left)return true;int v=-1,score=-1;unsigned ok=0;for(U s=left;s;s&=s-1){int w=low(s);unsigned a=0;for(int i=0;i<used;i++)if(!(g[w]&col[i]))a|=1u<<i;if(used<limit)a|=1u<<used;if(!a)return false;int sc=(3-pc(a))*32+pc(g[w]&left);if(sc>score){score=sc;v=w;ok=a;}}
   for(U s=ok;s;s&=s-1){int i=low(s);col[i]|=1u<<v;if(color(g,left^(1u<<v),col,max(used,i+1)))return true;col[i]^=1u<<v;}return false;
 }
 bool cover(K a){array<U,N> g{}; U all=(1u<<n)-1;for(int i=0;i<n;i++)g[i]=all^(1u<<i);for(int i=0;i<E;i++)if(a>>i&1){auto [u,v]=arcs[i];g[u]^=1u<<v;g[v]^=1u<<u;}array<U,3> col{};return color(g,all,col,0);}
 bool dfs(K kept){++nodes;if(cover(kept))return false;Clause best;bool has=false;
  for(auto& c:cls){Clause z;bool sat=false;for(K cyc:c){K r=cyc&~kept;if(!r){sat=true;break;}z.push_back(r);}if(sat)continue;
   sort(z.begin(),z.end(),[](K a,K b){int x=__builtin_popcountll((uint64_t)a)+__builtin_popcountll((uint64_t)(a>>64)),y=__builtin_popcountll((uint64_t)b)+__builtin_popcountll((uint64_t)(b>>64));return x!=y?x<y:a<b;});Clause mins;for(K v:z){bool red=false;for(K w:mins)if((v&w)==w){red=true;break;}if(!red)mins.push_back(v);}if(!has||mins.size()<best.size()){best=move(mins);has=true;if(best.size()==1)break;}}
  if(!has){witness=kept;found=true;return true;}for(K a:best)if(dfs(kept|a))return true;return false;
 }
 K mandatory(){K ans=0;for(auto&c:cls){K q=~K(0);for(K x:c)q&=x;ans|=q;}return ans;}
};
K unhex(string s){K x=0;for(char c:s)x=(x<<4)|(c<='9'?c-'0':c-'a'+10);return x;}
int suborientations(){int n,prev=0;string s;uint64_t total=0,passed=0,complex=0;while(cin>>n>>s){if(n<7)continue;if(n!=prev){if(prev)cerr<<"n="<<prev<<" count="<<passed<<" branch="<<complex<<" nodes="<<total<<"\n";prev=n;total=passed=complex=0;}Solver p(decode(n,unhex(s)));K mand=p.mandatory();if(p.cover(mand)){passed++;continue;}complex++;bool b=p.dfs(mand);total+=p.nodes;passed++;if(b){cout<<"WITNESS n="<<n<<" tour="<<s<<" kept="<<hex(p.witness)<<" arcs:";for(int i=0;i<p.E;i++)if(p.witness>>i&1)cout<<" "<<p.arcs[i].first<<","<<p.arcs[i].second;cout<<"\n";return 1;}}if(prev)cerr<<"n="<<prev<<" count="<<passed<<" branch="<<complex<<" nodes="<<total<<"\n";cout<<"NO WITNESS\n";return 0;}

int main(int argc,char**argv){assert(argc==2);string mode=argv[1];assert(mode=="enum"||mode=="sub");return mode=="enum"?enumerate():suborientations();}
