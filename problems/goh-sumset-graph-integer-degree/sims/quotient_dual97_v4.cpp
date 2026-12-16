// Exact weighted quotient search with B- or C-first anchor chosen by sizes.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using U=uint64_t;
int p,target,inv[64],maxS,minT,maxDiff;U F;
int pc(U x){return __builtin_popcountll(x);}int low(U x){return __builtin_ctzll(x);}U bit(int x){return U(1)<<x;}
U rot(U x,int d){return d?((x<<d)|(x>>(p-d)))&F:x;}
U sum(U x,U y){U z=0;while(y){int a=low(y);y&=y-1;z|=rot(x,a);}return z;}
U neg(U x){U z=0;while(x){int a=low(x);x&=x-1;z|=bit((p-a)%p);}return z;}
U affine(U A,int a,int d){U z=0;while(A){int x=low(A);A&=A-1;z|=bit((x-a+p)*d%p);}return z;}
bool tripleClass=false;
bool canonical(U A){for(U x=A;x;x&=x-1){int a=low(x);for(U y=A^bit(a);y;y&=y-1)if((!tripleClass||(A&bit((2*low(y)-a+p)%p)))&&affine(A,a,inv[(low(y)-a+p)%p])<A)return false;}return true;}
struct Row{int b,c,s,T;char type;int a=0,lim=0;uint64_t pre=0,can=0,nodes=0,witness=0;};vector<Row>rows;
uint64_t masks=0,canonicalMasks=0,genNodes=0;
U B,C,X,addC[64],minusB,Cx[64],singleton[64];int xs[64];
int degree(U C,U S){int d=2*pc(C);for(U z=C;z;z&=z-1){int x=low(z);U G=F^rot(S,(p-x)%p);d=min(d,2*pc(G&C)-int(bool(G&bit(x))));}return d;}
void witness(Row&r,U B,U C,U S){assert(pc(B)==r.b&&pc(C)==r.c&&!(B&C)&&pc(S)==r.s&&S==sum(B,B|C));int d=degree(C,S);assert(d>=r.T);++r.witness;cout<<"WIT "<<r.b<<" "<<r.c<<" "<<r.s<<" "<<r.T<<" "<<B<<" "<<C<<" "<<S<<" "<<d<<"\n";}
// C anchor: exact degree of all fixed C vertices with a partial forbidden S.
bool cvalid(U S,int T){for(int i=0;i<target;i++){int x=xs[i];if(2*(target-pc(S&Cx[x]))-int(!(S&bit(2*x%p)))<T)return false;}return true;}
int cdegree(U S){int d=2*target;for(int i=0;i<target;i++){int x=xs[i];d=min(d,2*(target-pc(S&Cx[x]))-int(!(S&bit(2*x%p))));if(d<minT)return d;}return d;}
U cadd(U B,U S,int x){return S|singleton[x]|rot(B,x);}
void cdfs(Row&r,U B,U S,U P,int need){++r.nodes;if(pc(P)<need||pc(S)>r.s||!cvalid(S,r.T))return;
 if(!need){if(pc(S)==r.s)witness(r,B,C,S);return;}
 U Q=0;for(U z=P;z;z&=z-1){int x=low(z);U T=cadd(B,S,x);if(pc(T)<=r.s&&cvalid(T,r.T))Q|=bit(x);}P=Q;if(pc(P)<need)return;
 while(P){int x=low(P);P^=bit(x);cdfs(r,B|bit(x),cadd(B,S,x),P,need-1);if(pc(P)<need)break;}}
