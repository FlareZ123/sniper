#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;using V=uint32_t;
int weight=1;constexpr int p=23;constexpr V F=(1u<<p)-1;constexpr U ALL=(1ull<<(2*p))-1;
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
vector<Mask> sets[24],canon[24];int inv[p];
V affine(V x,int a,int d){V z=0;while(x){int k=low(x);x&=x-1;z|=1u<<((k+a)*d%p);}return z;}
void gen(int k){if(!sets[k].empty())return;if(k==0){sets[k].push_back({0,0});canon[k]=sets[k];return;}
 V lim=1u<<p;for(V x=(1u<<k)-1;x<lim;){V dd=sum0(x,x);sets[k].push_back({x,dd});
 bool is=false;if(k==1)is=x==1;else if((x&3)==3){is=true;for(V i=x;i&&is;i&=i-1)for(V j=x&~(1u<<low(i));j;j&=j-1){int a=low(i),b=low(j);if(affine(x,p-a,inv[(b-a+p)%p])<x){is=false;break;}}}if(is)canon[k].push_back({x,dd});
 V lo=x&-x,y=x+lo;if(y>=lim)break;x=y|(((x^y)>>2)/lo);
 }}
struct Solver{
 Row r;U B,X,minusB;U add[46];uint64_t nodes=0,bcases=0,viable=0,leaves=0,periodic=0,found=0;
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
 void leaf(U S,U C){++leaves;U exact=X|sum(B,C);assert(exact==S);if(pc(S&part[0])!=r.s0||pc(S&part[1])!=r.s1)return;int t=46;for(U z=C;z;z&=z-1){int x=low(z);U G=ALL^shift(S,neg(x));t=min(t,weight*pc(G&C)-int((G>>x)&1));}if(t<r.t)return;
 if(shift(S,p)==S||shift(S,1)==S){++periodic;return;}++found;cout<<"WITNESS "<<B<<" "<<C<<" "<<S<<" degree "<<t<<endl;}
 void dfs(U S,U C,U P,int a,int b){++nodes;if(!process(S,C,P,a,b))return;if(!a&&!b){leaf(S,C);return;}int h=!a?1:!b?0:pc(P&part[0])-a<=pc(P&part[1])-b?0:1;U choose=P&part[h];int x=-1,best=-1;for(U z=choose;z;z&=z-1){int v=low(z);int score=100*pc(add[v]&~S)+pc(shift(S,neg(v))&P);if(score>best)x=v,best=score;}assert(x>=0);U bit=1ull<<x;dfs(S|add[x],C|bit,P^bit,a-(h==0),b-(h==1));dfs(S,C,P^bit,a,b);}
 void run(U BB,U XX){++bcases;B=BB;X=XX;minusB=negset(B);U P=ALL^B;for(U z=P;z;z&=z-1){int x=low(z);add[x]=shift(B,x);if(!caps(X|add[x]))P^=1ull<<x;}if(!quota(P,r.c0,r.c1))return;++viable;dfs(X,0,P,r.c0,r.c1);}
};
int main(int argc,char**argv){for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;if(argc>3)weight=atoi(argv[3]);int begin=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):100000;vector<Row> rows;Row r;while(cin>>r.b>>r.c>>r.s>>r.t>>r.b0>>r.b1>>r.c0>>r.c1>>r.s0>>r.s1)rows.push_back(r);for(int i=begin;i<min(end,int(rows.size()));i++){r=rows[i];gen(r.b0);gen(r.b1);Solver sol;sol.r=r;int h=r.b0>=r.b1?0:1;int k=h?r.b1:r.b0,l=h?r.b0:r.b1;
 vector<Mask> choices;for(auto y:sets[l])if(pc(y.dd)<=r.s0)choices.push_back(y);
 for(auto x:canon[k]){if(pc(x.dd)>r.s0)continue;for(auto y:choices){V D=x.dd|y.dd;if(pc(D)>r.s0)continue;V E=sum0(x.x,y.x);if(pc(E)>r.s1)continue;U B=h?U(y.x)|(U(x.x)<<p):U(x.x)|(U(y.x)<<p);sol.run(B,U(D)|(U(E)<<p));}}
 cout<<"DONE "<<i<<" "<<r.b<<" "<<r.c<<" "<<r.s<<" "<<r.t<<" "<<r.b0<<" "<<r.b1<<" "<<r.c0<<" "<<r.c1<<" "<<r.s0<<" "<<r.s1<<" B "<<sol.bcases<<" viable "<<sol.viable<<" nodes "<<sol.nodes<<" leaves "<<sol.leaves<<" periodic "<<sol.periodic<<" aperiodic "<<sol.found<<endl;
 }}
