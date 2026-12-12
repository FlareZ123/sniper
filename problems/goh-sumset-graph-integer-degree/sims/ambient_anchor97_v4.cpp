// Exact anchored even-complement census for C2 x Fp.
// A normalized B_i anchor generates S0 by exact inclusion/exclusion of sums.
// For each possible S0, search other B fiber jointly with cross-sum cap, then C.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using V=uint64_t;using U=__uint128_t;
#ifndef PRIME
#define PRIME 37
#endif
constexpr int p=PRIME;static_assert(p>2&&p<64);constexpr V F=(V(1)<<p)-1;constexpr U ALL=(U(1)<<(2*p))-1;
int pc(V x){return __builtin_popcountll(x);}int pc2(U x){return pc(V(x))+pc(V(x>>64));}int low(V x){return __builtin_ctzll(x);}int low2(U x){return V(x)?low(V(x)):64+low(V(x>>64));}
V bit(int x){return V(1)<<x;}U bit2(int x){return U(1)<<x;}V rot(V x,int k){return k?((x<<k)|(x>>(p-k)))&F:x;}
V neg0(V x){V z=0;while(x){int a=low(x);x&=x-1;z|=bit((p-a)%p);}return z;}
U shift(U x,int a){int h=a/p,k=a%p;U l=rot(V(x)&F,k),r=rot(V(x>>p),k);return h?(l<<p)|r:l|(r<<p);}
int neg(int a){return (a/p)*p+(p-a%p)%p;}
U negset(U x){U z=0;while(x){int a=low2(x);x&=x-1;z|=bit2(neg(a));}return z;}
U sum2(U x,U y){U z=0;while(y){int a=low2(y);y&=y-1;z|=shift(x,a);}return z;}
V sum0(V x,V y){V z=0;while(y){int a=low(y);y&=y-1;z|=rot(x,a);}return z;}
U part[2]={F,U(F)<<p};
void print128(U x){if(x>=10)print128(x/10);cout<<char('0'+int(x%10));}
struct Row{int b,c,s,t,b0,b1,c0,c1,s0,s1;};
int inv[p];
V affine(V x,int a,int d){V z=0;while(x){int k=low(x);x&=x-1;z|=bit((k+a)*d%p);}return z;}
bool tripleClass=false;
bool canonical(V x){for(V i=x;i;i&=i-1)for(V j=x^bit(low(i));j;j&=j-1){int a=low(i),b=low(j);if((!tripleClass||(x&bit((2*b-a+p)%p)))&&affine(x,p-a,inv[(b-a+p)%p])<x)return false;}return true;}
V core(V P,V U0,int d){if(d<=0)return P;V N[p];for(int x=0;x<p;x++)N[x]=rot(U0,(p-x)%p)&~bit(x);while(true){V kill=0;for(V z=P;z;z&=z-1){int x=low(z);if(pc(N[x]&P)<d)kill|=bit(x);}if(!kill)return P;P^=kill;}}
struct Solver{
 Row r;U B,X,minusB;U add[2*p];uint64_t nodes=0,bcases=0,viable=0,leaves=0,periodic=0,found=0;
 bool caps(U s){return pc2(s&part[0])<=r.s0&&pc2(s&part[1])<=r.s1;}
 bool quota(U pool,int a,int b){return pc2(pool&part[0])>=a&&pc2(pool&part[1])>=b;}
 bool degree(int x,U S,U C,U P,int a,int b){U G=ALL^shift(S,neg(x));int e=int((G>>x)&1);return pc2(G&C)+min(a,pc2(G&P&part[0]))+min(b,pc2(G&P&part[1]))-e>=r.t;}
 bool selected(U S,U C,U P,int a,int b){for(U z=C;z;z&=z-1)if(!degree(low2(z),S,C,P,a,b))return false;return true;}
 U mandatory(U S,U P,int a,int b){int slack0=pc2(P&part[0])-a,slack1=pc2(P&part[1])-b;for(U z=ALL^S;z;z&=z-1){int v=low2(z);U pre=shift(minusB,v)&P;if(pc2(pre&part[0])>slack0||pc2(pre&part[1])>slack1)S|=bit2(v);}return S;}
 bool process(U &S,U &C,U &P,int &a,int &b){while(true){if(!quota(P,a,b)||!caps(S))return false;U oldS=S,oldP=P,oldC=C;if(!a)P&=~part[0];if(!b)P&=~part[1];
 if(pc2(P&part[0])==a&&a){U z=P&part[0];C|=z;P^=z;a=0;while(z){int x=low2(z);z&=z-1;S|=add[x];}}
 if(pc2(P&part[1])==b&&b){U z=P&part[1];C|=z;P^=z;b=0;while(z){int x=low2(z);z&=z-1;S|=add[x];}}
 S=mandatory(S,P,a,b);if(!caps(S)||!selected(S,C,P,a,b))return false;
 U keep=0;for(U z=P;z;z&=z-1){int x=low2(z),h=x/p;U bit=bit2(x),T=S|add[x],Q=P^bit;int aa=a-(h==0),bb=b-(h==1);if(caps(T)&&degree(x,T,C|bit,Q,aa,bb)&&selected(T,C|bit,Q,aa,bb))keep|=bit;}
 P=keep;if(!quota(P,a,b))return false;if(S==oldS&&P==oldP&&C==oldC)return true;
 }}
 void leaf(U S,U C){++leaves;U exact=sum2(B,B|C);if(exact!=S)return;if(pc2(S&part[0])!=r.s0||pc2(S&part[1])!=r.s1)return;int t=2*p;for(U z=C;z;z&=z-1){int x=low2(z);U G=ALL^shift(S,neg(x));t=min(t,pc2(G&C)-int((G>>x)&1));}if(t<r.t)return;
 if(shift(S,p)==S||shift(S,1)==S){++periodic;return;}++found;cout<<"WITNESS ";print128(B);cout<<" ";print128(C);cout<<" ";print128(S);cout<<" degree "<<t<<endl;}
 void dfs(U S,U C,U P,int a,int b){++nodes;if(!process(S,C,P,a,b))return;if(!a&&!b){leaf(S,C);return;}int h=!a?1:!b?0:pc2(P&part[0])-a<=pc2(P&part[1])-b?0:1;U choose=P&part[h];int x=-1,best=-1;for(U z=choose;z;z&=z-1){int v=low2(z);int score=100*pc2(add[v]&~S)+pc2(shift(S,neg(v))&P);if(score>best)x=v,best=score;}assert(x>=0);U bit=bit2(x);dfs(S|add[x],C|bit,P^bit,a-(h==0),b-(h==1));dfs(S,C,P^bit,a,b);}
 void run(U BB,U XX,U PP){++bcases;B=BB;X=XX;minusB=negset(B);U P=PP;for(U z=P;z;z&=z-1){int x=low2(z);add[x]=shift(B,x);if(!caps(X|add[x]))P^=bit2(x);}if(!quota(P,r.c0,r.c1))return;++viable;dfs(X,0,P,r.c0,r.c1);}
};
struct Task{int index,anchor,bb,cc,dd;Solver sol;uint64_t anchors=0,otherNodes=0,fullB=0;};
struct Profile{int b,c,s,d;vector<Task*> tasks;vector<Profile*> covers;uint64_t Bmasks=0,SNodes=0,SLeaves=0;};
map<array<int,4>,Profile> profiles;
V anchorB,add0[p],pre0[p],X;
// Other B search with the fixed even complement and cross-sum cap.
struct Join{
 Task& t; V S0,U0,Panchor,N[p],bad[p],bcross[p],noloop;
 int b,c,d,s1;int anc;
 Join(Task&tt,V s,V P):t(tt),S0(s),U0(F^s),Panchor(P){b=t.bb;c=t.cc;d=t.dd;s1=t.sol.r.s1;anc=t.anchor;noloop=F;
  V H=0;for(int v=0;v<p;v++)if(pc(U0&rot(U0,v))>pc(U0)-d)H|=bit(v);
  for(int x=0;x<p;x++){N[x]=rot(U0,(p-x)%p);if(N[x]&bit(x))noloop^=bit(x);bad[x]=N[x]|rot(H,x)|bit(x);bcross[x]=add0[x];}}
 V trimcore(V P){if(d<=0)return P;while(true){V kill=0;for(V z=P;z;z&=z-1){int x=low(z);if(pc(N[x]&P&~bit(x))<d)kill|=bit(x);}if(!kill)return P;P^=kill;}}
 // M=U0-B_partial. All b selected vertices will be outside M. Hence
 // |M| <= p-b-c is necessary, independently of core pruning.
 void rec(V B,V M,V P,V Q,V cross,int need){++t.otherNodes;if(pc(Q)<need||pc(P)<c||pc(M)>p-b-c||pc(cross)>s1)return;
   P=trimcore(P);if(pc(P)<c)return;
   if(!need){++t.fullB;U BB=anc?U(B)|(U(anchorB)<<p):U(anchorB)|(U(B)<<p);U PP=anc?U(P)|(U(Panchor)<<p):U(Panchor)|(U(P)<<p);t.sol.run(BB,U(S0)|(U(cross)<<p),PP);return;}
   V keep=0;for(V z=Q;z;z&=z-1){int x=low(z);if(pc(M|N[x])<=p-b-c&&pc(P&~bad[x])>=c&&pc(cross|bcross[x])<=s1)keep|=bit(x);}Q=keep;if(pc(Q)<need)return;
   // Pairwise compatibility clique bound via greedy coloring. Each color
   // class is independent in the allowed-pair graph; fewer colors than
   // remaining choices implies no compatible B completion.
   if(need>=3){V R=Q;int colors=0;while(R&&colors<need){++colors;V Qc=R;while(Qc){int x=low(Qc);V bitx=bit(x);R^=bitx;Qc^=bitx;V adj=0;for(V z=Qc;z;z&=z-1){int y=low(z);if(!(N[x]&bit(y))&&pc(M|N[x]|N[y])<=p-b-c&&pc(cross|bcross[x]|bcross[y])<=s1)adj|=bit(y);}Qc&=~adj;}}if(!R&&colors<need)return;}
   while(Q){int x=low(Q);V bitx=bit(x);Q^=bitx;rec(B|bitx,M|N[x],P&~bad[x],Q&~N[x],cross|bcross[x],need-1);if(pc(Q)<need)break;}}
 void run(){rec(0,0,F,noloop,0,b);}
};
// Enumerate S0 containing anchor B+B, with all possible C_i contained in P.
void Srec(Profile&pr,V S,V U0,V P){++pr.SNodes;int c=pr.c,s=pr.s,d=pr.d,u=p-s;
 while(true){if(pc(S)>s||pc(U0)>u||pc(P)<c||(S&U0))return;V os=S,ou=U0,op=P;
   if(pc(S)==s)U0=F^S;if(pc(U0)==u)S=F^U0;
   V Q=0;for(V z=P;z;z&=z-1){int x=low(z);if(!(add0[x]&U0)&&pc(S|add0[x])<=s)Q|=bit(x);}P=Q;if(pc(P)<c)return;
   if(d>0&&(pc(S)>=s-d+1||pc(U0)>=u-d+1)){V H=0;for(int v=1;v<p;v++)if(pc(S&rot(S,v))>s-d||pc(U0&rot(U0,v))>u-d)H|=bit(v);if(H)P&=~sum0(anchorB,H);if(pc(P)<c)return;}
   P=core(P,F^S,d);if(pc(P)<c)return;
   int slack=pc(P)-c;V undec=F&~(S|U0);for(V z=undec;z;z&=z-1){int v=low(z);if(pc(pre0[v]&P)>slack)S|=bit(v);}
   if(S==os&&U0==ou&&P==op)break;
 }
 if(pc(S)>s||pc(U0)>u||(S&U0))return;
 if(pc(S)==s){assert(U0==(F^S));++pr.SLeaves; // fixed S0: apply mixed boundary and internal core
   V H=0;for(int v=0;v<p;v++)if(pc(U0&rot(U0,v))>u-d)H|=bit(v);P&=~sum0(anchorB,H);P=core(P,U0,d);if(pc(P)<c)return;
   for(auto pp:pr.covers){int cc=pp->c,dd=pp->d;if(pc(P)<cc)continue;V PP=P;if(dd>pr.d){V HH=0;for(int v=0;v<p;v++)if(pc(U0&rot(U0,v))>u-dd)HH|=bit(v);PP&=~sum0(anchorB,HH);PP=core(PP,U0,dd);}if(pc(PP)<cc)continue;
   for(auto t:pp->tasks){++t->anchors;Join(*t,S,PP).run();}}return;}
 V undec=F&~(S|U0);assert(undec);int best=-1,x=-1;for(V z=undec;z;z&=z-1){int v=low(z);int score=pc(pre0[v]&P);if(score>best)best=score,x=v;}assert(x>=0);V bx=bit(x);
 Srec(pr,S|bx,U0,P);Srec(pr,S,U0|bx,P&~pre0[x]);
}
int targetB,beginFirst,endFirst,maxS;vector<Profile*> work;uint64_t allMasks=0,canonMasks=0;
void checkB(V z){++allMasks;X=sum0(z,z);if(pc(X)>maxS||!canonical(z))return;++canonMasks;anchorB=z;V minus=neg0(z);for(int x=0;x<p;x++){add0[x]=rot(z,x);pre0[x]=rot(minus,x);}
 for(auto pr:work){if(pc(X)>pr->s)continue;++pr->Bmasks;Srec(*pr,X,0,F^z);}}
