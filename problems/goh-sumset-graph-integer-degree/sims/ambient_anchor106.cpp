// Agent106: exact anchored even-complement census, derived from ambient_anchor97_v4.cpp.
// Affine prefix normalization, partial-anchor joint capacity, sharded enumeration,
// and cross-parity degree/mandatory-sum propagation.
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
 int b,c,d,s1,anc,ca,tgt,da,dao,doa;
 Join(Task&tt,V s,V P):t(tt),S0(s),U0(F^s),Panchor(P){
  b=t.bb;c=t.cc;d=t.dd;s1=t.sol.r.s1;anc=t.anchor;ca=anc?t.sol.r.c1:t.sol.r.c0;tgt=t.sol.r.t;
  da=max(0,tgt-min(c,p-s1));dao=max(0,tgt-min(ca-1,pc(U0)));doa=max(0,tgt-min(c-1,pc(U0)));
  noloop=F;V H=0;for(int v=0;v<p;v++)if(pc(U0&rot(U0,v))>pc(U0)-d)H|=bit(v);
  for(int x=0;x<p;x++){
   N[x]=rot(U0,(p-x)%p);if(N[x]&bit(x))noloop^=bit(x);
   bad[x]=N[x]|rot(H,x)|bit(x);bcross[x]=add0[x];
  }
 }
 // Exact necessary propagation for both C fibres while other B is partial.
 bool tighten(V B,V &Pa,V &Po,V &cross){
  V minusB=neg0(B),minusA=neg0(anchorB);
  while(true){
   if(pc(Pa)<ca||pc(Po)<c||pc(cross)>s1)return false;
   V oldA=Pa,oldO=Po,oldS=cross,keep=0;
   for(V z=Pa;z;z&=z-1){int x=low(z);if(pc(cross|rot(B,x))<=s1)keep|=bit(x);}Pa=keep;keep=0;
   for(V z=Po;z;z&=z-1){int x=low(z);if(pc(cross|bcross[x])<=s1)keep|=bit(x);}Po=keep;
   if(pc(Pa)<ca||pc(Po)<c)return false;
   int sa=pc(Pa)-ca,so=pc(Po)-c;
   for(V z=F^cross;z;z&=z-1){int v=low(z);if(pc(rot(minusB,v)&Pa)>sa||pc(rot(minusA,v)&Po)>so)cross|=bit(v);}
   if(pc(cross)>s1)return false;
   // Mixed B--C shifts, including parity-changing shifts, give upper
   // bounds for overlaps of the two forbidden-sum fibres.
   V haa=0,hoo=0,hao=0,hoa=0;
   for(int v=0;v<p;v++){
    int same=pc(cross&rot(cross,v));
    if(same>s1-dao)haa|=bit(v);
    if(same>s1-doa)hoo|=bit(v);
    int i01=pc(S0&rot(cross,v)),i10=pc(cross&rot(S0,v));
    if(i01>s1-da||i10>pc(S0)-dao)hao|=bit(v);
    if(i01>s1-d||i10>pc(S0)-doa)hoa|=bit(v);
   }
   Pa&=~(sum0(anchorB,haa)|sum0(B,hao));
   Po&=~(sum0(B,hoo)|sum0(anchorB,hoa));
   if(pc(Pa)<ca||pc(Po)<c)return false;
   // Vertexwise ordinary degree in the two quota-constrained pools.
   V U1=F^cross,ka=0,ko=0;
   for(V z=Pa;z;z&=z-1){int x=low(z);if(min(ca-1,pc(N[x]&Pa&~bit(x)))+min(c,pc(rot(U1,(p-x)%p)&Po))>=tgt)ka|=bit(x);}
   for(V z=Po;z;z&=z-1){int x=low(z);if(min(c-1,pc(N[x]&Po&~bit(x)))+min(ca,pc(rot(U1,(p-x)%p)&Pa))>=tgt)ko|=bit(x);}
   Pa=ka;Po=ko;
   if(pc(Pa)<ca||pc(Po)<c)return false;
   if(Pa==oldA&&Po==oldO&&cross==oldS)return true;
  }
 }
 void rec(V B,V M,V Pa,V Po,V Q,V cross,int need){
  ++t.otherNodes;
  if(pc(Q)<need||pc(Po)<c||pc(M)>p-b-c||pc(cross)>s1)return;
  if(!tighten(B,Pa,Po,cross))return;
  if(!need){
   ++t.fullB;U BB=anc?U(B)|(U(anchorB)<<p):U(anchorB)|(U(B)<<p);
   U PP=anc?U(Po)|(U(Pa)<<p):U(Pa)|(U(Po)<<p);
   t.sol.run(BB,U(S0)|(U(cross)<<p),PP);return;
  }
  V keep=0;
  for(V z=Q;z;z&=z-1){
   int x=low(z);if(pc(M|N[x])<=p-b-c&&pc(Po&~bad[x])>=c&&pc(cross|bcross[x])<=s1)keep|=bit(x);
  }
  Q=keep;if(pc(Q)<need)return;
  if(need>=3){
   V R=Q;int colors=0;
   while(R&&colors<need){
    ++colors;V Qc=R;
    while(Qc){
     int x=low(Qc);V bitx=bit(x);R^=bitx;Qc^=bitx;V adj=0;
     for(V z=Qc;z;z&=z-1){
      int y=low(z);if(!(N[x]&bit(y))&&pc(M|N[x]|N[y])<=p-b-c&&pc(cross|bcross[x]|bcross[y])<=s1)adj|=bit(y);
     }
     Qc&=~adj;
    }
   }
   if(!R&&colors<need)return;
  }
  while(Q){
   int x=low(Q);V bitx=bit(x);Q^=bitx;
   rec(B|bitx,M|N[x],Pa,Po&~bad[x],Q&~N[x],cross|bcross[x],need-1);
   if(pc(Q)<need)break;
  }
 }
 void run(){rec(0,0,Panchor,F,noloop,0,b);}
};
// Enumerate S0 containing anchor B+B, with all possible C_i contained in P.
void Srec(Profile&pr,V S,V U0,V P){++pr.SNodes;int c=pr.c,s=pr.s,d=pr.d,u=p-s;
 while(true){if(pc(S)>s||pc(U0)>u||pc(P)<c||(S&U0))return;V os=S,ou=U0,op=P;
   if(pc(S)==s)U0=F^S;if(pc(U0)==u)S=F^U0;
   V Q=0;for(V z=P;z;z&=z-1){int x=low(z);if(!(add0[x]&U0)&&pc(S|add0[x])<=s)Q|=bit(x);}P=Q;if(pc(P)<c)return;
   if(d>0&&(pc(S)>=s-d+1||pc(U0)>=u-d+1)){V H=0;for(int v=1;v<p;v++)if(pc(S&rot(S,v))>s-d||pc(U0&rot(U0,v))>u-d)H|=bit(v);if(H)P&=~sum0(anchorB,H);if(pc(P)<c)return;}
   P=core(P,F^S,d);if(pc(P)<c)return;
   int slack=pc(P)-c;V undec=F&~(S|U0);
   int h=s-pc(S),hist[64]={},cap[64]={},need=c,lo=0,hi=0,slots=h;
   if(h<0)return;
   for(V z=P;z;z&=z-1)hist[pc(add0[low(z)]&~S)]++;
   for(int k=0;k<=h&&need;k++){int a=min(need,hist[k]);lo+=a*k;need-=a;}
   for(V z=undec;z;z&=z-1){int v=low(z),ct=pc(pre0[v]&P);cap[ct]++;if(ct>slack)S|=bit(v);}
   for(int k=pr.b;k>=0&&slots;k--){int a=min(slots,cap[k]);hi+=a*k;slots-=a;}
   if(need||lo>hi)return;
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
int targetB,maxS,shard=0,shards=1;vector<Profile*> work;uint64_t allMasks=0,canonMasks=0,prefixRejected=0,poolRejected=0;
// Lexicographic preference for membership at the first differing residue.
bool canonicalPrefix(V x,int next){
 V pre=bit(next)-1;
 for(V i=x;i;i&=i-1)for(V j=x^bit(low(i));j;j&=j-1){
  int a=low(i),b=low(j);
  if(tripleClass&&!(x&bit((2*b-a+p)%p)))continue;
  V y=affine(x,p-a,inv[(b-a+p)%p])&pre,diff=x^y;
  if(diff&&(y&bit(low(diff))))return false;
 }
 return true;
}
bool partial106(V B,V S,V Q,int n){
 int k=pc(B),ss=pc(S),cnt[p],dbl[p],hist[64]={};
 for(int x=0;x<p;x++){
  V m=rot(B,x)&~S;cnt[x]=pc(m);dbl[x]=pc(m|(bit(2*x%p)&~S));
  if(!(B&bit(x)))hist[cnt[x]]++;
 }
 bool computed=false;int rs[p];V minus=neg0(B);
 for(auto pr:work){
  int h=pr->s-ss;if(h<0)continue;int remain=targetB+pr->c-k;
  int budget=h*k,need=remain;
  for(int j=0;j<=h&&need;j++){int t=min(need,hist[j]);budget-=t*j;need-=t;}
  if(need||budget<0)continue;
  V E=0,CA=0;
  for(int x=0;x<p;x++)if(!(B&bit(x))&&cnt[x]<=h){
   CA|=bit(x);if((Q&bit(x))&&dbl[x]<=h)E|=bit(x);
  }
  if(pc(E)<n)continue;
  if(pr->d>0&&ss>pr->s-pr->d){
   if(!computed){for(int v=1;v<p;v++)rs[v]=pc(S&rot(S,v));computed=true;}
   V H=0;for(int v=1;v<p;v++)if(rs[v]>pr->s-pr->d)H|=bit(v);
   CA&=~sum0(B,H);
  }
  if(pc(CA)<pr->c||pc(CA|E)<remain)continue;
  V pool=CA|E;int slack=pc(pool)-remain,cslack=pc(CA)-pr->c,bslack=pc(E)-n;
  int minmass=0,hst[64]={},cap[64]={},upper=0,slots=h;need=remain;
  for(V a=pool;a;a&=a-1)hst[cnt[low(a)]]++;
  for(int j=0;j<=h&&need;j++){int t=min(need,hst[j]);minmass+=t*j;need-=t;}
  if(need)continue;
  for(V z=F^S;z;z&=z-1){
   int v=low(z);V pre=rot(minus,v);
   int ct=pc(pre&pool),cb=pc(pre&E),cc=pc(pre&CA);
   if(ct>slack||cb>bslack||cc>cslack){upper+=ct;slots--;}else cap[ct]++;
  }
  if(slots<0)continue;
  for(int j=k;j>=0&&slots;j--){int t=min(slots,cap[j]);upper+=t*j;slots-=t;}
  if(minmass<=upper)return true;
 }
 return false;
}
uint64_t hash106(uint64_t x){
 x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);
}
void checkB(V z){++allMasks;X=sum0(z,z);if(pc(X)>maxS)return;++canonMasks;anchorB=z;V minus=neg0(z);for(int x=0;x<p;x++){add0[x]=rot(z,x);pre0[x]=rot(minus,x);}
 for(auto pr:work){if(pc(X)>pr->s)continue;++pr->Bmasks;Srec(*pr,X,0,F^z);}}
V apForbidden(V z){V q=0;for(V a=z;a;a&=a-1)for(V b=a&(a-1);b;b&=b-1){int x=low(a),y=low(b);q|=bit((2*x-y+p)%p)|bit((2*y-x+p)%p)|bit(((x+y)*((p+1)/2))%p);}return q;}
void gen(int i,int n,V z,V BB){
 if(pc(BB)>maxS)return;
 int k=pc(z);V Q=F&~(bit(i)-1);if(!tripleClass)Q&=~apForbidden(z);
 if(pc(Q)<n)return;
 if(!canonicalPrefix(z,n?i:p)){++prefixRejected;return;}
 if(k==7&&hash106(z)%shards!=uint64_t(shard))return;
 if(k>=7&&!partial106(z,BB,Q,n)){++poolRejected;return;}
 if(!n){checkB(z);return;}
 for(V q=Q;q;q&=q-1){if(pc(q)<n)break;int x=low(q);gen(x+1,n-1,z|bit(x),BB|rot(z,x)|bit(2*x%p));}
}
int main(int argc,char**argv){for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;assert(argc>=2);targetB=atoi(argv[1]);shard=argc>2?atoi(argv[2]):0;shards=argc>3?atoi(argv[3]):1;assert(targetB>=7&&shards>0&&0<=shard&&shard<shards);
 vector<Task> tasks;Row r;int index=0;while(cin>>r.b>>r.c>>r.s>>r.t>>r.b0>>r.b1>>r.c0>>r.c1>>r.s0>>r.s1){int b[2]={r.b0,r.b1},c[2]={r.c0,r.c1};int a=(2*b[0]+c[0]>2*b[1]+c[1]||(2*b[0]+c[0]==2*b[1]+c[1]&&b[0]>=b[1]))?0:1;if(b[a]==targetB){Task t{};t.index=index;t.anchor=a;t.bb=b[1-a];t.cc=c[1-a];t.dd=max(0,r.t-min(c[a],p-r.s1));t.sol.r=r;tasks.push_back(t);}++index;}
 for(auto&t:tasks){r=t.sol.r;int a=t.anchor,b[2]={r.b0,r.b1},c[2]={r.c0,r.c1};int d=max(0,r.t-min(c[1-a],p-r.s1));array<int,4>key={b[a],c[a],r.s0,d};auto&pr=profiles[key];pr.b=b[a];pr.c=c[a];pr.s=r.s0;pr.d=d;pr.tasks.push_back(&t);}for(auto&kv:profiles){auto &q=kv.second;bool dominated=false;for(auto&kk:profiles){auto&r=kk.second;if(&r!=&q&&r.s==q.s&&r.c<=q.c&&r.d<=q.d){dominated=true;break;}}if(!dominated){work.push_back(&q);maxS=max(maxS,q.s);}}
 for(auto&kv:profiles){auto&q=kv.second;Profile* best=nullptr;for(auto pr:work)if(pr->s==q.s&&pr->c<=q.c&&pr->d<=q.d){if(!best||pr->c+pr->d>best->c+best->d)best=pr;}assert(best);best->covers.push_back(&q);}
 cerr<<"B "<<targetB<<" tasks "<<tasks.size()<<" profiles "<<work.size()<<" shard "<<shard<<"/"<<shards<<endl;if(work.empty())return 0;
 if(targetB>=3){tripleClass=true;V z=7;gen(3,targetB-3,z,sum0(z,z));cerr<<"AP3 DONE masks "<<allMasks<<" canonical "<<canonMasks<<endl;tripleClass=false;gen(2,targetB-2,3,sum0(3,3));cerr<<"APFREE DONE masks "<<allMasks<<" canonical "<<canonMasks<<endl;}
 
 uint64_t sn=0,sl=0,on=0,fb=0;for(auto&kv:profiles){auto&pr=kv.second;sn+=pr.SNodes;sl+=pr.SLeaves;}for(auto&t:tasks){auto&s=t.sol;r=s.r;on+=t.otherNodes;fb+=t.fullB;cout<<"DONE "<<t.index<<" "<<r.b<<" "<<r.c<<" "<<r.s<<" "<<r.t<<" "<<r.b0<<" "<<r.b1<<" "<<r.c0<<" "<<r.c1<<" "<<r.s0<<" "<<r.s1<<" anchor "<<t.anchor<<" S0 "<<t.anchors<<" otherNodes "<<t.otherNodes<<" B "<<t.fullB<<" viable "<<s.viable<<" nodes "<<s.nodes<<" leaves "<<s.leaves<<" periodic "<<s.periodic<<" aperiodic "<<s.found<<endl;}
 cerr<<"FINAL masks "<<allMasks<<" canonical "<<canonMasks<<" prefixRejected "<<prefixRejected<<" poolRejected "<<poolRejected<<" Snodes "<<sn<<" Sleaves "<<sl<<" otherNodes "<<on<<" fullB "<<fb<<endl;
}