void checkC(U z,U diff){C=z;++masks;int mincorr=p;for(U v=diff^1;v;v&=v-1)mincorr=min(mincorr,pc(C&rot(C,low(v))));bool compatible=false;for(auto&r:rows)if(pc(diff)<=r.lim&&mincorr>=r.a)compatible=true;if(!compatible)return;int j=0;for(U A=C;A;A&=A-1)xs[j++]=low(A);
 for(int x=0;x<p;x++){Cx[x]=rot(C,x);singleton[x]=Cx[x]|bit(2*x%p);}
 U pools[128]{};for(U Q=F^C;Q;Q&=Q-1){int x=low(Q),D=cdegree(singleton[x]);for(int t=minT;t<=D;t++)pools[t]|=bit(x);}
 bool any=false;for(auto&r:rows)if(pc(diff)<=r.lim&&mincorr>=r.a&&pc(pools[r.T])>=r.b){++r.pre;any=true;}if(!any||!canonical(C))return;++canonicalMasks;
 for(auto&r:rows)if(pc(diff)<=r.lim&&mincorr>=r.a&&pc(pools[r.T])>=r.b){++r.can;cdfs(r,0,0,pools[r.T],r.b);}}
// B anchor: selected C addC at most the remaining quota of potential good partners.
bool bdegree(int x,U S,U C,U P,int need,int T){U G=F^rot(S,(p-x)%p);return 2*(pc(G&C)+min(need,pc(G&P)))-int(bool(G&bit(x)))>=T;}
bool selected(U S,U C,U P,int need,int T){for(U z=C;z;z&=z-1)if(!bdegree(low(z),S,C,P,need,T))return false;return true;}
bool process(Row&r,U&S,U&C,U&P,int&need){while(true){if(pc(P)<need||pc(S)>r.s)return false;U os=S,oc=C,op=P;
 if(!need)P=0;
 if(need&&pc(P)==need){C|=P;for(U z=P;z;z&=z-1)S|=addC[low(z)];P=0;need=0;}
 int slack=pc(P)-need;for(U z=F^S;z;z&=z-1){int v=low(z);if(pc(rot(minusB,v)&P)>slack)S|=bit(v);}
 if(pc(S)>r.s||!selected(S,C,P,need,r.T))return false;
 U Q=0;for(U z=P;z;z&=z-1){int x=low(z);U T=S|addC[x],CC=C|bit(x),PP=P^bit(x);if(pc(T)<=r.s&&bdegree(x,T,CC,PP,need-1,r.T)&&selected(T,CC,PP,need-1,r.T))Q|=bit(x);}P=Q;if(pc(P)<need)return false;
 if(S==os&&C==oc&&P==op)return true;}}
void bdfs(Row&r,U S,U C,U P,int need){++r.nodes;if(!process(r,S,C,P,need))return;if(!need){if(pc(S)==r.s)witness(r,B,C,S);return;}
 int best=-1,x=-1;for(U z=P;z;z&=z-1){int v=low(z);int score=100*pc(addC[v]&~S)+pc(rot(S,(p-v)%p)&P);if(score>best)best=score,x=v;}assert(x>=0);U bx=bit(x);bdfs(r,S|addC[x],C|bx,P^bx,need-1);bdfs(r,S,C,P^bx,need);}
void checkB(U z,U S){++masks;if(!canonical(z))return;++canonicalMasks;B=z;X=S;minusB=neg(B);for(int x=0;x<p;x++)addC[x]=rot(B,x);
 for(auto&r:rows){if(pc(S)>r.s)continue;++r.pre;U P=0;for(U q=F^B;q;q&=q-1){int x=low(q);U T=S|addC[x];if(pc(T)<=r.s&&bdegree(x,T,bit(x),(F^B)^bit(x),r.c-1,r.T))P|=bit(x);}if(pc(P)<r.c)continue;++r.can;bdfs(r,S,0,P,r.c);}}
