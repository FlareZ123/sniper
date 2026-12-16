#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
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
 B operator^(B b)const{return {{w[0]^b.w[0],w[1]^b.w[1],w[2]^b.w[2],w[3]^b.w[3]}};}
 B operator-(B b)const{return {{w[0]&~b.w[0],w[1]&~b.w[1],w[2]&~b.w[2],w[3]&~b.w[3]}};}
 int pop(){for(int j=0;j<4;++j)if(w[j]){int i=__builtin_ctzll(w[j]);w[j]&=w[j]-1;return 64*j+i;}return -1;}
};
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int pop(U& x){int i=(uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));x&=x-1;return i;}
int max0(int a){return max(0,a);}
constexpr U full=(U(1)<<N)-1;
B covers[N],all,base,weak[V],graph[V];U sm[V],inter[V][V];int chosen[K],pts[V][10]; U uniontable[32][256];
int light[20][103];long long nodes=0,cap=0;bool capped=false;long long pr[16]={};
U coverunion(B b){U u=0;for(int j=0;j<4;j++){uint64_t w=b.w[j];if(w)for(int i=0;i<8;i++,w>>=8)u|=uniontable[j*8+i][w&255];}return u;}
void init(){
 const int A[]={0,1,4,43,54,71,74,85,98,100},B0[]={0,2,10,22,34,40,47,55,66,89};
 for(int s=0;s<V;++s){all.set(s);for(int j=0;j<10;++j){int x=((s<N?A[j]:B0[j])+s)%N;pts[s][j]=x;sm[s]|=U(1)<<x;covers[x].set(s);}}
 base=all-covers[0];
 for(int j=0;j<32;j++)for(int k=1;k<256;k++){int i=8*j+__builtin_ctz(k);uniontable[j][k]=uniontable[j][k&(k-1)]|(i<V?sm[i]:0);}
 for(int i=0;i<V;++i)for(int j=0;j<V;++j){inter[i][j]=sm[i]&sm[j];if(i!=j&&pc(inter[i][j])<=1)weak[i].set(j);}
 for(int r=0;r<=19;r++){int k=0,tot=0;uint64_t b=1;for(int t=0;t<=r&&k<102;t++){for(uint64_t j=0;j<b&&k<102;j++)light[r][++k]=(tot+=t);b=b*(r-t)/(t+1);}for(;k<102;)light[r][++k]=1000000;}
}
struct State{U p[K]={},rep[4]={},once=0,twice=0,high=0;int T=0,D=0,nrep=0;int budget()const{return 3-T-D;}};
// x=0 has weight exactly 6. Every other point has weight <=3;
// exactly three of them have weight 3, and all 19 rows have a private point.
bool rootstate(const array<int,6>& root,State&s){
 int sig[N]={};U cls[64]={};for(int j=0;j<6;++j){chosen[j]=root[j];for(int x:pts[root[j]])sig[x]|=1<<j;}
 assert(sig[0]==63);for(int x=0;x<N;++x)cls[sig[x]]|=U(1)<<x;
 for(int j=1;j<64;++j)if(cls[j]){int w=__builtin_popcount((unsigned)j),n=pc(cls[j]);s.once|=cls[j];if(w>=2)s.twice|=cls[j];if(w>=3)s.high|=cls[j];
  if(w==1)s.p[__builtin_ctz((unsigned)j)]=cls[j];else if(w==2&&n>1){s.D+=n-1;if(s.D>3||s.nrep>=4)return false;s.rep[s.nrep++]=cls[j];}
  else if(w==3){if(n>1)return false;s.T++;}else if(w>3&&cls[j]!=1)return false;
 }
 for(int j=0;j<6;++j)if(!s.p[j])return false;
 return s.budget()>=0;
}
bool add(const State&s,int k,int v,State&t){
 U a=sm[v];if(a&s.high)return false;t=s;t.nrep=0;t.D=0;t.T+=pc(a&s.twice);t.high|=a&s.twice;t.twice|=a&s.once;t.once|=a;
 auto group=[&](U x){int n=pc(x);if(n>1){t.D+=n-1;if(t.budget()<0||t.nrep>=4)return false;t.rep[t.nrep++]=x;}return true;};
 for(int i=0;i<s.nrep;++i){U h=s.rep[i]&a;if(pc(h)>1||!group(s.rep[i]&~a))return false;}
 for(int i=0;i<k;++i){t.p[i]=s.p[i]&~a;if(!t.p[i]||!group(s.p[i]&a))return false;}
 t.p[k]=a&~s.once;if(!t.p[k])return false;
 return t.budget()>=0;
}
struct Cost{int c=99,u=0;uint32_t pm=0,dm=0;uint8_t ps[K]={};};
Cost cost(int v,const State&s,int k,U U0){Cost c;U a=sm[v];if(a&s.high)return c;c.u=pc(a&U0);if(!c.u)return c;int b=pc(a&s.twice);
 for(int i=0;i<s.nrep;++i){int n=pc(a&s.rep[i]);if(n>1)return c;if(n){--b;c.dm|=1u<<i;}}
 for(int i=0;i<k;++i){int n=pc(a&s.p[i]);if(n){if(n==pc(s.p[i]))return c;c.ps[i]=n;c.pm|=1u<<i;b+=n-1;}}
 c.c=b;return c;
}
bool pairOK(int v,int w,const State&s,const Cost* costs,U U0){U h=inter[v][w];if(h&s.twice)return false;const Cost&a=costs[v],&b=costs[w];int cu=pc(h&U0);if(a.u==cu||b.u==cu)return false;int d=a.c+b.c+max0(cu-1);
 uint32_t m=a.pm&b.pm;while(m){int i=__builtin_ctz(m);m&=m-1;int n=pc(s.p[i]),x=a.ps[i],y=b.ps[i],z=pc(h&s.p[i]);if(z>1||x+y-z==n)return false;d+=z+max0(x-z-1)+max0(y-z-1)-(x-1)-(y-1);}
 m=a.dm&b.dm;while(m){int i=__builtin_ctz(m);m&=m-1;d+=pc(s.rep[i])==2;}
 return d<=s.budget();
}
bool colorok(B a,int r){for(int c=0;c<r;++c){if(!a.any())return false;B q=a;while(q.any()){int v=q.pop();a.reset(v);q=q-graph[v];}}return true;}
bool capacity(B a,int r,int Uc,bool optional,const State&s,const Cost* costs){int counts[11]={};B q=a;while(q.any())++counts[costs[q.pop()].u];int hi=0,lo=0,rr=r;for(int j=10;j>=0&&rr;--j){int n=min(rr,counts[j]);hi+=n*j;rr-=n;}rr=r;for(int j=0;j<=10&&rr;++j){int n=min(rr,counts[j]);lo+=n*j;rr-=n;}
 int minU=2*(Uc-optional)-r;return hi>=minU&&lo<=minU+s.budget();}
