#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <map>
#include <tuple>
using namespace std;
using U=uint64_t;using V=uint32_t;
#ifndef PRIME
#define PRIME 29
#endif
int weight=1;constexpr int p=PRIME;static_assert(p==23||p==29||p==31);constexpr V F=(1u<<p)-1;constexpr U ALL=(1ull<<(2*p))-1;
int pc(U x){return __builtin_popcountll(x);}int low(U x){return __builtin_ctzll(x);}
V rot(V x,int k){return k?((x<<k)|(x>>(p-k)))&F:x;}
U shift(U x,int a){int h=a/p,k=a%p;U l=rot(x&F,k),r=rot(x>>p,k);return h?(l<<p)|r:l|(r<<p);}
int neg(int a){return (a/p)*p+(p-a%p)%p;}
U negset(U x){U z=0;while(x){int a=low(x);x&=x-1;z|=1ull<<neg(a);}return z;}
U sum(U x,U y){U z=0;while(y){int a=low(y);y&=y-1;z|=shift(x,a);}return z;}
V sum0(V x,V y){V z=0;while(y){int a=low(y);y&=y-1;z|=rot(x,a);}return z;}
U part[2]={F,U(F)<<p};
struct Row{int b,c,s,t,b0,b1,c0,c1,s0,s1;};
struct Mask{V x,dd;};
vector<Mask> canon[p+1];int inv[p];
V affine(V x,int a,int d){V z=0;while(x){int k=low(x);x&=x-1;z|=1u<<((k+a)*d%p);}return z;}
void gen(int k){if(!canon[k].empty())return;if(k==0){canon[k].push_back({0,0});return;}if(k==1){canon[k].push_back({1,1});return;}
 V lim=1u<<(p-2);if(k==2){canon[k].push_back({3,0});return;}for(V z=(1u<<(k-2))-1;z<lim;){V x=(z<<2)|3;bool is=true;for(V i=x;i&&is;i&=i-1)for(V j=x&~(1u<<low(i));j;j&=j-1){int a=low(i),b=low(j);if(affine(x,p-a,inv[(b-a+p)%p])<x){is=false;break;}}if(is)canon[k].push_back({x,0});V lo=z&-z,y=z+lo;if(y>=lim)break;z=y|(((z^y)>>2)/lo);}}
