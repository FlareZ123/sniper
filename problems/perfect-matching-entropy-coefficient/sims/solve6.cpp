#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std; using ll=long long; using big=__int128_t;
constexpr ll S=1LL<<40, T=1LL<<16, GRID=S/T, CAP=(96*S+99)/100;
struct I {ll l,h; bool ok()const{return l<=h;} ll w()const{return h-l;}};
I add(I a,I b){return {a.l+b.l,a.h+b.h};}
I mul(I a,I b){assert(a.l>=0&&b.l>=0);return {(ll)((big)a.l*b.l/S),(ll)(((big)a.h*b.h+S-1)/S)};}
I divi(I a,I b,ll cap=S){if(b.h<=0)return {a.l>0?cap+1:0,cap};ll l=(ll)min((big)cap+1,(big)a.l*S/b.h);ll h=b.l?(ll)min((big)cap,((big)a.h*S+b.l-1)/b.l):cap;return {l,h};}
I diff(I a,I b){return {max(0LL,a.l-b.h),a.h-b.l};}
bool meet(I &a,I b){a.l=max(a.l,b.l);a.h=min(a.h,b.h);return a.ok();}
vector<array<ll,2>> tab(T+1);
I power(I x){ // (1-x)^c, c in [65/48,42/31]
 assert(0<=x.l&&x.h<=S&&x.ok());return {tab[(S-x.h)/GRID][0],tab[(S-x.l+GRID-1)/GRID][1]};
}
I uval(I x){
 // x(1-x)^c is unimodal, and its maximum is between 0.424 and 0.426.
 I a=mul({x.l,x.l},power({x.l,x.l})), b=mul({x.h,x.h},power({x.h,x.h}));
 ll l=min(a.l,b.l),h=max(a.h,b.h);
 if(x.h*1000>=424*S&&x.l*1000<=426*S){I near={424*S/1000,(426*S+999)/1000};h=max(h,mul(near,power(near)).h);}
 return {l,h};
}
I invpower(I g){ // safe coarse inverse using monotone enclosure grid
 // for y=1-x: if hi(ygrid)<g.l, y must be larger; if lo(ygrid)>g.h, y smaller.
 int l=0,h=T+1;while(l<h){int m=(l+h)/2;if(m<=T&&tab[m][1]<g.l)l=m+1;else h=m;}ll yl=max(0,l-1)*GRID;
 l=0;h=T+1;while(l<h){int m=(l+h)/2;if(m<=T&&tab[m][0]<=g.h)l=m+1;else h=m;}ll yh=min((ll)T,(ll)l)*GRID;
 return {S-yh,S-yl};
}
struct Edge{int a,b;};vector<Edge> E;int ix[6][6];bool allow[15];vector<int> stars[6],nonroot,root,tri[20];vector<array<int,3>> ms;vector<int> atroot[5],atedge[15];int pairfor[15][5];
using Box=array<I,15>;
struct Counters{uint64_t nodes=0,pruneLinear=0,pruneObj=0,pruneEq=0,pruneScalar=0,splits=0,maxdepth=0;};Counters cnt;
int support=0;
void init(int type){
 E.clear();for(int a=0;a<6;a++)for(int b=a+1;b<6;b++){ix[a][b]=ix[b][a]=E.size();E.push_back({a,b});}
 fill(allow,allow+15,true);auto missing=[&](int a,int b){allow[ix[a][b]]=false;};
 if(type==1)missing(1,2);if(type==2)missing(0,1);if(type==3){missing(1,2);missing(3,4);}if(type==4){missing(0,1);missing(2,3);}if(type==5){missing(0,1);missing(2,3);missing(4,5);}
 for(int v=0;v<6;v++)stars[v].clear();for(int i=0;i<15;i++)if(allow[i]){auto e=E[i];stars[e.a].push_back(i);stars[e.b].push_back(i);}
 root=stars[0];nonroot.clear();for(int i=5;i<15;i++)if(allow[i])nonroot.push_back(i);
 int z=0;for(int a=0;a<6;a++)for(int b=a+1;b<6;b++)for(int c=b+1;c<6;c++)tri[z++]={ix[a][b],ix[a][c],ix[b][c]};
 ms.clear();for(int v=1;v<6;v++){if(!allow[ix[0][v]])continue;vector<int> W;for(int a=1;a<6;a++)if(a!=v)W.push_back(a);for(int j=1;j<4;j++){vector<int> U;for(int k=1;k<4;k++)if(k!=j)U.push_back(W[k]);int e=ix[W[0]][W[j]],f=ix[U[0]][U[1]];if(allow[e]&&allow[f])ms.push_back({v-1,e,f});}}
 for(int i=0;i<5;i++)atroot[i].clear();for(int i=0;i<15;i++){atedge[i].clear();for(int j=0;j<5;j++)pairfor[i][j]=-1;}
 for(int i=0;i<(int)ms.size();i++){auto m=ms[i];atroot[m[0]].push_back(i);atedge[m[0]].push_back(i);atedge[m[1]].push_back(i);atedge[m[2]].push_back(i);pairfor[m[1]][m[0]]=m[2];pairfor[m[2]][m[0]]=m[1];}
}
bool eqsum(Box &x,const vector<int>& ids,ll target){ll sl=0,sh=0;for(int e:ids){sl+=x[e].l;sh+=x[e].h;}if(sl>target||sh<target)return false;for(int e:ids){I a=x[e];if(!meet(x[e],{max(0LL,target-sh+a.h),target-sl+a.l}))return false;}return true;}
bool lesum(Box &x,const vector<int>&ids,ll target){ll sl=0;for(int e:ids)sl+=x[e].l;if(sl>target)return false;for(int e:ids)if(!meet(x[e],{0,target-sl+x[e].l}))return false;return true;}
bool order(Box &x,int a,int b){return meet(x[a],{x[b].l,S})&&meet(x[b],{0,x[a].h});}
bool linear(Box &x){
 for(int v=0;v<6;v++)if(!eqsum(x,stars[v],S))return false;
 if(!eqsum(x,nonroot,2*S))return false;
 for(auto& ids:tri)if(!lesum(x,ids,S))return false;
 // Root-preserving automorphisms: sort within the following orbits with no cross-pair ambiguity.
 if(support==0){for(int i=0;i<4;i++)if(!order(x,i,i+1))return false;}
 if(support==1){if(!order(x,0,1)||!order(x,2,3)||!order(x,3,4))return false;}
 if(support==2){for(int i=1;i<4;i++)if(!order(x,i,i+1))return false;}
 if(support==3){if(!order(x,0,1)||!order(x,2,3)||!order(x,0,2))return false;}
 if(support==4){if(!order(x,1,2)||!order(x,3,4))return false;}
 if(support==5){if(!order(x,1,2)||!order(x,3,4)||!order(x,1,3))return false;}
 return true;
}
// Maximum of product of powers subject to sum x_i >= total and box bounds.
// Water-fill to the largest grid level whose clipped coordinate sum is <= total.
// Using the grid level below the continuous optimum only increases the product.
ll prodUpper(const Box&x,int omit,ll total){
 ll sl=0,sh=0;for(int e:nonroot)if(e!=omit){sl+=x[e].l;sh+=x[e].h;}
 if(sl>=total){I P{S,S};for(int e:nonroot)if(e!=omit)P=mul(P,{0,power({x[e].l,x[e].l}).h});return P.h;}
 if(sh<total)return -1;
 int l=0,h=T+1;while(l+1<h){int m=(l+h)/2;ll sum=0;for(int e:nonroot)if(e!=omit)sum+=clamp((ll)m*GRID,x[e].l,x[e].h);if(sum<=total)l=m;else h=m;}
 I P{S,S};for(int e:nonroot)if(e!=omit){ll y=clamp((ll)l*GRID,x[e].l,x[e].h);P=mul(P,{0,power({y,y}).h});}return P.h;
}
// Minimum of sum weights_i * x_i given intervals and total sum.
ll linmin(const Box& x,const vector<int>& ids,const array<ll,15>&coef,ll total){
 array<int,15> v{};int n=ids.size();copy(ids.begin(),ids.end(),v.begin());sort(v.begin(),v.begin()+n,[&](int a,int b){return coef[a]<coef[b];});
 ll sum=0;big ans=0;for(int e:ids){sum+=x[e].l;ans+=(big)x[e].l*coef[e];}
 ll rem=max(0LL,total-sum);for(int i=0;i<n;i++){int e=v[i];ll a=min(rem,x[e].w());ans+=(big)a*coef[e];rem-=a;}if(rem>0)return -1;return (ll)(ans/S);
}
bool propagate(Box &x){
 for(int iter=0;iter<5;iter++){
  ll oldw=0;for(auto a:x)oldw+=a.w();
  if(!linear(x)){cnt.pruneLinear++;return false;}
  array<I,15> g{},u{};for(int e:nonroot){g[e]=power(x[e]);u[e]=uval(x[e]);}
  I Z{0,S};
  array<I,15> prod{},parts{};
  for(int m=0;m<(int)ms.size();m++)prod[m]=mul(u[ms[m][1]],u[ms[m][2]]);
  for(int v:root){I H{0,0};for(int m:atroot[v])H=add(H,prod[m]);if(!meet(Z,H)){cnt.pruneEq++;return false;}}
  // objective D>=0 gives Z<= product of g.
  ll pu=prodUpper(x,-1,2*S);if(pu<0||!meet(Z,{0,pu})){cnt.pruneObj++;return false;}
  // For each edge Z=g_e*sum_v p_v*u_counterpart.
  for(int e:nonroot){I a{0,0};for(int v:root){int f=pairfor[e][v];if(f>=0)a=add(a,mul(x[v],u[f]));}parts[e]=a;if(!meet(Z,mul(g[e],a))){cnt.pruneEq++;return false;}}
  // Scalar inequality necessary for a nonnegative stationary deficit.
  // LHS=sum_e u_e gamma_e; RHS=sum_e product_{f!=e}g_f.
  array<ll,15> co{};ll lhs=0;for(int e:nonroot){ll gamma=0;for(int v:root)if(pairfor[e][v]>=0)gamma+=x[v].l;lhs+=mul(u[e],{gamma,gamma}).l;co[e]=mul(g[e],{gamma,gamma}).l;}
  lhs=max(lhs,linmin(x,nonroot,co,2*S));
  // Also use p-sum=1 in LHS by bounding sum allowed u for each root choice.
  co.fill(0);for(int v:root){for(int m:atroot[v]){co[v]+=u[ms[m][1]].l+u[ms[m][2]].l;}}lhs=max(lhs,linmin(x,root,co,S));
  ll rhs=0;for(int e:nonroot){I P{S,S};for(int f:nonroot)if(f!=e)P=mul(P,{0,g[f].h});rhs+=P.h;}
  if(lhs>rhs){cnt.pruneScalar++;return false;}
  // Tighten the g_e via Z / parts[e], and then x via monotone inverse.
  for(int e:nonroot){if(!meet(g[e],divi(Z,parts[e]))||!meet(x[e],invpower(g[e]))){cnt.pruneEq++;return false;}}
  // Root hafnian equalities: contract each term u_e*u_f, then constrain x via u range.
  for(int v:root){for(int m:atroot[v]){I oth{0,0};for(int k:atroot[v])if(k!=m)oth=add(oth,prod[k]);I r=diff(Z,oth);if(!r.ok()){cnt.pruneEq++;return false;}int e=ms[m][1],f=ms[m][2];if(!meet(u[e],divi(r,u[f]))||!meet(u[f],divi(r,u[e]))){cnt.pruneEq++;return false;}}}
  // Use u_e=x_e*g_e, a sound (not sharp) backward contractor.
  for(int e:nonroot)if(!meet(x[e],divi(u[e],g[e]))){cnt.pruneEq++;return false;}
  // Nonroot marginal sum equations contract the terms p_v*u_f.
  for(int e:nonroot){I target=divi(Z,g[e],3*S);if(!meet(parts[e],target)){cnt.pruneEq++;return false;}for(int v:root){int f=pairfor[e][v];if(f<0)continue;I oth{0,0};for(int w:root)if(w!=v&&pairfor[e][w]>=0)oth=add(oth,mul(x[w],u[pairfor[e][w]]));I r=diff(parts[e],oth);if(!r.ok()||!meet(x[v],divi(r,u[f]))||!meet(u[f],divi(r,x[v]))){cnt.pruneEq++;return false;}}}
  // Recheck scalar inequality with water-filled product bounds if the raw test is close.
  if(lhs>rhs/3){rhs=0;for(int e:nonroot){ll r=prodUpper(x,e,2*S-x[e].h);if(r<0){cnt.pruneLinear++;return false;}rhs+=r;}if(lhs>rhs){cnt.pruneScalar++;return false;}}
  ll neww=0;for(auto a:x)neww+=a.w();if(oldw-neww<oldw/20)break;
 }
 return true;
}
struct Node{Box x;int depth;};
int main(int argc,char**argv){
 if(argc<3){cerr<<"usage type nodes [resume]\n";return 2;}support=atoi(argv[1]);uint64_t lim=strtoull(argv[2],0,10);init(support);ifstream tabfile("/tmp/power6.bin",ios::binary);tabfile.read((char*)tab.data(),tab.size()*sizeof(tab[0]));if(!tabfile){cerr<<"table read failed\n";return 2;}
 vector<Node> stk;string fn="/tmp/solve6-"+to_string(support)+".bin";
 if(argc>3){ifstream f(fn,ios::binary);uint64_t n;f.read((char*)&cnt,sizeof cnt);f.read((char*)&n,sizeof n);stk.resize(n);f.read((char*)stk.data(),n*sizeof(Node));if(!f){cerr<<"resume failed\n";return 2;}}
 else{Box x{};for(int i=0;i<15;i++)x[i]={0,allow[i]?CAP:0};stk.push_back({x,0});}
 auto start=chrono::steady_clock::now();uint64_t before=cnt.nodes;int maxd=0;
 while(!stk.empty()&&cnt.nodes-before<lim){Node n=stk.back();stk.pop_back();cnt.nodes++;cnt.maxdepth=max(cnt.maxdepth,(uint64_t)n.depth);maxd=max(maxd,n.depth);if(!propagate(n.x))continue;int e=-1;ll w=-1;for(int i=0;i<15;i++)if(allow[i]&&n.x[i].w()>w){w=n.x[i].w();e=i;}
 if(w<GRID*2){cerr<<"UNRESOLVED small box at depth "<<n.depth<<" width "<<double(w)/S<<"\n";for(int i=0;i<15;i++)cerr<<i<<" "<<double(n.x[i].l)/S<<" "<<double(n.x[i].h)/S<<"\n";stk.push_back(n);break;}
 ll mid=n.x[e].l+w/2;Node a=n,b=n;a.depth++;b.depth++;a.x[e].h=mid;b.x[e].l=mid; // closed cover overlaps only at midpoint
 stk.push_back(b);stk.push_back(a);cnt.splits++;
 }
 ofstream f(fn,ios::binary|ios::trunc);uint64_t sz=stk.size();f.write((char*)&cnt,sizeof cnt);f.write((char*)&sz,sizeof sz);f.write((char*)stk.data(),sz*sizeof(Node));
 cout<<"type "<<support<<" nodes "<<cnt.nodes<<" remaining "<<sz<<" linear "<<cnt.pruneLinear<<" objective "<<cnt.pruneObj<<" equations "<<cnt.pruneEq<<" scalar "<<cnt.pruneScalar<<" splits "<<cnt.splits<<" depth "<<cnt.maxdepth<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 return stk.empty()?0:1;
}
