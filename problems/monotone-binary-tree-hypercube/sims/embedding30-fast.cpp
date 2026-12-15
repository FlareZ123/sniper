#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <queue>
#include <random>
#include <stdexcept>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint64_t;
const Mask NONE=~Mask(0);
static uint64_t C[65][65],T[65][65];
static int pop(Mask x){return __builtin_popcountll(x);}
static Mask bit(Mask x){return x&-x;}
static uint64_t mix(uint64_t x){x+=0x9e3779b97f4a7c15ull;x=(x^(x>>30))*0xbf58476d1ce4e5b9ull;x=(x^(x>>27))*0x94d049bb133111ebull;return x^(x>>31);}
static void init(int n){for(int i=0;i<=n;++i){C[i][0]=1;for(int j=1;j<=i;++j)C[i][j]=C[i-1][j-1]+C[i-1][j];for(int j=0;j<=n;++j)T[i][j]=(j?T[i][j-1]:0)+C[i][j];}}
// Perfect colex rank, split into two precomputed lookup tables.
struct Ranker{
 int n,b,H;Mask loMask;vector<uint8_t> pc,ph;vector<uint64_t> low,high,off;
 Ranker(int n):n(n),b(n/2),H(n-b),loMask((Mask(1)<<b)-1),pc(size_t(1)<<b),ph(size_t(1)<<H),low(pc.size()),high(ph.size()*(b+1)),off(n+1){
  for(Mask s=0;s<pc.size();++s){pc[s]=pop(s);int j=0;uint64_t z=0;for(Mask t=s;t;t-=bit(t))z+=C[__builtin_ctzll(t)][++j];low[s]=z;}
  for(Mask s=0;s<ph.size();++s){ph[s]=pop(s);for(int a=0;a<=b;++a){int j=a;uint64_t z=0;for(Mask t=s;t;t-=bit(t))z+=C[b+__builtin_ctzll(t)][++j];high[s*(b+1)+a]=z;}}
  for(int j=1;j<=n;++j)off[j]=off[j-1]+C[n][j-1];
 }
 uint64_t rank(Mask s)const{auto l=s&loMask,h=s>>b;return low[l]+high[h*(b+1)+pc[l]];}
 uint64_t tailRank(Mask s)const{auto l=s&loMask,h=s>>b;return low[l]+high[h*(b+1)+pc[l]]+off[pc[l]+ph[h]];}
};
struct Owners{
 const Ranker& R;bool tail,dense;vector<int> a;unordered_map<Mask,int> h;
 Owners(const Ranker& R,int weight,int L,bool tail):R(R),tail(tail){uint64_t size=tail?T[R.n][weight]:C[R.n][weight];dense=size<=max<uint64_t>(1<<20, min<uint64_t>(150000000,8ull*L));if(dense)a.assign(size,-1);else h.reserve(size_t(L)*2);}
 uint64_t idx(Mask x)const{return tail?R.tailRank(x):R.rank(x);}
 int get(Mask x)const{if(dense)return a[idx(x)];auto i=h.find(x);return i==h.end()?-1:i->second;}
 void set(Mask x,int u){if(dense)a[idx(x)]=u;else if(u<0)h.erase(x);else h[x]=u;}
};
// Enumerate all subsets of Q of size at most r, in exact arithmetic.
template<class F> void smallSubsets(Mask Q,int r,F&& f){
 if(pop(Q)<=r){for(Mask s=Q;;s=(s-1)&Q){f(s);if(!s)break;}return;}
 auto go=[&](auto&&self,Mask rest,Mask s,int b)->void{f(s);if(!b)return;while(rest){Mask x=bit(rest);rest^=x;self(self,rest,s|x,b-1);}};go(go,Q,0,r);
}
// All edges in the layer bipartite graph. Internal edges delete exactly one bit;
// final edges delete any nonempty subset. Masks represent missing coordinates.
template<class F> bool neighbors(Mask Q,bool last,F&& f){
 for(Mask t=Q;t;t-=bit(t))if(f(Q^bit(t)))return true;
 if(last){for(Mask s=(Q-1)&Q;;s=(s-1)&Q){if(pop(Q^s)>1&&f(s))return true;if(!s)break;}}
 return false;
}
int main(int argc,char**argv){
 if(argc!=7){cerr<<"usage: embedding30 n d seed pair_cutoff sweeps spread (0/1)\n";return 2;}
 int n=atoi(argv[1]),d=atoi(argv[2]),pairCut=atoi(argv[4]),sweeps=atoi(argv[5]);bool spread=atoi(argv[6]);uint64_t seed=stoull(argv[3]);
 if(n<2||n>40||d<1||d>=n||d>26||pairCut<0||sweeps<0)return 2;
 init(n);int r=n-d;Ranker R(n);mt19937_64 gen(seed);Mask full=(Mask(1)<<n)-1;
 vector<Mask> layer{full},all{full};all.reserve((Mask(1)<<(d+1))-1);int used=0;
 vector<int> cover;vector<uint64_t> rewards(1<<20);
 for(size_t i=0;i<rewards.size();++i){uint64_t t=i+1;rewards[i]=1000000000ull/t/t;}
 if(spread){if(T[n][r]>150000000){cerr<<"spread tail too large\n";return 2;}cover.assign(T[n][r],0);}
 auto add=[&](Mask Q,int delta){smallSubsets(Q,r,[&](Mask s){auto& a=cover[R.tailRank(s)];a+=delta;assert(a>=0);});};
 auto exactScore=[&](Mask Q){uint64_t z=0;smallSubsets(Q,r,[&](Mask s){z+=rewards[min<size_t>(cover[R.tailRank(s)],rewards.size()-1)];});return z;};
 for(int k=1;k<=d;++k){
  bool last=k==d,pair=spread&&!last&&k<=pairCut,exact=spread&&!last&&!pair;int L=2*layer.size();
  vector<Mask> match(L,NONE);
  if(!last&&used+L<=n){for(int u=0;u<L;++u)match[u]=layer[u/2]^(Mask(1)<<(used++));}
  else{
   Owners owner(R,n-k,L,last);vector<int> order(L),dist(L),cursor(last?0:L);iota(order.begin(),order.end(),0);shuffle(order.begin(),order.end(),gen);
   vector<Mask> scan(last?0:L);int count=0;
   vector<uint8_t> dead(last?T[n][r]:0);
   vector<int> rightLevel(last?T[n][r]:0,-1);
   auto freeSub=[&](auto&&self,Mask v)->Mask{
    auto idx=R.tailRank(v);if(dead[idx])return NONE;if(owner.get(v)<0)return v;
    for(Mask t=v;t;t-=bit(t)){Mask w=self(self,v^bit(t));if(w!=NONE)return w;}
    dead[idx]=1;return NONE;
   };
   auto score=[&](Mask Q)->uint64_t{if(exact)return exactScore(Q);if(pair){uint64_t z=0;for(Mask s:match)if(s!=NONE)z+=T[pop(Q&s)][r];return UINT64_MAX-z;}return 0;};
   auto choose=[&](int u)->Mask{
    Mask Q=layer[u/2],best=NONE;uint64_t bv=0,tie=0;
    if(last){ // Prefer minimally changed leaves; then arbitrary strict subsets.
     for(Mask t=Q;t;t-=bit(t)){Mask v=Q^bit(t);if(owner.get(v)<0)return v;}
     for(Mask t=Q;t;t-=bit(t)){Mask v=freeSub(freeSub,Q^bit(t));if(v!=NONE)return v;}return NONE;
    }
    for(Mask t=Q;t;t-=bit(t)){Mask v=Q^bit(t);if(owner.get(v)>=0)continue;uint64_t val=score(v),tv=mix(v^(seed*0x9e3779b97f4a7c15ull)^(uint64_t(u)<<32)^uint64_t(k));if(best==NONE||val>bv||(val==bv&&tv>tie)){best=v;bv=val;tie=tv;}}
    return best;
   };
   for(int u:order){Mask v=choose(u);if(v==NONE)continue;match[u]=v;owner.set(v,u);if(exact)add(v,1);++count;}
   bool repaired=count<L;
   // Final graph is the transitive strict-downset graph of uniform parent
   // complements. Compress each HK phase by visiting each lower subset once
   // at its minimum left distance, and caching exhausted descendant searches.
   if(last){
    cerr<<"final greedy "<<count<<"/"<<L<<"\n";
    int phase=0;
    while(count<L){
     fill(dist.begin(),dist.end(),-1);fill(rightLevel.begin(),rightLevel.end(),-1);queue<int> q;
     for(int u=0;u<L;++u)if(match[u]==NONE){dist[u]=0;q.push(u);}
     int shortest=L+1;
     auto visit=[&](auto&&self,Mask v,int ell)->void{
      auto idx=R.tailRank(v);if(rightLevel[idx]>=0)return;rightLevel[idx]=ell;
      int w=owner.get(v);if(w<0)shortest=min(shortest,ell+1);else if(dist[w]<0){dist[w]=ell+1;q.push(w);}
      for(Mask t=v;t;t-=bit(t))self(self,v^bit(t),ell);
     };
     while(!q.empty()){
      int u=q.front();q.pop();if(dist[u]>=shortest)continue;Mask Q=layer[u/2];
      for(Mask t=Q;t;t-=bit(t))visit(visit,Q^bit(t),dist[u]);
     }
     if(shortest>L)break;
     fill(dead.begin(),dead.end(),0);
     auto dfs=[&](auto&&self,int u)->bool{
      int ell=dist[u];Mask Q=layer[u/2];
      auto search=[&](auto&&seek,Mask v)->bool{
       auto idx=R.tailRank(v);if(rightLevel[idx]!=ell||dead[idx])return false;
       int w=owner.get(v);
       if((w<0&&ell+1==shortest)||(w>=0&&dist[w]==ell+1&&dist[w]<shortest&&self(self,w))){owner.set(v,u);match[u]=v;return true;}
       for(Mask t=v;t;t-=bit(t))if(seek(seek,v^bit(t)))return true;
       dead[idx]=1;return false;
      };
      for(Mask t=Q;t;t-=bit(t))if(search(search,Q^bit(t)))return true;
      dist[u]=-1;return false;
     };
     int delta=0;for(int u:order)if(match[u]==NONE&&dfs(dfs,u))++delta;
     if(!delta)break;
     count+=delta;cerr<<"final phase "<<++phase<<" shortest "<<shortest<<" matched "<<count<<"/"<<L<<"\n";
    }
   }else{
   // Hopcroft-Karp exact augmentations; cursors store next mask substate.
   while(count<L){
    fill(dist.begin(),dist.end(),-1);queue<int> q;
    for(int u=0;u<L;++u)if(match[u]==NONE){dist[u]=0;q.push(u);}
    int shortest=L+1;
    while(!q.empty()){
     int u=q.front();q.pop();if(dist[u]>=shortest)continue;
     neighbors(layer[u/2],last,[&](Mask v){int w=owner.get(v);if(w<0)shortest=min(shortest,dist[u]+1);else if(dist[w]<0){dist[w]=dist[u]+1;q.push(w);}return false;});
    }
    if(shortest>L)break;
    fill(cursor.begin(),cursor.end(),0);fill(scan.begin(),scan.end(),0);
    auto dfs=[&](auto&&self,int u)->bool{
     Mask Q=layer[u/2];auto tryv=[&](Mask v){int w=owner.get(v);if((w<0&&dist[u]+1==shortest)||(w>=0&&dist[w]==dist[u]+1&&dist[w]<shortest&&self(self,w))){owner.set(v,u);match[u]=v;return true;}return false;};
     if(cursor[u]==0){scan[u]=Q;cursor[u]=1;}
     if(cursor[u]==1){while(scan[u]){Mask x=bit(scan[u]);scan[u]^=x;if(tryv(Q^x))return true;}cursor[u]=2;scan[u]=(Q-1)&Q;}
     if(last&&cursor[u]==2){while(true){Mask s=scan[u];if(s)scan[u]=(s-1)&Q;else cursor[u]=3;if(pop(Q^s)>1&&tryv(s))return true;if(!s)break;}}
     dist[u]=-1;return false;
    };
    int delta=0;for(int u:order)if(match[u]==NONE&&dfs(dfs,u))++delta;if(!delta)break;count+=delta;
   }
   }
   cerr<<"level "<<k<<" matched "<<count<<"/"<<L<<(repaired?" (HK)":"")<<"\n";
   if(count<L)return 1;
   if(exact&&repaired){fill(cover.begin(),cover.end(),0);for(Mask v:match)add(v,1);}
   if(spread&&!last){
    for(int sweep=0;sweep<sweeps;++sweep){shuffle(order.begin(),order.end(),gen);int changed=0;for(int u:order){Mask old=match[u];match[u]=NONE;owner.set(old,-1);if(exact)add(old,-1);uint64_t bv=score(old);Mask best=choose(u);if(best==NONE||score(best)<=bv)best=old;match[u]=best;owner.set(best,u);if(exact)add(best,1);changed+=best!=old;}cerr<<"sweep "<<sweep<<" changes "<<changed<<"\n";if(!changed)break;}
    if(exact){size_t reached=0;uint64_t sq=0;for(auto v:cover){reached+=(v>0);sq+=uint64_t(v)*v;}cerr<<"leaf union "<<reached<<" square sum "<<sq<<"\n";for(Mask v:match)add(v,-1);}
   }
   for(int u=0;u<L;++u)assert(match[u]!=NONE&&owner.get(match[u])==u);
  }
  for(int u=0;u<L;++u)assert(match[u]!=layer[u/2]&&(match[u]&layer[u/2])==match[u]);
  layer=move(match);all.insert(all.end(),layer.begin(),layer.end());
 }
 // Independent complete certificate check (not just success of the heuristic).
 if(all.size()!=(Mask(1)<<(d+1))-1||all[0]!=full)return 3;
 vector<Mask> sorted=all;sort(sorted.begin(),sorted.end());
 if(adjacent_find(sorted.begin(),sorted.end())!=sorted.end())return 3;
 for(size_t i=1;i<all.size();++i){Mask p=all[(i-1)/2];if(all[i]==p||(all[i]&p)!=all[i]||all[i]>full)return 3;}
 uint64_t hash=14695981039346656037ull;for(auto v:all)for(int j=0;j<8;++j){hash^=(v>>(8*j))&255;hash*=1099511628211ull;}
 cout<<"PASS n="<<n<<" d="<<d<<" seed="<<seed<<" pairCut="<<pairCut<<" sweeps="<<sweeps<<" spread="<<spread<<" vertices="<<all.size()<<"\nFNV64 "<<hex<<hash<<"\n";
}
