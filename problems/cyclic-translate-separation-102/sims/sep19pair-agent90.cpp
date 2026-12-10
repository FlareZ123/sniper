#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <fstream>
#include <chrono>
using namespace std; using U=__uint128_t;
constexpr int N=102,V=204,K=19;
struct B {uint64_t w[4]={};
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
B covers[N],all,linear[V]; U sm[V],inter[V][V]; int chosen[K],pts[V][10]; U uniontable[32][256];
long long nodes=0,cap=0;bool capped=false; long long depthnodes[20]={},pr[10]={};
U coverunion(B b){U u=0;for(int j=0;j<4;j++){uint64_t w=b.w[j];for(int i=0;i<8;i++,w>>=8)u|=uniontable[j*8+i][w&255];}return u;}
void init(){
 const int A[]={0,1,4,43,54,71,74,85,98,100},B0[]={0,2,10,22,34,40,47,55,66,89};
 for(int s=0;s<V;++s){all.set(s);for(int j=0;j<10;++j){int x=((s<N?A[j]:B0[j])+s)%N;pts[s][j]=x;sm[s]|=U(1)<<x;covers[x].set(s);}}
 for(int j=0;j<32;j++)for(int k=1;k<256;k++){int i=8*j+__builtin_ctz(k);uniontable[j][k]=uniontable[j][k&(k-1)]|(i<V?sm[i]:0);}
 for(int i=0;i<V;++i)for(int j=0;j<V;++j){inter[i][j]=sm[i]&sm[j];if(i!=j&&pc(inter[i][j])<=1)linear[i].set(j);}
}
bool checkfull(){int s[N]={};for(int j=0;j<K;++j)for(int x:pts[chosen[j]])s[x]|=1<<j;
 int h=0,priv[K]={};for(int x=0;x<N;++x){int w=__builtin_popcount((unsigned)s[x]);if(w<1||w>3)return false;h+=w==3;if(w==1)++priv[__builtin_ctz(s[x])];for(int y=0;y<x;++y)if(s[x]==s[y])return false;}
 for(int i=0;i<K;i++)if(priv[i]!=1)return false;return h==5;
}
struct CState {U priv[19],dup[5],dupall=0,singleD=0,forbid=0,req=0;int ndup=0,budget=0;};
// Compute distinct current weight-two classes; E+D<=5 implies <=5 nonsingleton classes.
bool getstate(int k,U once,U twice,U thrice,CState& s){
 int E=pc(thrice),D=0;U singles=once&~twice,doubles=twice&~thrice;
 if(E>5)return false;
 s.forbid=thrice;s.req=full&~once;
 for(int i=0;i<k;i++){s.priv[i]=sm[chosen[i]]&singles;if(!s.priv[i])return false;}
 for(int i=0;i<k;i++)for(int j=0;j<i;j++){U a=inter[chosen[i]][chosen[j]]&doubles;int c=pc(a);if(c>=2){D+=c-1;if(E+D>5)return false;s.dup[s.ndup++]=a;s.dupall|=a;}}
 s.singleD=doubles&~s.dupall;s.budget=5-E-D;
 if(s.budget==0)s.forbid|=s.singleD;
 for(int i=0;i<k;i++)if(pc(s.priv[i])==1)s.forbid|=s.priv[i];
 return true;
}
// Filter individual additions exactly by E+D, high distinctness, and possible private point.
int cost(int v,const CState&s,int k,U once){U a=sm[v];if(a&s.forbid||!(a&~once))return 99;
 int b=pc(a&s.singleD);if(b>s.budget)return 99;
 for(int i=0;i<s.ndup;i++)if(pc(a&s.dup[i])>=2)return 99;
 for(int i=0;i<k;i++){U x=a&s.priv[i];if(x==s.priv[i])return 99;int t=pc(x);if(t>1){b+=t-1;if(b>s.budget)return 99;}}
 return b;
}
B graph[V];
// Upper bound on clique size via greedy coloring of the conditional pair graph.
bool colorok(B a,int r){for(int c=0;c<r;++c){if(!a.any())return false;B q=a;while(q.any()){int v=q.pop();a.reset(v);q=q-graph[v];}}return true;}
bool dfs(B a,int k,U once,U twice,U thrice){
 if(cap&&nodes>=cap){capped=true;return false;}++nodes;++depthnodes[k];int r=K-k;
 if(!r){if(!checkfull())return false;cout<<"WITNESS";for(int v:chosen)cout<<' '<<v;cout<<endl;return true;}
 if(a.count()<r)return false;
 CState s;if(!getstate(k,once,twice,thrice,s)){++pr[0];return false;}
 U uncovered=full&~once,singles=once&~twice;
 if(pc(uncovered)<r){++pr[1];return false;}
 // If too many old private points, insufficient future columns unless paying an extra deficit.
 int needed=0;for(int i=0;i<k;i++)needed+=max(0,pc(s.priv[i])-1-r);if(needed>s.budget){++pr[2];return false;}
 int costs[V];B q=a;while(q.any()){int v=q.pop();costs[v]=cost(v,s,k,once);if(costs[v]>s.budget)a.reset(v);}
 if(a.count()<r){++pr[3];return false;}
 // If a candidate point is unavailable, its current private/double class must leave it untouched.
 // Iterate, since forced private points remove additional candidates.
 bool usegraph=(s.budget<=1 || (s.budget<=2 && a.count()<=r*6));
 bool change=true;while(change){change=false;U cov=coverunion(a);if(uncovered&~cov){++pr[4];return false;}
 for(int i=0;i<k;i++){U z=s.priv[i]&~cov;if(pc(z)>1){++pr[4];return false;}}
 for(int i=0;i<s.ndup;i++)if(pc(s.dup[i]&~cov)>1){++pr[4];return false;}
 // New private points: if inclusion of v leaves two uncovered points on v with no other compatible candidate, reject v.
 // Use cheap conditional pair compatibility whenever few deficit units remain.
 if(usegraph){
  q=a;while(q.any()){int v=q.pop();graph[v]=B{};B t=a;t.reset(v);while(t.any()){
    int w=t.pop();U h=inter[v][w];
    if(h&twice)continue;
    int lower=costs[v]+costs[w]-pc(h&singles)+max(0,pc(h&uncovered)-1);
    if(lower>s.budget)continue;
    if(s.budget==0 && (h&once))continue;
    bool ok=true;for(int i=0;i<k;i++)if((s.priv[i]&~(sm[v]|sm[w]))==0){ok=false;break;}
    if(ok)graph[v].set(w);
  }}
  q=a;while(q.any()){int v=q.pop();B t=graph[v]&a;if(t.count()<r-1){a.reset(v);change=true;continue;}U cov=coverunion(t);if((uncovered&~(cov|sm[v]))||pc(sm[v]&uncovered&~cov)>1){a.reset(v);change=true;continue;}bool ok=true;for(int i=0;i<k;i++)if(pc(s.priv[i]&~(cov|sm[v]))>1){ok=false;break;}if(!ok){a.reset(v);change=true;}}
  if(a.count()<r){++pr[5];return false;}
 }
 }
 if(usegraph&&r>=4&&a.count()<r*8&&!colorok(a,r)){++pr[6];return false;}
 B opts[N];int best=V+1;B branch;auto choose=[&](B t){int n=t.count();if(n<best){best=n;branch=t;}};
 // Every uncovered point must be covered. Every current private or double class can leave at most one unchanged.
 U un=uncovered;while(un){int x=pop(un);opts[x]=covers[x]&a;choose(opts[x]);}
 auto classreq=[&](U t){int ps[10],n=0;while(t){int x=pop(t);opts[x]=covers[x]&a;ps[n++]=x;}for(int i=0;i<n;i++)for(int j=0;j<i;j++)choose(opts[ps[i]]|opts[ps[j]]);};
 for(int i=0;i<k;i++)classreq(s.priv[i]);for(int i=0;i<s.ndup;i++)classreq(s.dup[i]);
 if(best==0){++pr[7];return false;}if(best==V+1)branch=a;
 vector<pair<int,int>> order;while(branch.any()){int v=branch.pop();int g=pc(sm[v]&uncovered)+2*pc(sm[v]&s.dupall)-2*costs[v];order.push_back({-g,v});}sort(order.begin(),order.end());
 vector<B> masks;for(auto [g,v]:order)masks.push_back(usegraph?graph[v]:all);
 for(size_t h=0;h<order.size();++h){int v=order[h].second;a.reset(v);chosen[k]=v;B b=a&masks[h];
  if(dfs(b,k+1,once|sm[v],twice|(once&sm[v]),thrice|(twice&sm[v])))return true;if(capped)return false;
 }
 return false;
}
int main(int argc,char**argv){init();cap=argc>1?atoll(argv[1]):0;int x=argc>2?atoi(argv[2]):0,y=argc>3?atoi(argv[3]):200;assert(x!=y&&pc(inter[x][y])>=2);chosen[0]=x;chosen[1]=y;B a=all;a.reset(x);a.reset(y);auto time=chrono::steady_clock::now();bool sat=dfs(a,2,sm[x]|sm[y],inter[x][y],0);cout<<"END sets="<<x<<","<<y<<" sat="<<sat<<" capped="<<capped<<" nodes="<<nodes<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-time).count()<<" depth";for(auto x:depthnodes)cout<<' '<<x;cout<<" prune";for(auto x:pr)cout<<' '<<x;cout<<endl;return sat?1:capped?2:0;}
