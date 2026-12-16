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
struct B {uint64_t w[4]={};
 void set(int p){w[p>>6]|=1ull<<(p&63);} void reset(int p){w[p>>6]&=~(1ull<<(p&63));}
 bool test(int p)const{return w[p>>6]>>(p&63)&1;}
 bool any()const{return w[0]||w[1]||w[2]||w[3];}
 int count()const{return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);}
 B operator&(B b)const{return {{w[0]&b.w[0],w[1]&b.w[1],w[2]&b.w[2],w[3]&b.w[3]}};}
 B operator|(B b)const{return {{w[0]|b.w[0],w[1]|b.w[1],w[2]|b.w[2],w[3]|b.w[3]}};}
 B operator^(B b)const{return {{w[0]^b.w[0],w[1]^b.w[1],w[2]^b.w[2],w[3]^b.w[3]}};}
 B operator-(B b)const{return {{w[0]&~b.w[0],w[1]&~b.w[1],w[2]&~b.w[2],w[3]&~b.w[3]}};}
 int pop(){for(int j=0;j<4;++j)if(w[j]){int i=__builtin_ctzll(w[j]);w[j]&=w[j]-1;return 64*j+i;}return -1;}
};
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int pop(U& x){int i=(uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));x&=x-1;return i;}
constexpr U full=((U(1)<<N)-1)^1;
B covers[N],all,base; U sm[V],inter[V][V]; int chosen[K],pts[V][10]; U uniontable[32][256];
int light[20][103];long long nodes=0,cap=0;bool capped=false; long long depthnodes[20]={},pr[20]={};
U coverunion(B b){U u=0;for(int j=0;j<4;j++){uint64_t w=b.w[j];if(w)for(int i=0;i<8;i++,w>>=8)u|=uniontable[j*8+i][w&255];}return u;}
void init(){
 const int A[]={0,1,4,43,54,71,74,85,98,100},B0[]={0,2,10,22,34,40,47,55,66,89};
 for(int s=0;s<V;++s){all.set(s);for(int j=0;j<10;++j){int x=((s<N?A[j]:B0[j])+s)%N;pts[s][j]=x;sm[s]|=U(1)<<x;covers[x].set(s);}}
 base=all-covers[0];
 for(int j=0;j<32;j++)for(int k=1;k<256;k++){int i=8*j+__builtin_ctz(k);uniontable[j][k]=uniontable[j][k&(k-1)]|(i<V?sm[i]:0);}
 for(int i=0;i<V;++i)for(int j=0;j<V;++j)inter[i][j]=sm[i]&sm[j];
 for(int r=0;r<=19;r++){int k=0,tot=0;uint64_t b=1;for(int t=0;t<=r&&k<102;t++){for(uint64_t j=0;j<b&&k<102;j++)light[r][++k]=(tot+=t);b=b*(r-t)/(t+1);}for(;k<102;)light[r][++k]=1000000;}
}
bool checkfull(){int s[N]={};for(int j=0;j<K;j++)for(int x:pts[chosen[j]])s[x]|=1<<j;if(s[0])return false;
 for(int x=1;x<N;++x){if(!s[x])return false;for(int y=0;y<x;++y)if(s[x]==s[y])return false;}return true;}
