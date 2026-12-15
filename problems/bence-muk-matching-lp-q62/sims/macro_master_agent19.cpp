// Exact Pareto cut-signature master and incremental DAG flow repair.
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
#include <unordered_map>
#include <limits>
#include <cstring>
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

struct Pat {
 u64 pos=0,dbl=0;
 bool operator==(const Pat& b)const{return pos==b.pos&&dbl==b.dbl;}
 bool operator<(const Pat& b)const{return pos!=b.pos?pos<b.pos:dbl<b.dbl;}
};
static inline bool dominates(Pat a,Pat b){return !(a.pos&~b.pos)&&!(a.dbl&~b.dbl);}
static inline Pat pattern(u64 a,u64 b){return {a|b,a&b};}
struct Opt {Pat p;Choice c;};
static inline u64 hash64(u64 x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
struct VecHash {size_t operator()(const vector<Pat>& v)const{u64 h=v.size()+0x9e3779b97f4a7c15ull;for(auto p:v)h=hash64(h^hash64(p.pos)^hash64(p.dbl+0x9e3779b97f4a7c15ull));return h;}};
struct Pareto {
 const SplitTree& tree;const vector<int>& single;const vector<u64>& sig;u32 comp;u64 seed;
 vector<Opt> opts; i64 queries=0;
 bool covered(Pat p)const{for(const auto &o:opts)if(dominates(o.p,p))return true;return false;}
 void insert(Opt x){if(covered(x.p))return;opts.erase(remove_if(opts.begin(),opts.end(),[&](const Opt& y){return dominates(x.p,y.p);}),opts.end());opts.push_back(x);}
 inline pair<int,int> endpoints(int id)const{const auto& n=tree.nodes[id];return {single[_pdep_u32(n.amin,comp)>>2],single[_pdep_u32(n.bmin,comp)>>2]+1};}
 inline Pat bound(int id){auto [a,b]=endpoints(id);assert(a>=0&&b>0);queries++;return pattern(sig[a],sig[b]);}
 void visit(int id,Pat lb){
   if(covered(lb))return;
   const auto& n=tree.nodes[id];
   if(n.left<0){auto [a,b]=endpoints(id);insert({lb,{a,b}});return;}
   int l=n.left,r=n.right;Pat pl=bound(l),pr=bound(r);
   int sl=__builtin_popcountll(pl.pos)+__builtin_popcountll(pl.dbl),sr=__builtin_popcountll(pr.pos)+__builtin_popcountll(pr.dbl);
   if(sr<sl||(sr==sl&&(hash64(seed+id)&1))){swap(l,r);swap(pl,pr);}
   visit(l,pl);visit(r,pr);
 }
 void run(Pat p){opts.clear();opts.push_back({p,{-1,-1}});visit(0,bound(0));sort(opts.begin(),opts.end(),[](auto& a,auto& b){return a.p<b.p;});}
};
struct Macro {int a,b,c,k;}; // blocks a<=b<c, or star-erasing selector k>0
struct Type{vector<Pat> pats;vector<int> coeff;int count=0;};
struct Assign{int j,b,c,w;};
int main(int argc,char**argv){
 R=argc>1?atoi(argv[1]):9;int rounds=argc>2?atoi(argv[2]):20,tries=argc>3?atoi(argv[3]):32,seed=argc>4?atoi(argv[4]):19;K=argc>5?atoi(argv[5]):10000;string dir=argc>6?argv[6]:"pareto";string pyscript=argc>7?argv[7]:"pareto_master.py";
 filesystem::create_directories(dir);assert(R>=2&&R<=9&&rounds>=1&&rounds<=60&&tries>=0&&K>=1&&K<=1000000);
 N=3*R+1;for(int i=0;i<=N;i++){C[i][0]=1;for(int j=1;j<=min(i,R);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
 V=C[N][R];U=V-C[N-2][R];INF=2ll*V*K+1;u32 all=(1u<<N)-1;
 vector<int> ids(V,-1);vector<u32> star;star.reserve(U);vector<Item> items;items.reserve(V-U);vector<int> single(1u<<(N-2),-1);
 for(u32 m=(1u<<R)-1;m<=all;m=nextmask(m)){if(m&3){ids[rankmask(m)]=star.size();if((m&3)==1)single[m>>2]=star.size();if((m&3)==2)assert(single[m>>2]+1==(int)star.size());star.push_back(m);}else if(allowed(m))items.push_back({0,m});}
 assert((int)star.size()==U);O=items.size();assert(O==(i64)V*R/(R+1)-U);
 for(auto& x:items){u32 f=fpartner(x.mask),g=gpartner(x.mask);assert((f&3)==2&&pairvalid(x.mask,f));int b=ids[rankmask(f)],a=(g&3)?ids[rankmask(g)]:-1;assert(b>=0);if(a>=0)assert(pairvalid(x.mask,g));if(a>b)swap(a,b);x.key=(u64(u32(a+1))<<32)|u32(b+1);}
 sort(items.begin(),items.end(),[](auto&a,auto&b){return a.key!=b.key?a.key<b.key:a.mask<b.mask;});vector<Group> groups;
 for(int i=0,j;i<O;i=j){for(j=i+1;j<O&&items[j].key==items[i].key;j++);int a=int(items[i].key>>32)-1,b=int(items[i].key&0xffffffffu)-1;groups.push_back({a,b,i,j,-1});}int G=groups.size(),s=U+G,t=s+1;
 size_t sh=0;for(u32 m:star){u32 a=m&~(m>>1)&((1u<<(N-1))-1);while(a){int p=__builtin_ctz(a);a&=a-1;if((m^(3u<<p))&3)sh++;}}
 Flow F(t+1,s,t,2*(2ull*U+sh+3ull*G));vector<int> loadArc(U),sinkArc(U);
 for(int i=0;i<U;i++){u32 m=star[i];loadArc[i]=F.add(s,i,0);sinkArc[i]=F.add(i,t,K);u32 a=m&~(m>>1)&((1u<<(N-1))-1);while(a){int p=__builtin_ctz(a);a&=a-1;u32 v=m^(3u<<p);if(v&3){int j=ids[rankmask(v)];assert(j>i);F.add(i,j,INF);}}}
 // Aggregate over deletion triples with their first two positions in
 // prescribed early blocks and their maximum in a strictly later block.
 // All multiplicities are literal projection incidence counts.
 vector<u32> blocks;int l=2;
 auto block=[&](int h){assert(h>l&&h<=N);blocks.push_back(((1u<<h)-1)^((1u<<l)-1));l=h;};
 assert(R>=4);
 block(5);block(7);int rem=N-l;block(l+rem/3);block(l+(N-l)/2);block(N);assert(blocks.size()==5);
 vector<Macro> macros;
 for(int a=0;a<5;a++)for(int b=a;b<5;b++)for(int c=b+1;c<5;c++)macros.push_back({a,b,c,0});
 for(int k=1;k<=3;k++)macros.push_back({-1,-1,-1,k});
 int Q=macros.size();
 auto pc=[](u32 z){return __builtin_popcount(z);};
 auto coeff=[&](u32 A,Macro h){
   bool isstar=A&3;
   if(h.k){
     int k=h.k,cut=max(4,2*k+1); // c>cut in one-based labels
     u32 late=all^((1u<<cut)-1),early=((1u<<(2*k+1))-1)^3u;
     if(!isstar)return (A&12)?0:pc(A&late);
     if((A&3)==3||!(A&12))return 0;
     bool I=pc(A&early)>=k;
     if((A&3)!=(I?1u:2u))return 0;
     return pc(late&~A);
   }
   u32 X=blocks[h.a],Y=blocks[h.b],Z=blocks[h.c],notA=all^A;
   int ax=pc(A&X),ay=pc(A&Y),az=pc(A&Z);
   int cx=pc(notA&X),cy=pc(notA&Y),cz=pc(notA&Z);
   if(h.a!=h.b){
     if(!isstar)return cx*cy*az;
     if(A&1)return ax*cy*cz;
     return cx*ay*cz;
   }
   if(!isstar)return cx*(cx-1)/2*az;
   int inv=0;u32 B=A&X;
   while(B){int p=__builtin_ctz(B);B&=B-1;u32 low=(1u<<p)-1;
     inv+=pc(notA&X&((A&1)?~low:low));}
   return inv*cz;
 };
 // Independent literal counting on the small control.
 if(R<=5){
   auto direct=[&](u32 A,Macro h){
     int z=0;
     if(h.k){
       int cut=max(4,2*h.k+1);
       for(int c=cut;c<N;c++){
         u32 T=3u|(1u<<c);if(pc(A&T)!=1)continue;u32 B=A&~T;
         bool inJ=B&12,inI=inJ&&pc(B&(((1u<<(2*h.k+1))-1)^3u))>=h.k;
         int app=inI?0:inJ?1:c;z+=bool(A&(1u<<app));
       }
     }else{
       for(int a=2;a<N;a++)if(blocks[h.a]&(1u<<a))for(int b=a+1;b<N;b++)if(blocks[h.b]&(1u<<b))for(int c=b+1;c<N;c++)if(blocks[h.c]&(1u<<c)){
         u32 T=(1u<<a)|(1u<<b)|(1u<<c);if(pc(A&T)!=1)continue;int app=(A&1)?a:(A&2)?b:c;z+=bool(A&(1u<<app));
       }
     }return z;
   };
   for(u32 A:star)for(auto h:macros)assert(coeff(A,h)==direct(A,h));
   for(auto e:items)for(auto h:macros)assert(coeff(e.mask,h)==direct(e.mask,h));
   cout<<"VERIFIED macro coefficient enumeration"<<endl;
 }
 vector<uint16_t> osc((size_t)O*Q),ssc((size_t)U*Q);
 #pragma omp parallel for schedule(static)
 for(int i=0;i<O;i++)for(int q=0;q<Q;q++){int c=coeff(items[i].mask,macros[q]);assert(c>=0&&c<=65535);osc[(size_t)i*Q+q]=c;}
 #pragma omp parallel for schedule(static)
 for(int i=0;i<U;i++)for(int q=0;q<Q;q++){int c=coeff(star[i],macros[q]);assert(c>=0&&c<=65535);ssc[(size_t)i*Q+q]=c;}
 vector<i64> macroStar(Q),macroOut(Q);
 for(int i=0;i<U;i++)for(int q=0;q<Q;q++)macroStar[q]+=ssc[(size_t)i*Q+q];
 for(int i=0;i<O;i++)for(int q=0;q<Q;q++)macroOut[q]+=osc[(size_t)i*Q+q];
 for(int q=0;q<Q;q++)cout<<"MACRO "<<q<<" star "<<macroStar[q]<<" outside "<<macroOut[q]<<endl;
 vector<int> itemGroup(O);
 for(int i=0;i<G;i++){auto&g=groups[i];g.arc=F.add(s,U+i,0);F.add(U+i,g.b,INF);if(g.a>=0&&g.a!=g.b)F.add(U+i,g.a,INF);for(int j=g.lo;j<g.hi;j++)itemGroup[j]=i;}
 vector<u32> splits;u32 splitAll=(1u<<(2*R-2))-1;for(u32 m=(1u<<(R-1))-1;m<=splitAll;m=nextmask(m))splits.push_back(m);
 mt19937 rng(seed);shuffle(splits.begin(),splits.end(),rng);
 SplitTree tree(R-1);assert(tree.nodes.size()==2*splits.size()-1);
 cout<<"RANK "<<R<<" U "<<U<<" OUTSIDE "<<O<<" GROUPS "<<G<<" SCALE "<<K<<" SPLITS "<<splits.size()<<" ARCS "<<F.e.size()<<endl;
 vector<u64> sig(U,0);vector<int> cutSizes;vector<vector<i64>> cutMacro;const int D=1000000;
 auto ppat=[&](int j){auto &g=groups[itemGroup[j]];return Pat{sig[g.b]&(g.a>=0?sig[g.a]:~0ull),0};};
 auto mpat=[&](Choice c){assert(c.b>=0&&c.c>=0);return pattern(sig[c.b],sig[c.c]);};
 auto addCut=[&](int mode){ // 0 empty, 1 all, 2 residual source side
   assert(cutSizes.size()<63);int n=0;u64 bit=1ull<<cutSizes.size(),same=cutSizes.empty()?0:((1ull<<cutSizes.size())-1);
   vector<unsigned char> q(U);vector<unsigned char> sinkreach;
   if(mode==3){sinkreach.assign(F.n,0);int a=0,b=0;F.q[b++]=t;sinkreach[t]=1;while(a<b){int u=F.q[a++];for(int k=F.head[u];k>=0;k=F.e[k].next){int v=F.e[k].to;if(F.e[k^1].cap&&!sinkreach[v]){sinkreach[v]=1;F.q[b++]=v;}}}assert(!sinkreach[s]);}
   for(int i=0;i<U;i++){q[i]=mode==1||(mode==2&&F.lev[i]>=0)||(mode==3&&!sinkreach[i]);n+=q[i];if(q[i])same&=sig[i];else same&=~sig[i];}
   if(same){cout<<"DUPLICATE CUT "<<__builtin_ctzll(same)<<" size "<<n<<endl;return false;}
   for(int i=0;i<U;i++)if(q[i])for(int j=F.head[i];j>=0;j=F.e[j].next)if(!(j&1)&&F.e[j].to<U)assert(q[F.e[j].to]);
   for(int i=0;i<U;i++)if(q[i])sig[i]|=bit;
   cutSizes.push_back(n);vector<i64> ch(Q);for(int i=0;i<U;i++)if(q[i])for(int j=0;j<Q;j++)ch[j]+=ssc[(size_t)i*Q+j];cutMacro.push_back(move(ch));cout<<"CUT "<<cutSizes.size()-1<<" size "<<n<<" mode "<<mode<<endl;return true;
 };
 addCut(0);addCut(1);
 i64 liveFlow=0;
 auto buildFlow=[&](const vector<i64>& sc,const vector<i64>& gc){
   vector<i64> debt(U+G);i64 H=0,removed=0;
   auto cap=[&](int arc,int v,i64 nw){assert(nw>=0);i64 used=F.e[arc^1].cap;H+=nw;if(used>nw){i64 z=used-nw;debt[v]+=z;removed+=z;F.e[arc^1].cap=nw;used=nw;}F.e[arc].cap=nw-used;};
   for(int i=0;i<U;i++)cap(loadArc[i],i,sc[i]);for(int g=0;g<G;g++)cap(groups[g].arc,U+g,gc[g]);
   auto cancel=[&](int u){i64 z=debt[u];if(!z)return;assert(z>0);for(int k=F.head[u];k>=0&&z;k=F.e[k].next){if(k&1)continue;int v=F.e[k].to;assert(v==t||(v<U&&(u>=U||v>u)));i64 take=min(z,F.e[k^1].cap);if(!take)continue;F.e[k^1].cap-=take;F.e[k].cap+=take;z-=take;if(v==t)liveFlow-=take;else debt[v]+=take;}assert(z==0);debt[u]=0;};
   i64 before=liveFlow;for(int g=0;g<G;g++)cancel(U+g);for(int i=0;i<U;i++)cancel(i);assert(before-liveFlow==removed&&liveFlow>=0);
   i64 check=0,check2=0;for(int i=0;i<U;i++){check+=F.e[loadArc[i]^1].cap;check2+=F.e[sinkArc[i]^1].cap;}for(int g=0;g<G;g++)check+=F.e[groups[g].arc^1].cap;assert(check==liveFlow&&check2==liveFlow);
   cout<<"WARM demand "<<H<<" retained "<<liveFlow<<" canceled "<<removed<<endl;liveFlow+=F.run();assert(!F.bfs());return H;
 };
 auto tally=[&](const vector<Assign>& a,const vector<i64>& mac,vector<i64>& sc,vector<i64>& gc){sc.assign(U,0);gc.assign(G,0);vector<i64> seen(O);i64 m=0;
   assert((int)mac.size()==Q);for(int q=0;q<Q;q++)assert(mac[q]>=0);
   for(int i=0;i<U;i++)for(int q=0;q<Q;q++)sc[i]+=mac[q]*ssc[(size_t)i*Q+q];
   for(int i=0;i<O;i++)for(int q=0;q<Q;q++)seen[i]+=mac[q]*osc[(size_t)i*Q+q];
   for(auto z:a){assert(z.j>=0&&z.j<O&&z.w>0);seen[z.j]+=z.w;if(z.b<0){assert(z.b==-1&&z.c==-1);gc[itemGroup[z.j]]+=z.w;}
     else{assert(z.b<U&&z.c>=0&&z.c<U);u32 B=star[z.b],Cc=star[z.c],E=items[z.j].mask;assert((B&3)==1&&(Cc&3)==2&&!(B&Cc)&&!(B&E)&&!(Cc&E)&&allowed(E)&&!(E&3));sc[z.b]+=z.w;sc[z.c]+=z.w;m+=z.w;}}
   for(i64 x:seen)assert(x>=K);return m;
 };
 vector<Assign> bestA;vector<i64> bestMac(Q,0),zeroMac(Q,0); i64 bestGap=INT64_MAX;int bestIt=-2;vector<i64> sc,gc;
 auto assess=[&](const vector<Assign>& a,const vector<i64>& mac,int it){i64 M=tally(a,mac,sc,gc),H=buildFlow(sc,gc),gap=H-liveFlow;assert(H>=0&&gap>=0);
   cout<<"EXACT MIX "<<it<<" M "<<M<<" H "<<H<<" F "<<liveFlow<<" GAP "<<gap<<" / "<<K<<endl;
   if(gap<bestGap){bestGap=gap;bestA=a;bestMac=mac;bestIt=it;cout<<"BEST "<<bestGap<<" / "<<K<<endl;ofstream f(dir+"/best-assign.bin",ios::binary);i64 n=bestA.size();f.write((char*)&n,sizeof(n));f.write((char*)bestMac.data(),Q*sizeof(i64));f.write((char*)bestA.data(),bestA.size()*sizeof(Assign));assert(f);}
   return gap;
 };
 vector<Assign> initial;initial.reserve(O);for(int j=0;j<O;j++)initial.push_back({j,-1,-1,K});
 if(argc>8){ifstream f(argv[8],ios::binary);assert(f);for(int j=0;j<O;j++){Choice c;f.read((char*)&c,sizeof(c));assert(f);initial[j].b=c.b;initial[j].c=c.c;}assert(f.peek()==EOF);}
 if(!assess(initial,zeroMac,-1)){cout<<"INITIAL SATURATION"<<endl;rounds=0;}else{assert(addCut(2));addCut(3);}
 vector<int> order(O);iota(order.begin(),order.end(),0);
 for(int it=0;it<rounds;it++){
   if(cutSizes.size()>=61)break;int m=cutSizes.size();vector<vector<Opt>> options(O);i64 queries=0,brute=0,totalOpt=0;int maxOpt=0;
   #pragma omp parallel for schedule(dynamic,512) reduction(+:queries,brute,totalOpt) reduction(max:maxOpt)
   for(int j=0;j<O;j++){
     u32 comp=all&~(items[j].mask|3u);comp^=1u<<(31-__builtin_clz(comp));Pat pp=ppat(j);
     Pareto ps{tree,single,sig,comp,hash64(items[j].mask+1000003ull*(it+1))};ps.run(pp);
     if(R<=6){Pareto full{tree,single,sig,comp,0};full.opts.push_back({pp,{-1,-1}});for(u32 sp:splits){u32 B=_pdep_u32(sp,comp),Cc=comp^B;Choice c{single[B>>2],single[Cc>>2]+1};full.insert({mpat(c),c});brute++;}sort(full.opts.begin(),full.opts.end(),[](auto&a,auto&b){return a.p<b.p;});assert(full.opts.size()==ps.opts.size());for(int i=0;i<(int)ps.opts.size();i++)assert(ps.opts[i].p==full.opts[i].p);}
     for(auto o:ps.opts)assert(o.p==(o.c.b<0?pp:mpat(o.c)));
     queries+=ps.queries;totalOpt+=ps.opts.size();maxOpt=max(maxOpt,(int)ps.opts.size());options[j]=move(ps.opts);
   }
   unordered_map<vector<Pat>,int,VecHash> typeMap;vector<Type> types;vector<int> typeOf(O);vector<Pat> key;
   for(int j=0;j<O;j++){key.clear();for(auto o:options[j])key.push_back(o.p);vector<int> cf(Q);for(int q=0;q<Q;q++){cf[q]=osc[(size_t)j*Q+q];key.push_back({(u64)cf[q],~0ull});}auto [k,newkey]=typeMap.emplace(key,types.size());if(newkey){vector<Pat> ps(key.begin(),key.end()-Q);types.push_back({move(ps),move(cf),0});}typeOf[j]=k->second;types[k->second].count++;}
   i64 typeOpt=0;for(auto &g:types)typeOpt+=g.pats.size();
   cout<<"PARETO "<<it<<" cuts "<<m<<" queries "<<queries<<" brute "<<brute<<" literal options "<<totalOpt<<" max "<<maxOpt<<" TYPES "<<types.size()<<" master options "<<typeOpt<<endl;
   ofstream out(dir+"/master.txt");out<<m<<" "<<types.size()<<" "<<K<<" "<<D<<" "<<Q<<"\n";for(int n:cutSizes)out<<n<<" ";out<<"\n";for(int k=0;k<m;k++){for(i64 c:cutMacro[k])out<<c<<" ";out<<"\n";}for(auto &g:types){out<<g.count<<" "<<g.pats.size();for(int c:g.coeff)out<<" "<<c;out<<"\n";for(auto p:g.pats)out<<p.pos<<" "<<p.dbl<<"\n";}out.close();assert(out);
   assert(system(("python3 "+pyscript+" "+dir).c_str())==0);
   ifstream in(dir+"/master-weights.txt");double val;in>>val;vector<int> rw(m);for(int& x:rw)in>>x;assert(accumulate(rw.begin(),rw.end(),0)==D);vector<i64> mac(Q);for(auto &x:mac){in>>x;assert(x>=0&&x<=K);}cout<<"MACRO multipliers";for(auto x:mac)cout<<" "<<x;cout<<endl;vector<i64> residual(types.size(),K);for(int i=0;i<(int)types.size();i++){for(int q=0;q<Q;q++)residual[i]-=mac[q]*types[i].coeff[q];residual[i]=max<i64>(0,residual[i]);}vector<vector<i64>> quota(types.size());i64 dualLoss=0,dualCost=0;vector<i64> cutCharge(m,0);
   for(int k=0;k<m;k++){assert(rw[k]>=0);dualLoss+=(i64)rw[k]*cutSizes[k];cutCharge[k]=-(i64)K*cutSizes[k];for(int q=0;q<Q;q++)cutCharge[k]+=mac[q]*cutMacro[k][q];}
   auto weighted=[&](Pat p){int z=0;for(int k=0;k<m;k++)z+=rw[k]*(((p.pos>>k)&1)+((p.dbl>>k)&1));return z;};
   for(int i=0;i<(int)types.size();i++){auto &g=types[i];quota[i].resize(g.pats.size());i64 sum=0;int minCost=INT32_MAX;
     for(int q=0;q<(int)g.pats.size();q++){i64 w;in>>w;assert(w>=0);quota[i][q]=w;sum+=w;auto p=g.pats[q];minCost=min(minCost,weighted(p));for(int k=0;k<m;k++)cutCharge[k]+=w*(((p.pos>>k)&1)+((p.dbl>>k)&1));}
     assert(sum==residual[i]*g.count);dualCost+=(i64)g.count*minCost;
   }assert(in);i64 restricted=*max_element(cutCharge.begin(),cutCharge.end()),dual=dualCost-dualLoss;
   cout<<"RESTRICTED numeric "<<val<<" exact upper "<<restricted<<" / "<<K<<" exact lower "<<dual<<" / "<<D<<endl;
   assert(dual*K<=restricted*D);
   if(dual>0){ofstream f(dir+"/positive-deficits.txt");f<<R<<" "<<D<<" "<<dual<<"\n";for(int i=0;i<U;i++){int v=0;for(int k=0;k<m;k++)if((sig[i]>>k)&1)v+=rw[k];if(v)f<<star[i]<<" "<<v<<"\n";}cout<<"POSITIVE EXACT GROUPED TANGENT "<<dual<<" / "<<D<<endl;break;}
   vector<int> ptr(types.size());vector<Assign> next;next.reserve(O+typeOpt);shuffle(order.begin(),order.end(),rng);
   // Exact quotas, assigned to literal items of the same type. Optional
   // alternate representatives with the SAME signature spread loads.
   vector<i64> balance(U,0);
   for(int j:order){int g=typeOf[j],left=residual[g];auto &opts=options[j];assert(opts.size()==quota[g].size());u32 comp=all&~(items[j].mask|3u);comp^=1u<<(31-__builtin_clz(comp));
     while(left){int &q=ptr[g];while(q<(int)quota[g].size()&&!quota[g][q])q++;assert(q<(int)quota[g].size());int w=min<i64>(left,quota[g][q]);quota[g][q]-=w;left-=w;Choice c=opts[q].c;Pat pat=opts[q].p;
       if(c.b>=0&&tries){auto score=[&](Choice x){return max(balance[x.b],balance[x.c])*2+balance[x.b]+balance[x.c];};i64 best=score(c);int st=hash64(items[j].mask+1000003ull*(it+1)+q)%splits.size();for(int k=0;k<min(tries,(int)splits.size());k++){u32 B=_pdep_u32(splits[(st+k)%splits.size()],comp),Cc=comp^B;Choice alt{single[B>>2],single[Cc>>2]+1};if(mpat(alt)==pat&&score(alt)<best){c=alt;best=score(c);}}balance[c.b]+=w;balance[c.c]+=w;assert(mpat(c)==pat);}
       next.push_back({j,c.b,c.c,w});
     }
   }
   for(auto &q:quota)for(i64 x:q)assert(x==0);
   options.clear();options.shrink_to_fit();typeMap.clear();typeMap.rehash(0);
   // The exact current cut charges must equal the master assignment,
   // independent of numeric solver, rounding or endpoint tie choices.
   vector<i64> replay(m);for(int k=0;k<m;k++){replay[k]=-(i64)K*cutSizes[k];for(int q=0;q<Q;q++)replay[k]+=mac[q]*cutMacro[k][q];}
   for(auto z:next){Pat p=z.b<0?ppat(z.j):mpat({z.b,z.c});for(int k=0;k<m;k++)replay[k]+=(i64)z.w*(((p.pos>>k)&1)+((p.dbl>>k)&1));}
   assert(replay==cutCharge);
   i64 gap=assess(next,mac,it);assert(gap>=restricted);if(!gap)break;
   bool fresh=addCut(2);fresh=addCut(3)||fresh;if(!fresh){cout<<"RESTRICTED ROUNDING STALL "<<gap<<" / "<<K<<endl;break;}
 }
 assert(bestIt>=-1);cout<<"REPLAY BEST "<<bestIt<<endl;
 vector<Assign> stored;{ifstream f(dir+"/best-assign.bin",ios::binary);i64 n=0;f.read((char*)&n,sizeof(n));assert(f&&n>=0&&n<=(i64)O*K);vector<i64> storedMac(Q);f.read((char*)storedMac.data(),Q*sizeof(i64));assert(storedMac==bestMac);stored.resize(n);f.read((char*)stored.data(),stored.size()*sizeof(Assign));assert(f&&f.peek()==EOF);}
 i64 M=tally(stored,bestMac,sc,gc),H=buildFlow(sc,gc);assert(H-liveFlow==bestGap);
 for(int i=0;i<U;i++){assert(F.e[loadArc[i]].cap+F.e[loadArc[i]^1].cap==sc[i]);assert(F.e[sinkArc[i]].cap+F.e[sinkArc[i]^1].cap==K);}for(int g=0;g<G;g++)assert(F.e[groups[g].arc].cap+F.e[groups[g].arc^1].cap==gc[g]);
 F.verify(liveFlow);cout<<"EXACT MACRO upper numerator "<<(i64)K*U+bestGap<<" denominator "<<K<<" lower "<<U<<" deficit "<<bestGap<<endl;
}
