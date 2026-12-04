// Self-contained C++17 exhaustive cubic-bipartite indicated-domination census.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Graph=vector<Mask>;
int bit(Mask m){return __builtin_ctz(m);}
int pop(Mask m){return __builtin_popcount(m);}
Mask full(int n){return (Mask(1)<<n)-1;}
void add(Graph &g,int x,int y){assert(x!=y && !(g[x]>>y&1));g[x]|=Mask(1)<<y;g[y]|=Mask(1)<<x;}
void rem(Graph &g,int x,int y){assert(g[x]>>y&1);g[x]^=Mask(1)<<y;g[y]^=Mask(1)<<x;}
vector<int> bip(const Graph&g){vector<int> b(g.size(),-1);for(int root=0;root<(int)g.size();root++)if(b[root]<0){b[root]=0;vector<int> q{root};for(size_t i=0;i<q.size();i++){int x=q[i];for(Mask m=g[x];m;m&=m-1){int y=bit(m);if(b[y]<0)b[y]=b[x]^1,q.push_back(y);else assert(b[y]!=b[x]);}}}return b;}
// Isomorphism-invariant initial distance profile, equitable refinement,
// and complete individualization. Only exact twins are pruned.
using Colors=array<int,30>;
struct Canon {
 const Graph &g;int n;string best;Canon(const Graph &gg):g(gg),n(gg.size()){}
 int refine(Colors &c,int k){for(;;){array<pair<unsigned,int>,30> z;for(int x=0;x<n;x++){int d[3],i=0;for(Mask m=g[x];m;m&=m-1)d[i++]=c[bit(m)];assert(i==3);sort(d,d+3);unsigned key=(unsigned(c[x])<<15)|(unsigned(d[0])<<10)|(unsigned(d[1])<<5)|unsigned(d[2]);z[x]={key,x};}sort(z.begin(),z.begin()+n);int l=0;for(int i=0;i<n;i++){if(i&&z[i].first!=z[i-1].first)l++;c[z[i].second]=l;}l++;if(l==k)return l;k=l;}}
 void rec(Colors c,int k){k=refine(c,k);if(k==n){int p[30];for(int i=0;i<n;i++)p[c[i]]=i;string s;for(int i=1;i<n;i++)for(int j=0;j<i;j++)s+=char('0'+((g[p[i]]>>p[j])&1));if(best.empty()||s<best)best=move(s);return;}int sizes[30]={};for(int i=0;i<n;i++)sizes[c[i]]++;int cell=-1;for(int i=0;i<k;i++)if(sizes[i]>1&&(cell<0||sizes[i]<sizes[cell]))cell=i;Mask twinSeen[30];int used=0;for(int x=0;x<n;x++)if(c[x]==cell){bool duplicate=false;for(int i=0;i<used;i++)if(twinSeen[i]==g[x])duplicate=true;if(duplicate)continue;twinSeen[used++]=g[x];Colors d=c;for(int y=0;y<n;y++)if(c[y]>cell||(c[y]==cell&&y!=x))d[y]++;rec(d,k+1);}}
 string run(){array<pair<array<int,90>,int>,30> keys;for(int x=0;x<n;x++){array<int,90> a{};Mask prev=Mask(1)<<x,visited=prev;int level=0;while(prev){Mask next=0;for(Mask m=prev;m;m&=m-1)next|=g[bit(m)];next&=~visited;for(Mask m=next;m;m&=m-1){int k=pop(g[bit(m)]&prev);assert(k>=1&&k<=3);a[3*level+k-1]++;}visited|=next;prev=next;level++;}assert(visited==full(n));keys[x]={a,x};}sort(keys.begin(),keys.begin()+n);Colors c{};int k=0;for(int i=0;i<n;i++){if(i&&keys[i].first!=keys[i-1].first)k++;c[keys[i].second]=k;}rec(c,k+1);return best;}
};
string canonical(const Graph&g){return Canon(g).run();}
Graph decode(int n,const string&s){Graph g(n);int k=0;assert(s.size()==size_t(n*(n-1)/2));for(int i=1;i<n;i++)for(int j=0;j<i;j++){assert(s[k]=='0'||s[k]=='1');if(s[k++]=='1')add(g,i,j);}for(Mask m:g)assert(pop(m)==3);return g;}
Graph puncture(const Graph&g,int v){int n=g.size();Graph h(n-1);for(int i=0;i<n;i++)if(i!=v)for(int j=0;j<i;j++)if(j!=v&&(g[i]>>j&1))add(h,i-(i>v),j-(j>v));return h;}
set<string> generate(const vector<string>&prev,int n){set<string> next;for(const string&s:prev){auto g=decode(n-2,s);auto b=bip(g);vector<pair<int,int>> e;for(int a=0;a<n-2;a++)if(b[a]==0)for(Mask m=g[a];m;m&=m-1)e.emplace_back(a,bit(m));for(size_t i=0;i<e.size();i++)for(size_t j=0;j<i;j++){auto[a,b]=e[i];auto[c,d]=e[j];if(a==c||b==d)continue;Graph h=g;h.resize(n);rem(h,a,b);rem(h,c,d);add(h,n-2,b);add(h,n-2,d);add(h,a,n-1);add(h,c,n-1);add(h,n-2,n-1);next.insert(canonical(h));}}return next;}
// Exact threshold minimax. lo and hi are sound bounds, not heuristic scores.
struct Game {
 int n; vector<Mask>N; Mask A=0,B=0,ports=0,core=0; bool robust=false;
 vector<int8_t> lo,hi; vector<Mask> touched;
 Game(int nn):n(nn),lo(size_t(1)<<n,-1),hi(size_t(1)<<n,-1){}
 void reset(const Graph&g,bool r=false){assert(g.size()==size_t(n));for(auto u:touched){lo[u]=hi[u]=-1;}touched.clear();N=g;robust=r;A=B=ports=0;auto b=bip(g);for(int x=0;x<n;x++){if(b[x])B|=Mask(1)<<x;else A|=Mask(1)<<x;N[x]|=Mask(1)<<x;if(pop(g[x])<3)ports|=Mask(1)<<x;}core=robust?(full(n)^ports):full(n);}
 int lower(Mask u){return max(pop(u&A&core),pop(u&B&core));}
 bool atmost(Mask u,int k){if(k<0)return false;if(lo[u]>=0){if(lo[u]>k)return false;if(hi[u]<=k)return true;}else {int l=lower(u),h=pop(u&core);if(l>k)return false;if(h<=k)return true;lo[u]=l;hi[u]=h;touched.push_back(u);}
  if(robust)for(Mask p=u&ports;p;p&=p-1)if(atmost(u^(p&-p),k)){hi[u]=min(int(hi[u]),k);return true;}
  array<pair<int,int>,30> cand;int cnt=0;int rl[30],rs[30];for(int x=0;x<n;x++){Mask v=u&~N[x];rl[x]=lo[v]>=0?lo[v]:lower(v);rs[x]=pop(v&core);}
  for(Mask p=u;p;p&=p-1){int x=bit(p),l=0,h=0;for(Mask m=N[x];m;m&=m-1){int y=bit(m);l=max(l,rl[y]);h=max(h,rs[y]);}if(l>=k)continue;cand[cnt++]={h,x};}
  sort(cand.begin(),cand.begin()+cnt);
  for(int i=0;i<cnt;i++){int x=cand[i].second;array<pair<int,int>,4> ans;int ct=0;for(Mask m=N[x];m;m&=m-1){int y=bit(m);ans[ct++]={-(32*rl[y]+rs[y]),y};}sort(ans.begin(),ans.begin()+ct);bool good=true;for(int j=0;j<ct;j++)if(!atmost(u&~N[ans[j].second],k-1)){good=false;break;}if(good){hi[u]=min(int(hi[u]),k);return true;}}
  lo[u]=max(int(lo[u]),k+1);return false;}
 int exact(Mask u){int k=lower(u);while(!atmost(u,k))++k;return k;}
};
// Usage: frontier seed OR frontier generate|full|residual|robust N INPUT START END
// Input has one canonical adjacency code per line (optional trailing fields).
// Slice is zero-based half-open. Merge generate outputs with sort -u.
int main(int argc,char**argv){string action=argv[1];if(action=="seed"){Graph g(6);for(int i=0;i<3;i++)for(int j=3;j<6;j++)add(g,i,j);cout<<canonical(g)<<"\n";return 0;}assert(argc==6);int n=atoi(argv[2]),start=atoi(argv[4]),end=atoi(argv[5]);assert(n>=6&&n<=28&&n%2==0&&start>=0&&start<=end);ifstream in(argv[3]);assert(in);string line;vector<string> rows;int idx=0;while(getline(in,line)){if(idx>=end)break;if(idx++<start)continue;rows.push_back(line.substr(0,line.find(' ')));}if(action=="generate"){for(auto &s:generate(rows,n))cout<<s<<"\n";return 0;}
 Game game(n);Game rg(action=="robust"?n-1:1);map<int,int> hist;idx=start;for(auto &s:rows){auto g=decode(n,s);game.reset(g);if(action=="full"){int v=game.exact(full(n));hist[v]++;cout<<s<<" "<<v<<"\n";}else if(action=="residual"||action=="robust"){for(int x=0;x<n;x++){int v=game.exact(full(n)&~game.N[x]);if(action=="robust"){rg.reset(puncture(g,x),true);int w=rg.exact(full(n-1));assert(w<=v);hist[w]++;cout<<idx<<" "<<x<<" "<<v<<" "<<w<<"\n";}else {hist[v]++;cout<<idx<<" "<<x<<" "<<v<<"\n";}}}else return 2;idx++;}cerr<<action<<" n="<<n<<" start="<<start<<" end="<<end<<" count="<<rows.size()<<" histogram=";for(auto [v,c]:hist)cerr<<v<<":"<<c<<" ";cerr<<"\n";return 0;}
