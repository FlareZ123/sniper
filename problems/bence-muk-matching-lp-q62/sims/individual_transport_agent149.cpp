#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
#include <immintrin.h>
using namespace std;
using u32=uint32_t;using u64=uint64_t;using i64=int64_t;
int C[32][11],N,R,V,U,O,INF;
static inline int rankmask(u32 m){int z=0,j=1;while(m){int p=__builtin_ctz(m);m&=m-1;z+=C[p][j++];}return z;}
static inline bool allowed(u32 m){int j=1;while(m){int p=__builtin_ctz(m);m&=m-1;if(3*j>p+1)return true;++j;}return false;}
static inline u32 nextmask(u32 x){u32 u=x&-x,v=x+u;return v+(((v^x)/u)>>2);}
static inline u32 fpartner(u32 m){u32 c=((1u<<N)-1)^m,f=0;for(int j=0;j<R;j++){c&=c-1;u32 b=c&-c;f|=b;c&=c-1;}return f;}
static inline u32 gpartner(u32 m){int p=N-2*R,h=R;u32 g=0;for(int t=N-1;t>=0;t--){p+=((m>>t)&1u)?1:-1;if(p<0)return 0;if(p<h){assert(h-p==1);g|=1u<<t;h=p;}}assert(h==0&&__builtin_popcount(g)==R);return g;}
static inline bool pairvalid(u32 a,u32 b){int x=0,y=0;bool ab=true,ba=true;for(int t=0;t<N;t++){x+=(a>>t)&1;y+=(b>>t)&1;ab&=2*x+y<=t+1;ba&=x+2*y<=t+1;}return ab||ba;}
struct Edge{int to,next,cap;};
struct Flow{
 int n,s,t;vector<int> head,lev,it,q;vector<Edge> e;
 Flow(int n_,int s_,int t_,size_t reserve):n(n_),s(s_),t(t_),head(n,-1),lev(n),it(n),q(n){e.reserve(reserve);}
 int add(int u,int v,int c){assert(u>=0&&u<n&&v>=0&&v<n&&c>=0);int j=e.size();assert(j>=0&&j<INT32_MAX-2);e.push_back({v,head[u],c});head[u]=j;e.push_back({u,head[v],0});head[v]=j+1;return j;}
 bool bfs(){fill(lev.begin(),lev.end(),-1);int l=0,r=0;q[r++]=s;lev[s]=0;while(l<r){int u=q[l++];if(lev[t]>=0&&lev[u]>=lev[t])continue;for(int k=head[u];k>=0;k=e[k].next){int v=e[k].to;if(e[k].cap&&lev[v]<0){lev[v]=lev[u]+1;q[r++]=v;}}}return lev[t]>=0;}
 int dfs(int u,int lim){if(u==t)return lim;int tot=0;for(int &k=it[u];k>=0&&tot<lim;k=e[k].next){auto &a=e[k];if(a.cap&&lev[a.to]==lev[u]+1){int z=dfs(a.to,min(lim-tot,a.cap));if(z){a.cap-=z;e[k^1].cap+=z;tot+=z;if(tot==lim)break;}}}if(tot==0)lev[u]=-1;return tot;}
 int run(){int total=0,phase=0;auto start=chrono::steady_clock::now();while(bfs()){it=head;int z=0;while((z=dfs(s,INF))>0)total+=z;if(phase%20==0)cerr<<"  phase "<<phase+1<<" additional "<<total<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";phase++;}cerr<<"  maxflow phases "<<phase<<" additional "<<total<<"\n";return total;}
 void verify(int value){assert(!bfs());vector<int> bal(n,0);i64 cut=0;for(int k=0;k<(int)e.size();k+=2){auto a=e[k],b=e[k+1];int u=b.to,v=a.to;assert(a.cap>=0&&b.cap>=0);int c=a.cap+b.cap;bal[u]-=b.cap;bal[v]+=b.cap;if(lev[u]>=0&&lev[v]<0){assert(a.cap==0);cut+=c;}}for(int u=0;u<n;u++)assert(bal[u]==(u==s?-value:u==t?value:0));assert(cut==value);cout<<"VERIFIED flow=cut "<<cut<<endl;}
 void reverseForest(vector<int>& path,vector<int>& terminal){path.assign(n,-1);terminal.assign(n,-1);int l=0,r=0;q[r++]=t;terminal[t]=t;while(l<r){int u=q[l++];for(int k=head[u];k>=0;k=e[k].next){int v=e[k].to;if(v==s||terminal[v]>=0||e[k^1].cap<=0)continue;path[v]=k^1;terminal[v]=(u==t?v:terminal[u]);q[r++]=v;}}}
 void augmentPath(int v,const vector<int>& path){while(v!=t){int k=path[v];assert(k>=0&&e[k].cap>0);e[k].cap--;e[k^1].cap++;v=e[k].to;}}
 void cancelPath(int v){while(v!=t){int k=head[v];while(k>=0&&((k&1)||e[k^1].cap==0))k=e[k].next;assert(k>=0);e[k].cap++;e[k^1].cap--;v=e[k].to;}}
};
struct Item{u64 key;u32 mask;int b=-1,c=-1;};
struct Group{int a,b,lo,hi,arc;};
int main(int argc,char**argv){R=argc>1?atoi(argv[1]):9;int rounds=argc>2?atoi(argv[2]):20,tries=argc>3?atoi(argv[3]):128,seed=argc>4?atoi(argv[4]):149;assert(R>=2&&R<=9&&rounds>=0&&tries>0);N=3*R+1;for(int i=0;i<=N;i++){C[i][0]=1;for(int j=1;j<=min(i,R);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}V=C[N][R];U=V-C[N-2][R];INF=2*V+1;u32 all=(1u<<N)-1;
 vector<int> ids(V,-1);vector<u32> star;star.reserve(U);vector<Item> items;items.reserve(V-U);
 for(u32 m=(1u<<R)-1;m<=all;m=nextmask(m)){if(m&3){ids[rankmask(m)]=star.size();star.push_back(m);}else if(allowed(m))items.push_back({0,m});}assert((int)star.size()==U);O=items.size();assert(O==(i64)V*R/(R+1)-U);
 for(auto& x:items){u32 f=fpartner(x.mask),g=gpartner(x.mask);assert((f&3)==2&&pairvalid(x.mask,f));int b=ids[rankmask(f)],a=(g&3)?ids[rankmask(g)]:-1;assert(b>=0);if(a>=0)assert(pairvalid(x.mask,g));if(a>b)swap(a,b);x.key=(u64(u32(a+1))<<32)|u32(b+1);}
 sort(items.begin(),items.end(),[](auto&a,auto&b){return a.key!=b.key?a.key<b.key:a.mask<b.mask;});vector<Group> groups;for(int i=0,j;i<O;i=j){for(j=i+1;j<O&&items[j].key==items[i].key;j++);int a=int(items[i].key>>32)-1,b=int(items[i].key&0xffffffffu)-1;groups.push_back({a,b,i,j,-1});}int G=groups.size(),s=U+G,t=s+1;
 size_t sh=0;for(u32 m:star){u32 a=m&~(m>>1)&((1u<<(N-1))-1);while(a){int p=__builtin_ctz(a);a&=a-1;if((m^(3u<<p))&3)sh++;}}
 Flow F(t+1,s,t,2*(2ull*U+sh+3ull*G));vector<int> loadArc(U),sinkArc(U);for(int i=0;i<U;i++){u32 m=star[i];loadArc[i]=F.add(s,i,0);sinkArc[i]=F.add(i,t,1);u32 a=m&~(m>>1)&((1u<<(N-1))-1);while(a){int p=__builtin_ctz(a);a&=a-1;u32 v=m^(3u<<p);if(v&3){int j=ids[rankmask(v)];assert(j>i);F.add(i,j,INF);}}}
 for(int i=0;i<G;i++){auto&g=groups[i];g.arc=F.add(s,U+i,g.hi-g.lo);F.add(U+i,g.b,INF);if(g.a>=0&&g.a!=g.b)F.add(U+i,g.a,INF);}
 cout<<"rank "<<R<<" U "<<U<<" outside "<<O<<" groups "<<G<<" shift arcs "<<sh<<" residual arcs "<<F.e.size()<<endl;
 int flow=F.run(),M=0;cout<<"initial flow "<<flow<<" deficit "<<O-flow<<endl;
 vector<u32> splits;u32 splitAll=(1u<<(2*R-2))-1;for(u32 m=(1u<<(R-1))-1;m<=splitAll;m=nextmask(m))splits.push_back(m);mt19937 rng(seed);shuffle(splits.begin(),splits.end(),rng);
 vector<int> path,term,order(G);iota(order.begin(),order.end(),0);
 auto sourceAdd=[&](int i){F.e[loadArc[i]^1].cap++;F.augmentPath(i,path);};
 auto pick=[&](u32 e,int& b,int& c,int limit){u32 comp=all&~(e|3u);assert(__builtin_popcount(comp)==2*R-1);comp^=1u<<(31-__builtin_clz(comp));int n=splits.size();int st=rng()%n;for(int j=0;j<min(n,limit);j++){u32 B=_pdep_u32(splits[(st+j)%n],comp),Cc=comp^B;int ib=ids[rankmask(B|1u)],ic=ids[rankmask(Cc|2u)];assert(ib>=0&&ic>=0);int tb=term[ib],tc=term[ic];if(tb>=0&&tc>=0&&tb!=tc&&F.e[sinkArc[tb]].cap&&F.e[sinkArc[tc]].cap){b=ib;c=ic;return true;}}return false;};
 for(int round=0;round<rounds&&flow<O+M;round++){
   assert(!F.bfs());int deficit=O+M-flow;vector<char> cut(G);for(int i=0;i<G;i++){auto &g=groups[i];cut[i]=F.lev[g.b]>=0&&(g.a<0||F.lev[g.a]>=0);}F.reverseForest(path,term);shuffle(order.begin(),order.end(),rng);
   int added=0,unsent=0,matched=0,attempt=0;
   // First convert an unassigned item from a group with unsent pair mass.
   // Then also try saturated groups wholly inside the cut: free their old
   // pair capacity inside the cut, while adding two loads outside it.
   for(int pass=0;pass<2;pass++)for(int i:order){auto&g=groups[i];if(!cut[i])continue;if(pass==0&&F.e[g.arc].cap==0)continue;for(int j=g.lo;j<g.hi&&O+M<U;j++){
       if(items[j].b>=0)continue;
       bool isUnsent=F.e[g.arc].cap>0;if(pass==0&&!isUnsent)break;if(pass==1&&added>=max(1000,2*deficit))break;if(!isUnsent&&F.e[g.arc^1].cap==0)break;
       int b,c;attempt++;if(!pick(items[j].mask,b,c,tries))continue;
       u32 B=star[b],Cc=star[c];assert((B&3)==1&&(Cc&3)==2&&!(B&Cc)&&!(B&items[j].mask)&&!(Cc&items[j].mask));
       if(isUnsent){F.e[g.arc].cap--;unsent++;}else{F.e[g.arc^1].cap--;F.cancelPath(U+i);flow--;matched++;}
       sourceAdd(b);sourceAdd(c);flow+=2;M++;added++;items[j].b=b;items[j].c=c;
   }}
   cout<<"round "<<round<<" attempts "<<attempt<<" added "<<added<<" unsent "<<unsent<<" matched "<<matched<<" preflow deficit "<<O+M-flow<<endl;
   flow+=F.run();cout<<"round "<<round<<" flow "<<flow<<" M "<<M<<" demand "<<O+M<<" deficit "<<O+M-flow<<endl;
   if(!added){if(tries<(int)splits.size()){tries=min((int)splits.size(),tries*4);cout<<"increase split search "<<tries<<endl;}else break;}
 }
 // Verify the exact chosen literal constraints, every source capacity and
 // the integral flow. All non-source edges are fixed admissible shift,
 // pair-group or unit terminal arcs constructed above.
 vector<int> loads(U);int mcheck=0;for(auto&g:groups){int k=0;for(int j=g.lo;j<g.hi;j++){auto&x=items[j];if(x.b<0){assert(x.c<0);continue;}u32 B=star[x.b],Cc=star[x.c];assert((B&3)==1&&(Cc&3)==2&&!(B&Cc)&&!(B&x.mask)&&!(Cc&x.mask)&&allowed(x.mask)&&!(x.mask&3));loads[x.b]++;loads[x.c]++;k++;}mcheck+=k;assert(F.e[g.arc].cap+F.e[g.arc^1].cap==g.hi-g.lo-k);}
 assert(mcheck==M);for(int i=0;i<U;i++){assert(F.e[loadArc[i]].cap+F.e[loadArc[i]^1].cap==loads[i]);assert(F.e[sinkArc[i]].cap+F.e[sinkArc[i]^1].cap==1);}F.verify(flow);cout<<"EXACT upper "<<U+O+M-flow<<" lower "<<U<<" deficit "<<O+M-flow<<" matching choices "<<M<<endl;
}
