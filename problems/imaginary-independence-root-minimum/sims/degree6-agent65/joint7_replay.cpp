// Exhaustive row-partition splitting for a seven-vertex dense cluster.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
using namespace std; using I=int64_t;using Z=__int128_t;using V=array<I,4>;
const int K=7,N=1<<K,R=10;const I INF=I(1)<<60;
int pc(int s){return __builtin_popcount((unsigned)s);} V X(V a){return {-a[3],a[0],a[1]-3*a[3],a[2]};} V add(V a,V b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
I dot(V a,V b){Z v=0;for(int i=0;i<4;i++)v+=Z(a[i])*b[i];assert(-INF<v&&v<INF);return I(v);}
struct Dir{V w; I base;I W[K+1][R+1],mn[K+1][R+1][R+1];};
vector<Dir> dirs;vector<int> cs;vector<uint64_t> hits;V B[K+1][R+1];int kind;
// cost[t][S][p][d] combines all clique terms whose intersection with assigned columns equals S.
struct Job{array<int,K> deg;vector<int> ord;vector<I> base;vector<I> cost[K+1];vector<uint8_t> good[K+1];uint64_t nodes[K+1]={};uint64_t leaves=0;int width=0;uint64_t limit=0;bool capped=false;
 I* table(int t,int s,int p){return cost[t].data()+((s*(R+1)+p)*width);}
 bool valid(int t,int s,int p){return good[t][s*(R+1)+p];}
 bool precheck(){
  // Necessary interval bounds from the complete degree profile, before any columns are split.
  struct Term{int j,l,h;};vector<Term> terms;
  for(int T:cs){int l=0,h=R-pc(T);for(int u=0;u<K;u++)if(T>>u&1)l+=deg[u],h=min(h,deg[u]);l=max(0,l-(pc(T)-1)*R);if(l>h)return true;terms.push_back({pc(T),l,h});}
  for(int j=0;j<(int)dirs.size();j++){
   auto&d=dirs[j];I z=d.base;for(auto q:terms)z+=d.mn[q.j][q.l][q.h];
   if(kind==8)for(int u=5;u<7;u++)z+=min<I>(0,d.mn[2][0][min(deg[u],R-2)]/2);
   if(z>0){hits[j]++;return true;}
  }return false;
 }
 void build(int maxdirs){
  // Sort directions by their normalized initial score, then retain strongest subset for internal nodes.
  vector<pair<I,int>> rank;for(int j=0;j<(int)dirs.size();j++){
   auto&d=dirs[j];I z=d.base;for(int T:cs){int l=0,h=R-pc(T);for(int u=0;u<K;u++)if(T>>u&1)l+=deg[u],h=min(h,deg[u]);l=max(0,l-(pc(T)-1)*R);if(l>h){rank.emplace_back(INF,j);break;}z+=d.mn[pc(T)][l][h];}if(!rank.empty()&&rank.back().second==j&&rank.back().first==INF)continue;
   if(kind==8)for(int u=5;u<7;u++)z+=min<I>(0,d.mn[2][0][min(deg[u],R-2)]/2);
   rank.emplace_back(z,j);
  }
  sort(rank.begin(),rank.end(),greater<>());for(auto [v,j]:rank)if((int)ord.size()<maxdirs)ord.push_back(j);width=ord.size();assert(width>0);base.resize(width);
  for(int j=0;j<width;j++){auto&d=dirs[ord[j]];base[j]=d.base;if(kind==8)for(int u=5;u<7;u++)base[j]+=min<I>(0,d.mn[2][0][min(deg[u],R-2)]/2);}
  for(int t=0;t<=K;t++){
   int n=1<<t;cost[t].assign(n*(R+1)*width,0);good[t].assign(n*(R+1),1);
   for(int T:cs){int a=T&(n-1),rem=T^a,s=pc(T);int miss=0,upper=R-s;for(int u=t;u<K;u++)if(rem>>u&1)miss+=R-deg[u],upper=min(upper,deg[u]);
    for(int p=0;p<=R;p++){int lo=max(0,p-miss),hi=min(p,upper);if(lo>hi){good[t][a*(R+1)+p]=0;continue;}I* dest=table(t,a,p);for(int j=0;j<width;j++)dest[j]+=dirs[ord[j]].mn[s][lo][hi];}
   }
  }
 }
 bool prune(int t,const int* p){
  int n=1<<t;for(int s=0;s<n;s++)if(!valid(t,s,p[s]))return true;
  // Probe the highest-ranked directions first, then all directions if necessary.
  for(int j=0;j<width;j++){
   I z=base[j];for(int s=0;s<n;s++)z+=table(t,s,p[s])[j];if(z>0){hits[ord[j]]++;return true;}
  }return false;
 }
 void dfs(int t,const int* pop,const int* p){
  if(capped)return;++nodes[t];if(limit && nodes[t]>=limit){capped=true;return;}if(prune(t,p))return;
  if(t==K){
   // Check every supplied direction at the leaf; retain full residue and representative population.
   V v{};for(int T:cs)v=add(v,B[pc(T)][p[T]]);
   for(int j=0;j<(int)dirs.size();j++){auto&d=dirs[j];I z=d.base+420*dot(v,d.w);if(kind==8)for(int u=5;u<7;u++)z+=min<I>(0,d.mn[2][0][min(deg[u],R-2)]/2);if(z>0){hits[j]++;return;}}
   leaves++;if(leaves<=3){cout<<"LIVE";for(int d:deg)cout<<' '<<d;cout<<" residue";for(I x:v)cout<<' '<<x;cout<<" rows";for(int s=0;s<N;s++)for(int i=0;i<pop[s];i++)cout<<' '<<s;cout<<'\n';}return;
  }
  int n=1<<t,x[N]={},np[N]={},pp[N]={},suf[N+1]={};vector<int> active;for(int s=0;s<n;s++)if(pop[s])active.push_back(s);for(int i=(int)active.size()-1;i>=0;i--)suf[i]=suf[i+1]+pop[active[i]];
  auto split=[&](auto&&self,int i,int left)->void{
   if(capped)return;if(i==(int)active.size()){
    assert(left==0);for(int s=0;s<n;s++){np[s]=pop[s]-x[s];np[s+n]=x[s];pp[s]=p[s];pp[s+n]=x[s];}
    for(int j=0;j<t;j++)for(int s=0;s<n;s++)if(!(s>>j&1))pp[n+s]+=pp[n+(s|(1<<j))];
    dfs(t+1,np,pp);return;
   }
   int s=active[i];int lo=max(0,left-suf[i+1]),hi=min(pop[s],left);for(int v=lo;v<=hi;v++){x[s]=v;self(self,i+1,left-v);}x[s]=0;
  };split(split,0,deg[t]);
 }
};
int main(int argc,char**argv){
 assert(argc>=2);ifstream in(argv[1]);assert(in);int nd,np;in>>kind>>nd>>np;assert(in&&(kind==7||kind==8)&&nd>0&&np>0);int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):np,md=argc>4?atoi(argv[4]):32;uint64_t lim=argc>5?strtoull(argv[5],0,10):0;
 B[0][0]={1,0,0,0};for(int p=1;p<=R;p++)B[0][p]=add(B[0][p-1],X(B[0][p-1]));for(int s=1;s<=K;s++)for(int p=0;p<=R;p++)B[s][p]=X(B[s-1][p]);for(int T=1;T<N;T++)if(kind==7||(T&96)!=96)cs.push_back(T);
 for(int j=0;j<nd;j++){Dir d;for(auto&x:d.w)in>>x;in>>d.base;assert(in&&-INF<d.base&&d.base<INF);for(I x:d.w)assert(-10000000<=x&&x<=10000000);for(int s=1;s<=K;s++)for(int p=0;p<=R;p++)d.W[s][p]=420*dot(d.w,B[s][p]);for(int s=1;s<=K;s++)for(int p=0;p<=R;p++){I z=INF;for(int q=p;q<=R;q++)d.mn[s][p][q]=z=min(z,d.W[s][q]);}dirs.push_back(d);}
 hits.assign(dirs.size(),0);uint64_t tot[K+1]={},leaves=0,caps=0,closed=0,preclosed=0;auto begin=chrono::steady_clock::now();
 for(int i=0;i<np;i++){Job J;for(auto&x:J.deg){in>>x;assert(in&&0<=x&&x<R);}if(i<start||i>=end)continue;J.limit=lim;if(J.precheck()){closed++;preclosed++;continue;}J.build(md);int pop[N]={R},p[N]={R};J.dfs(0,pop,p);for(int t=0;t<=K;t++)tot[t]+=J.nodes[t];leaves+=J.leaves;caps+=J.capped;closed+=(!J.capped&&!J.leaves);cout<<"PROFILE "<<i<<" degrees";for(int x:J.deg)cout<<' '<<x;cout<<" nodes";for(auto x:J.nodes)cout<<' '<<x;cout<<" live "<<J.leaves<<" capped "<<J.capped<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<'\n';cout.flush();}
 cout<<"TOTAL "<<start<<' '<<min(end,np)<<" closed "<<closed<<" preclosed "<<preclosed<<" leaves "<<leaves<<" caps "<<caps<<" nodes";for(auto x:tot)cout<<' '<<x;cout<<'\n';for(int j=0;j<(int)hits.size();j++)if(hits[j])cout<<"HIT "<<j<<' '<<hits[j]<<'\n';
}