bool checkfull(){int sig[N]={};for(int j=0;j<K;++j)for(int x:pts[chosen[j]])sig[x]|=1<<j;int T=0,Z=0,M=K;for(int x=0;x<N;++x){int w=__builtin_popcount((unsigned)sig[x]);if(x==0){if(w!=6)return false;}else{if(w>3)return false;T+=w==3;}Z+=w==0;M-=w==1;for(int y=0;y<x;++y)if(sig[x]==sig[y])return false;}return T==3&&Z==1&&M==0;}
struct Oblig{B b;int optional;};
bool dfs(B a,int k,const State&s,int z){
 if(cap&&nodes>=cap){capped=true;return false;}++nodes;int r=K-k;if(!r){if(!checkfull())return false;cout<<"WITNESS";for(int v:chosen)cout<<' '<<v;cout<<endl;return true;}
 if(a.count()<r||s.budget()<0)return false;U U0=full&~s.once;if(z>=0)U0&=~(U(1)<<z);int Uc=pc(U0);if(Uc-(z<0)<r){++pr[0];return false;}
 int need=light[r][Uc+(z>=0)],fh=0;for(int i=0;i<k;++i){int n=pc(s.p[i]);need+=light[r][n];fh+=max0(n-r-1);}for(int i=0;i<s.nrep;++i)need+=light[r][pc(s.rep[i])];fh+=max0(Uc-(z<0)-r-r*(r-1)/2);if(need>10*r||fh>s.budget()){++pr[1];return false;}
 // If the budget is zero, every singleton class of size one is permanent.
 // More generally M=0 means every such point is permanent regardless of budget.
 for(int i=0;i<k;++i)if(pc(s.p[i])==1){U t=s.p[i];a=a-covers[pop(t)];}
 a=a-covers[0];Cost costs[V];B q=a;while(q.any()){int v=q.pop();costs[v]=cost(v,s,k,U0);if(costs[v].c>s.budget())a.reset(v);}
 if(a.count()<r){++pr[2];return false;}
 vector<Oblig> obligations;obligations.reserve(150);U un=U0;while(un){int x=pop(un);obligations.push_back({covers[x],z<0?x:-1});}
 auto group=[&](U t){int ps[10],n=0;while(t)ps[n++]=pop(t);for(int i=0;i<n;++i)for(int j=0;j<i;++j)obligations.push_back({covers[ps[i]]^covers[ps[j]],-1});};
 for(int i=0;i<k;++i)group(s.p[i]);for(int i=0;i<s.nrep;++i)group(s.rep[i]);
 bool usegraph=(s.budget()<=1||(s.budget()<=2&&a.count()<=r*10)||a.count()<=r*5);
 bool change=true;while(change){change=false;int zeros=0;for(auto&o:obligations)if(!(o.b&a).any()){if(o.optional<0||++zeros>1){++pr[3];return false;}}
  if(!capacity(a,r,Uc,z<0,s,costs)){++pr[4];return false;}
  if(usegraph){q=a;while(q.any()){int v=q.pop();graph[v]=B{};B t=q;while(t.any()){int w=t.pop();if(pairOK(v,w,s,costs,U0))graph[v].set(w);}}
   q=a;while(q.any()){int v=q.pop();B t=graph[v];while(t.any())graph[t.pop()].set(v);}
   q=a;while(q.any()){int v=q.pop();B t=graph[v]&a;if(t.count()<r-1){a.reset(v);change=true;continue;}U cov=coverunion(t);if(pc(U0&~(cov|sm[v]))>(z<0)||pc(sm[v]&U0&~cov)>1){a.reset(v);change=true;continue;}
    B poss=t;poss.set(v);int zero=0;bool ok=true;for(auto&o:obligations)if(!(o.b&poss).any()&&(o.optional<0||++zero>1)){ok=false;break;}if(!ok){a.reset(v);change=true;}
   }if(a.count()<r){++pr[5];return false;}
  }
 }
 if(usegraph&&r>=4&&a.count()<r*8&&!colorok(a,r)){++pr[6];return false;}
 int best=V+2,bz=-1;B branch;for(auto&o:obligations){B t=o.b&a;int c=t.count()+(o.optional>=0);if(c<best){best=c;branch=t;bz=o.optional;}}
 if(best>1&&a.count()<=r*6){U uu=U0;while(uu){int x=pop(uu);U vv=uu;while(vv){int y=pop(vv);B t=(covers[x]^covers[y])&a;int c=t.count();if(c<best){best=c;branch=t;bz=-1;if(best<=1)break;}}if(best<=1)break;}}
 if(best==0){++pr[7];return false;}if(best==V+2)branch=a;
 vector<pair<int,int>> order;while(branch.any()){int v=branch.pop();order.push_back({-(costs[v].u-3*costs[v].c),v});}sort(order.begin(),order.end());
 vector<B> masks;for(auto [g,v]:order)masks.push_back(usegraph?graph[v]:all);
 if(bz>=0){if(dfs(a-covers[bz],k,s,bz))return true;if(capped)return false;}
 for(size_t j=0;j<order.size();++j){int v=order[j].second;a.reset(v);chosen[k]=v;State t;if(add(s,k,v,t)&&dfs(a&masks[j],k+1,t,z))return true;if(capped)return false;}
 return false;
}
int main(int argc,char**argv){init();cap=argc>1?atoll(argv[1]):0;int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):38760;int minT=argc>4?atoi(argv[4]):0;int maxT=argc>5?atoi(argv[5]):3;vector<int> star;B b=covers[0];while(b.any())star.push_back(b.pop());assert(star.size()==20);int idx=0,done=0,eligible=0;long long total=0;array<int,6> ids;
 auto rec=[&](auto&&self,int d,int j)->bool{if(d<6){for(int i=j;i<=20-(6-d);++i){ids[d]=star[i];if(self(self,d+1,i+1))return true;}return false;}int root=idx++;if(root<start||root>=end)return false;State s;bool ok=rootstate(ids,s);if(ok&&(s.T<minT||s.T>maxT))return false;nodes=0;capped=false;fill(pr,pr+16,0);if(ok)++eligible;bool sat=ok&&dfs(base,6,s,-1);total+=nodes;++done;cout<<"END root="<<root<<" sat="<<sat<<" capped="<<capped<<" eligible="<<ok<<" T="<<s.T<<" D="<<s.D<<" nodes="<<nodes<<" total="<<total<<" prune";for(auto x:pr)cout<<' '<<x;cout<<endl;return sat;};
 bool sat=rec(rec,0,0);cout<<"DONE roots="<<done<<" eligible="<<eligible<<" total="<<total<<" sat="<<sat<<endl;return sat?1:0;}