struct Solver{
 Row r;U B,X,minusB;U add[2*p];uint64_t nodes=0,bcases=0,viable=0,leaves=0,periodic=0,found=0;
 bool caps(U s){return pc(s&part[0])<=r.s0&&pc(s&part[1])<=r.s1;}
 bool quota(U pool,int a,int b){return pc(pool&part[0])>=a&&pc(pool&part[1])>=b;}
 bool degree(int x,U S,U C,U P,int a,int b){U G=ALL^shift(S,neg(x));int e=(G>>x)&1;return weight*(pc(G&C)+min(a,pc(G&P&part[0]))+min(b,pc(G&P&part[1])))-e>=r.t;}
 bool selected(U S,U C,U P,int a,int b){for(U z=C;z;z&=z-1)if(!degree(low(z),S,C,P,a,b))return false;return true;}
 U mandatory(U S,U P,int a,int b){int slack0=pc(P&part[0])-a,slack1=pc(P&part[1])-b;for(U z=ALL^S;z;z&=z-1){int v=low(z);U pre=shift(minusB,v)&P;if(pc(pre&part[0])>slack0||pc(pre&part[1])>slack1)S|=1ull<<v;}return S;}
 bool process(U &S,U &C,U &P,int &a,int &b){while(true){if(!quota(P,a,b)||!caps(S))return false;U oldS=S,oldP=P,oldC=C;if(!a)P&=~part[0];if(!b)P&=~part[1];
 if(pc(P&part[0])==a&&a){U z=P&part[0];C|=z;P^=z;a=0;while(z){int x=low(z);z&=z-1;S|=add[x];}}
 if(pc(P&part[1])==b&&b){U z=P&part[1];C|=z;P^=z;b=0;while(z){int x=low(z);z&=z-1;S|=add[x];}}
 S=mandatory(S,P,a,b);if(!caps(S)||!selected(S,C,P,a,b))return false;
 U keep=0;for(U z=P;z;z&=z-1){int x=low(z),h=x/p;U bit=1ull<<x,T=S|add[x],Q=P^bit;int aa=a-(h==0),bb=b-(h==1);if(caps(T)&&degree(x,T,C|bit,Q,aa,bb)&&selected(T,C|bit,Q,aa,bb))keep|=bit;}
 P=keep;if(!quota(P,a,b))return false;if(S==oldS&&P==oldP&&C==oldC)return true;
 }}
 void leaf(U S,U C){++leaves;U exact=sum(B,B|C);if(exact!=S)return;if(pc(S&part[0])!=r.s0||pc(S&part[1])!=r.s1)return;int t=2*p;for(U z=C;z;z&=z-1){int x=low(z);U G=ALL^shift(S,neg(x));t=min(t,weight*pc(G&C)-int((G>>x)&1));}if(t<r.t)return;
 if(shift(S,p)==S||shift(S,1)==S){++periodic;return;}++found;cout<<"WITNESS "<<B<<" "<<C<<" "<<S<<" degree "<<t<<endl;}
 void dfs(U S,U C,U P,int a,int b){++nodes;if(!process(S,C,P,a,b))return;if(!a&&!b){leaf(S,C);return;}int h=!a?1:!b?0:pc(P&part[0])-a<=pc(P&part[1])-b?0:1;U choose=P&part[h];int x=-1,best=-1;for(U z=choose;z;z&=z-1){int v=low(z);int score=100*pc(add[v]&~S)+pc(shift(S,neg(v))&P);if(score>best)x=v,best=score;}assert(x>=0);U bit=1ull<<x;dfs(S|add[x],C|bit,P^bit,a-(h==0),b-(h==1));dfs(S,C,P^bit,a,b);}
 void run(U BB,U XX,U PP){++bcases;B=BB;X=XX;minusB=negset(B);U P=PP;for(U z=P;z;z&=z-1){int x=low(z);add[x]=shift(B,x);if(!caps(X|add[x]))P^=1ull<<x;}if(!quota(P,r.c0,r.c1))return;++viable;dfs(X,0,P,r.c0,r.c1);}
};

