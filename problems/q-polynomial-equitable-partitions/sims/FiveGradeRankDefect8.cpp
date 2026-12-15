// Exact necessary-condition census for the four-supported rank defect at d=5.
// See im-results/five-grade-residue-rank-agent8.md for the mathematical bridge.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <queue>
#include <vector>
using namespace std;
using Mask=uint16_t;
using Pat=__uint128_t;
const int G=5,P=15,MAX=128; const Mask ALL=(1<<P)-1;
array<array<int,2>,P> pairs;
int pidx[5][5],p12,p11,p33,p34;
struct Patterns {vector<array<int,P>> v; Pat equal[P][P]{},first[P]{},contains[5][P]{};Pat all=0,lowcollision=0;void init(){assert(v.size()<=128);for(int k=0;k<(int)v.size();++k){Pat z=Pat(1)<<k;all|=z;auto &a=v[k];for(int i=0;i<P;++i)for(int j=0;j<P;++j)if(a[i]==a[j]){equal[i][j]|=z;if(pairs[j][0]==0)first[i]|=z;contains[pairs[j][0]][i]|=z;contains[pairs[j][1]][i]|=z;}if(a[p12]==a[p33]||a[p12]==a[p34])lowcollision|=z;}}};
struct Type {array<int,5> c;int absent;};
struct Case {int w,sigma,k;array<int,5> u;vector<Type> ts;};
struct Arc {int other;array<Mask,P> allow;};
struct Solver {
 const Case &f;const Patterns &pat;int k,N,absent=0;bool common=false;int sig[7][P],step[7],axis[7];bool refine[7][7]{};vector<int> cuts;uint64_t needed=0,covered=0;vector<Arc> adj[MAX];Mask d0[MAX]{};uint64_t visits=0,leaves=0,passed=0;bool stop=false;uint64_t cap=0;array<int,MAX> witness{};
 bool knownmixed(int m,int a)const {return a==p11||(a==p12&&((m&absent)||common||(__builtin_popcount((unsigned)m)==1&&step[__builtin_ctz((unsigned)m)]==1)));}
 int shiftcost(int m,int a)const{return knownmixed(m,a)?1:pairs[a][1]+1;}
 bool refineedge(int q,int m)const{for(int p=0;p<k;++p)if((m>>p&1)&&refine[q][p])return true;return false;}
 Solver(const Case&ff,const Patterns&pp,uint64_t limit):f(ff),pat(pp),k(f.k),N(1<<k),cap(limit){
  for(int p=0;p<k;++p){auto&t=f.ts[p];if(t.absent)absent|=1<<p;step[p]=!t.absent&&t.c[0]!=t.c[1]?1:2;axis[p]=t.absent?pidx[1][2]:p12;if(f.sigma==1&&t.absent&&t.c[0]!=t.c[1])common=true;for(int a=0;a<P;++a){int x=t.c[pairs[a][0]],y=t.c[pairs[a][1]];sig[p][a]=min(x,y)*5+max(x,y);}for(int q=0;q<k;++q){refine[p][q]=true;for(int i=0;i<5;++i)for(int j=0;j<5;++j)if(t.c[i]==t.c[j]&&f.ts[q].c[i]!=f.ts[q].c[j])refine[p][q]=false;}}
  for(int c=absent;c;c=(c-1)&absent)cuts.push_back(c);
  if(cuts.empty())cuts.push_back(0);
  assert(cuts.size()<=63);
  needed=(uint64_t(1)<<cuts.size())-1;
  for(int m=1;m<N;++m){d0[m]=ALL;if(__builtin_popcount((unsigned)m)==1)d0[m]=Mask(1)<<axis[__builtin_ctz((unsigned)m)];if((m&absent)||common)for(int a=0;a<P;++a)if(pairs[a][0]==0&&a!=p12)d0[m]&=~(Mask(1)<<a);}
  for(int m=1;m<N;++m)for(int n=m+1;n<N;++n){int x=m^n;bool edge=__builtin_popcount((unsigned)x)==1;bool subset=(m&n)==m; if(!edge&&!subset)continue;int q=edge?__builtin_ctz((unsigned)x):-1;bool eq=edge&&refineedge(q,m);Arc aa{n,{}},bb{m,{}};for(int a=0;a<P;++a)for(int b=0;b<P;++b){if(edge){if(sig[q][a]!=sig[q][b]||abs(pairs[a][0]-pairs[b][0])>step[q]||abs(pairs[a][1]-pairs[b][1])>step[q])continue;if(eq&&!pat.equal[a][b])continue;}
   if(subset){ // equal-orbit products from n to submask m
    if(pairs[a][0]+1>2*(pairs[b][0]+1)||pairs[a][1]+1>2*(pairs[b][1]+1))continue;
    if(knownmixed(n,b)&&(pairs[a][0]+1>2||pairs[a][1]+1>pairs[b][1]+2))continue;
   }
   aa.allow[a]|=Mask(1)<<b;bb.allow[b]|=Mask(1)<<a;
  }adj[m].push_back(aa);adj[n].push_back(bb);}
 }
 bool propagate(Mask*d,vector<int> seeds){queue<int>q;bool in[MAX]{};for(int m:seeds){q.push(m);in[m]=1;}while(!q.empty()){int m=q.front();q.pop();in[m]=0;if(!d[m])return false;for(auto&a:adj[m]){int n=a.other;Mask allowed=0;for(Mask s=d[m];s;s&=s-1)allowed|=a.allow[__builtin_ctz((unsigned)s)];Mask nw=d[n]&allowed;if(!nw)return false;if(nw!=d[n]){d[n]=nw;if(!in[n]){in[n]=1;q.push(n);}}}}return true;}
 bool possible(const Mask*d){for(int p=0;p<k;++p){bool varied=false;for(int m=1;m<N&&!varied;++m)if(m>>p&1)for(Mask s=d[m];s;s&=s-1)if(sig[p][__builtin_ctz((unsigned)s)]!=sig[p][axis[p]]){varied=true;break;}if(!varied)return false;}for(int c=0;c<(int)cuts.size();++c)if((needed&~covered)>>c&1){if(!cuts[c])return true;for(int m=1;m<N;++m)if((m&cuts[c])&&(m&~cuts[c])&&(d[m]>>p12&1))return true;}return false;}
 bool shiftcheck(const array<int,MAX>&a){for(int m=1;m<N;++m){int cost=shiftcost(m,a[m]);if(cost>=4)continue;for(int n=1;n<N;++n){int lo=m^n,hi=m|n,free=hi^lo;for(int s=free;;s=(s-1)&free){int t=lo|s;if(t&& (abs(pairs[a[n]][0]-pairs[a[t]][0])>cost||abs(pairs[a[n]][1]-pairs[a[t]][1])>cost))return false;if(!s)break;}}}return true;}
 Pat tracecheck(const array<int,MAX>&a){Pat poss=pat.all;
  for(int q=0;q<k;++q)for(int m=1;m<N;++m)if(!(m>>q&1)&&refineedge(q,m)){poss&=pat.equal[a[m]][a[m|(1<<q)]];if(!poss)return 0;}
  // Partial ternary digit: p-class constancy on every q-edge of the p-unit slab forces q-independence of actual trace on that slab.
  for(int p=0;p<k;++p)for(int q=0;q<k;++q)if(p!=q){bool preserve=true;Pat eq=pat.all;for(int m=1;m<N;++m)if((m>>p&1)&&!(m>>q&1)){int b=m|(1<<q);if(sig[p][a[m]]!=sig[p][a[b]]){preserve=false;break;}eq&=pat.equal[a[m]][a[b]];}if(preserve){poss&=eq;if(!poss)return 0;}}
  // Slab must have both a changed residue signature and changed actual trace.
  for(int p=0;p<k;++p){Pat var=0;for(int m=1;m<N;++m)if((m>>p&1)&&sig[p][a[m]]!=sig[p][axis[p]])var|=pat.all^pat.equal[a[m]][axis[p]];poss&=var;if(!poss)return 0;}
  // Actual grade occurrence projects at least to a trace with that grade as a possible summand.
  for(int g=0;g<5;++g){Pat ok=0;for(int m=1;m<N;++m)ok|=pat.contains[g][a[m]];poss&=ok;if(!poss)return 0;}
  // If all types are represented in a mixed first mask meeting an absent axis, repetitions can be added unless one of the two low trace collisions occurs.
  if(absent&&a[N-1]==p12){poss&=pat.lowcollision;if(!poss)return 0;}
  // Projected first-support hypergraph must be connected, using only trace-possible first masks (not assumed actual first masks).
  for(int cut=1;cut<N-1;++cut){if(!(cut&1))continue;Pat ok=0;for(int m=1;m<N;++m)if((m&cut)&&(m&~cut)){ok|=(m&absent)?pat.equal[a[m]][p12]:pat.first[a[m]];}poss&=ok;if(!poss)return 0;}
  return poss;
 }
 void dfs(Mask*d){if(stop||covered==needed)return;if(cap&&visits>=cap){stop=true;return;}++visits;if(!possible(d))return;int m=0,sz=P+1;for(int n=1;n<N;++n){int s=__builtin_popcount((unsigned)d[n]);if(s>1&&s<sz){sz=s;m=n;}}if(!m){++leaves;array<int,MAX>a{};for(int n=1;n<N;++n)a[n]=__builtin_ctz((unsigned)d[n]);if(!shiftcheck(a)||!tracecheck(a))return;++passed;witness=a;for(int c=0;c<(int)cuts.size();++c){if(!cuts[c]){covered|=uint64_t(1)<<c;continue;}for(int n=1;n<N;++n)if((n&cuts[c])&&(n&~cuts[c])&&a[n]==p12){covered|=uint64_t(1)<<c;break;}}return;}
  Mask copy[MAX];for(Mask s=d[m];s;s&=s-1){std::copy(d,d+N,copy);copy[m]=s&-s;if(propagate(copy,{m}))dfs(copy);if(stop||covered==needed)return;}
 }
 void run(){vector<int>all;for(int m=1;m<N;++m)all.push_back(m);if(propagate(d0,all))dfs(d0);}
};
int main(int argc,char**argv){int off=0;for(int a=0;a<5;++a)for(int b=a;b<5;++b){pairs[off]={a,b};pidx[a][b]=off++;}p12=pidx[0][1];p11=pidx[0][0];p33=pidx[2][2];p34=pidx[2][3];int W;cin>>W;vector<Patterns>pats(W);for(auto&p:pats){int L;cin>>L;p.v.resize(L);for(auto&a:p.v)for(int&x:a)cin>>x;p.init();}int C;cin>>C;uint64_t cap=argc>1?stoull(argv[1]):1000000;int start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):C;uint64_t vs=0,ls=0,ps=0;int sat=0,unk=0,unsat=0;for(int idx=0;idx<C;++idx){Case f;cin>>f.w>>f.sigma>>f.k;for(int&x:f.u)cin>>x;f.ts.resize(f.k);for(auto&t:f.ts){for(int&x:t.c)cin>>x;cin>>t.absent;}if(idx<start||idx>=end)continue;Solver s(f,pats[f.w],cap);s.run();vs+=s.visits;ls+=s.leaves;ps+=s.passed;if(s.covered==s.needed){++sat;cout<<"SAT "<<idx<<" k="<<f.k<<" visits="<<s.visits<<" leaves="<<s.leaves<<" passed="<<s.passed<<" witness=";for(int m=1;m<s.N;++m)cout<<pairs[s.witness[m]][0]+1<<pairs[s.witness[m]][1]+1<<",";cout<<endl;}else if(s.stop){++unk;cout<<"UNKNOWN "<<idx<<" k="<<f.k<<" visits="<<s.visits<<" leaves="<<s.leaves<<" passed="<<s.passed<<endl;}else ++unsat;if(idx%500==499)cerr<<"progress "<<idx+1<<" sat="<<sat<<" unk="<<unk<<" unsat="<<unsat<<" visits="<<vs<<endl;}cout<<"TOTAL "<<start<<" "<<end<<" sat="<<sat<<" unknown="<<unk<<" unsat="<<unsat<<" visits="<<vs<<" leaves="<<ls<<" passed="<<ps<<endl;}
