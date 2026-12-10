#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using H=array<int,6>;using U=uint64_t;
int ov(const H&a,const H&b){int s=0;for(int z=0;z<6;z++)s+=min(a[z],b[z]);return s;}
vector<H> all;void compositions(H h,int z,int left){if(z==5){h[z]=left;all.push_back(h);return;}for(int k=0;k<=left;k++){h[z]=k;compositions(h,z+1,left-k);}}
struct Graph{vector<H> h;vector<vector<U>> adj;int n,L;vector<int> order,wt;vector<int> stack,solution;uint64_t nodes=0,limit;bool limited=false;
Graph(vector<H> a,int color,uint64_t l):h(move(a)),n(h.size()),L((n+63)/64),limit(l){adj.assign(n,vector<U>(L));vector<int> deg(n);for(int i=0;i<n;i++)for(int j=0;j<i;j++){int o=ov(h[i],h[j]);if(o>=1&&o<=9){adj[i][j>>6]|=1ULL<<(j&63);adj[j][i>>6]|=1ULL<<(i&63);deg[i]++;deg[j]++;}}order.resize(n);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){return deg[i]>deg[j];});wt.resize(n);for(int i=0;i<n;i++)wt[i]=color<0?1:h[i][color];}
int first(const vector<U>&p){for(int w=0;w<L;w++)if(p[w])return w*64+__builtin_ctzll(p[w]);return -1;}
void clear(vector<U>&p,int i){p[i>>6]&=~(1ULL<<(i&63));}
bool has(const vector<U>&p,int i){return (p[i>>6]>>(i&63))&1;}
vector<U> initial(){vector<U> p(L,~0ULL);if(n%64)p.back()=(1ULL<<(n%64))-1;return p;}
// Greedy independent classes. Within a class, prefix bound uses maximum weight
// so far. Reverse branching covers all cliques exactly once.
void coloring(const vector<U>&p,vector<int>&v,vector<int>&bd){vector<U> rem=p;int base=0;while(first(rem)>=0){vector<U> avail=rem;int m=0;for(int i:order)if(has(avail,i)){v.push_back(i);m=max(m,wt[i]);bd.push_back(base+m);clear(rem,i);clear(avail,i);for(int w=0;w<L;w++)avail[w]&=~adj[i][w];}base+=m;}}
bool dfs(vector<U> p,int target){if(target<=0){solution=stack;return true;}if(nodes++>=limit){limited=true;return true;}vector<int>v,b;v.reserve(n);b.reserve(n);coloring(p,v,b);for(int k=(int)v.size()-1;k>=0;k--){if(b[k]<target)return false;int i=v[k];clear(p,i);vector<U> q(L);for(int w=0;w<L;w++)q[w]=p[w]&adj[i][w];stack.push_back(i);if(dfs(move(q),target-wt[i]))return true;stack.pop_back();}return false;}
int run(int target){bool ok=dfs(initial(),target);return limited?2:ok?1:0;}
};
vector<H> domain(const array<H,6>&g){vector<H> a;array<H,6> G=g;H caps={};int support[6]={};for(int b=0;b<6;b++){G[b][0]+=6;for(int z=0;z<6;z++)if(g[b][z]>0){caps[z]++;support[b]|=1<<z;}}for(int z=0;z<6;z++)caps[z]+=13;int req[64]={};for(int U=1;U<64;U++)for(int b=0;b<6;b++)if((support[b]&~U)==0)req[U]++;for(const H&h:all){bool ok=true;for(int z=0;z<6;z++)if(h[z]>caps[z]){ok=false;break;}if(!ok)continue;for(int b=0;b<6;b++){int v=ov(h,G[b]);if(v<1||v>9){ok=false;break;}}if(!ok)continue;for(int U=1;U<63;U++)if(req[U]){int s=0;for(int z=0;z<6;z++)if(U>>z&1)s+=h[z];if(s<req[U]){ok=false;break;}}if(ok)a.push_back(h);}return a;}
int main(int argc,char**argv){uint64_t lim=argc>1?stoull(argv[1]):10000000;compositions({},0,19);int E,M,idx=0,excluded=0,unknown=0;while(cin>>E>>M){array<H,6>g;for(auto&r:g)for(int &x:r)cin>>x;idx++;auto d=domain(g);bool excl=false;cerr<<"profile "<<idx<<" E "<<E<<" M "<<M<<" domain "<<d.size()<<"\n";for(int z=0;z<6&&!excl;z++){vector<H>a;int target=0;for(auto &h:d)if(h[z]>0)a.push_back(h);for(auto&r:g)target+=r[z];Graph graph(a,z,lim);int status=graph.run(target);cerr<<"  weight "<<z<<" target "<<target<<" n "<<a.size()<<" status "<<status<<" nodes "<<graph.nodes<<'\n';if(status==0)excl=true;else if(status==1){for(int&i:graph.wt)i=1;graph.nodes=0;graph.limited=false;graph.stack.clear();graph.solution.clear();status=graph.run(g[z][z]);cerr<<"  count "<<z<<" target "<<g[z][z]<<" status "<<status<<" nodes "<<graph.nodes<<'\n';if(status==0)excl=true;}}
if(!excl){Graph graph(d,-1,lim);int status=graph.run(13);cerr<<"  full status "<<status<<" nodes "<<graph.nodes<<'\n';if(status==0)excl=true;}
if(excl)excluded++;else{unknown++;cout<<E<<' '<<M;for(auto&r:g)for(int x:r)cout<<' '<<x;cout<<'\n';}}
cerr<<"FINAL "<<idx<<" excluded "<<excluded<<" unresolved "<<unknown<<'\n';}
