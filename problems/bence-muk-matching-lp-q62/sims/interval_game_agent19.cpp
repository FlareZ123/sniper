// Exact dominance-interval pricing and incremental DAG flow repair for the rank-nine tangent game.
// Derived from configuration_game_agent19.cpp; every configuration and final flow are checked.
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
#include <filesystem>
#include <omp.h>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
#include <immintrin.h>
using namespace std;
using u32=uint32_t;using u64=uint64_t;using i64=int64_t;
int C[32][11],N,R,V,U,O,K; i64 INF;
static inline int rankmask(u32 m){int z=0,j=1;while(m){int p=__builtin_ctz(m);m&=m-1;z+=C[p][j++];}return z;}
static inline bool allowed(u32 m){int j=1;while(m){int p=__builtin_ctz(m);m&=m-1;if(3*j>p+1)return true;++j;}return false;}
static inline u32 nextmask(u32 x){u32 u=x&-x,v=x+u;return v+(((v^x)/u)>>2);}
static inline u32 fpartner(u32 m){u32 c=((1u<<N)-1)^m,f=0;for(int j=0;j<R;j++){c&=c-1;u32 b=c&-c;f|=b;c&=c-1;}return f;}
static inline u32 gpartner(u32 m){int p=N-2*R,h=R;u32 g=0;for(int t=N-1;t>=0;t--){p+=((m>>t)&1u)?1:-1;if(p<0)return 0;if(p<h){assert(h-p==1);g|=1u<<t;h=p;}}assert(h==0&&__builtin_popcount(g)==R);return g;}
static inline bool pairvalid(u32 a,u32 b){int x=0,y=0;bool ab=true,ba=true;for(int t=0;t<N;t++){x+=(a>>t)&1;y+=(b>>t)&1;ab&=2*x+y<=t+1;ba&=x+2*y<=t+1;}return ab||ba;}
struct Edge{int to,next;i64 cap;};
struct Flow{
 int n,s,t;vector<int> head,lev,it,q;vector<Edge> e;
 Flow(int n_,int s_,int t_,size_t reserve):n(n_),s(s_),t(t_),head(n,-1),lev(n),it(n),q(n){e.reserve(reserve);}
 int add(int u,int v,i64 c){assert(u>=0&&u<n&&v>=0&&v<n&&c>=0);int j=e.size();assert(j>=0&&j<INT32_MAX-2);e.push_back({v,head[u],c});head[u]=j;e.push_back({u,head[v],0});head[v]=j+1;return j;}
 bool bfs(){fill(lev.begin(),lev.end(),-1);int l=0,r=0;q[r++]=s;lev[s]=0;while(l<r){int u=q[l++];if(lev[t]>=0&&lev[u]>=lev[t])continue;for(int k=head[u];k>=0;k=e[k].next){int v=e[k].to;if(e[k].cap&&lev[v]<0){lev[v]=lev[u]+1;q[r++]=v;}}}return lev[t]>=0;}
 i64 dfs(int u,i64 lim){if(u==t)return lim;i64 tot=0;for(int &k=it[u];k>=0&&tot<lim;k=e[k].next){auto &a=e[k];if(a.cap&&lev[a.to]==lev[u]+1){i64 z=dfs(a.to,min(lim-tot,a.cap));if(z){a.cap-=z;e[k^1].cap+=z;tot+=z;if(tot==lim)break;}}}if(tot==0)lev[u]=-1;return tot;}
 i64 run(){i64 total=0;int phase=0;auto start=chrono::steady_clock::now();while(bfs()){it=head;i64 z=0;while((z=dfs(s,INF))>0)total+=z;if(phase%20==0)cerr<<"  phase "<<phase+1<<" additional "<<total<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";phase++;}cerr<<"  maxflow phases "<<phase<<" additional "<<total<<"\n";return total;}
 void verify(i64 value){assert(!bfs());vector<i64> bal(n,0);i64 cut=0;for(int k=0;k<(int)e.size();k+=2){auto a=e[k],b=e[k+1];int u=b.to,v=a.to;assert(a.cap>=0&&b.cap>=0);i64 c=a.cap+b.cap;bal[u]-=b.cap;bal[v]+=b.cap;if(lev[u]>=0&&lev[v]<0){assert(a.cap==0);cut+=c;}if(lev[v]>=0&&lev[u]<0){if(b.cap)cerr<<"reverse crossing "<<u<<" "<<v<<" "<<b.cap<<endl;assert(!b.cap);}}for(int u=0;u<n;u++)assert(bal[u]==(u==s?-value:u==t?value:0));if(cut!=value)cerr<<"CUT "<<cut<<" VALUE "<<value<<" sourcelev "<<lev[s]<<" sinklev "<<lev[t]<<endl;assert(cut==value);cout<<"VERIFIED flow=cut "<<cut<<endl;}
 void reverseForest(vector<int>& path,vector<int>& terminal){path.assign(n,-1);terminal.assign(n,-1);int l=0,r=0;q[r++]=t;terminal[t]=t;while(l<r){int u=q[l++];for(int k=head[u];k>=0;k=e[k].next){int v=e[k].to;if(v==s||terminal[v]>=0||e[k^1].cap<=0)continue;path[v]=k^1;terminal[v]=(u==t?v:terminal[u]);q[r++]=v;}}}
 bool available(int v,const vector<int>& path){while(v!=t){int k=path[v];if(k<0||e[k].cap<=0)return false;v=e[k].to;}return true;}
 void augmentPath(int v,const vector<int>& path){while(v!=t){int k=path[v];assert(k>=0&&e[k].cap>0);e[k].cap--;e[k^1].cap++;v=e[k].to;}}
 void cancelPath(int v){while(v!=t){int k=head[v];while(k>=0&&((k&1)||e[k^1].cap==0))k=e[k].next;assert(k>=0);e[k].cap++;e[k^1].cap--;v=e[k].to;}}
 void reset(){for(int j=0;j<(int)e.size();j+=2){e[j].cap+=e[j^1].cap;e[j^1].cap=0;}}
};
struct Item{u64 key;u32 mask;};
struct Choice{int b=-1,c=-1;};
struct Group{int a,b,lo,hi,arc;};
// The first p complement positions are fixed. The remaining earliest
// completions in each lane independently give lower bounds for every
// completion in this subtree, since both star deficit lanes are monotone.
struct SplitNode { u32 amin,bmin; int left=-1,right=-1; };
struct SplitTree {
 vector<SplitNode> nodes;
 int k,m;
 SplitTree(int k_):k(k_),m(2*k_){build(0,0,0,0,0);}
 int build(int p,int a,int b,u32 A,u32 B){
   int id=nodes.size();
   u32 amin=A|(((1u<<(k-a))-1)<<p),bmin=B|(((1u<<(k-b))-1)<<p);
   nodes.push_back({amin,bmin,-1,-1});
   if(a==k||b==k){assert(!(amin&bmin)&&((amin|bmin)==((1u<<m)-1)));return id;}
   int l=build(p+1,a+1,b,A|(1u<<p),B);
   int r=build(p+1,a,b+1,A,B|(1u<<p));
   nodes[id].left=l;nodes[id].right=r;return id;
 }
};
struct PriceSearch {
 const SplitTree& tree;const vector<int>& single;const vector<int>& d;u32 comp;
 int best;Choice ch;long long visits=0;
 inline pair<int,int> endpoints(int id) const {
   const auto& n=tree.nodes[id];
   return {single[_pdep_u32(n.amin,comp)>>2],single[_pdep_u32(n.bmin,comp)>>2]+1};
 }
 inline int bound(int id) {auto [a,b]=endpoints(id);assert(a>=0&&b>0);visits++;return d[a]+d[b];}
 inline void visit(int id,int lb) {
   if(lb>=best)return;
   const auto& n=tree.nodes[id];
   if(n.left<0){auto [a,b]=endpoints(id);best=lb;ch={a,b};return;}
   int l=n.left,r=n.right,vl=bound(l),vr=bound(r);
   if(vr<vl){swap(l,r);swap(vl,vr);}
   visit(l,vl);visit(r,vr);
 }
 void run(){if(best>0)visit(0,bound(0));}
};
int main(int argc,char**argv){R=argc>1?atoi(argv[1]):9;int rounds=argc>2?atoi(argv[2]):20,tries=argc>3?atoi(argv[3]):128,seed=argc>4?atoi(argv[4]):19;K=argc>5?atoi(argv[5]):10000;string dir=argc>6?argv[6]:"game";filesystem::create_directories(dir);assert(R>=2&&R<=9&&rounds>=0&&tries>0&&K>=1&&K<=1000000);N=3*R+1;for(int i=0;i<=N;i++){C[i][0]=1;for(int j=1;j<=min(i,R);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}V=C[N][R];U=V-C[N-2][R];INF=2ll*V*K+1;u32 all=(1u<<N)-1;
 vector<int> ids(V,-1);vector<u32> star;star.reserve(U);vector<Item> items;items.reserve(V-U);vector<int> single(1u<<(N-2),-1);
 for(u32 m=(1u<<R)-1;m<=all;m=nextmask(m)){if(m&3){ids[rankmask(m)]=star.size();if((m&3)==1)single[m>>2]=star.size();if((m&3)==2)assert(single[m>>2]+1==(int)star.size());star.push_back(m);}else if(allowed(m))items.push_back({0,m});}assert((int)star.size()==U);O=items.size();assert(O==(i64)V*R/(R+1)-U);
 for(auto& x:items){u32 f=fpartner(x.mask),g=gpartner(x.mask);assert((f&3)==2&&pairvalid(x.mask,f));int b=ids[rankmask(f)],a=(g&3)?ids[rankmask(g)]:-1;assert(b>=0);if(a>=0)assert(pairvalid(x.mask,g));if(a>b)swap(a,b);x.key=(u64(u32(a+1))<<32)|u32(b+1);}
 sort(items.begin(),items.end(),[](auto&a,auto&b){return a.key!=b.key?a.key<b.key:a.mask<b.mask;});vector<Group> groups;for(int i=0,j;i<O;i=j){for(j=i+1;j<O&&items[j].key==items[i].key;j++);int a=int(items[i].key>>32)-1,b=int(items[i].key&0xffffffffu)-1;groups.push_back({a,b,i,j,-1});}int G=groups.size(),s=U+G,t=s+1;
 size_t sh=0;for(u32 m:star){u32 a=m&~(m>>1)&((1u<<(N-1))-1);while(a){int p=__builtin_ctz(a);a&=a-1;if((m^(3u<<p))&3)sh++;}}
 Flow F(t+1,s,t,2*(2ull*U+sh+3ull*G));vector<int> loadArc(U),sinkArc(U);for(int i=0;i<U;i++){u32 m=star[i];loadArc[i]=F.add(s,i,0);sinkArc[i]=F.add(i,t,K);u32 a=m&~(m>>1)&((1u<<(N-1))-1);while(a){int p=__builtin_ctz(a);a&=a-1;u32 v=m^(3u<<p);if(v&3){int j=ids[rankmask(v)];assert(j>i);F.add(i,j,INF);}}}
 for(int i=0;i<G;i++){auto&g=groups[i];g.arc=F.add(s,U+i,(i64)K*(g.hi-g.lo));F.add(U+i,g.b,INF);if(g.a>=0&&g.a!=g.b)F.add(U+i,g.a,INF);}
 cout<<"rank "<<R<<" U "<<U<<" outside "<<O<<" scale "<<K<<" groups "<<G<<" shift arcs "<<sh<<" residual arcs "<<F.e.size()<<endl;
 vector<u32> splits;u32 splitAll=(1u<<(2*R-2))-1;for(u32 m=(1u<<(R-1))-1;m<=splitAll;m=nextmask(m))splits.push_back(m);mt19937 rng(seed);shuffle(splits.begin(),splits.end(),rng);
 vector<int> itemGroup(O);for(int i=0;i<G;i++)for(int j=groups[i].lo;j<groups[i].hi;j++)itemGroup[j]=i;
 SplitTree tree(R-1);assert(tree.nodes.size()==2*splits.size()-1);
 cout<<"EXACT pricing split leaves "<<splits.size()<<" tree nodes "<<tree.nodes.size()<<endl;
 vector<vector<unsigned char>> cuts;vector<int> cutSizes;vector<vector<i64>> mat;int configs=0;const int D=1000000;
 auto file=[&](int i){return dir+"/config-"+to_string(i)+".bin";};
 auto tally=[&](const vector<Choice>& ch,vector<int>& load,vector<int>& pc){load.assign(U,0);pc.assign(G,0);int M=0;
   for(int j=0;j<O;j++){auto c=ch[j];if(c.b<0){assert(c.b==-1&&c.c==-1);pc[itemGroup[j]]++;continue;}assert(c.b>=0&&c.b<U&&c.c>=0&&c.c<U);u32 B=star[c.b],Cc=star[c.c],E=items[j].mask;
     assert((B&3)==1&&(Cc&3)==2&&!(B&Cc)&&!(B&E)&&!(Cc&E)&&allowed(E)&&!(E&3));load[c.b]++;load[c.c]++;M++;
   }return M;
 };
 auto readConf=[&](int c,vector<int>& load,vector<int>& pc){ifstream f(file(c),ios::binary);assert(f);load.resize(U);pc.resize(G);f.read((char*)load.data(),(size_t)U*sizeof(int));f.read((char*)pc.data(),(size_t)G*sizeof(int));assert(f);};
 auto charge=[&](const vector<unsigned char>& cut,int size,const vector<int>& load,const vector<int>& pc){i64 v=-size;for(int s=0;s<U;s++)if(cut[s])v+=load[s];for(int g=0;g<G;g++)if(cut[groups[g].b]&&(groups[g].a<0||cut[groups[g].a]))v+=pc[g];return v;};
 auto addConf=[&](const vector<Choice>& ch){vector<int> load,pc;int M=tally(ch,load,pc);ofstream f(file(configs),ios::binary);f.write((char*)load.data(),(size_t)U*sizeof(int));f.write((char*)pc.data(),(size_t)G*sizeof(int));f.write((char*)ch.data(),(size_t)O*sizeof(Choice));f.close();assert(f);for(int k=0;k<(int)cuts.size();k++)mat[k].push_back(charge(cuts[k],cutSizes[k],load,pc));cout<<"CONFIG "<<configs<<" M "<<M<<" demand "<<O+M<<endl;configs++;};
 auto addSpecificCut=[&](vector<unsigned char> q){assert((int)q.size()==U);int n=accumulate(q.begin(),q.end(),0);for(int k=0;k<(int)cuts.size();k++)if(q==cuts[k]){cout<<"DUPLICATE CUT "<<k<<endl;return k;}
   for(int i=0;i<U;i++)if(q[i])for(int j=F.head[i];j>=0;j=F.e[j].next)if(!(j&1)&&F.e[j].to<U)assert(q[F.e[j].to]);
   vector<i64> row;vector<int> load,pc;for(int c=0;c<configs;c++){readConf(c,load,pc);row.push_back(charge(q,n,load,pc));}int k=cuts.size();cuts.push_back(move(q));cutSizes.push_back(n);mat.push_back(move(row));ofstream f(dir+"/cut-"+to_string(k)+".bin",ios::binary);f.write((char*)cuts.back().data(),U);cout<<"CUT "<<k<<" size "<<n<<" charges";for(auto v:mat.back())cout<<" "<<v;cout<<endl;return k;
 };
 auto addCut=[&](){assert(!F.bfs());vector<unsigned char> q(U);for(int i=0;i<U;i++)q[i]=F.lev[i]>=0;return addSpecificCut(move(q));};
 vector<Choice> ch(O);
 if(rounds>0){addConf(ch);
   if(argc>8){ifstream f(argv[8],ios::binary);assert(f);f.read((char*)ch.data(),(size_t)O*sizeof(Choice));assert(f);assert(f.peek()==EOF);addConf(ch);}
   addSpecificCut(vector<unsigned char>(U,1)); // exact global demand budget
   addSpecificCut(vector<unsigned char>(U,0)); // max cut overload is nonnegative
 }
 vector<int> cw,rw,bestCW;double val=0; i64 bestGap=INT64_MAX;int bestIteration=-1;
 auto solveGame=[&](){ofstream f(dir+"/matrix.txt");f<<cuts.size()<<" "<<configs<<" "<<K<<" "<<D<<"\n";for(auto &row:mat){assert((int)row.size()==configs);for(auto v:row)f<<v<<" ";f<<"\n";}f.close();string cmd="python3 "+string(argc>7?argv[7]:"game_lp.py")+" "+dir;assert(system(cmd.c_str())==0);ifstream g(dir+"/weights.txt");g>>val;cw.resize(configs);rw.resize(cuts.size());for(int& x:cw)g>>x;for(int& x:rw)g>>x;assert(g&&accumulate(cw.begin(),cw.end(),0)==K);if(!rw.empty())assert(accumulate(rw.begin(),rw.end(),0)==D);cout<<"GAME value "<<val<<" cols";for(auto x:cw)cout<<" "<<x;cout<<" rows";for(auto x:rw)cout<<" "<<x;cout<<endl;};
 // The source capacities alone vary. Remove excess source flow,
 // then cancel it down the original acyclic graph in topological order.
 // This preserves feasibility and reuses the remaining flow exactly.
 i64 liveFlow=0;
 auto buildFlow=[&](const vector<int>& w){
   vector<i64> sc(U),gc(G);vector<int> load,pc;
   for(int c=0;c<(int)w.size();c++)if(w[c]){readConf(c,load,pc);for(int i=0;i<U;i++)sc[i]+=(i64)w[c]*load[i];for(int g=0;g<G;g++)gc[g]+=(i64)w[c]*pc[g];}
   vector<i64> debt(U+G);i64 H=0,removed=0;
   auto cap=[&](int arc,int v,i64 nw){assert(nw>=0);i64 used=F.e[arc^1].cap;H+=nw;
     if(used>nw){i64 z=used-nw;debt[v]+=z;removed+=z;F.e[arc^1].cap=nw;used=nw;}
     F.e[arc].cap=nw-used;};
   for(int i=0;i<U;i++)cap(loadArc[i],i,sc[i]);for(int g=0;g<G;g++)cap(groups[g].arc,U+g,gc[g]);
   auto cancel=[&](int u){i64 z=debt[u];if(!z)return;assert(z>0);
     for(int k=F.head[u];k>=0&&z;k=F.e[k].next){if(k&1)continue;int v=F.e[k].to;assert(v==t||(v<U&&(u>=U||v>u)));i64 take=min(z,F.e[k^1].cap);if(!take)continue;F.e[k^1].cap-=take;F.e[k].cap+=take;z-=take;
       if(v==t)liveFlow-=take;else debt[v]+=take;
     }assert(z==0);debt[u]=0;};
   i64 before=liveFlow;for(int g=0;g<G;g++)cancel(U+g);for(int i=0;i<U;i++)cancel(i);
   assert(before-liveFlow==removed&&liveFlow>=0);
   i64 check=0,check2=0;for(int i=0;i<U;i++){check+=F.e[loadArc[i]^1].cap;check2+=F.e[sinkArc[i]^1].cap;}for(int g=0;g<G;g++)check+=F.e[groups[g].arc^1].cap;
   assert(check==liveFlow&&check2==liveFlow);
   cout<<"WARM source demand "<<H<<" retained flow "<<liveFlow<<" canceled "<<removed<<endl;
   liveFlow+=F.run();assert(!F.bfs());return pair<i64,i64>{H,liveFlow};
 };
 auto bestResponse=[&](int limit,int iteration){vector<int> d(U),q(G);i64 loss=0;for(int k=0;k<(int)rw.size();k++)if(rw[k]){assert(rw[k]>=0);auto &cut=cuts[k];for(int i=0;i<U;i++)if(cut[i])d[i]+=rw[k];for(int g=0;g<G;g++)if(cut[groups[g].b]&&(groups[g].a<0||cut[groups[g].a]))q[g]+=rw[k];loss+=(i64)rw[k]*cutSizes[k];}
   // A nonnegative weighted sum of checked upsets is monotone. Verify
   // directly as well, because this is the exact interval bound premise.
   for(int i=0;i<U;i++)for(int k=F.head[i];k>=0;k=F.e[k].next)if(!(k&1)&&F.e[k].to<U)assert(d[i]<=d[F.e[k].to]);
   i64 cost=0,actual=0,tests=0,brute=0;int M=0;int ns=splits.size();
   #pragma omp parallel for schedule(dynamic,512) reduction(+:cost,actual,tests,brute,M)
   for(int j=0;j<O;j++){
     int g=itemGroup[j];auto &gr=groups[g];int literal=d[gr.b];if(gr.a>=0)literal=min(literal,d[gr.a]);assert(q[g]<=literal);
     u32 comp=all&~(items[j].mask|3u);comp^=1u<<(31-__builtin_clz(comp));
     PriceSearch ps{tree,single,d,comp,literal,{-1,-1},0};
     // Sample a few leaves for an incumbent only; the tree proves the
     // exact min even if this heuristic has found nothing.
     if(literal>0){
       u64 z=(u64)(items[j].mask+1)*0x9e3779b97f4a7c15ull+(u64)(iteration+1)*0xbf58476d1ce4e5b9ull;int st=(z^(z>>31))%ns;
       for(int k=0;k<min(ns,limit)&&ps.best;k++){
         u32 B=_pdep_u32(splits[(st+k)%ns],comp),Cc=comp^B;int ib=single[B>>2],ic=single[Cc>>2]+1;assert(ib>=0&&ic>=1);tests++;
         int v=d[ib]+d[ic];if(v<ps.best){ps.best=v;ps.ch={ib,ic};}
       }
       ps.run();tests+=ps.visits;
     }
     if(R<=6){int b=literal;for(u32 sp:splits){u32 B=_pdep_u32(sp,comp),Cc=comp^B;int ib=single[B>>2],ic=single[Cc>>2]+1;b=min(b,d[ib]+d[ic]);brute++;}assert(b==ps.best);}
     actual+=ps.best;
     if(ps.best<q[g]){assert(ps.ch.b>=0&&ps.ch.c>=0);ch[j]=ps.ch;cost+=ps.best;M++;}
     else{ch[j]={-1,-1};cost+=q[g];}
   }
   cout<<"EXACT INTERVAL PRICING M "<<M<<" cost queries "<<tests<<" brute crosschecks "<<brute<<" grouped gain "<<cost-loss<<" / "<<D<<" literal tangent gain "<<actual-loss<<" / "<<D<<endl;
   if(actual>loss){
     ofstream f(dir+"/witness-d.txt");f<<R<<" "<<D<<" "<<actual-loss<<"\n";for(int i=0;i<U;i++)if(d[i])f<<star[i]<<" "<<d[i]<<"\n";cout<<"POSITIVE EXACT LITERAL TANGENT "<<actual-loss<<" / "<<D<<endl;
   }
   return cost-loss;
 };
 if(rounds==0){
   ifstream f(dir+"/best-weights.txt");int scale=0;f>>bestGap>>scale>>bestIteration;assert(f&&scale==K&&bestIteration>=0);int w;while(f>>w){assert(w>=0);bestCW.push_back(w);}assert(!bestCW.empty()&&accumulate(bestCW.begin(),bestCW.end(),0)==K);
 }
 for(int it=0;it<rounds;it++){
   solveGame();auto [H,flow]=buildFlow(cw);i64 gap=H-flow;cout<<"MIX "<<it<<" H "<<H<<" F "<<flow<<" gap "<<gap<<" / "<<K<<endl;
   if(gap<bestGap){bestGap=gap;bestCW=cw;bestIteration=it;cout<<"BEST MIX "<<bestGap<<" / "<<K<<endl;ofstream f(dir+"/best-weights.txt");f<<bestGap<<" "<<K<<" "<<bestIteration<<"\n";for(auto x:bestCW)f<<x<<" ";f<<"\n";}
   int k=addCut();i64 check=0;for(int c=0;c<configs;c++)check+=mat[k][c]*cw[c];assert(check==gap);
   if(!gap)break;
   solveGame();i64 br=bestResponse(tries,it);
   // Complete pricing if sampled column fails to beat the restricted game.
   // The interval oracle is already exhaustive, regardless of the sample cap.
   if((double)br/D>=val-1e-6){cout<<"EXACT PRICING STALL (rounding or restricted optimum)"<<endl;}
   addConf(ch);
 }
 assert(bestIteration>=0);cout<<"REPLAY BEST iteration "<<bestIteration<<endl;auto [H,flow]=buildFlow(bestCW);assert(H-flow==bestGap);
 // Re-read and independently tally all nonzero configuration columns.
 vector<i64> expected(U),gp(G);vector<int> load,pc,load2,pc2;for(int c=0;c<(int)bestCW.size();c++)if(bestCW[c]){ifstream f(file(c),ios::binary);load.resize(U);pc.resize(G);f.read((char*)load.data(),(size_t)U*sizeof(int));f.read((char*)pc.data(),(size_t)G*sizeof(int));f.read((char*)ch.data(),(size_t)O*sizeof(Choice));assert(f);tally(ch,load2,pc2);assert(load==load2&&pc==pc2);for(int i=0;i<U;i++)expected[i]+=(i64)bestCW[c]*load[i];for(int g=0;g<G;g++)gp[g]+=(i64)bestCW[c]*pc[g];}
 for(int i=0;i<U;i++){assert(F.e[loadArc[i]].cap+F.e[loadArc[i]^1].cap==expected[i]);assert(F.e[sinkArc[i]].cap+F.e[sinkArc[i]^1].cap==K);}for(int g=0;g<G;g++)assert(F.e[groups[g].arc].cap+F.e[groups[g].arc^1].cap==gp[g]);F.verify(flow);cout<<"EXACT GAME upper numerator "<<(i64)K*U+bestGap<<" denominator "<<K<<" lower "<<U<<" deficit "<<bestGap<<endl;
}
