// Literal tangent transport with mutable matching choices and integer mixtures.
// Builds on A149 individual_transport_agent149.cpp (04469f2957905c79677152aa9904a163b28d0b4d).
// Every final choice and the complete flow are verified with integer arithmetic.
#include <algorithm>
#include <array>
#include <climits>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
#include <immintrin.h>
using namespace std;
using u32=uint32_t;using u64=uint64_t;using i64=int64_t;
int C[32][11],N,R,V,U,O,INF,K;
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
 void verify(int value){assert(!bfs());vector<i64> bal(n,0);i64 cut=0;for(int k=0;k<(int)e.size();k+=2){auto a=e[k],b=e[k+1];int u=b.to,v=a.to;assert(a.cap>=0&&b.cap>=0);int c=a.cap+b.cap;bal[u]-=b.cap;bal[v]+=b.cap;if(lev[u]>=0&&lev[v]<0){assert(a.cap==0);cut+=c;}if(lev[v]>=0&&lev[u]<0){if(b.cap)cerr<<"reverse crossing "<<u<<" "<<v<<" "<<b.cap<<endl;assert(!b.cap);}}for(int u=0;u<n;u++)assert(bal[u]==(u==s?-value:u==t?value:0));if(cut!=value)cerr<<"CUT "<<cut<<" VALUE "<<value<<" sourcelev "<<lev[s]<<" sinklev "<<lev[t]<<endl;assert(cut==value);cout<<"VERIFIED flow=cut "<<cut<<endl;}
 void reverseForest(vector<int>& path,vector<int>& terminal){path.assign(n,-1);terminal.assign(n,-1);int l=0,r=0;q[r++]=t;terminal[t]=t;while(l<r){int u=q[l++];for(int k=head[u];k>=0;k=e[k].next){int v=e[k].to;if(v==s||terminal[v]>=0||e[k^1].cap<=0)continue;path[v]=k^1;terminal[v]=(u==t?v:terminal[u]);q[r++]=v;}}}
 bool available(int v,const vector<int>& path){while(v!=t){int k=path[v];if(k<0||e[k].cap<=0)return false;v=e[k].to;}return true;}
 void augmentPath(int v,const vector<int>& path){while(v!=t){int k=path[v];assert(k>=0&&e[k].cap>0);e[k].cap--;e[k^1].cap++;v=e[k].to;}}
 void cancelPath(int v){while(v!=t){int k=head[v];while(k>=0&&((k&1)||e[k^1].cap==0))k=e[k].next;assert(k>=0);e[k].cap++;e[k^1].cap--;v=e[k].to;}}
 void reset(){for(int j=0;j<(int)e.size();j+=2){e[j].cap+=e[j^1].cap;e[j^1].cap=0;}}
};
struct Item{u64 key;u32 mask;};
struct Choice{int b=-1,c=-1;};
struct Group{int a,b,lo,hi,arc;};
// A projection row is the literal lower-rank two-star inequality after
// appending a/b/c according to the first two lower vertices. The sets
// in os are exactly its high-rank allowed outside images; forbidden
// images have value zero. No block-constant assumption enters.
struct Proj{int a,b,c;vector<int> ss,os;};
int main(int argc,char**argv){R=argc>1?atoi(argv[1]):9;int rounds=argc>2?atoi(argv[2]):20,tries=argc>3?atoi(argv[3]):128,seed=argc>4?atoi(argv[4]):19;K=argc>5?atoi(argv[5]):1;assert(R>=2&&R<=9&&rounds>=0&&tries>0&&K>=1&&K<=16);N=3*R+1;for(int i=0;i<=N;i++){C[i][0]=1;for(int j=1;j<=min(i,R);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}V=C[N][R];U=V-C[N-2][R];INF=2*V*K+1;u32 all=(1u<<N)-1;
 vector<int> ids(V,-1);vector<u32> star;star.reserve(U);vector<Item> items;items.reserve(V-U);vector<int> single(1u<<(N-2),-1);
 for(u32 m=(1u<<R)-1;m<=all;m=nextmask(m)){if(m&3){ids[rankmask(m)]=star.size();if((m&3)==1)single[m>>2]=star.size();if((m&3)==2)assert(single[m>>2]+1==(int)star.size());star.push_back(m);}else if(allowed(m))items.push_back({0,m});}assert((int)star.size()==U);O=items.size();assert(O==(i64)V*R/(R+1)-U);
 for(auto& x:items){u32 f=fpartner(x.mask),g=gpartner(x.mask);assert((f&3)==2&&pairvalid(x.mask,f));int b=ids[rankmask(f)],a=(g&3)?ids[rankmask(g)]:-1;assert(b>=0);if(a>=0)assert(pairvalid(x.mask,g));if(a>b)swap(a,b);x.key=(u64(u32(a+1))<<32)|u32(b+1);}
 sort(items.begin(),items.end(),[](auto&a,auto&b){return a.key!=b.key?a.key<b.key:a.mask<b.mask;});vector<Group> groups;for(int i=0,j;i<O;i=j){for(j=i+1;j<O&&items[j].key==items[i].key;j++);int a=int(items[i].key>>32)-1,b=int(items[i].key&0xffffffffu)-1;groups.push_back({a,b,i,j,-1});}int G=groups.size(),s=U+G,t=s+1;
 size_t sh=0;for(u32 m:star){u32 a=m&~(m>>1)&((1u<<(N-1))-1);while(a){int p=__builtin_ctz(a);a&=a-1;if((m^(3u<<p))&3)sh++;}}
 Flow F(t+1,s,t,2*(2ull*U+sh+3ull*G));vector<int> loadArc(U),sinkArc(U);for(int i=0;i<U;i++){u32 m=star[i];loadArc[i]=F.add(s,i,0);sinkArc[i]=F.add(i,t,K);u32 a=m&~(m>>1)&((1u<<(N-1))-1);while(a){int p=__builtin_ctz(a);a&=a-1;u32 v=m^(3u<<p);if(v&3){int j=ids[rankmask(v)];assert(j>i);F.add(i,j,INF);}}}
 for(int i=0;i<G;i++){auto&g=groups[i];g.arc=F.add(s,U+i,K*(g.hi-g.lo));F.add(U+i,g.b,INF);if(g.a>=0&&g.a!=g.b)F.add(U+i,g.a,INF);}
 // Build the exact image of every selected projection, not a weighted
 // block surrogate. For rank 9 the rank-8 value is an established premise.
 vector<int> itemGroup(O);
 for(int i=0;i<G;i++)for(int j=groups[i].lo;j<groups[i].hi;j++){
   itemGroup[j]=i;int id=rankmask(items[j].mask);assert(ids[id]==-1);ids[id]=-j-2;
 }
 vector<Proj> projs;
 auto buildProj=[&](int a,int b,int c){
   assert(0<=a&&a<b&&b<c&&c<N);
   u32 deleted=(1u<<a)|(1u<<b)|(1u<<c),remain=all^deleted;
   Proj p{a,b,c,{}, {}};u32 lim=(1u<<(N-3))-1;
   for(u32 m=(1u<<(R-1))-1;m<=lim;m=nextmask(m)){
     int sel=(m&1)?a:(m&2)?b:c;
     u32 A=_pdep_u32(m,remain)|(1u<<sel);
     assert(bool(m&3)==bool(A&3));
     int id=ids[rankmask(A)];
     if(m&3){assert(id>=0);p.ss.push_back(id);}
     else if(allowed(A)){assert(allowed(m)&&id<=-2);p.os.push_back(-id-2);}
     else assert(id==-1);
   }
   int lowerU=C[N-3][R-1]-C[N-5][R-1];assert((int)p.ss.size()==lowerU);
   sort(p.ss.begin(),p.ss.end());sort(p.os.begin(),p.os.end());
   assert(adjacent_find(p.ss.begin(),p.ss.end())==p.ss.end());
   assert(adjacent_find(p.os.begin(),p.os.end())==p.os.end());
   projs.push_back(move(p));
 };
 // Both original stars deleted, and the 3 consecutive tail slots.
 for(int c=2;c<N;c++)buildProj(0,1,c);
 for(int a=2;a+2<N;a++)buildProj(a,a+1,a+2);
 vector<int> projMult(projs.size()),bestProj=projMult;
 int extra=0,bestExtra=0;
 cout<<"projection rows "<<projs.size()<<" first outside counts";
 for(int h=0;h<min(5,(int)projs.size());h++)cout<<" "<<projs[h].os.size();cout<<endl;
 cout<<"rank "<<R<<" U "<<U<<" outside "<<O<<" scale "<<K<<" groups "<<G<<" shift arcs "<<sh<<" residual arcs "<<F.e.size()<<endl;
 vector<Choice> choices((size_t)O*K),best=choices;int flow=F.run(),M=0,bestGap=K*O-flow,bestM=0;cout<<"initial flow "<<flow<<" deficit "<<bestGap<<endl;
 vector<u32> splits;u32 splitAll=(1u<<(2*R-2))-1;for(u32 m=(1u<<(R-1))-1;m<=splitAll;m=nextmask(m))splits.push_back(m);mt19937 rng(seed);shuffle(splits.begin(),splits.end(),rng);
 vector<int> path,term,order(G);iota(order.begin(),order.end(),0);
 auto removeUnit=[&](int arc,int v){assert(F.e[arc].cap+F.e[arc^1].cap>0);if(F.e[arc].cap){F.e[arc].cap--;return;}F.e[arc^1].cap--;F.cancelPath(v);flow--;};
 auto addUnit=[&](int arc,int v){if(F.available(v,path)){F.e[arc^1].cap++;F.augmentPath(v,path);flow++;}else F.e[arc].cap++;};
 // Independent of the cut heuristic, all choices are literal disjoint completions.
 // Prefer routes that can immediately reach a free terminal; the exact maxflow
 // after the batch handles invalidated residual paths and global rerouting.
 auto pick=[&](u32 e,int& b,int& c,int limit,bool routeOnly){u32 comp=all&~(e|3u);assert(__builtin_popcount(comp)==2*R-1);comp^=1u<<(31-__builtin_clz(comp));int n=splits.size();int st=rng()%n;for(int j=0;j<min(n,limit);j++){u32 B=_pdep_u32(splits[(st+j)%n],comp),Cc=comp^B;int ib=single[B>>2],ic=single[Cc>>2]+1;assert(ib>=0&&ic>=1);if(F.lev[ib]>=0||F.lev[ic]>=0)continue;if(routeOnly){int tb=term[ib],tc=term[ic];if(tb<0||tc<0||!F.e[sinkArc[tb]].cap||!F.e[sinkArc[tc]].cap||(tb==tc&&F.e[sinkArc[tb]].cap<2))continue;}
 b=ib;c=ic;return true;}return false;};
 auto demand=[&](){return K*O+M+extra;};
 auto rebuild=[&](){F.reset();M=0;extra=0;for(int i=0;i<U;i++)F.e[loadArc[i]].cap=0;
   for(int i=0;i<G;i++){auto&g=groups[i];int pc=0;for(int j=g.lo;j<g.hi;j++)for(int k=0;k<K;k++){
     auto ch=choices[(size_t)j*K+k];if(ch.b==-1)pc++;else if(ch.b>=0){F.e[loadArc[ch.b]].cap++;F.e[loadArc[ch.c]].cap++;M++;}}
     F.e[g.arc].cap=pc;
   }
   for(int h=0;h<(int)projs.size();h++)if(projMult[h]){
      auto &p=projs[h];for(int i:p.ss)F.e[loadArc[i]].cap+=projMult[h];
      extra+=projMult[h]*((int)p.ss.size()-(int)p.os.size());
   }
   flow=F.run();
 };
 auto saveBest=[&](){int gap=demand()-flow;if(gap<bestGap){bestGap=gap;best=choices;bestM=M;bestProj=projMult;bestExtra=extra;cout<<"BEST scaled deficit "<<bestGap<<" / "<<K<<endl;}};
 auto restoreBest=[&](){choices=best;projMult=bestProj;rebuild();assert(M==bestM&&extra==bestExtra&&demand()-flow==bestGap);};
 auto charge=[&](int j,Choice ch){auto &g=groups[itemGroup[j]];
   if(ch.b==-2)return -1;
   if(ch.b==-1)return int(F.lev[g.b]>=0&&(g.a<0||F.lev[g.a]>=0));
   return int(F.lev[ch.b]>=0)+int(F.lev[ch.c]>=0);
 };
 auto eraseChoice=[&](int j,Choice ch){auto &g=groups[itemGroup[j]];
   if(ch.b==-1)removeUnit(g.arc,U+itemGroup[j]);
   else{assert(ch.b>=0);removeUnit(loadArc[ch.b],ch.b);removeUnit(loadArc[ch.c],ch.c);M--;}
 };
 // Choose a macro row decreasing the current cut charge, at one integer
 // unit of the common scale. This is discovery only; final verification
 // checks each row's exact incidence and coverage independently of scoring.
 auto tryProjection=[&](){
   vector<int> mx(O,-1),which(O,-1);
   for(int j=0;j<O;j++)for(int k=0;k<K;k++){int c=charge(j,choices[(size_t)j*K+k]);if(c>mx[j]){mx[j]=c;which[j]=k;}}
   int besth=-1,score=0;
   for(int h=0;h<(int)projs.size();h++){
      if(projMult[h]>=K)continue;auto &p=projs[h];int z=0;bool ok=true;
      for(int j:p.os){if(mx[j]<0){ok=false;break;}z+=mx[j];}
      if(!ok)continue;for(int i:p.ss)z-=F.lev[i]>=0;
      if(z>score){score=z;besth=h;}
   }
   if(besth<0)return false;
   auto &p=projs[besth];int newExtra=(int)p.ss.size()-(int)p.os.size();
   int rm=0;for(int j:p.os)rm+=choices[(size_t)j*K+which[j]].b>=0;
   if(demand()+newExtra-rm>K*U+bestGap)return false;
   for(int j:p.os){auto &ch=choices[(size_t)j*K+which[j]];eraseChoice(j,ch);ch={-2,besth};}
   for(int i:p.ss)addUnit(loadArc[i],i);
   projMult[besth]++;extra+=newExtra;
   cout<<"macro "<<besth<<" slots "<<p.a+1<<","<<p.b+1<<","<<p.c+1<<" cut reduction "<<score<<" removed M "<<rm<<" outside "<<p.os.size()<<" preflow deficit "<<demand()-flow<<endl;
   flow+=F.run();cout<<"macro deficit "<<demand()-flow<<endl;saveBest();return true;
 };
 for(int round=0;round<rounds&&bestGap>0;round++){
   assert(!F.bfs());int deficit=demand()-flow;F.reverseForest(path,term);shuffle(order.begin(),order.end(),rng);
   if(tryProjection()){if(demand()-flow>bestGap+max(1000,bestGap/5)){cout<<"restore best after macro"<<endl;restoreBest();}else continue;}
   int converted=0,reassigned=0,reverted=0,attempt=0,added=0;
   // Start with the A149 type improvement: unsent P -> two sink-reachable
   // literal matching endpoints. Unlike a frozen greedy choice, later passes
   // may reassign or revert any selected matching unit.
   int budget=max(1000,3*max(deficit,bestGap));
   for(int pass=0;pass<3&&added<budget;pass++)for(int i:order){if(added>=budget)break;auto&g=groups[i];int pcharge=(F.lev[g.b]>=0&&(g.a<0||F.lev[g.a]>=0));
     for(int j=g.lo;j<g.hi&&added<budget;j++)for(int k=0;k<K&&added<budget;k++){
       auto &ch=choices[(size_t)j*K+k];if(ch.b==-2)continue;bool wasP=ch.b==-1;
       int oldcharge=wasP?pcharge:(F.lev[ch.b]>=0)+(F.lev[ch.c]>=0);
       if(oldcharge==0)continue;
       if(pass==0&&(!wasP||!F.e[g.arc].cap))continue;
       if(pass==1&&wasP&&F.e[g.arc].cap)continue;
       if(pass==2&&round<2)continue;
       int b=-1,c=-1;bool useP=false;
       if(!wasP&&pcharge<oldcharge){useP=true;}
       else{
          if(wasP&&demand()>=K*U)continue;
          attempt++;
          // In the third pass allow a cut-improving choice even when the
          // selected endpoints do not currently have distinct free routes.
          if(!pick(items[j].mask,b,c,tries,pass<2))continue;
       }
       if(wasP){removeUnit(g.arc,U+i);M--;}
       else{removeUnit(loadArc[ch.b],ch.b);removeUnit(loadArc[ch.c],ch.c);M-=2;}
       if(useP){addUnit(g.arc,U+i);ch={-1,-1};M++;reverted++;}
       else{addUnit(loadArc[b],b);addUnit(loadArc[c],c);ch={b,c};M+=2;if(wasP)converted++;else reassigned++;}
       added++;
     }
   }
   cout<<"round "<<round<<" attempts "<<attempt<<" converted "<<converted<<" reassigned "<<reassigned<<" reverted "<<reverted<<" preflow deficit "<<demand()-flow<<endl;
   flow+=F.run();int gap=demand()-flow;cout<<"round "<<round<<" flow "<<flow<<" M "<<M<<" demand "<<demand()<<" deficit "<<gap<<endl;
   saveBest();
   if(!added){if(tries<(int)splits.size()){tries=min((int)splits.size(),tries*4);cout<<"increase split search "<<tries<<endl;}else break;}
   if(gap>bestGap+max(1000,bestGap/5)){cout<<"restore best configuration"<<endl;restoreBest();tries=min((int)splits.size(),tries*2);}
 }
 if(demand()-flow!=bestGap){restoreBest();}
 // Verify every selected literal constraint, source capacity and exact flow.
 vector<int> loads(U);int mcheck=0;vector<int> projCover(projs.size());
 for(auto&g:groups){int k=0;for(int j=g.lo;j<g.hi;j++){
   vector<int> seen;for(int h=0;h<K;h++){
      auto ch=choices[(size_t)j*K+h];if(ch.b==-1){assert(ch.c==-1);continue;}
      k++;
      if(ch.b==-2){assert(ch.c>=0&&ch.c<(int)projs.size());auto &p=projs[ch.c];
         assert(binary_search(p.os.begin(),p.os.end(),j));seen.push_back(ch.c);projCover[ch.c]++;continue;}
      assert(ch.b>=0&&ch.c>=0&&ch.b<U&&ch.c<U);u32 B=star[ch.b],Cc=star[ch.c];
      assert((B&3)==1&&(Cc&3)==2&&!(B&Cc)&&!(B&items[j].mask)&&!(Cc&items[j].mask)&&allowed(items[j].mask)&&!(items[j].mask&3));loads[ch.b]++;loads[ch.c]++;mcheck++;
   }
   sort(seen.begin(),seen.end());for(int i=0,jj;i<(int)seen.size();i=jj){for(jj=i+1;jj<(int)seen.size()&&seen[jj]==seen[i];jj++);assert(jj-i<=projMult[seen[i]]);}
 }assert(F.e[g.arc].cap+F.e[g.arc^1].cap==K*(g.hi-g.lo)-k);}
 int excheck=0;for(int h=0;h<(int)projs.size();h++){
   auto &p=projs[h];assert(projCover[h]==projMult[h]*(int)p.os.size());
   if(projMult[h]){for(int i:p.ss)loads[i]+=projMult[h];excheck+=projMult[h]*((int)p.ss.size()-(int)p.os.size());cout<<"verified macro "<<h<<" multiplicity "<<projMult[h]<<" stars "<<p.ss.size()<<" outside "<<p.os.size()<<endl;}
 }
 assert(mcheck==M&&excheck==extra);for(int i=0;i<U;i++){assert(F.e[loadArc[i]].cap+F.e[loadArc[i]^1].cap==loads[i]);assert(F.e[sinkArc[i]].cap+F.e[sinkArc[i]^1].cap==K);}F.verify(flow);cout<<"EXACT upper numerator "<<(i64)K*U+demand()-flow<<" denominator "<<K<<" lower "<<U<<" deficit "<<demand()-flow<<" matching choices "<<M<<" macro extra "<<extra<<endl;
}
