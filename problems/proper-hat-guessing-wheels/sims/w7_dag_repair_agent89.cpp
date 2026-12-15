// Exact W7 synthesis conditioned on topological orders for selected seed-compatible pairs.
#include <algorithm>
#include <array>
#include <cassert>
#include <bitset>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Table=array<int,8>;
const string seed[7]={"6666636666765455472526677233664723444472346646234","6666742666364375257526665622634374453437436665652","6656325644544166561557612121637333374777456666343","6766632716771161166117117711611161177777356166642","7455354645631174527116161111616111177277726366636","4322333511531141124115115311411241153222224322333","5555444511113141111413363331212223221233313422232"};
int guess(int h,int i,int a,int b){return (seed[i][7*((a^h)-1)+(b^h)-1]-'0')^h;}
int view(int i,int a,int b){return 64*i+8*a+b;}
int node(int i,int a,int x){return 64*i+8*a+x;}
struct Demand{int h,k,x;};
struct Option{Mask cov;Table out;int edits,id;};
struct View{vector<Demand> must,open;vector<Option> options;};
struct Pair{int h,k;};
array<View,448> V;
vector<Pair> open;
array<array<array<int,8>,28>,448> bitno;
vector<vector<int>> clauses;
int vars=0;
long long words=0,omitted=0,impossible=0;
vector<int> palette(int h,int k){vector<int>d;for(int x=0;x<8;++x)if(x!=h&&x!=k)d.push_back(x);return d;}
bool seed_miss(int h,int k,int i,int a,int x,int b){return guess(h,i,a,b)!=x&&guess(k,i,a,b)!=x;}
void rank_pair(int h,int k,mt19937_64 &rng,int method,ostream& rankout){
 auto D=palette(h,k); array<vector<int>,448> edges;array<int,448> deg{},rank;rank.fill(-1);vector<int> active,order;
 for(int i=0;i<7;++i)for(int a:D)for(int x:D)if(a!=x){int s=node(i,a,x);active.push_back(s);for(int b:D)if(b!=x&&seed_miss(h,k,i,a,x,b)){int t=node((i+1)%7,x,b);edges[s].push_back(t);deg[t]++;}}
 vector<int> ready;for(int s:active)if(!deg[s])ready.push_back(s);
 int n=0;
 while(!ready.empty()){
  int ix=0;
  if(method==0)ix=min_element(ready.begin(),ready.end())-ready.begin();
  else if(method==1)ix=rng()%ready.size();
  else if(method==2)ix=max_element(ready.begin(),ready.end(),[&](int a,int b){return edges[a].size()<edges[b].size();})-ready.begin();
  else ix=max_element(ready.begin(),ready.end())-ready.begin();
  int s=ready[ix];ready.erase(ready.begin()+ix);rank[s]=n++;order.push_back(s);
  for(int t:edges[s])if(!--deg[t])ready.push_back(t);
 }
 assert(n==210);
 array<bitset<448>,448> reach;
 if(method==4)for(auto it=order.rbegin();it!=order.rend();++it){int s=*it;for(int t:edges[s]){reach[s].set(t);reach[s]|=reach[t];}}
 rankout<<h<<' '<<k;for(int s:active)rankout<<' '<<s<<':'<<rank[s];rankout<<'\n';
 for(int i=0;i<7;++i)for(int a:D)for(int x:D)if(a!=x)for(int b:D)if(b!=x){
  if(method==4?reach[node((i+1)%7,x,b)].test(node(i,a,x)):rank[node(i,a,x)]>=rank[node((i+1)%7,x,b)]){
   assert(!seed_miss(h,k,i,a,x,b));V[view(i,a,b)].must.push_back({h,k,x});
  }
 }
}
void enumerate_view(int i,int a,int b){
 auto &v=V[view(i,a,b)];vector<int> H;for(int h=0;h<8;++h)if(h!=a&&h!=b)H.push_back(h);
 array<int,8> inc{};for(auto d:v.must){inc[d.h]++;inc[d.k]++;}
 sort(H.begin(),H.end(),[&](int h,int k){return inc[h]>inc[k];});
 Table g;g.fill(-1);map<Mask,Option> candidates;
 auto rec=[&](auto&&self,int j,int edits)->void{
  if(j==(int)H.size()){
   Mask m=0;for(int z=0;z<(int)v.open.size();++z){auto d=v.open[z];if(g[d.h]==d.x||g[d.k]==d.x)m|=Mask(1)<<z;}
   auto it=candidates.find(m);if(it==candidates.end()||edits<it->second.edits)candidates[m]=Option{m,g,edits,0};return;
  }
  int h=H[j];for(int x:H)if(x!=h){g[h]=x;bool ok=true;
   for(auto d:v.must)if(g[d.h]>=0&&g[d.k]>=0&&g[d.h]!=d.x&&g[d.k]!=d.x){ok=false;break;}
   if(ok)self(self,j+1,edits+(x!=guess(h,i,a,b)));
   g[h]=-1;
  }
 };
 assert(v.open.size()<64);rec(rec,0,0);assert(!candidates.empty());
 vector<Option> cand;for(auto [m,o]:candidates)cand.push_back(o);
 sort(cand.begin(),cand.end(),[](auto u,auto w){return __builtin_popcountll(u.cov)>__builtin_popcountll(w.cov);});
 for(auto o:cand){bool dominated=false;for(auto p:v.options)if((o.cov&p.cov)==o.cov){dominated=true;break;}if(!dominated)v.options.push_back(o);}
 assert(!v.options.empty());
 if(v.options.size()>1){vector<int> c;for(auto &o:v.options){o.id=++vars;c.push_back(o.id);}clauses.push_back(c);if(c.size()<=6){for(size_t j=0;j<c.size();++j)for(size_t k=j+1;k<c.size();++k)clauses.push_back({-c[j],-c[k]});}else{int s=++vars;clauses.push_back({-c[0],s});for(size_t j=1;j+1<c.size();++j){int t=++vars;clauses.push_back({-c[j],t});clauses.push_back({-s,t});clauses.push_back({-c[j],-s});s=t;}clauses.push_back({-c.back(),-s});}}
}
void add_pair_words(int idx){
 auto p=open[idx];auto D=palette(p.h,p.k);array<int,7>w;
 auto rec=[&](auto&&self,int i)->void{
  if(i==7){if(w[0]==w[6])return;++words;vector<int> cl;
   for(int j=0;j<7;++j){int v=view(j,w[(j+6)%7],w[(j+1)%7]);int z=bitno[v][idx][w[j]];assert(z>=0);auto &opts=V[v].options;bool all=true;
    for(auto &o:opts)if(!(o.cov>>z&1)){all=false;break;}
    if(all){++omitted;return;}
    for(auto &o:opts)if(o.cov>>z&1){assert(o.id);cl.push_back(o.id);}
   }
   sort(cl.begin(),cl.end());cl.erase(unique(cl.begin(),cl.end()),cl.end());if(cl.empty()){++impossible;cout<<"IMPOSSIBLE "<<p.h<<p.k<<" ";for(int x:w)cout<<x;cout<<"\n";}clauses.push_back(move(cl));return;
  }
  for(int x:D)if(!i||w[i-1]!=x){w[i]=x;self(self,i+1);}
 };rec(rec,0);
}
int main(int argc,char**argv){
 if(argc<4){cerr<<"usage: generator PREFIX METHOD RNG_SEED [SKIP_GOOD_PAIR_BITS=0] [EXACT_PAIR_BITS=0]\n";return 2;}
 string prefix=argv[1];int method=stoi(argv[2]);mt19937_64 rng(stoull(argv[3]));
 uint32_t skip=argc>4?stoul(argv[4]):0,exact=argc>5?stoul(argv[5]):0;int pairid=0;
 ofstream rankout(prefix+".ranks");
 for(int h=0;h<8;++h)for(int k=h+1;k<8;++k,++pairid){
  if((h^k)==4||(exact>>pairid&1))open.push_back({h,k});
  if((h^k)!=4&&!(skip>>pairid&1))rank_pair(h,k,rng,method,rankout);
 }
 for(auto &v:bitno)for(auto &p:v)p.fill(-1);
 for(int idx=0;idx<(int)open.size();++idx){auto p=open[idx];auto D=palette(p.h,p.k);for(int i=0;i<7;++i)for(int a:D)for(int b:D)for(int x:D)if(x!=a&&x!=b){int v=view(i,a,b);bitno[v][idx][x]=V[v].open.size();V[v].open.push_back({p.h,p.k,x});}}
 int fixed=0,maxopts=0,totalopts=0,totalmust=0;
 for(int i=0;i<7;++i)for(int a=0;a<8;++a)for(int b=0;b<8;++b){auto &v=V[view(i,a,b)];enumerate_view(i,a,b);int n=v.options.size();fixed+=n==1;maxopts=max(maxopts,n);totalopts+=n;totalmust+=v.must.size();}
 int localclauses=clauses.size();for(int idx=0;idx<(int)open.size();++idx)add_pair_words(idx);
 ofstream cnf(prefix+".cnf");cnf<<"p cnf "<<vars<<' '<<clauses.size()<<'\n';for(auto &c:clauses){for(int x:c)cnf<<x<<' ';cnf<<"0\n";}
 ofstream options(prefix+".options");for(int v=0;v<448;++v){options<<v<<' '<<V[v].options.size()<<'\n';for(auto o:V[v].options){options<<o.id<<' ';for(int x:o.out)options<<x<<' ';options<<'\n';}}
 cout<<"open="<<open.size()<<" rank demands="<<totalmust<<" fixed views="<<fixed<<" total options="<<totalopts<<" max options="<<maxopts<<" variables="<<vars<<" local clauses="<<localclauses<<" words="<<words<<" omitted="<<omitted<<" impossible="<<impossible<<" clauses="<<clauses.size()<<'\n';
}
