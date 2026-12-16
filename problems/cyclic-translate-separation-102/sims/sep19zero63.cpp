#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <chrono>
#include <numeric>
using namespace std; using U=__uint128_t;
constexpr int N=102,V=204,K=19;
struct B {
 uint64_t w[4]={};
 void set(int p){w[p>>6]|=1ull<<(p&63);} void reset(int p){w[p>>6]&=~(1ull<<(p&63));}
 bool test(int p)const{return w[p>>6]>>(p&63)&1;}
 bool any()const{return w[0]||w[1]||w[2]||w[3];}
 int count()const{return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);}
 B operator&(B b)const{return {{w[0]&b.w[0],w[1]&b.w[1],w[2]&b.w[2],w[3]&b.w[3]}};}
 B operator|(B b)const{return {{w[0]|b.w[0],w[1]|b.w[1],w[2]|b.w[2],w[3]|b.w[3]}};}
 B operator-(B b)const{return {{w[0]&~b.w[0],w[1]&~b.w[1],w[2]&~b.w[2],w[3]&~b.w[3]}};}
 int pop(){for(int j=0;j<4;++j)if(w[j]){int i=__builtin_ctzll(w[j]);w[j]&=w[j]-1;return 64*j+i;}return -1;}
};
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int pop(U& x){int i=(uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));x&=x-1;return i;}
constexpr U full=(U(1)<<N)-1;
B covers[N],all,basegraph[V]; U sm[V],inter[V][V]; int chosen[K],pts[V][10],orbit[V][V]; U uniontable[32][256];
vector<pair<int,int>> roots;
long long nodes=0,cap=0;bool capped=false; long long depthnodes[20]={},pr[20]={};
U coverunion(B b){U u=0;for(int j=0;j<4;j++){uint64_t w=b.w[j];if(w)for(int i=0;i<8;i++,w>>=8)u|=uniontable[j*8+i][w&255];}return u;}
void init(){
 const int A[]={0,1,4,43,54,71,74,85,98,100},B0[]={0,2,10,22,34,40,47,55,66,89};
 for(int s=0;s<V;++s){all.set(s);for(int j=0;j<10;++j){int x=((s<N?A[j]:B0[j])+s)%N;pts[s][j]=x;sm[s]|=U(1)<<x;covers[x].set(s);}}
 for(int j=0;j<32;j++)for(int k=1;k<256;k++){int i=8*j+__builtin_ctz(k);uniontable[j][k]=uniontable[j][k&(k-1)]|(i<V?sm[i]:0);}
 for(int i=0;i<V;++i)for(int j=0;j<V;++j)inter[i][j]=sm[i]&sm[j];
 for(int i=0;i<2;++i)for(int j=i;j<2;++j)for(int d=i==j?1:0;d<=(i==j?51:101);++d)if(pc(inter[i*N][j*N+d])==2)roots.push_back({i*N,j*N+d});
 for(int i=0;i<V;++i)for(int j=0;j<V;++j){orbit[i][j]=-1;if(pc(inter[i][j])!=2)continue;int x=i,y=j;if(x/N>y/N)swap(x,y);int d=(y%N-x%N+N)%N;if(x/N==y/N)d=min(d,N-d);auto p=make_pair(x/N*N,y/N*N+d);orbit[i][j]=find(roots.begin(),roots.end(),p)-roots.begin();assert(orbit[i][j]<(int)roots.size());}
}
void setroot(int r){for(int i=0;i<V;++i){basegraph[i]=B{};for(int j=0;j<V;++j)if(i!=j&&(pc(inter[i][j])<=1||orbit[i][j]>=r))basegraph[i].set(j);}}
bool checkfull(){int s[N]={};for(int j=0;j<K;j++)for(int x:pts[chosen[j]])s[x]|=1<<j;
 int h=0,priv[K]={};for(int x=0;x<N;++x){int w=__builtin_popcount((unsigned)s[x]);if(w<1||w>3)return false;h+=w==3;if(w==1)++priv[__builtin_ctz(s[x])];for(int y=0;y<x;++y)if(s[x]==s[y])return false;}
 for(int i=0;i<K;i++)if(priv[i]!=1)return false;return h==5;
}
struct CState {U priv[19],dup[5],dupall=0,singleD=0,forbid=0,req=0;int ndup=0,budget=0;int privindex[N];};
bool getstate(int k,U once,U twice,U thrice,CState& s){
 int E=pc(thrice),D=0;U singles=once&~twice,doubles=twice&~thrice;
 if(E>5)return false;
 s.forbid=thrice;s.req=full&~once;
 for(int i=0;i<k;i++){s.priv[i]=sm[chosen[i]]&singles;if(!s.priv[i])return false;U t=s.priv[i];while(t)s.privindex[pop(t)]=i;}
 for(int i=0;i<k;i++)for(int j=0;j<i;j++){U a=inter[chosen[i]][chosen[j]]&doubles;if(pc(a)==2){if(++D+E>5)return false;s.dup[s.ndup++]=a;s.dupall|=a;}}
 s.singleD=doubles&~s.dupall;s.budget=5-E-D;
 if(s.budget==0)s.forbid|=s.singleD;
 for(int i=0;i<k;i++)if(pc(s.priv[i])==1)s.forbid|=s.priv[i];
 return true;
}
struct Cost {int cost=99;uint32_t big=0,touchdup=0;int u=0;};
Cost cost(int v,const CState&s,int k,U once){U a=sm[v];Cost out;if(a&s.forbid||!(a&~once))return out;
 int b=pc(a&s.singleD);if(b>s.budget)return out;
 for(int i=0;i<s.ndup;i++){int t=pc(a&s.dup[i]);if(t>=2)return out;if(t)out.touchdup|=1u<<i;}
 for(int i=0;i<k;i++){U x=a&s.priv[i];if(x==s.priv[i])return out;int t=pc(x);if(t>1){b+=t-1;out.big|=1u<<i;if(b>s.budget)return out;}}
 out.cost=b;out.u=pc(a&~once);return out;
}
B graph[V];
bool colorok(B a,int r){for(int c=0;c<r;++c){if(!a.any())return false;B q=a;while(q.any()){int v=q.pop();a.reset(v);q=q-graph[v];}}return true;}
// Exact attainable joint increment of E+D after two new translates, when admissible.
bool pairOK(int v,int w,const CState&s,const Cost* costs,int k,U once,U twice){
 U h=inter[v][w];if(h&twice)return false;
 int delta=costs[v].cost+costs[w].cost+__builtin_popcount(costs[v].touchdup&costs[w].touchdup)+max(0,pc(h&~once)-1);
 U singles=h&once;uint32_t seen=0;
 while(singles){int i=s.privindex[pop(singles)];if(seen>>i&1)return false;seen|=1u<<i;delta+=1-((costs[v].big>>i)&1)-((costs[w].big>>i)&1);}
 if(delta>s.budget)return false;
 U joined=sm[v]|sm[w];for(int i=0;i<k;i++)if(!(s.priv[i]&~joined))return false;
 return true;
}
// Top/bottom r incidence sums on the currently uncovered set, and number of possible
// incidences for every old singleton class. A final separator has exactly r new private points.
bool capacity(B a,int r,int k,U uncovered,const CState&s,const Cost* costs){
 int counts[11]={};int total[19]={};int avail=0;B q=a;while(q.any()){int v=q.pop();++counts[costs[v].u];++avail;for(int i=0;i<k;i++)total[i]+=pc(sm[v]&s.priv[i]);}
 if(avail<r)return false;
 int hi=0,lo=0,rr=r;for(int j=10;j>=0&&rr;--j){int n=min(rr,counts[j]);hi+=n*j;rr-=n;}
 rr=r;for(int j=0;j<=10&&rr;++j){int n=min(rr,counts[j]);lo+=n*j;rr-=n;}
 int minU=2*pc(uncovered)-r;
 if(hi<minU||lo>minU+s.budget)return false;
 for(int i=0;i<k;i++)if(total[i]<pc(s.priv[i])-1)return false;
 return true;
}
// Count forced high points when all available candidates that can cover a singleton class
// have capacity at most one per class; cost increments already bound extra incidences.
bool dfs(B a,int k,U once,U twice,U thrice){
 if(cap&&nodes>=cap){capped=true;return false;}++nodes;++depthnodes[k];int r=K-k;
 if(!r){if(!checkfull())return false;cout<<"WITNESS";for(int v:chosen)cout<<' '<<v;cout<<endl;return true;}
 if(a.count()<r)return false;
 CState s;if(!getstate(k,once,twice,thrice,s)){++pr[0];return false;}
 U uncovered=full&~once,singles=once&~twice;
 if(pc(uncovered)<r){++pr[1];return false;}
 int needed=0;for(int i=0;i<k;i++)needed+=max(0,pc(s.priv[i])-1-r);if(needed>s.budget){++pr[2];return false;}
 Cost costs[V];B q=a;while(q.any()){int v=q.pop();costs[v]=cost(v,s,k,once);if(costs[v].cost>s.budget)a.reset(v);}
 if(a.count()<r){++pr[3];return false;}
 // Exact pair compatibility. Apply earlier than previous solver, but only to reasonably small pools.
 bool usegraph=(s.budget<=2 || (s.budget<=3&&a.count()<=r*10) || a.count()<=r*4);
 bool change=true;while(change){change=false;U cov=coverunion(a);if(uncovered&~cov){++pr[4];return false;}
 for(int i=0;i<k;i++){U z=s.priv[i]&~cov;if(pc(z)>1){++pr[4];return false;}if(z){B b=a-covers[pop(z)];(void)b;}}
 for(int i=0;i<s.ndup;i++)if(pc(s.dup[i]&~cov)>1){++pr[4];return false;}
 if(!capacity(a,r,k,uncovered,s,costs)){++pr[8];return false;}
 if(usegraph){
  q=a;while(q.any()){int v=q.pop();graph[v]=B{};B t=basegraph[v]&q;while(t.any()){
    int w=t.pop();if(pairOK(v,w,s,costs,k,once,twice))graph[v].set(w);
  }}
  // Fill symmetric lower half; above loop visits each pair exactly once.
  q=a;while(q.any()){int v=q.pop();B t=graph[v];while(t.any())graph[t.pop()].set(v);}
  q=a;while(q.any()){int v=q.pop();B t=graph[v]&a;if(t.count()<r-1){a.reset(v);change=true;continue;}U cov=coverunion(t);if((uncovered&~(cov|sm[v]))||pc(sm[v]&uncovered&~cov)>1){a.reset(v);change=true;continue;}bool ok=true;for(int i=0;i<k;i++)if(pc(s.priv[i]&~(cov|sm[v]))>1){ok=false;break;}if(!ok){a.reset(v);change=true;continue;}
   for(int i=0;i<s.ndup;i++)if(pc(s.dup[i]&~(cov|sm[v]))>1){ok=false;break;}if(!ok){a.reset(v);change=true;}
  }
  if(a.count()<r){++pr[5];return false;}
 }
 }
 if(usegraph&&r>=4&&a.count()<r*8&&!colorok(a,r)){++pr[6];return false;}
 B opts[N];int best=V+1;B branch;auto choose=[&](B t){int n=t.count();if(n<best){best=n;branch=t;}};
 U un=uncovered;while(un){int x=pop(un);opts[x]=covers[x]&a;choose(opts[x]);}
 auto classreq=[&](U t){int ps[10],n=0;while(t){int x=pop(t);opts[x]=covers[x]&a;ps[n++]=x;}for(int i=0;i<n;i++)for(int j=0;j<i;j++)choose(opts[ps[i]]|opts[ps[j]]);};
 for(int i=0;i<k;i++)classreq(s.priv[i]);for(int i=0;i<s.ndup;i++)classreq(s.dup[i]);
 if(best==0){++pr[7];return false;}if(best==V+1)branch=a;
 vector<pair<int,int>> order;while(branch.any()){int v=branch.pop();int g=pc(sm[v]&uncovered)+2*pc(sm[v]&s.dupall)-2*costs[v].cost;order.push_back({-g,v});}sort(order.begin(),order.end());
 vector<B> masks;for(auto [g,v]:order)masks.push_back(usegraph?graph[v]:basegraph[v]);
 for(size_t h=0;h<order.size();++h){int v=order[h].second;a.reset(v);chosen[k]=v;B b=a&masks[h];
  if(dfs(b,k+1,once|sm[v],twice|(once&sm[v]),thrice|(twice&sm[v])))return true;if(capped)return false;
 }
 return false;
}
int main(int argc,char**argv){init();cap=argc>1?atoll(argv[1]):0;int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):(int)roots.size();assert(start>=0&&start<=end&&end<=(int)roots.size());for(int idx=start;idx<end;++idx){nodes=0;capped=false;fill(depthnodes,depthnodes+20,0);fill(pr,pr+20,0);setroot(idx);auto [x,y]=roots[idx];chosen[0]=x;chosen[1]=y;B a=basegraph[x]&basegraph[y];auto time=chrono::steady_clock::now();bool sat=dfs(a,2,sm[x]|sm[y],inter[x][y],0);cout<<"END root="<<idx<<" sets="<<x<<","<<y<<" sat="<<sat<<" capped="<<capped<<" nodes="<<nodes<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-time).count()<<" depth";for(auto x:depthnodes)cout<<' '<<x;cout<<" prune";for(auto x:pr)cout<<' '<<x;cout<<endl;if(sat)return 1;}return 0;}
