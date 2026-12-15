// Literal tangent transport with mutable matching choices and integer mixtures.
// Builds on A149 individual_transport_agent149.cpp (04469f2957905c79677152aa9904a163b28d0b4d).
// Every final choice and the complete flow are verified with integer arithmetic.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <string>
#include <omp.h>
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
int main(int argc,char**argv){R=argc>1?atoi(argv[1]):9;int rounds=argc>2?atoi(argv[2]):20,tries=argc>3?atoi(argv[3]):128,seed=argc>4?atoi(argv[4]):19;K=argc>5?atoi(argv[5]):1;assert(R>=2&&R<=9&&rounds>=0&&tries>0&&K>=1&&K<=16);N=3*R+1;for(int i=0;i<=N;i++){C[i][0]=1;for(int j=1;j<=min(i,R);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}V=C[N][R];U=V-C[N-2][R];INF=2*V*K+1;u32 all=(1u<<N)-1;
 vector<int> ids(V,-1);vector<u32> star;star.reserve(U);vector<Item> items;items.reserve(V-U);vector<int> single(1u<<(N-2),-1);
 for(u32 m=(1u<<R)-1;m<=all;m=nextmask(m)){if(m&3){ids[rankmask(m)]=star.size();if((m&3)==1)single[m>>2]=star.size();if((m&3)==2)assert(single[m>>2]+1==(int)star.size());star.push_back(m);}else if(allowed(m))items.push_back({0,m});}assert((int)star.size()==U);O=items.size();assert(O==(i64)V*R/(R+1)-U);
 for(auto& x:items){u32 f=fpartner(x.mask),g=gpartner(x.mask);assert((f&3)==2&&pairvalid(x.mask,f));int b=ids[rankmask(f)],a=(g&3)?ids[rankmask(g)]:-1;assert(b>=0);if(a>=0)assert(pairvalid(x.mask,g));if(a>b)swap(a,b);x.key=(u64(u32(a+1))<<32)|u32(b+1);}
 sort(items.begin(),items.end(),[](auto&a,auto&b){return a.key!=b.key?a.key<b.key:a.mask<b.mask;});vector<Group> groups;for(int i=0,j;i<O;i=j){for(j=i+1;j<O&&items[j].key==items[i].key;j++);int a=int(items[i].key>>32)-1,b=int(items[i].key&0xffffffffu)-1;groups.push_back({a,b,i,j,-1});}int G=groups.size(),s=U+G,t=s+1;
 size_t sh=0;for(u32 m:star){u32 a=m&~(m>>1)&((1u<<(N-1))-1);while(a){int p=__builtin_ctz(a);a&=a-1;if((m^(3u<<p))&3)sh++;}}
 Flow F(t+1,s,t,2*(2ull*U+sh+3ull*G));vector<int> loadArc(U),sinkArc(U);for(int i=0;i<U;i++){u32 m=star[i];loadArc[i]=F.add(s,i,0);sinkArc[i]=F.add(i,t,K);u32 a=m&~(m>>1)&((1u<<(N-1))-1);while(a){int p=__builtin_ctz(a);a&=a-1;u32 v=m^(3u<<p);if(v&3){int j=ids[rankmask(v)];assert(j>i);F.add(i,j,INF);}}}
 for(int i=0;i<G;i++){auto&g=groups[i];g.arc=F.add(s,U+i,K*(g.hi-g.lo));F.add(U+i,g.b,INF);if(g.a>=0&&g.a!=g.b)F.add(U+i,g.a,INF);}
 cout<<"rank "<<R<<" U "<<U<<" outside "<<O<<" scale "<<K<<" groups "<<G<<" shift arcs "<<sh<<" residual arcs "<<F.e.size()<<endl;
 vector<Choice> choices((size_t)O*K),best=choices;int flow=F.run(),M=0,bestGap=K*O-flow,bestM=0;cout<<"initial flow "<<flow<<" deficit "<<bestGap<<endl;
 vector<u32> splits;u32 splitAll=(1u<<(2*R-2))-1;for(u32 m=(1u<<(R-1))-1;m<=splitAll;m=nextmask(m))splits.push_back(m);mt19937 rng(seed);shuffle(splits.begin(),splits.end(),rng);
 vector<int> path,term,order(G);iota(order.begin(),order.end(),0);
 // Transactional changes to residual arcs, undone if the deficit increases.
 vector<pair<int,int>> undo;undo.reserve(1024);
 auto change=[&](int k,int dc){undo.push_back({k,F.e[k].cap});F.e[k].cap+=dc;assert(F.e[k].cap>=0);};
 auto removeUnit=[&](int arc,int v){assert(F.e[arc].cap+F.e[arc^1].cap>0);if(F.e[arc].cap){change(arc,-1);return;}change(arc^1,-1);flow--;while(v!=t){int k=F.head[v];while(k>=0&&((k&1)||F.e[k^1].cap==0))k=F.e[k].next;assert(k>=0);change(k,1);change(k^1,-1);v=F.e[k].to;}};
 auto addUnit=[&](int arc,int v){if(F.available(v,path)){change(arc^1,1);flow++;while(v!=t){int k=path[v];change(k,-1);change(k^1,1);v=F.e[k].to;}}else change(arc,1);};
 auto undoAll=[&](){for(auto it=undo.rbegin();it!=undo.rend();it++)F.e[it->first].cap=it->second;undo.clear();};
 auto gap=[&](){return K*O+M-flow;};
 auto changeChoice=[&](int i,Choice &ch,Choice next){auto &g=groups[i];bool wasP=ch.b<0,newP=next.b<0;int oldGap=gap(),oldF=flow,oldM=M;undo.clear();
   if(wasP)removeUnit(g.arc,U+i);else{removeUnit(loadArc[ch.b],ch.b);removeUnit(loadArc[ch.c],ch.c);M--;}
   if(newP)addUnit(g.arc,U+i);else{addUnit(loadArc[next.b],next.b);addUnit(loadArc[next.c],next.c);M++;}
   if(gap()>oldGap){undoAll();flow=oldF;M=oldM;return false;}
   ch=next;undo.clear();return true;
 };
 // Exact cut envelope. R is an upset of the star shift order. If a pair
 // partner is outside R, its charge is zero; otherwise the minimum
 // matching charge is zero precisely when both completion endpoints
 // are outside R. Test all canonical splits, without the discovery cap.
 vector<int> itemGroup(O);for(int i=0;i<G;i++)for(int j=groups[i].lo;j<groups[i].hi;j++)itemGroup[j]=i;
 vector<int> cutWeight(U,0);int numCuts=0;
 auto evaluateCut=[&](int round){
   assert(!F.bfs());int cutSize=0;for(int i=0;i<U;i++)if(F.lev[i]>=0){cutSize++;cutWeight[i]++;}numCuts++;
   vector<unsigned char> yes(O,0);i64 candidate=0,blocked=0,scans=0;
   #pragma omp parallel for schedule(dynamic,1024) reduction(+:candidate,blocked,scans)
   for(int j=0;j<O;j++){
     auto &g=groups[itemGroup[j]];if(F.lev[g.b]<0||(g.a>=0&&F.lev[g.a]<0))continue;candidate++;
     u32 comp=all&~(items[j].mask|3u);comp^=1u<<(31-__builtin_clz(comp));bool found=false;
     for(u32 sp:splits){u32 B=_pdep_u32(sp,comp),Cc=comp^B;int ib=single[B>>2],ic=single[Cc>>2]+1;scans++;if(F.lev[ib]<0&&F.lev[ic]<0){found=true;break;}}
     if(!found){blocked++;yes[j]=1;}
   }
   cout<<"EXACT CUT round "<<round<<" size "<<cutSize<<" pair candidates "<<candidate<<" matching blocked "<<blocked<<" split tests "<<scans<<" tangent gain "<<blocked-cutSize<<endl;
   // A positive exact envelope implies a literal half-lift witness.
   if(blocked>cutSize){
      ofstream out("cut-witness.txt");out<<R<<" "<<cutSize<<" "<<blocked<<"\n";for(int i=0;i<U;i++)if(F.lev[i]>=0)out<<star[i]<<"\n";out<<"OUTSIDE\n";for(int j=0;j<O;j++)if(yes[j])out<<items[j].mask<<"\n";cout<<"POSITIVE BINARY TANGENT "<<blocked-cutSize<<endl;return true;
   }
   return false;
 };
 auto pick=[&](u32 e,int& b,int& c,int limit,bool routeOnly){u32 comp=all&~(e|3u);assert(__builtin_popcount(comp)==2*R-1);comp^=1u<<(31-__builtin_clz(comp));int n=splits.size();int st=rng()%n;for(int j=0;j<min(n,limit);j++){u32 B=_pdep_u32(splits[(st+j)%n],comp),Cc=comp^B;int ib=single[B>>2],ic=single[Cc>>2]+1;assert(ib>=0&&ic>=1);if(F.lev[ib]>=0||F.lev[ic]>=0)continue;if(routeOnly){int tb=term[ib],tc=term[ic];if(tb<0||tc<0||!F.e[sinkArc[tb]].cap||!F.e[sinkArc[tc]].cap||(tb==tc&&F.e[sinkArc[tb]].cap<2))continue;}
 b=ib;c=ic;return true;}return false;};
 auto weightedChoice=[&](int j,int limit){auto &g=groups[itemGroup[j]];Choice best{-1,-1};int cost=cutWeight[g.b];if(g.a>=0)cost=min(cost,cutWeight[g.a]);if(!cost)return best;
   u32 comp=all&~(items[j].mask|3u);comp^=1u<<(31-__builtin_clz(comp));int n=splits.size(),st=rng()%n;
   for(int k=0;k<min(n,limit);k++){u32 B=_pdep_u32(splits[(st+k)%n],comp),Cc=comp^B;int ib=single[B>>2],ic=single[Cc>>2]+1;int v=cutWeight[ib]+cutWeight[ic];if(v<cost){best={ib,ic};cost=v;if(!cost)break;}}
   return best;
 };
 auto rebuild=[&](){F.reset();M=0;for(int i=0;i<U;i++)F.e[loadArc[i]].cap=0;for(int i=0;i<G;i++){auto&g=groups[i];int pc=0;for(int j=g.lo;j<g.hi;j++)for(int k=0;k<K;k++){auto ch=choices[(size_t)j*K+k];if(ch.b<0)pc++;else{F.e[loadArc[ch.b]].cap++;F.e[loadArc[ch.c]].cap++;M++;}}F.e[g.arc].cap=pc;}flow=F.run();};
 for(int round=0;round<rounds&&bestGap>0;round++){
   assert(!F.bfs());int deficit=gap();
   if(round%3==0&&evaluateCut(round))break;
   F.reverseForest(path,term);shuffle(order.begin(),order.end(),rng);
   int converted=0,reassigned=0,reverted=0,attempt=0,added=0;
   // First use unsent pairs, then saturated pairs (which can change the
   // geometry without increasing the deficit), then mutable M choices.
   int budget=max(1000,2*deficit);
   for(int pass=0;pass<3&&added<budget;pass++)for(int i:order){if(added>=budget)break;auto&g=groups[i];int pcharge=(F.lev[g.b]>=0&&(g.a<0||F.lev[g.a]>=0));
     for(int j=g.lo;j<g.hi&&added<budget;j++)for(int k=0;k<K&&added<budget;k++){
       auto &ch=choices[(size_t)j*K+k];bool wasP=ch.b<0;
       int oldcharge=wasP?pcharge:(F.lev[ch.b]>=0)+(F.lev[ch.c]>=0);
       if(!oldcharge)continue;
       if(pass==0&&(!wasP||!F.e[g.arc].cap))continue;
       if(pass==1&&(!wasP||F.e[g.arc].cap))continue;
       if(pass==2&&wasP)continue;
       if(!wasP&&pcharge<oldcharge){if(changeChoice(i,ch,{-1,-1})){reverted++;added++;continue;}}
       if(wasP&&K*O+M>=K*U)continue;
       attempt++;int b=-1,c=-1;if(!pick(items[j].mask,b,c,tries,true))continue;
       if(b==ch.b&&c==ch.c)continue;
       if(changeChoice(i,ch,{b,c})){if(wasP)converted++;else reassigned++;added++;}
     }
   }
   assert(gap()<=deficit);
   cout<<"round "<<round<<" attempts "<<attempt<<" converted "<<converted<<" reassigned "<<reassigned<<" reverted "<<reverted<<" preflow deficit "<<gap()<<endl;
   flow+=F.run();cout<<"round "<<round<<" flow "<<flow<<" M "<<M<<" demand "<<K*O+M<<" deficit "<<gap()<<endl;
   if(gap()<bestGap){bestGap=gap();best=choices;bestM=M;cout<<"BEST scaled deficit "<<bestGap<<" / "<<K<<endl;}
   if(!added){
      if(tries<(int)splits.size()){tries=min((int)splits.size(),tries*2);cout<<"increase split search "<<tries<<endl;}
      // Cut-weighted, limited perturbation: try a batch of new choices
      // only if monotone single-flow changes have stalled. The entire
      // resulting flow and every source load will still be checked.
      if(round%3==2&&gap()>0){
         assert(!F.bfs());F.reverseForest(path,term);int changed=0,limit=max(1000,gap()/8);
         for(int i:order){if(changed>=limit)break;auto&g=groups[i];for(int j=g.lo;j<g.hi&&changed<limit;j++)for(int k=0;k<K&&changed<limit;k++){
           auto &ch=choices[(size_t)j*K+k];auto nc=weightedChoice(j,tries);if(nc.b==ch.b&&nc.c==ch.c)continue;
           int oldCost=ch.b<0?min(cutWeight[g.b],g.a<0?cutWeight[g.b]:cutWeight[g.a]):cutWeight[ch.b]+cutWeight[ch.c];
           int newCost=nc.b<0?min(cutWeight[g.b],g.a<0?cutWeight[g.b]:cutWeight[g.a]):cutWeight[nc.b]+cutWeight[nc.c];
           if(newCost>=oldCost)continue;if(nc.b>=0&&ch.b<0&&K*O+M>=K*U)continue;
           undo.clear();if(ch.b<0)removeUnit(g.arc,U+i);else{removeUnit(loadArc[ch.b],ch.b);removeUnit(loadArc[ch.c],ch.c);M--;}
           if(nc.b<0)addUnit(g.arc,U+i);else{addUnit(loadArc[nc.b],nc.b);addUnit(loadArc[nc.c],nc.c);M++;}ch=nc;undo.clear();changed++;
         }}
         if(changed){flow+=F.run();cout<<"weighted perturbation "<<changed<<" deficit "<<gap()<<endl;if(gap()<bestGap){bestGap=gap();best=choices;bestM=M;}}
      }
   }
   if(gap()>bestGap+max(1000,bestGap/10)){cout<<"restore best configuration"<<endl;choices=best;rebuild();assert(M==bestM&&gap()==bestGap);}
 }
 if(gap()!=bestGap){choices=best;rebuild();assert(M==bestM&&gap()==bestGap);}
 if(gap()>0)evaluateCut(rounds);
 // Verify every selected literal constraint, source capacity and exact flow.
 vector<int> loads(U);int mcheck=0;for(auto&g:groups){int k=0;for(int j=g.lo;j<g.hi;j++)for(int h=0;h<K;h++){auto ch=choices[(size_t)j*K+h];if(ch.b<0){assert(ch.c<0);continue;}u32 B=star[ch.b],Cc=star[ch.c];assert((B&3)==1&&(Cc&3)==2&&!(B&Cc)&&!(B&items[j].mask)&&!(Cc&items[j].mask)&&allowed(items[j].mask)&&!(items[j].mask&3));loads[ch.b]++;loads[ch.c]++;k++;}mcheck+=k;assert(F.e[g.arc].cap+F.e[g.arc^1].cap==K*(g.hi-g.lo)-k);}
 assert(mcheck==M);for(int i=0;i<U;i++){assert(F.e[loadArc[i]].cap+F.e[loadArc[i]^1].cap==loads[i]);assert(F.e[sinkArc[i]].cap+F.e[sinkArc[i]^1].cap==K);}F.verify(flow);if(argc>6){assert(K==1);ofstream f(argv[6],ios::binary);f.write((char*)choices.data(),(size_t)O*sizeof(Choice));f.close();assert(f);}cout<<"EXACT upper numerator "<<(i64)K*U+K*O+M-flow<<" denominator "<<K<<" lower "<<U<<" deficit "<<K*O+M-flow<<" matching choices "<<M<<endl;
}