// If partial r_C(v)>c-t then no B point can lie in C_partial+v:
// such a point would force >c-t forbidden partners of a C vertex.
bool cpool(U z,U diff,int n){
 bool ok=false;for(auto&r:rows){if(pc(diff)>r.lim)continue;int g=r.c-(r.T+1)/2;U P=F^z;
 for(U v=diff^1;v;v&=v-1){int d=low(v);if(pc(z&rot(z,d))>g){P&=~rot(z,d);if(pc(P)<r.b)break;}}
 if(pc(P)>=r.b){ok=true;break;}}
 return ok;
}
U apForbidden(U z){U q=0;for(U a=z;a;a&=a-1)for(U b=a&(a-1);b;b&=b-1){int x=low(a),y=low(b);q|=bit((2*x-y+p)%p)|bit((2*y-x+p)%p)|bit(((x+y)*((p+1)/2))%p);}return q;}
void genC(int i,int n,U z,U nz,U diff){++genNodes;if(pc(diff)>maxDiff)return;
 if(n<=2&&!cpool(z,diff,n))return;
 if(!n){checkC(z,diff);return;}
 if(n<=2){int mn=p;for(U v=diff^1;v;v&=v-1)mn=min(mn,pc(z&rot(z,low(v))));bool ok=false;for(auto&r:rows)if(pc(diff)<=r.lim&&mn+2*n>=r.a)ok=true;if(!ok)return;}
 U forbidden=tripleClass?0:apForbidden(z);
 for(int x=i;x<=p-n;x++)if(!(forbidden&bit(x)))genC(x+1,n-1,z|bit(x),nz|bit((p-x)%p),diff|rot(nz,x)|rot(z,(p-x)%p));}
void genB(int i,int n,U z,U S){++genNodes;if(pc(S)>maxS)return;if(!n){checkB(z,S);return;}for(int x=i;x<=p-n;x++)genB(x+1,n-1,z|bit(x),S|rot(z,x)|bit(2*x%p));}
int main(int argc,char**argv){assert(argc>=4);p=atoi(argv[1]);char side=argv[2][0];target=atoi(argv[3]);int begin=argc>4?atoi(argv[4]):2,end=argc>5?atoi(argv[5]):p;assert(p>=3&&p<64&&target>=2&&(side=='B'||side=='C'));F=bit(p)-1;minT=128;for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;
 Row r;while(cin>>r.b>>r.c>>r.s>>r.T>>r.type){char anchor=r.c+1<r.b?'C':'B';if(anchor==side&&target==(side=='B'?r.b:r.c)){r.a=max(1,2*((r.T+1)/2)-(p-r.s));r.lim=min(p,1+r.c*(r.c-1)/r.a);maxDiff=max(maxDiff,r.lim);rows.push_back(r);maxS=max(maxS,r.s);minT=min(minT,r.T);}}
 if(rows.empty())return 0;cerr<<"START "<<p<<" "<<side<<" "<<target<<" "<<rows.size()<<" "<<begin<<" "<<end<<endl;
 if(side=='C'&&target>=3){tripleClass=true;U z=7;genC(3,target-3,z,neg(z),sum(z,neg(z)));cerr<<"AP3 DONE "<<masks<<" "<<canonicalMasks<<endl;tripleClass=false;genC(2,target-2,3,neg(3),sum(3,neg(3)));cerr<<"APFREE DONE "<<masks<<" "<<canonicalMasks<<endl;}
 else if(target==2){if(begin<=2&&end>2){if(side=='B')checkB(3,7);else checkC(3,sum(3,neg(3)));}}
 else for(int x=begin;x<end&&x<=p-(target-2);x++){U z=3|bit(x);if(side=='B')genB(x+1,target-3,z,sum(z,z));else genC(x+1,target-3,z,neg(z),sum(z,neg(z)));cerr<<"PROGRESS "<<x<<" "<<masks<<" "<<canonicalMasks<<endl;}
 for(auto&r:rows)cout<<"ROW "<<r.b<<" "<<r.c<<" "<<r.s<<" "<<r.T<<" "<<r.pre<<" "<<r.can<<" "<<r.nodes<<" "<<r.witness<<"\n";
 cerr<<"FINAL masks "<<masks<<" canonical "<<canonicalMasks<<" genNodes "<<genNodes<<endl;
}
