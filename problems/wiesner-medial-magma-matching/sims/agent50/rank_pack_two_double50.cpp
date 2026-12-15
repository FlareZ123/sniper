// Exact row-pressure and distinct-loop-root projection for M=309,C=7.
// A positive result is only a relaxation survivor, never a table witness.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int N=11,Z=8,ARC=14,ALL=(1<<ARC)-1,OTHER=8;
using Vec=array<int,Z>;
using RVec=array<int,N>;
int pc(int m){return __builtin_popcount((unsigned)m);}
int c2(int n){return n*(n-1)/2;}
struct Slot{int r,s,w;};
struct Graph{int cost,loops,edges;RVec d,adj;};
struct State{RVec u,H,T,adj;int loops,edges;};
vector<Slot> slots;
map<pair<int,int>,vector<Graph>> graphcache;
const vector<Graph>& graphs(int prefix,int budget){
 auto key=make_pair(prefix,budget);auto it=graphcache.find(key);if(it!=graphcache.end())return it->second;
 vector<int> optional;unsigned __int128 base=0;
 for(int i=0;i<(int)slots.size();i++){
  auto[r,s,w]=slots[i];if(s>=prefix){assert(w>=0);continue;}
  if(w<0)base|=(unsigned __int128)1<<i;
  if(abs(w)<=budget)optional.push_back(i);
 }
 auto&ans=graphcache[key];
 auto rec=[&](auto&&self,int j,int cost,unsigned __int128 m)->void{
  Graph g{};g.cost=cost;
  for(int i=0;i<(int)slots.size();i++)if(m>>i&1){auto[r,s,w]=slots[i];g.d[r]++;g.adj[r]|=1<<s;g.adj[s]|=1<<r;if(r==s)g.loops|=1<<r;else{g.d[s]++;g.edges++;}}
  ans.push_back(g);
  for(int k=j;k<(int)optional.size();k++){int i=optional[k],w=abs(slots[i].w);if(cost+w<=budget)self(self,k+1,cost+w,m^((unsigned __int128)1<<i));}
 };
 rec(rec,0,0,base);return ans;
}
using StateKey=array<int,6>; // h, L, double group, restoration, star, exact cost
map<StateKey,vector<State>> statecache;
const vector<State>& local(int h,int L,int dbl,int f,int star,int budget){
 StateKey key{h,L,dbl,f,star,budget};auto it=statecache.find(key);if(it!=statecache.end())return it->second;
 int prefix=h+f;RVec u{};array<int,4> count{};
 count[0]=f;count[3]=dbl;count[2]=L-2*dbl;count[1]=h-count[2]-count[3];assert(count[1]>=0&&count[2]>=0);
 int K=0,rank=0;for(int a=3;a>=0;a--)for(int i=0;i<count[a];i++)K+=rank++*a;assert(rank==prefix);
 vector<vector<RVec>> mix(budget+1);
 auto rec=[&](auto&&self,int r,int cost)->void{
  if(r==prefix){assert(cost>=K&&cost<=K+budget);mix[cost-K].push_back(u);return;}
  for(int a=0;a<=3;a++)if(count[a]){
   count[a]--;int lo=cost+r*a,k=r+1;
   for(int b=3;b>=0;b--)for(int i=0;i<count[b];i++)lo+=k++*b;
   if(lo<=K+budget){u[r]=a;self(self,r+1,cost+r*a);}count[a]++;
  }
 };
 rec(rec,0,0);auto&ans=statecache[key];
 for(const Graph&g:graphs(prefix,budget))for(const auto&v:mix[budget-g.cost]){
  State q{};q.u=v;q.loops=g.loops;q.edges=g.edges;q.adj=g.adj;
  bool ok=true;for(int r=0;r<N;r++){
   q.H[r]=v[r]+g.d[r];if((q.H[r]>0)!=(r<prefix))ok=false;
   if(r&&make_pair(q.H[r-1],v[r-1])<make_pair(q.H[r],v[r]))ok=false;
  }
  if(!ok||(star&&q.H[0]>6))continue;
  int suf=0;for(int r=N-1;r>=0;r--){q.T[r]=r*q.H[r]+suf;suf+=q.H[r];}ans.push_back(q);
 }
 return ans;
}
struct BaseRow{int m,d;Vec u;};
struct Input{
 Vec s,h,L{},p,t;int doubles,width;array<int,Z> doubleCount{};vector<pair<int,int>>arcs;vector<BaseRow> rows;
 Input(Vec ss,int dd):s(ss),doubles(dd){
  for(int z=0;z<Z;z++)h[z]=12-pc(s[z]);
  for(int b=0;b<Z;b++)for(int z=0;z<Z;z++)if(b!=z&&(s[b]>>z&1)){arcs.push_back({b,z});L[z]++;}
  assert(arcs.size()==ARC);int tagCount=0;array<vector<int>,Z>tagBits;
  for(int z=0;z<Z;z++){doubleCount[z]=(dd>>(2*z))&3;assert(doubleCount[z]<=2);tagCount+=doubleCount[z];p[z]=doubleCount[z]?2:!!L[z];t[z]=L[z]-2*doubleCount[z];assert(t[z]>=0);}
  width=1<<tagCount;assert(width<=4);int bit=0;
  for(int z=0;z<Z;z++)for(int j=0;j<doubleCount[z];j++)tagBits[z].push_back(1<<bit++);
  for(int m=0;m<=ALL;m++){
   int out=0,ok=1;Vec in{};for(int i=0;i<ARC;i++)if(m>>i&1){auto[b,z]=arcs[i];if(out>>b&1){ok=0;break;}out|=1<<b;if(++in[z]>p[z]){ok=0;break;}}
   if(!ok)continue;vector<int>dms{0};Vec u;
   for(int z=0;z<Z;z++){
    if(in[z]&&(out>>z&1)){ok=0;break;}if(in[z]==1&&t[z]==0){ok=0;break;}
    if(in[z]==2){if(tagBits[z].empty()){ok=0;break;}vector<int>next;for(int dm:dms)for(int tag:tagBits[z])next.push_back(dm|tag);dms=move(next);}
    u[z]=1+in[z]-(out>>z&1);
   }
   if(ok)for(int dm:dms)rows.push_back({m,dm,u});
  }
 }
};
struct Opt{int H,T,loop;auto key()const{return make_tuple(H,T,loop);}};
struct Row{int m,d,f;array<int,Z+1> delta{};};
struct Solver{
 const Input& a;int restore,D,Ftarget;Vec cost;int forced=0;vector<int> order;
 array<vector<const State*>,Z> states;
 vector<Opt> opts[Z+1][Z][4][2];
 vector<Row> rows;array<vector<int>,Z+1> roles;array<vector<int>,ARC> bybit;
 unordered_set<uint64_t> failroot,failrem;long long nodes=0,cover_nodes=0;
 int defdelta=0,other=0;array<int,N+1> emptySums{};
 Solver(const Input&aa,int w,int d,Vec cc):a(aa),restore(w),D(d),Ftarget(w>=0),cost(cc){}
 bool buildopts(){
  for(int z=0;z<Z;z++){
   for(const auto&v:local(a.h[z],a.L[z],a.doubleCount[z],z==restore,z==0,cost[z]))states[z].push_back(&v);
   if(states[z].empty())return false;
  }
  // Prune local states which cannot participate in the required global slot totals.
  bool left[Z+1][12][56]={},right[Z+1][12][56]={};left[0][0][0]=right[Z][0][0]=1;
  for(int z=0;z<Z;z++)for(const State*v:states[z]){int l=pc(v->loops),e=v->edges;for(int i=0;i+l<=11;i++)for(int j=0;j+e<=55;j++)if(left[z][i][j])left[z+1][i+l][j+e]=1;}
  if(!left[Z][11][55])return false;
  for(int z=Z-1;z>=0;z--)for(const State*v:states[z]){int l=pc(v->loops),e=v->edges;for(int i=0;i+l<=11;i++)for(int j=0;j+e<=55;j++)if(right[z+1][i][j])right[z][i+l][j+e]=1;}
  for(int z=0;z<Z;z++){
   vector<const State*> q;for(const State*v:states[z]){int l=pc(v->loops),e=v->edges;bool ok=false;for(int i=0;i+l<=11&&!ok;i++)for(int j=0;j+e<=55;j++)if(left[z][i][j]&&right[z+1][11-i-l][55-j-e]){ok=true;break;}if(ok)q.push_back(v);}
   states[z]=move(q);assert(!states[z].empty());
   if(all_of(states[z].begin(),states[z].end(),[](const State*v){return v->loops&1;})){forced|=1<<z;order.push_back(z);}
  }
  other=N-(int)order.size();
  for(int z=0;z<Z;z++)for(int role=0;role<=Z;role++){
   if(role!=OTHER&&!(forced>>role&1))continue;
   for(const State*v:states[z])for(int r=0;r<N;r++){
    if((forced>>z&1)&&((r==0)!=(role==z)))continue;
    int l=(v->loops>>r)&1,flag=v->u[r]==0&&v->H[r]>0;
    if(role!=OTHER&&l!=(role==z))continue;
    opts[role][z][v->u[r]][flag].push_back({v->H[r],v->T[r],l});
   }
   for(int u=0;u<4;u++)for(int f=0;f<2;f++){
    auto&v=opts[role][z][u][f];sort(v.begin(),v.end(),[](Opt a,Opt b){return a.key()<b.key();});v.erase(unique(v.begin(),v.end(),[](Opt a,Opt b){return a.key()==b.key();}),v.end());
   }
  }
  return true;
 }
 int rowdeltas(int role,const Vec&u,int f){
  bool pos[Z];for(int z=0;z<Z;z++)pos[z]=(u[z]>0)||(f&&z==restore);
  int result=0;
  for(int z=0;z<Z;z++)if(opts[role][z][u[z]][f&&restore==z].empty())return 0;
  for(auto a0:opts[role][0][u[0]][f&&restore==0]){
   int q=a0.H;bool ok=1;int cap[Z];for(int b=0;b<Z;b++){
    int t=9-q;for(int z=1;z<Z;z++)if(z!=b&&(a.s[b]>>z&1))t-=pos[z];
    if(t<0){ok=0;break;}cap[b]=b==0||t>=a.h[b]?19:t;
   }
   if(!ok||a0.H>19||a0.T>90)continue;
   // Cheap necessary interval tests before the exact two-sum DP.
   int minH=a0.H,maxH=a0.H,minT=a0.T,maxT=a0.T;
   for(int z=1;z<Z;z++){
    int loH=100,hiH=-1,loT=1000,hiT=-1;
    for(auto b:opts[role][z][u[z]][f&&restore==z])if(b.H<=cap[z]){
     loH=min(loH,b.H);hiH=max(hiH,b.H);loT=min(loT,b.T);hiT=max(hiT,b.T);
    }
    if(hiH<0){ok=0;break;}minH+=loH;maxH+=hiH;minT+=loT;maxT+=hiT;
   }
   if(!ok||minH>19||maxH<19||minT>90||maxT<90-D)continue;
   bitset<91> dp[2][20],nx[2][20];dp[a0.loop][a0.H][a0.T]=1;
   for(int z=1;z<Z;z++){
    for(auto&v:nx)for(auto&b:v)b.reset();bool any=0;
    for(auto b:opts[role][z][u[z]][f&&restore==z])if(b.H<=cap[z]&&b.T<=90){
     for(int l=0;l+b.loop<=1;l++)for(int h0=0;h0+b.H<=19;h0++)if(dp[l][h0].any()){nx[l+b.loop][h0+b.H]|=dp[l][h0]<<b.T;any=1;}
    }
    if(!any){ok=0;break;}for(int l=0;l<2;l++)for(int h0=0;h0<=19;h0++)dp[l][h0]=nx[l][h0];
   }
   if(ok)for(int delta=0;delta<=D;delta++)if(dp[1][19][90-delta])result|=1<<delta;
  }
  return result;
 }
 bool build(){
  if(!buildopts())return false;
  for(const BaseRow&br:a.rows)for(int f=0;f<=int(restore>=0&&br.u[restore]==0);f++){
   Row r{br.m,br.d,f,{}};int idx=rows.size();
   for(int role:order)if((r.delta[role]=rowdeltas(role,br.u,f)))roles[role].push_back(idx);
   if((r.delta[OTHER]=rowdeltas(OTHER,br.u,f))){roles[OTHER].push_back(idx);if(!r.m){assert(!f);defdelta=r.delta[OTHER];}for(int i=0;i<ARC;i++)if(r.m>>i&1)bybit[i].push_back(idx);}
   rows.push_back(r);
  }
  sort(order.begin(),order.end(),[&](int x,int y){return make_pair(roles[x].size(),x)<make_pair(roles[y].size(),y);});
  emptySums[0]=1;for(int n=1;n<=other;n++)for(int d=0;d<=D;d++)if(defdelta>>d&1)emptySums[n]|=(emptySums[n-1]<<d)&((1<<(2*D+1))-1);
  return true;
 }
 bool rem(int m,int d,int f,int n,int delta){
  if(delta<0||delta>n*D||pc(m)<n||(!m)!=(!n))return false;
  if(!m)return d==0&&f==0&&delta==0;
  uint64_t key=((((uint64_t)m*a.width+d)*2+f)*12+n)*16+delta;
  if(failrem.count(key))return false;cover_nodes++;
  for(int j:bybit[__builtin_ctz((unsigned)m)]){
   const Row&r=rows[j];if((r.m&m)!=r.m||(r.d&d)!=r.d||r.f>f)continue;
   for(int v=0;v<=D;v++)if((r.delta[OTHER]>>v&1)&&rem(m^r.m,d^r.d,f-r.f,n-1,delta-v))return true;
  }
  failrem.insert(key);return false;
 }
 bool dfs(int m,int d,int empty,int f,int k,int delta){
  if(empty>3||f>Ftarget||delta>2*D)return false;
  uint64_t key=(((((uint64_t)m*a.width+d)*4+empty)*2+f)*9+k)*16+delta;
  if(failroot.count(key))return false;nodes++;
  if(k==(int)order.size()){
   for(int n=max(0,other-(3-empty));n<=other;n++)for(int de=0;de<=2*D-delta;de++)if(emptySums[other-n]>>de&1){if(rem(ALL^m,(a.width-1)^d,Ftarget-f,n,2*D-delta-de))return true;}
  }else{
   int z=order[k];for(int j:roles[z]){const Row&r=rows[j];if((r.m&m)||(r.d&d))continue;
    for(int v=0;v<=D;v++)if((r.delta[z]>>v&1)&&dfs(m|r.m,d|r.d,empty+!r.m,f+r.f,k+1,delta+v))return true;
   }
  }
  failroot.insert(key);return false;
 }
 bool run(){return build()&&dfs(0,0,0,0,0,0);}
};
int main(int argc,char**argv){
 if(argc<2)return 2;for(int r=0;r<N;r++)for(int s=r;s<N;s++)slots.push_back({r,s,r==s?r-1:r+s-5});
 ifstream in(argv[1]);int ix=0,lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):1479,mode=argc>4?atoi(argv[4]):1; // 0=tight restored, 1=all restored, 2=no restoration
 assert(mode>=0&&mode<=2);Vec s;
 long long cases=0,allocs=0,ex=0,N0=0,M=0,exalloc=0;map<array<int,4>,pair<int,int>>counts;
 while(in>>s[0]){
  for(int j=1;j<Z;j++)in>>s[j];int i=ix++;if(i<lo||i>=hi||(i<640&&i!=322&&i!=327&&i!=354&&i!=356))continue;
  Vec L{},e{};for(int z=0;z<Z;z++){e[z]=pc(s[z])-1;for(int b=0;b<Z;b++)if(b!=z&&(s[b]>>z&1))L[z]++;}
  int Q=0;for(int z=0;z<Z;z++)Q+=c2(L[z]);if(Q<7)continue;assert(Q<=9);
  for(int dd=0;dd<256;dd++){
   int loss=0;bool ok=1;for(int z=0;z<Z;z++)if(dd>>z&1){if(L[z]<2||L[z]>3){ok=0;break;}loss+=L[z]-1;}if(!ok||loss!=Q-7)continue;
   if(!L[0])continue;Input a(s,dd);int sig=a.p[0];
   for(int w=mode==2?-1:0;w<(mode==2?0:Z);w++){
    if(w>=0&&!e[w])continue;
    Vec base{};base[0]=sig;if(w>=0)base[w]+=6-e[w]+(w==0);
    int slack=5-accumulate(base.begin(),base.end(),0);if(slack<0||(mode==0&&slack))continue;
    bool survivor=false;long long nt=0,mt=0,at=0,passalloc=0;Vec cc=base;vector<int> survivors;
    auto enumcost=[&](auto&&self,int z,int r)->void{
     if(z==Z){Solver q(a,w,r,cc);bool pass=q.run();allocs++;at++;nt+=q.nodes;mt+=q.cover_nodes;survivor|=pass;passalloc+=pass;exalloc+=!pass;if(pass){int id=r;for(int z=0;z<Z;z++)id=id*6+cc[z];survivors.push_back(id);}return;}
     for(int j=0;j<=r;j++){cc[z]=base[z]+j;self(self,z+1,r-j);}
    };
    enumcost(enumcost,0,slack);cases++;ex+=!survivor;N0+=nt;M+=mt;auto&b=counts[{slack,w<0?-1:e[w],sig,w==0}];b.first++;b.second+=!survivor;
    cout<<i<<' '<<dd<<' '<<w<<(survivor?" PASS ":" EXCLUDE ")<<at<<' '<<passalloc<<' '<<nt<<' '<<mt;for(int id:survivors)cout<<' '<<id;cout<<'\n'<<flush;
   }
  }
 }
 cerr<<"cases "<<cases<<" excluded "<<ex<<" allocations "<<allocs<<" excluded allocations "<<exalloc<<" nodes "<<N0<<" cover "<<M<<'\n';
 for(auto&[k,v]:counts)cerr<<k[0]<<' '<<k[1]<<' '<<k[2]<<' '<<k[3]<<": "<<v.second<<'/'<<v.first<<'\n';
}