struct Fiber {V b,core;};
struct Complement {
 V U0;V N[p];V noloop;
 uint64_t fiberNodes=0;
 vector<Fiber> out;
 Complement(V u):U0(u){noloop=F;for(int x=0;x<p;x++){N[x]=rot(u,(p-x)%p);if(N[x]&(1u<<x))noloop^=1u<<x;}}
 V core(V P,int d){if(d<=0)return P;while(true){V kill=0;for(V z=P;z;z&=z-1){int x=low(z);if(pc(N[x]&P&~(1u<<x))<d)kill|=1u<<x;}if(!kill)return P;P^=kill;}}
 void rec(V B,V P,V Q,int k,int c,int d){++fiberNodes;if(pc(Q)<k||pc(P)<c)return;P=core(P,d);if(pc(P)<c)return;if(!k){out.push_back({B,P});return;}
 while(Q){int x=low(Q);V bit=1u<<x;Q^=bit;rec(B|bit,P&~(bit|N[x]),Q&~N[x],k-1,c,d);if(pc(Q)<k)break;}}
 vector<Fiber> get(int b,int c,int d){out.clear();rec(0,F,noloop,b,c,d);return out;}
};
int main(int argc,char**argv){for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;
 int target=argc>1?atoi(argv[1]):0;int begin=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):100000000;
 vector<Row> rows;Row r;while(cin>>r.b>>r.c>>r.s>>r.t>>r.b0>>r.b1>>r.c0>>r.c1>>r.s0>>r.s1)rows.push_back(r);
 if(target==-1){weight=2;for(int i=begin;i<min(end,int(rows.size()));i++){r=rows[i];assert(r.b1==0&&r.c1==0&&r.s1==0);gen(r.b0);Solver sol{};sol.r=r;for(auto z:canon[r.b0]){V X=sum0(z.x,z.x);if(pc(X)>r.s0)continue;sol.run(z.x,X,ALL^z.x);}cout<<"DONE "<<i<<" "<<r.b<<" "<<r.c<<" "<<r.s<<" "<<r.t<<" "<<r.b0<<" "<<r.b1<<" "<<r.c0<<" "<<r.c1<<" "<<r.s0<<" "<<r.s1<<" B "<<sol.bcases<<" viable "<<sol.viable<<" nodes "<<sol.nodes<<" leaves "<<sol.leaves<<" periodic "<<sol.periodic<<" aperiodic "<<sol.found<<endl;}return 0;}
 struct Task{int index;tuple<int,int,int> f0,f1;Solver sol;uint64_t cn=0,fp=0,nonempty=0;};vector<Task> tasks;
 for(int i=0;i<int(rows.size());i++){r=rows[i];int u=p-r.s0,v=p-r.s1,d0=max(0,r.t-min(r.c1,v)),d1=max(0,r.t-min(r.c0,v));if(u!=target)continue;Task t{};t.index=i;t.f0={r.b0,r.c0,d0};t.f1={r.b1,r.c1,d1};t.sol.r=r;tasks.push_back(t);}
 if(tasks.empty())return 0;gen(target);uint64_t fn=0;int stop=min(end,int(canon[target].size()));cerr<<"U "<<target<<" canon "<<canon[target].size()<<" tasks "<<tasks.size()<<" range "<<begin<<" "<<stop<<endl;
 for(int j=begin;j<stop;j++){auto um=canon[target][j];Complement c(um.x);map<tuple<int,int,int>,vector<Fiber>> cache;
 auto get=[&](tuple<int,int,int> key)->const vector<Fiber>&{auto it=cache.find(key);if(it==cache.end()){auto [b,cc,d]=key;it=cache.emplace(key,c.get(b,cc,d)).first;}return it->second;};
 for(auto& task:tasks){++task.cn;auto& f0=get(task.f0);if(f0.empty())continue;auto& f1=get(task.f1);if(f1.empty())continue;++task.nonempty;task.fp+=uint64_t(f0.size())*f1.size();for(auto x:f0)for(auto y:f1){V s1=sum0(x.b,y.b);if(pc(s1)>task.sol.r.s1)continue;U B=U(x.b)|(U(y.b)<<p),S=U(F^um.x)|(U(s1)<<p),P=U(x.core)|(U(y.core)<<p);task.sol.run(B,S,P);}}fn+=c.fiberNodes;
 if((j+1)%10000==0)cerr<<"progress "<<target<<" "<<j+1<<" fiberNodes "<<fn<<endl;}
 for(auto& task:tasks){auto& sol=task.sol;r=sol.r;cout<<"DONE "<<task.index<<" "<<r.b<<" "<<r.c<<" "<<r.s<<" "<<r.t<<" "<<r.b0<<" "<<r.b1<<" "<<r.c0<<" "<<r.c1<<" "<<r.s0<<" "<<r.s1<<" U "<<task.cn<<" nonempty "<<task.nonempty<<" pairs "<<task.fp<<" B "<<sol.bcases<<" viable "<<sol.viable<<" nodes "<<sol.nodes<<" leaves "<<sol.leaves<<" periodic "<<sol.periodic<<" aperiodic "<<sol.found<<endl;}
 cerr<<"FINAL "<<target<<" "<<begin<<" "<<stop<<" fiberNodes "<<fn<<endl;
}