V apForbidden(V z){V q=0;for(V a=z;a;a&=a-1)for(V b=a&(a-1);b;b&=b-1){int x=low(a),y=low(b);q|=bit((2*x-y+p)%p)|bit((2*y-x+p)%p)|bit(((x+y)*((p+1)/2))%p);}return q;}
void gen(int i,int n,V z,V BB){if(pc(BB)>maxS)return;if(!n){checkB(z);return;}V forbidden=tripleClass?0:apForbidden(z);for(int x=i;x<=p-n;x++)if(!(forbidden&bit(x)))gen(x+1,n-1,z|bit(x),BB|rot(z,x)|bit((2*x)%p));}
int main(int argc,char**argv){for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;assert(argc>=2);targetB=atoi(argv[1]);beginFirst=argc>2?atoi(argv[2]):2;endFirst=argc>3?atoi(argv[3]):p;
 vector<Task> tasks;Row r;int index=0;while(cin>>r.b>>r.c>>r.s>>r.t>>r.b0>>r.b1>>r.c0>>r.c1>>r.s0>>r.s1){int b[2]={r.b0,r.b1},c[2]={r.c0,r.c1};int a=(2*b[0]+c[0]>2*b[1]+c[1]||(2*b[0]+c[0]==2*b[1]+c[1]&&b[0]>=b[1]))?0:1;if(b[a]==targetB){Task t{};t.index=index;t.anchor=a;t.bb=b[1-a];t.cc=c[1-a];t.dd=max(0,r.t-min(c[a],p-r.s1));t.sol.r=r;tasks.push_back(t);}++index;}
 for(auto&t:tasks){r=t.sol.r;int a=t.anchor,b[2]={r.b0,r.b1},c[2]={r.c0,r.c1};int d=max(0,r.t-min(c[1-a],p-r.s1));array<int,4>key={b[a],c[a],r.s0,d};auto&pr=profiles[key];pr.b=b[a];pr.c=c[a];pr.s=r.s0;pr.d=d;pr.tasks.push_back(&t);}for(auto&kv:profiles){auto &q=kv.second;bool dominated=false;for(auto&kk:profiles){auto&r=kk.second;if(&r!=&q&&r.s==q.s&&r.c<=q.c&&r.d<=q.d){dominated=true;break;}}if(!dominated){work.push_back(&q);maxS=max(maxS,q.s);}}
 for(auto&kv:profiles){auto&q=kv.second;Profile* best=nullptr;for(auto pr:work)if(pr->s==q.s&&pr->c<=q.c&&pr->d<=q.d){if(!best||pr->c+pr->d>best->c+best->d)best=pr;}assert(best);best->covers.push_back(&q);}
 cerr<<"B "<<targetB<<" tasks "<<tasks.size()<<" profiles "<<work.size()<<" first "<<beginFirst<<" "<<endFirst<<endl;if(work.empty())return 0;
 if(targetB>=3){tripleClass=true;V z=7;gen(3,targetB-3,z,sum0(z,z));cerr<<"AP3 DONE masks "<<allMasks<<" canonical "<<canonMasks<<endl;tripleClass=false;gen(2,targetB-2,3,sum0(3,3));cerr<<"APFREE DONE masks "<<allMasks<<" canonical "<<canonMasks<<endl;}
 else if(targetB==2){if(beginFirst<=2&&endFirst>2)checkB(3);}
 uint64_t sn=0,sl=0,on=0,fb=0;for(auto&kv:profiles){auto&pr=kv.second;sn+=pr.SNodes;sl+=pr.SLeaves;}for(auto&t:tasks){auto&s=t.sol;r=s.r;on+=t.otherNodes;fb+=t.fullB;cout<<"DONE "<<t.index<<" "<<r.b<<" "<<r.c<<" "<<r.s<<" "<<r.t<<" "<<r.b0<<" "<<r.b1<<" "<<r.c0<<" "<<r.c1<<" "<<r.s0<<" "<<r.s1<<" anchor "<<t.anchor<<" S0 "<<t.anchors<<" otherNodes "<<t.otherNodes<<" B "<<t.fullB<<" viable "<<s.viable<<" nodes "<<s.nodes<<" leaves "<<s.leaves<<" periodic "<<s.periodic<<" aperiodic "<<s.found<<endl;}
 cerr<<"FINAL masks "<<allMasks<<" canonical "<<canonMasks<<" Snodes "<<sn<<" Sleaves "<<sl<<" otherNodes "<<on<<" fullB "<<fb<<endl;
}