struct State {
 U p[19]={},rep[8]={},ge[7]={};uint8_t rw[8]={};int E=0,D=0,M=0,nrep=0;
 int budget()const{return 7-E-D-M;}
 int h()const{return pc(ge[3]);}
 bool ok()const{if(budget()<0||M>3)return false;int Dh=0,Dl=0;for(int i=0;i<nrep;i++){int d=pc(rep[i])-1;if(rw[i]>=3)Dh+=d;else Dl+=d;}return E+M+Dh+max(Dl,max(0,4-h()))<=7;}
};
bool add(const State&s,int k,int v,State&t){
 t=s;t.nrep=0;t.D=0;U a=sm[v];
 if(a&s.ge[6])return false;
 t.E+=pc(a&s.ge[2]);
 for(int j=6;j>=2;j--)t.ge[j]|=a&s.ge[j-1];t.ge[1]|=a;
 auto group=[&](U x,int w){int n=pc(x);if(n>1){t.D+=n-1;if(t.E+t.D+t.M>7||t.nrep>=8)return false;t.rep[t.nrep]=x;t.rw[t.nrep++]=w;}return true;};
 for(int i=0;i<s.nrep;i++){U x=s.rep[i]&a,y=s.rep[i]&~a;if(!group(x,s.rw[i]+1)||!group(y,s.rw[i]))return false;}
 for(int i=0;i<k;i++){U x=s.p[i]&a;if(x){t.p[i]=s.p[i]&~a;if(!t.p[i])++t.M;if(!group(x,2))return false;}}
 t.p[k]=a&~s.ge[1];if(!t.p[k])++t.M;
 return t.ok();
}
struct Cost {int cost=99,u=0,loss=0;uint32_t pm=0,dm=0;uint8_t ps[19]={},ds[8]={};};
Cost cost(int v,const State&s,int k,U U0){Cost c;U a=sm[v];if(a&s.ge[6])return c;
 c.u=pc(a&U0);c.loss=(c.u==0);int b=pc(a&s.ge[2])+c.loss;
 for(int i=0;i<s.nrep;i++){int n=pc(s.rep[i]&a);if(n){c.ds[i]=n;c.dm|=1u<<i;if(n<pc(s.rep[i]))--b;}}
 for(int i=0;i<k;i++){int n=pc(a&s.p[i]);if(n){int total=pc(s.p[i]);c.ps[i]=n;if(total>1)c.pm|=1u<<i;b+=n-1;if(n==total){++c.loss;++b;}}}
 if(s.M+c.loss>3)return c;c.cost=b;return c;
}
int max0(int a){return max(0,a);}
bool pairOK(int v,int w,const State&s,const Cost* costs,int k,U U0){U h=inter[v][w];if(h&s.ge[5])return false;
 const Cost&a=costs[v],&b=costs[w];int delta=a.cost+b.cost;
 int cu=pc(h&U0);delta+=(a.u==cu)-(a.u==0)+(b.u==cu)-(b.u==0)+max0(cu-1);
 uint32_t mask=a.pm&b.pm;while(mask){int i=__builtin_ctz(mask);mask&=mask-1;int n=pc(s.p[i]),x=a.ps[i],y=b.ps[i],z=pc(h&s.p[i]);
  int before=(x==n)+x-1+(y==n)+y-1;
  int after=(n==x+y-z)+max0(x-z-1)+max0(y-z-1)+z+max0(z-1);
  delta+=after-before;
 }
 mask=a.dm&b.dm;while(mask){int i=__builtin_ctz(mask);mask&=mask-1;int n=pc(s.rep[i]),x=a.ds[i],y=b.ds[i],z=pc(h&s.rep[i]);int groups=(z>0)+(x>z)+(y>z)+(n>x+y-z);delta+=(x<n)+(y<n)-(groups-1);}
 return delta<=s.budget();
}
B graph[V];
bool colorok(B a,int r){for(int c=0;c<r;++c){if(!a.any())return false;B q=a;while(q.any()){int v=q.pop();a.reset(v);q=q-graph[v];}}return true;}
bool capacity(B a,int r,U U0,const State&s,const Cost* costs){int counts[11]={};B q=a;while(q.any())++counts[costs[q.pop()].u];
 int hi=0,lo=0,rr=r;for(int j=10;j>=0&&rr;--j){int n=min(rr,counts[j]);hi+=n*j;rr-=n;}
 rr=r;for(int j=0;j<=10&&rr;++j){int n=min(rr,counts[j]);lo+=n*j;rr-=n;}
 int minU=2*pc(U0)-r;return hi>=minU&&lo<=minU+s.budget();
}
// All nonzero classes must be separated; zero is already assigned and must stay uncovered.
struct Oblig {B b;int x,y;};
bool dfs(B a,int k,const State&s){
 if(cap&&nodes>=cap){capped=true;return false;}++nodes;++depthnodes[k];int r=K-k;
 if(!r){if(!checkfull())return false;cout<<"WITNESS";for(int v:chosen)cout<<' '<<v;cout<<endl;return true;}
 if(a.count()<r||!s.ok())return false;
 U U0=full&~s.ge[1];if(pc(U0)<r-(3-s.M)){++pr[0];return false;}
 int need=light[r][pc(U0)+1];for(int i=0;i<k;i++)need+=light[r][pc(s.p[i])];for(int i=0;i<s.nrep;i++)need+=light[r][pc(s.rep[i])];if(need>10*r){++pr[1];return false;}
 Cost costs[V];B q=a;while(q.any()){int v=q.pop();costs[v]=cost(v,s,k,U0);if(costs[v].cost>s.budget())a.reset(v);}
 if(a.count()<r){++pr[2];return false;}
 vector<Oblig> obligations;obligations.reserve(150);U un=U0;while(un){int x=pop(un);obligations.push_back({covers[x],x,0});}
 auto group=[&](U t){int ps[10],n=0;while(t)ps[n++]=pop(t);for(int i=0;i<n;i++)for(int j=0;j<i;j++)obligations.push_back({covers[ps[i]]^covers[ps[j]],ps[i],ps[j]});};
 for(int i=0;i<k;i++)group(s.p[i]);for(int i=0;i<s.nrep;i++)group(s.rep[i]);
 bool usegraph=(s.budget()<=2||(s.budget()<=3&&a.count()<=r*10)||a.count()<=r*4);
 bool change=true;while(change){change=false;
  for(const auto& o:obligations)if(!(o.b&a).any()){++pr[3];return false;}
  if(!capacity(a,r,U0,s,costs)){++pr[4];return false;}
  if(usegraph){
   q=a;while(q.any()){int v=q.pop();graph[v]=B{};B t=q;while(t.any()){int w=t.pop();if(pairOK(v,w,s,costs,k,U0))graph[v].set(w);}}
   q=a;while(q.any()){int v=q.pop();B t=graph[v];while(t.any())graph[t.pop()].set(v);}
   q=a;while(q.any()){int v=q.pop();B t=graph[v]&a;if(t.count()<r-1){a.reset(v);change=true;continue;}U cov=coverunion(t);if((U0&~(cov|sm[v]))||pc(sm[v]&U0&~cov)>1){a.reset(v);change=true;continue;}
    B poss=t;poss.set(v);bool ok=true;for(const auto&o:obligations)if(!(o.b&poss).any()){ok=false;break;}if(!ok){a.reset(v);change=true;}
   }
   if(a.count()<r){++pr[5];return false;}
  }
 }
 if(usegraph&&r>=4&&a.count()<r*8&&!colorok(a,r)){++pr[6];return false;}
 int best=V+1;B branch;for(const auto&o:obligations){B t=o.b&a;int c=t.count();if(c<best){best=c;branch=t;}}
 if(best==0){++pr[7];return false;}if(best==V+1)branch=a;
 vector<pair<int,int>> order;while(branch.any()){int v=branch.pop();int g=costs[v].u-3*costs[v].cost;order.push_back({-g,v});}sort(order.begin(),order.end());
 vector<B> masks;for(auto [g,v]:order)masks.push_back(usegraph?graph[v]:all);
 for(size_t h=0;h<order.size();++h){int v=order[h].second;a.reset(v);chosen[k]=v;B b=a&masks[h];State t;
  if(add(s,k,v,t)&&dfs(b,k+1,t))return true;if(capped)return false;
 }
 return false;
}
int main(int argc,char**argv){init();cap=argc>1?atoll(argv[1]):0;int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):999;
 // Split the first minimum-support obligation into disjoint root branches.
 int x=1;for(int i=2;i<N;i++)if((covers[i]&base).count()<(covers[x]&base).count())x=i;
 vector<int> roots;B b=covers[x]&base;while(b.any())roots.push_back(b.pop());end=min(end,(int)roots.size());assert(start>=0&&start<=end);B a=base;State empty;
 cerr<<"root point "<<x<<" branches "<<roots.size()<<"\n";
 for(int idx=0;idx<end;++idx){int v=roots[idx];a.reset(v);if(idx<start)continue;nodes=0;capped=false;fill(depthnodes,depthnodes+20,0);fill(pr,pr+20,0);chosen[0]=v;State t;assert(add(empty,0,v,t));auto time=chrono::steady_clock::now();bool sat=dfs(a,1,t);cout<<"END root="<<idx<<" set="<<v<<" sat="<<sat<<" capped="<<capped<<" nodes="<<nodes<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-time).count()<<" depth";for(auto x:depthnodes)cout<<' '<<x;cout<<" prune";for(auto x:pr)cout<<' '<<x;cout<<endl;if(sat)return 1;}return 0;}
