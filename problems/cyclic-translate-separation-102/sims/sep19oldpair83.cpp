// Refinement-capacity enhanced maximum-weight 3/4 star census for the one-uncovered-point 19-translate problem.
// Derived from the completed weight-five solver; adds canonical translation
// ordering and no-repeat-at-cap pruning.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using U=__uint128_t;
constexpr int N=102,V=204,K=19;
constexpr U full=((U(1)<<N)-1)^1;
struct B {
 uint64_t w[4]={};
 void set(int p){w[p>>6]|=1ull<<(p&63);} void reset(int p){w[p>>6]&=~(1ull<<(p&63));}
 bool test(int p)const{return w[p>>6]>>(p&63)&1;}
 bool any()const{return w[0]||w[1]||w[2]||w[3];}
 int count()const{return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);}
 B operator&(B b)const{return {{w[0]&b.w[0],w[1]&b.w[1],w[2]&b.w[2],w[3]&b.w[3]}};}
 B operator|(B b)const{return {{w[0]|b.w[0],w[1]|b.w[1],w[2]|b.w[2],w[3]|b.w[3]}};}
 B operator^(B b)const{return {{w[0]^b.w[0],w[1]^b.w[1],w[2]^b.w[2],w[3]^b.w[3]}};}
 B operator-(B b)const{return {{w[0]&~b.w[0],w[1]&~b.w[1],w[2]&~b.w[2],w[3]&~b.w[3]}};}
 int pop(){for(int j=0;j<4;j++)if(w[j]){int i=__builtin_ctzll(w[j]);w[j]&=w[j]-1;return 64*j+i;}return -1;}
};
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int pop(U& x){int i=(uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));x&=x-1;return i;}
int pos(int x){return max(0,x);}
B covers[N],all,base,adj[V],third[N][20][20]; U sm[V],inter[V][V],uniontable[32][256];
int chosen[K],pts[V][10],light[20][103],words[20][6];
long long nodes=0,cap=0,pr[20]={}; bool capped=false;
int W=4, budget0=5; // normalized maximum weight W; E outside 0 + M <= 9-W
uint32_t starbit[N][V], rootMask=0;int starrow[N][20];
bool smaller(uint32_t m){uint32_t d=m^rootMask;return d && (m&(d&-d));}
uint32_t partialstar(int x,int k){uint32_t m=0;for(int j=0;j<k;j++)m|=starbit[x][chosen[j]];return m;}
void init(){
 const int A[]={0,1,4,43,54,71,74,85,98,100},B0[]={0,2,10,22,34,40,47,55,66,89};
 for(int s=0;s<V;s++){all.set(s);for(int j=0;j<10;j++){int x=((s<N?A[j]:B0[j])+s)%N;pts[s][j]=x;sm[s]|=U(1)<<x;covers[x].set(s);}}
 base=all-covers[0];
 vector<int> star;B b0=covers[0];while(b0.any())star.push_back(b0.pop());assert(star.size()==20);
 for(int x=0;x<N;x++){B b=covers[x];while(b.any()){int v=b.pop(),u=v/N*N+(v%N-x+N)%N;auto it=lower_bound(star.begin(),star.end(),u);assert(it!=star.end()&&*it==u);starbit[x][v]=1u<<(it-star.begin());starrow[x][it-star.begin()]=v;}}
 for(int i=0;i<V;i++)for(int j=0;j<V;j++)inter[i][j]=sm[i]&sm[j];
 for(int j=0;j<32;j++)for(int k=1;k<256;k++){int i=8*j+__builtin_ctz(k);uniontable[j][k]=uniontable[j][k&(k-1)]|(i<V?sm[i]:0);}
 for(int r=0;r<=19;r++){words[r][0]=1;int bin=1;for(int w=1;w<=5;w++){bin=w<=r?bin*(r-w+1)/w:0;words[r][w]=words[r][w-1]+bin;}}
 for(int r=0;r<=19;r++){int k=0,tot=0;uint64_t b=1;for(int t=0;t<=r&&k<102;t++){for(uint64_t j=0;j<b&&k<102;j++)light[r][++k]=(tot+=t);b=b*(r-t)/(t+1);}for(;k<102;)light[r][++k]=1000000;}
}
// For maximum weight three, a pair's common points can be distinguished
// only by different third rows, apart from at most one double point.
// This table depends solely on the normalized canonical triple threshold.
void initThird(){if(W!=3)return;for(int x=0;x<N;x++)for(int i=0;i<20;i++)for(int j=i+1;j<20;j++){
 B b;for(int k=0;k<20;k++)if(k!=i&&k!=j&&!smaller((1u<<i)|(1u<<j)|(1u<<k)))b.set(starrow[x][k]);third[x][i][j]=third[x][j][i]=b;
}}
B thirds(int x,int v,int w){return third[x][__builtin_ctz(starbit[x][v])][__builtin_ctz(starbit[x][w])];}
// There are at most four common points for the explicit two templates. Use
// a direct augmenting matching, with one optional unmatched point.
bool thirdMatch(int v,int w,U points,B pool){
 int n=pc(points);if(n<=1)return true;B supports[10];int j=0;
 while(points){int x=pop(points);supports[j++]=thirds(x,v,w)&pool;}
 // Hall's theorem with one universal dummy: every subset of points must
 // have at least |subset|-1 distinct possible third rows.
 assert(n<=4);B uni[16];for(int mask=1;mask<(1<<n);mask++){int i=__builtin_ctz((unsigned)mask);uni[mask]=uni[mask&(mask-1)]|supports[i];if(uni[mask].count()+1<__builtin_popcount((unsigned)mask))return false;}return true;
}
U coverunion(B b){U u=0;for(int j=0;j<4;j++){uint64_t w=b.w[j];if(w)for(int i=0;i<8;i++,w>>=8)u|=uniontable[j*8+i][w&255];}return u;}
struct State{
 U p[K]={},rep[7]={},ge[5]={}; uint8_t rw[7]={}; int E=0,D=0,M=0,nrep=0;
 int budget()const{return budget0-E-D-M;}
 bool ok()const{
  if(budget()<0||M>budget0-3)return false;
  int dh=0,dl=0;for(int i=0;i<nrep;i++){int q=pc(rep[i])-1;(rw[i]>=3?dh:dl)+=q;}
  return E+M+dh+max(dl,pos(3-pc(ge[3])))<=budget0;
 }
 bool group(U x,int w){int n=pc(x);if(n>1){if(w>=W)return false;D+=n-1;if(budget()<0||nrep>=7)return false;rep[nrep]=x;rw[nrep++]=w;}return true;}
};
bool rootstate(const array<int,4>& ids,State&s){
 int sig[N]={};U cls[32]={};
 for(int j=0;j<W;j++){chosen[j]=ids[j];for(int x:pts[ids[j]])sig[x]|=1<<j;}
 assert(sig[0]==(1<<W)-1);
 for(int x=1;x<N;x++)cls[sig[x]]|=U(1)<<x;
 for(int j=1;j<(1<<W);j++)if(cls[j]){int w=__builtin_popcount((unsigned)j),n=pc(cls[j]);if(w>W)return false;
  for(int q=1;q<=w;q++)s.ge[q]|=cls[j];
  s.E+=n*pos(w-2);
  if(w==1)s.p[__builtin_ctz((unsigned)j)]=cls[j];else if(!s.group(cls[j],w))return false;
 }
 for(int j=0;j<W;j++)s.M+=!s.p[j];
 U z=s.ge[W];while(z){int x=pop(z);if(smaller(partialstar(x,W)))return false;}
 return s.ok();
}
bool add(const State&s,int k,int v,State&t){
 U a=sm[v];assert(!(a&1));
 if(a&s.ge[W])return false;
 U z=a&s.ge[W-1];while(z){int x=pop(z);if(smaller(partialstar(x,k)|starbit[x][v]))return false;}
 t=s;t.nrep=0;t.D=0;t.E+=pc(a&s.ge[2]);
 for(int j=W;j>=2;j--)t.ge[j]|=a&s.ge[j-1];t.ge[1]|=a;
 for(int i=0;i<s.nrep;i++)if(!t.group(s.rep[i]&a,s.rw[i]+1)||!t.group(s.rep[i]&~a,s.rw[i]))return false;
 for(int i=0;i<k;i++){U x=s.p[i]&a;if(x){t.p[i]=s.p[i]&~a;t.M+=!t.p[i];if(!t.group(x,2))return false;}}
 t.p[k]=a&~s.ge[1];t.M+=!t.p[k];return t.ok();
}
struct Cost{int c=99,u=0,loss=0,e=0,minor=0,after=0;uint32_t pm=0,dm=0;uint8_t ps[K]={},ds[7]={};};
Cost cost(int v,const State&s,int k,U U0){
 Cost c;U a=sm[v];if(a&s.ge[W])return c;
 c.u=pc(a&U0);c.loss=(c.u==0);c.e=pc(a&s.ge[2]);int b=c.e+c.loss;
 for(int i=0;i<s.nrep;i++){int n=pc(s.rep[i]&a);if(n){if(s.rw[i]+1==W&&n>1)return c;c.ds[i]=n;c.dm|=1u<<i;if(n<pc(s.rep[i]))--b;}}
 for(int i=0;i<k;i++){int n=pc(a&s.p[i]);if(n){c.ps[i]=n;c.pm|=1u<<i;b+=n-1;if(n==pc(s.p[i])){++c.loss;++b;}}}
 int m=s.M+c.loss;if(m>budget0-3)return c;
 int en=s.E+c.e,dn=s.D+b-c.e-c.loss,h=pc(s.ge[3]|(a&s.ge[2]));
 if(en+m+max(dn,pos(3-h))>budget0)return c;
 c.c=b;return c;
}
bool pairOK(int v,int w,const State&s,const Cost* costs,U U0,const uint32_t* partial){
 U a=sm[v],b=sm[w],h=a&b;
 if(h&s.ge[W-1])return false;
 U z=h&s.ge[W-2]&~s.ge[W-1];while(z){int x=pop(z);if(smaller(partial[x]|starbit[x][v]|starbit[x][w]))return false;}
 const Cost&x=costs[v],&y=costs[w];int delta=x.c+y.c,loss=x.loss+y.loss;
 int cu=pc(h&U0),ml=(x.u==cu)-(x.u==0)+(y.u==cu)-(y.u==0);
 loss+=ml;delta+=ml+pos(cu-1);
 uint32_t mask=x.pm&y.pm;
 while(mask){int i=__builtin_ctz(mask);mask&=mask-1;
  int n=pc(s.p[i]),p=x.ps[i],q=y.ps[i],z=pc(h&s.p[i]);
  if(W==3&&z>1)return false;
  int l=(n==p+q-z)-(p==n)-(q==n);loss+=l;
  delta+=l+pos(p-z-1)+pos(q-z-1)+z+pos(z-1)-(p-1)-(q-1);
 }
 int m=s.M+loss;if(m>budget0-3)return false;
 mask=x.dm&y.dm;while(mask){int i=__builtin_ctz(mask);mask&=mask-1;
  int n=pc(s.rep[i]),p=x.ds[i],q=y.ds[i],z=pc(h&s.rep[i]);
  if(s.rw[i]+2==W&&z>1)return false;
  int groups=(z>0)+(p>z)+(q>z)+(n>p+q-z);delta+=(p<n)+(q<n)-(groups-1);
 }
 if(delta>s.budget())return false;
 int en=s.E+x.e+y.e+pc(h&s.ge[1]&~s.ge[2]);
 int dn=s.E+s.M+s.D+delta-en-m;
 int high=pc(s.ge[3]|((a|b)&s.ge[2])|(h&s.ge[1]));
 return en+m+max(dn,pos(3-high))<=budget0;
}
// Exact incidence refinement: all nontrivial old signature classes, including
// the uncovered class (with the fixed zero included when there is one).
int wordcap(int r,int w){return w<0?0:words[r][w];}
int minor(int n,int x){return min(x,n-x);}
bool refineCost(Cost&c,const State&s,int k,int r,int m0,const int*pn,const int*dn,int before){
 int score=0,after=before;auto group=[&](int n,int x,int w){
  if(x>wordcap(r-1,W-w-1)||n-x>wordcap(r-1,W-w))return false;
  score+=minor(n,x);after+=light[r-1][x]+light[r-1][n-x]-light[r-1][n];return true;};
 if(!group(m0,c.u,0))return false;
 uint32_t mask=c.pm;while(mask){int i=__builtin_ctz(mask);mask&=mask-1;if(!group(pn[i],c.ps[i],1))return false;}
 mask=c.dm;while(mask){int i=__builtin_ctz(mask);mask&=mask-1;if(!group(dn[i],c.ds[i],s.rw[i]))return false;}
 // Nonhit classes also must fit the remaining suffix weight cap.
 for(int i=0;i<k;i++)if(!(c.pm>>i&1)&&pn[i]>wordcap(r-1,W-1))return false;
 for(int i=0;i<s.nrep;i++)if(!(c.dm>>i&1)&&dn[i]>wordcap(r-1,W-s.rw[i]))return false;
 c.minor=score;c.after=after;return after<=10*(r-1);
}
bool minorFixed(B&a,int r,int need,const Cost*costs,bool&change){
 int counts[11]={};B q=a;while(q.any())++counts[costs[q.pop()].minor];
 int rem=r,top=0,cut=0;for(int j=10;j>=0&&rem;--j){int n=min(rem,counts[j]);if(n){top+=n*j;rem-=n;cut=j;}}
 if(rem||top<need)return false;
 int top1=top-cut; q=a;while(q.any()){int v=q.pop(),s=costs[v].minor,b=top1-max(0,s-cut);if(costs[v].after>b||s+b<need){a.reset(v);change=true;++pr[11];}}
 return a.count()>=r;
}
// Minority score of w on the partition refined by v. Only classes hit
// by both need corrections. Splitting never increases the score.
int refinedMinor(int v,int w,const State&s,const Cost*costs,U U0,int m0,const int*pn,const int*dn){
 const Cost&x=costs[v],&y=costs[w];U h=inter[v][w];int result=y.minor;
 auto group=[&](int n,int a,int b,int c){result+=minor(a,c)+minor(n-a,b-c)-minor(n,b);};
 if(x.u&&y.u)group(m0,x.u,y.u,pc(h&U0));
 uint32_t mask=x.pm&y.pm;while(mask){int i=__builtin_ctz(mask);mask&=mask-1;group(pn[i],x.ps[i],y.ps[i],pc(h&s.p[i]));}
 mask=x.dm&y.dm;while(mask){int i=__builtin_ctz(mask);mask&=mask-1;group(dn[i],x.ds[i],y.ds[i],pc(h&s.rep[i]));}
 assert(result>=0&&result<=y.minor);return result;
}
bool neighborMinor(int v,B t,int r,const State&s,const Cost*costs,U U0,int m0,const int*pn,const int*dn){
 int counts[11]={};while(t.any()){int w=t.pop();++counts[refinedMinor(v,w,s,costs,U0,m0,pn,dn)];}
 int rem=r-1,sum=0;for(int j=10;j>=0&&rem;j--){int n=min(rem,counts[j]);sum+=n*j;rem-=n;}
 return !rem&&sum>=costs[v].after;
}
// Count points that can still attain a canonical maximum-three star.
// For each point, lexicographically largest completion uses largest available
// normalized star indices, so a failed largest completion excludes all others.
// Every already-selected row and a proposed candidate create a pair too.
// A duplicate double group of size t needs t-1 distinct third-row labels.
bool oldPairThird(int v,B pool,const State&s,int k,const Cost&cost){
 uint32_t mask=cost.pm;while(mask){int i=__builtin_ctz(mask);mask&=mask-1;if(cost.ps[i]>1&&!thirdMatch(chosen[i],v,sm[v]&s.p[i],pool))return false;}return true;
}
bool enoughHigh(B a,int r,const State&s,int k,U U0){
 if(W!=3)return true;int need=3-pc(s.ge[3]);if(need<=0)return true;
 U active=(full&~s.ge[3])&(U0|s.ge[1]);while(active){int x=pop(active),c=(s.ge[2]&(U(1)<<x))?2:(s.ge[1]&(U(1)<<x))?1:0;int n=3-c;if(n>r)continue;B b=covers[x]&a;if(b.count()<n)continue;uint32_t mask=partialstar(x,k),available=0;while(b.any())available|=starbit[x][b.pop()];for(int i=0;i<n;i++){int j=31-__builtin_clz(available);mask|=1u<<j;available^=1u<<j;}if(!smaller(mask)&&!--need)return true;}return false;
}
bool capacity(B a,int r,int Uc,bool optional,const State&s,const Cost* costs){
 int counts[11]={};B q=a;while(q.any())++counts[costs[q.pop()].u];
 int hi=0,lo=0,rr=r;for(int j=10;j>=0&&rr;--j){int n=min(rr,counts[j]);hi+=n*j;rr-=n;}
 rr=r;for(int j=0;j<=10&&rr;++j){int n=min(rr,counts[j]);lo+=n*j;rr-=n;}
 int minU=2*(Uc-optional)-r;return hi>=minU&&lo<=minU+s.budget();
}
bool colorok(B a,int r){for(int c=0;c<r;c++){if(!a.any())return false;B q=a;while(q.any()){int v=q.pop();a.reset(v);q=q-adj[v];}}return true;}
bool checkfull(){
 int sig[N]={};for(int j=0;j<K;j++)for(int x:pts[chosen[j]])sig[x]|=1<<j;
 int cnt[20]={};for(int x=0;x<N;x++){int w=__builtin_popcount((unsigned)sig[x]);cnt[w]++;for(int y=0;y<x;y++)if(sig[x]==sig[y])return false;}
 if(cnt[0]!=1||cnt[W]<1||sig[0]!=(1<<W)-1||cnt[3]+cnt[4]<4)return false;
 for(int w=W+1;w<=19;w++)if(cnt[w])return false;
 return true;
}
struct Oblig{B b;int opt;};
bool dfs(B a,int k,const State&s,int z){
 if(cap&&nodes>=cap){capped=true;return false;}++nodes;int r=K-k;
 if(!r){if(!checkfull())return false;cout<<"WITNESS";for(int v:chosen)cout<<' '<<v;cout<<endl;return true;}
 if(a.count()<r||!s.ok())return false;
 U U0=full&~s.ge[1];if(z>=0)U0&=~(U(1)<<z);int Uc=pc(U0);
 if(Uc-(z<0)<r-(budget0-3-s.M)){++pr[0];return false;}
 int need=light[r][Uc+(z>=0)],extra=pos(Uc-(z<0)-r-r*(r-1)/2);
 for(int i=0;i<k;i++){int n=pc(s.p[i]);need+=light[r][n];extra+=pos(n-r-1);}
 for(int i=0;i<s.nrep;i++){int n=pc(s.rep[i]);need+=light[r][n];extra+=light[r][n]-(n-1);}
 if(need>10*r||extra>s.budget()){++pr[1];return false;}
 // When no further private row may be lost, unique current private points are permanent.
 if(s.M==budget0-3)for(int i=0;i<k;i++)if(pc(s.p[i])==1){U t=s.p[i];a=a-covers[pop(t)];}
 // Canonical choice of the lexicographically smallest translated maximum star.
 uint32_t partial[N]={};U at=s.ge[W-1]&~s.ge[W];while(at){int x=pop(at);partial[x]=partialstar(x,k);B q=covers[x]&a;while(q.any()){int v=q.pop();if(smaller(partial[x]|starbit[x][v]))a.reset(v);}}
 at=s.ge[W-2]&~s.ge[W-1];while(at){int x=pop(at);partial[x]=partialstar(x,k);}
 int m0=Uc+(z>=0),pn[K]={},dn[7]={},before=light[r-1][m0];
 if(m0>wordcap(r,W)){++pr[10];return false;}
 for(int i=0;i<k;i++){pn[i]=pc(s.p[i]);before+=light[r-1][pn[i]];if(pn[i]>wordcap(r,W-1)){++pr[10];return false;}}
 for(int i=0;i<s.nrep;i++){dn[i]=pc(s.rep[i]);before+=light[r-1][dn[i]];if(dn[i]>wordcap(r,W-s.rw[i])){++pr[10];return false;}}
 Cost costs[V];B q=a;while(q.any()){int v=q.pop();costs[v]=cost(v,s,k,U0);if(costs[v].c>s.budget()||!refineCost(costs[v],s,k,r,m0,pn,dn,before))a.reset(v);}
 bool cf=true;while(cf){cf=false;if(!minorFixed(a,r,need,costs,cf)){++pr[12];return false;}}
 if(a.count()<r){++pr[2];return false;}
 vector<Oblig> obligations;obligations.reserve(160);U un=U0;
 while(un){int x=pop(un);obligations.push_back({covers[x],z<0?x:-1});}
 auto group=[&](U t){int ps[10],n=0;while(t)ps[n++]=pop(t);for(int i=0;i<n;i++)for(int j=0;j<i;j++)obligations.push_back({covers[ps[i]]^covers[ps[j]],-1});};
 for(int i=0;i<k;i++)group(s.p[i]);for(int i=0;i<s.nrep;i++)group(s.rep[i]);
 bool usegraph=s.budget()<=1||(s.budget()<=3&&a.count()<=r*10)||a.count()<=r*6;
 bool change=true;while(change){change=false;int zeros=0;
  if(!minorFixed(a,r,need,costs,change)){++pr[12];return false;}
  for(auto&o:obligations)if(!(o.b&a).any()&&(o.opt<0||++zeros>1)){++pr[3];return false;}
  if(!capacity(a,r,Uc,z<0,s,costs)){++pr[4];return false;}
  if(W==3){q=a;while(q.any()){int v=q.pop();if(!oldPairThird(v,a,s,k,costs[v])){a.reset(v);change=true;++pr[17];}}if(a.count()<r)return false;}
  if(rootMask>0x10000&&!enoughHigh(a,r,s,k,U0)){++pr[16];return false;}
  if(usegraph){
   q=a;while(q.any()){int v=q.pop();adj[v]=B{};B t=q;while(t.any()){int w=t.pop();if(pairOK(v,w,s,costs,U0,partial)&&(W!=3||thirdMatch(v,w,inter[v][w]&U0,a)))adj[v].set(w);}}
   q=a;while(q.any()){int v=q.pop();B t=adj[v];while(t.any())adj[t.pop()].set(v);}
   if(W==3&&r>=3){q=a;while(q.any()){int v=q.pop();B t=adj[v]&q;while(t.any()){int w=t.pop();U h=inter[v][w]&U0;if(pc(h)>1&&!thirdMatch(v,w,h,adj[v]&adj[w]&a)){adj[v].reset(w);adj[w].reset(v);++pr[15];}}}}
   q=a;while(q.any()){int v=q.pop();B t=adj[v]&a;if(t.count()<r-1){a.reset(v);change=true;continue;}
    if(!neighborMinor(v,t,r,s,costs,U0,m0,pn,dn)){a.reset(v);change=true;++pr[13];continue;}
    if(W==3&&!oldPairThird(v,t,s,k,costs[v])){a.reset(v);change=true;++pr[17];continue;}
    U cov=coverunion(t);if(pc(U0&~(cov|sm[v]))>(z<0)||pc(sm[v]&U0&~cov)>1){a.reset(v);change=true;continue;}
    B poss=t;poss.set(v);int zero=0;bool ok=true;
    for(auto&o:obligations)if(!(o.b&poss).any()&&(o.opt<0||++zero>1)){ok=false;break;}
    if(!ok){a.reset(v);change=true;}
   }
   if(a.count()<r){++pr[5];return false;}
  }
 }
 if(usegraph&&r>=4&&a.count()<r*8&&!colorok(a,r)){++pr[6];return false;}
 int best=V+2,bz=-1;B branch;
 for(auto&o:obligations){B t=o.b&a;int c=t.count()+(o.opt>=0);if(c<best){best=c;branch=t;bz=o.opt;}}
 // Uncovered pairs also require different suffix signatures. Include these late
 // to strengthen the minimum-support branch without quadratic early overhead.
 if(best>1&&a.count()<=r*7){U uu=U0;while(uu){int x=pop(uu);U vv=uu;while(vv){int y=pop(vv);B t=(covers[x]^covers[y])&a;int c=t.count();if(c<best){best=c;branch=t;bz=-1;if(best<=1)break;}}if(best<=1)break;}}
 if(best==0){++pr[7];return false;}if(best==V+2)branch=a;
 vector<pair<int,int>> order;while(branch.any()){int v=branch.pop();order.push_back({-(costs[v].u-3*costs[v].c),v});}sort(order.begin(),order.end());
 vector<B> masks;for(auto [g,v]:order)masks.push_back(usegraph?adj[v]:all);
 if(bz>=0){if(dfs(a-covers[bz],k,s,bz))return true;if(capped)return false;}
 for(size_t j=0;j<order.size();j++){int v=order[j].second;a.reset(v);chosen[k]=v;State t;
  if(add(s,k,v,t)&&dfs(a&masks[j],k+1,t,z))return true;if(capped)return false;
 }
 return false;
}
int main(int argc,char**argv){
 init();W=argc>1?atoi(argv[1]):4;assert(W==3||W==4);budget0=9-W;cap=argc>2?atoll(argv[2]):0;int roots=(W==3?1140:4845),start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):roots;int stride=argc>5?atoi(argv[5]):1;assert(start>=0&&start<=end&&end<=roots&&stride>=1);
 vector<int> star;B b=covers[0];while(b.any())star.push_back(b.pop());assert(star.size()==20);
 int idx=0,done=0,eligible=0;long long total=0;array<int,4> ids;
 auto rec=[&](auto&&self,int d,int j)->bool{
  if(d<W){for(int i=j;i<=20-(W-d);i++){ids[d]=star[i];if(self(self,d+1,i+1))return true;}return false;}
  int root=idx++;if(root<start||root>=end||(root-start)%stride)return false;rootMask=0;for(int i=0;i<W;i++)rootMask|=starbit[0][ids[i]];
  initThird();State s;bool ok=rootstate(ids,s);nodes=0;capped=false;fill(pr,pr+20,0);if(ok)++eligible;
  bool sat=ok&&dfs(base,W,s,-1);total+=nodes;++done;
  cout<<"END root="<<root<<" sat="<<sat<<" capped="<<capped<<" eligible="<<ok<<" E="<<s.E<<" D="<<s.D<<" M="<<s.M<<" nodes="<<nodes<<" total="<<total<<" prune";for(auto x:pr)cout<<' '<<x;cout<<endl;return sat;
 };
 bool sat=rec(rec,0,0);cout<<"DONE roots="<<done<<" eligible="<<eligible<<" total="<<total<<" sat="<<sat<<endl;return sat?1:0;
}
