#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <climits>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <numeric>
using namespace std;
constexpr int N=12,V=(1<<N)-1,INF=100000000;
constexpr int W=119; // 7560 perfect matchings
using Bits=array<uint64_t,W>;
struct Cover {int ctr; array<int,7> edges; int nb[N]{}; uint64_t mask=0;};
vector<Cover> allC[9];
int eid[N][N],ea[66],eb[66],em[66]; Bits edge[66];int P=0;
uint64_t totalA=0,totalB=0,totalCalls=0,dualIters=0,dualImprove=0;
int rounds=24,weightTarget=100000000;
inline int bit(int x){return __builtin_ctz((unsigned)x);}inline int pop(int x){return __builtin_popcount((unsigned)x);}
bool allowed(int a,int b){return a!=b&&!(a>=9&&b>=9);}
void pm(int rem,vector<int>&es){if(!rem){for(int e:es)edge[e][P>>6]|=uint64_t(1)<<(P&63);P++;return;}int a=bit(rem);rem^=1<<a;for(int z=rem;z;z&=z-1){int b=bit(z);if(allowed(a,b)){es.push_back(eid[a][b]);pm(rem^(1<<b),es);es.pop_back();}}}
void matching(int rem,Cover&x,int i,vector<Cover>&out){if(!rem){assert(i==7);x.mask=0;for(int e:x.edges){assert(e<63);x.mask|=uint64_t(1)<<e;}out.push_back(x);return;}int a=bit(rem);rem^=1<<a;for(int z=rem;z;z&=z-1){int b=bit(z);if(allowed(a,b)){x.edges[i]=eid[a][b];x.nb[a]=1<<b;x.nb[b]=1<<a;matching(rem^(1<<b),x,i+1,out);x.nb[a]=x.nb[b]=0;}}}
vector<Cover> gen(int c){vector<Cover> out;Cover x{};x.ctr=c;for(int a=0;a<N;a++)if(a!=c)for(int b=a+1;b<N;b++)if(b!=c)for(int d=b+1;d<N;d++)if(d!=c){x.edges[0]=eid[c][a];x.edges[1]=eid[c][b];x.edges[2]=eid[c][d];x.nb[c]=(1<<a)|(1<<b)|(1<<d);x.nb[a]=x.nb[b]=x.nb[d]=1<<c;matching(V^x.nb[c]^(1<<c),x,3,out);x.nb[c]=x.nb[a]=x.nb[b]=x.nb[d]=0;}return out;}
struct Event{Bits e{},h{};int u=0;};
Event events(const Cover&x){Event y;Bits one{};for(int e:x.edges)for(int i=0;i<W;i++){y.h[i]|=y.e[i]&edge[e][i];y.e[i]|=one[i]&edge[e][i];one[i]|=edge[e][i];}for(auto z:y.e)y.u+=__builtin_popcountll(z);return y;}
int weight(const Event&x,const Event&y){int I=0,J=0;for(int i=0;i<W;i++){uint64_t z=x.e[i]&y.e[i];I+=__builtin_popcountll(z);J+=__builtin_popcountll(z&(x.h[i]|y.h[i]));}return 8*(2*I+J)-3*(x.u+y.u);}
// A weighted subgraph of a third color is a matching plus at most one star.
// This optimizes all positive-weight edges simultaneously, ignoring only the
// zero-weight edges needed to complete the cover.
struct MatchWeight{
 int w[N][N]{},nb[N]{},memo[1<<N],stamp[1<<N]{},now=1;
 int go(int mask){if(!mask)return 0;if(stamp[mask]==now)return memo[mask];stamp[mask]=now;int a=bit(mask),r=mask^(1<<a),ans=go(r);for(int z=r&nb[a];z;z&=z-1){int b=bit(z);ans=max(ans,w[a][b]+go(r^(1<<b)));}return memo[mask]=ans;}
 int maxstar(int centers,int mask){int best=go(mask);for(int z=centers&mask;z;z&=z-1){int a=bit(z),r=mask^(1<<a),bset=nb[a]&r;for(int u=bset;u;u&=u-1){int b=bit(u);for(int v=u&(u-1);v;v&=v-1){int c=bit(v),m=r^(1<<b)^(1<<c),sum=w[a][b]+w[a][c];best=max(best,sum+go(m));for(int f=v&(v-1);f;f&=f-1){int d=bit(f);best=max(best,sum+w[a][d]+go(m^(1<<d)));}}}}return best;}
};
int betterWeight(const Cover&x,const Cover&y,const Event&xe,const Event&ye){
 int I=0,J=0;for(int i=0;i<W;i++){uint64_t z=xe.e[i]&ye.e[i];I+=__builtin_popcountll(z);J+=__builtin_popcountll(z&(xe.h[i]|ye.h[i]));}
 uint64_t forbiddenLo=0,forbiddenHi=0;for(int e:x.edges){if(e<64)forbiddenLo|=uint64_t(1)<<e;else forbiddenHi|=uint64_t(1)<<(e-64);}for(int e:y.edges){if(e<64)forbiddenLo|=uint64_t(1)<<e;else forbiddenHi|=uint64_t(1)<<(e-64);}
 auto ok=[&](int e){return allowed(ea[e],eb[e])&&!(e<64?forbiddenLo>>e&1:forbiddenHi>>(e-64)&1);};
 uint8_t A[66][66]{};int total=0;
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){int a=x.edges[i],b=x.edges[j];if(em[a]&em[b])continue;int m=em[a]|em[b];for(int k=0;k<7;k++)for(int l=k+1;l<7;l++){int c=y.edges[k],d=y.edges[l];if((em[c]&em[d])||(m&(em[c]|em[d])))continue;int rem=V^(m|em[c]|em[d]);int u=bit(rem);for(int z=rem^(1<<u);z;z&=z-1){int v=bit(z),r=rem^(1<<u)^(1<<v),p=bit(r),q=bit(r^(1<<p)),e=eid[u][v],f=eid[p][q];if(ok(e)&&ok(f)){++A[e][f];++A[f][e];total++;}}}}
 assert(total==I-J);
 int sum=0;MatchWeight mw;int centers=((1<<9)-1)^(1<<x.ctr)^(1<<y.ctr);
 for(int e=0;e<66;e++){int active=0;for(int f=0;f<66;f++)if(A[e][f])active|=em[f];if(!active)continue;++mw.now;fill(mw.nb,mw.nb+N,0);for(int f=0;f<66;f++)if(A[e][f]){int a=ea[f],b=eb[f];mw.nb[a]|=1<<b;mw.nb[b]|=1<<a;mw.w[a][b]=mw.w[b][a]=A[e][f];}sum+=mw.maxstar(centers,active);}
 int upper=min(total,sum/2);int centerBound=0;
 struct Z{array<int,7> edges;int val;};vector<Z> lists[9];
 for(int c=1;c<9;c++)if(c!=y.ctr){int best=-1;for(auto&z:allC[c])if(!(z.mask&(x.mask|y.mask))){int w=0;for(int i=0;i<7;i++)for(int j=i+1;j<7;j++)w+=A[z.edges[i]][z.edges[j]];best=max(best,w);lists[c].push_back({z.edges,w});}assert(best>=0);centerBound+=best;}
 upper=min(upper,centerBound);
 // Exact Lagrangian upper bound for a partition of the 49 residual edges.
 // Prices are integral multiples of 1/16. Every iterate is a valid bound.
 if(rounds>0&&8*(3*I-upper)-3*(xe.u+ye.u)<weightTarget){
  constexpr int D=16;int prices[66]{},bestScaled=D*upper;int lastBest=bestScaled;
  for(int it=0;it<rounds;it++){
   int counts[66]{},objective=0;for(int e=0;e<63;e++)if(ok(e))objective+=prices[e];
   for(int c=1;c<9;c++)if(c!=y.ctr){int best=INT_MIN;const Z*chosen=nullptr;
    for(auto&z:lists[c]){int score=D*z.val;for(int e:z.edges)score-=prices[e];if(score>best){best=score;chosen=&z;}}
    assert(chosen);objective+=best;for(int e:chosen->edges)counts[e]++;
   }
   bestScaled=min(bestScaled,objective);++dualIters;
   if(8*(3*I-bestScaled/D)-3*(xe.u+ye.u)>=weightTarget)break;
   int norm=0;for(int e=0;e<63;e++)if(ok(e)){int d=counts[e]-1;norm+=d*d;}if(!norm)break;
   // Diminishing integer step; no numerical tolerance enters the bound.
   int step=it<8?4:it<16?2:1;
   for(int e=0;e<63;e++)if(ok(e))prices[e]+=step*(counts[e]-1);
  }
  int ub=bestScaled/D;assert(ub>=0);if(ub<upper){dualImprove+=upper-ub;upper=ub;}
 }
 totalA+=total;totalB+=upper;totalCalls++;
 return 8*(3*I-upper)-3*(xe.u+ye.u);
}
// for fixed vertex v and fixed X, each partner is indexed by its own center c.
// center v (if v!=0, v<9) has 3 slots, every other partner one.
int dp[1<<8];
int assign(const vector<int>&cs,const vector<int>&vs,const int h[9][N][1<<N],int v,int banned){int n=cs.size();assert((int)vs.size()==n);fill(dp,dp+(1<<n),INF);dp[0]=0;for(int mask=0;mask<(1<<n);mask++)if(dp[mask]<INF){int k=pop(mask);if(k==n)continue;for(int j=0;j<n;j++)if(!(mask>>j&1)){int w=h[cs[k]][v][1<<vs[j]];if(w<INF)dp[mask|1<<j]=min(dp[mask|1<<j],dp[mask]+w);}}return dp[(1<<n)-1];}
int h[9][N][1<<N];
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):-1;rounds=argc>2?atoi(argv[2]):24;weightTarget=argc>3?atoi(argv[3]):100000000;int k=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){eid[a][b]=eid[b][a]=k;ea[k]=a;eb[k]=b;em[k]=(1<<a)|(1<<b);k++;}vector<int> es;pm(V,es);assert(P==7560);auto xs=gen(0);array<Cover,4> rep;bool found[4]{};for(auto&x:xs){int r=pop(x.nb[0]>>9);if(!found[r]){rep[r]=x;found[r]=true;}}for(bool b:found)assert(b);
 for(int c=0;c<9;c++)allC[c]=gen(c);cerr<<"covers per center="<<xs.size()<<" P="<<P<<'\n';
 for(int r=0;r<4;r++){if(only>=0&&r!=only)continue;
  auto&x=rep[r];auto xe=events(x);int mn[9];fill(mn,mn+9,INF);for(int c=0;c<9;c++)for(int v=0;v<N;v++)fill(h[c][v],h[c][v]+(1<<N),INF);uint64_t tested=0;
  // Generators of the stabilizer of X preserving the missing triangle.
  vector<array<int,N>> perms;auto swapPairs=[&](int a,int b,int c=-1,int d=-1){array<int,N> g; iota(g.begin(),g.end(),0);swap(g[a],g[b]);if(c>=0)swap(g[c],g[d]);perms.push_back(g);};
  for(int side=0;side<2;side++){vector<int> ls;for(int z=x.nb[0];z;z&=z-1){int v=bit(z);if((v>=9)==side)ls.push_back(v);}for(int i=1;i<(int)ls.size();i++)swapPairs(ls[i-1],ls[i]);}
  vector<pair<int,int>> uv,vv;for(int a=1;a<N;a++)if(pop(x.nb[a])==1){int b=bit(x.nb[a]);if(a<b&&b!=0){if(b>=9)uv.push_back({a,b});else vv.push_back({a,b});}}
  for(int i=1;i<(int)uv.size();i++)swapPairs(uv[i-1].first,uv[i].first,uv[i-1].second,uv[i].second);
  for(int i=1;i<(int)vv.size();i++)swapPairs(vv[i-1].first,vv[i].first,vv[i-1].second,vv[i].second);
  for(auto [a,b]:vv)swapPairs(a,b);
  vector<array<int,63>> pe;for(auto&g:perms){array<int,63> q;for(int e=0;e<63;e++)q[e]=eid[g[ea[e]]][g[eb[e]]];pe.push_back(q);}
  vector<const Cover*> list;unordered_map<uint64_t,int> idx;for(int c=1;c<9;c++)for(auto&y:allC[c])if(!(x.mask&y.mask)){idx[y.mask]=list.size();list.push_back(&y);}
  vector<int> visited(list.size(),0);int orbits=0;for(int i=0;i<(int)list.size();i++)if(!visited[i]){
   ++orbits;vector<int> queue{i};visited[i]=1;const auto&y=*list[i];auto ye=events(y);int w=betterWeight(x,y,xe,ye);
   for(int at=0;at<(int)queue.size();at++){const auto&z=*list[queue[at]];int c=z.ctr;mn[c]=min(mn[c],w);for(int v=0;v<N;v++)h[c][v][z.nb[v]]=min(h[c][v][z.nb[v]],w);tested++;
    for(auto&g:pe){uint64_t mask=0;for(int e:z.edges)mask|=uint64_t(1)<<g[e];int j=idx.at(mask);if(!visited[j]){visited[j]=1;queue.push_back(j);}}
   }
  }cerr<<"orbits="<<orbits<<'\n';
  int simple=0;for(int c=1;c<9;c++)simple+=mn[c];int best=simple;cout<<"k="<<r<<" single="<<xe.u<<" simple="<<simple<<" tested="<<tested;
  for(int v=0;v<N;v++){
   int Q=(V^(1<<v))&~x.nb[v];if(v>=9)Q&=(1<<9)-1;int L=INF;
   if(v==0||v>=9){vector<int> cs,vs;for(int c=1;c<9;c++)cs.push_back(c);for(int z=Q;z;z&=z-1)vs.push_back(bit(z));L=assign(cs,vs,h,v,0);}
   else{for(int z=Q;z;z&=z-1)for(int y=z&(z-1);y;y&=y-1)for(int t=y&(y-1);t;t&=t-1){int S=(1<<bit(z))|(1<<bit(y))|(1<<bit(t));int w=h[v][v][S];if(w>=INF)continue;vector<int> cs,vs;for(int c=1;c<9;c++)if(c!=v)cs.push_back(c);for(int q=Q^S;q;q&=q-1)vs.push_back(bit(q));int d=assign(cs,vs,h,v,S);if(d<INF)L=min(L,d+w);}}
   cout<<" v"<<v<<'='<<L;best=max(best,L);
  }
  cout<<" best="<<best<<" scaled_bound="<<48*P+9*best<<" avgT="<<double(totalA)/totalCalls<<" avgUB="<<double(totalB)/totalCalls<<" iterations="<<dualIters<<" dualimprove="<<dualImprove<<'\n';
 }
}
