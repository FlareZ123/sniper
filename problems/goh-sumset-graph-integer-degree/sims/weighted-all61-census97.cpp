// Complete small-defect F61 census. Rows (b,c,s,t) supplied explicitly below.
// This adapts the repository matching-defect61-agent97.cpp proof to g=0 or 1.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using U=uint64_t;using namespace std;
constexpr int p=61;constexpr U F=(U(1)<<p)-1;
U bit(int x){return U(1)<<x;}int pc(U x){return __builtin_popcountll(x);}int low(U x){return __builtin_ctzll(x);}
U rot(U x,int d){return d?((x<<d)|(x>>(p-d)))&F:x;}
U neg(U a){U r=0;while(a){int x=low(a);a&=a-1;r|=bit((p-x)%p);}return r;}
U sum(U a,U b){U r=0;while(b){int x=low(b);b&=b-1;r|=rot(a,x);}return r;}
U ap_forbidden(U a){U f=0;for(U q=a;q;q&=q-1){int x=low(q);for(U z=q&(q-1);z;z&=z-1){int y=low(z);f|=bit((2*x-y+p)%p)|bit((2*y-x+p)%p)|bit((x+y)*31%p);}}return f;}
struct R{int id,b,c,s,t;};
vector<R>rows={{0,10,10,35,10},{1,10,11,35,10},{3,12,10,42,10},{12,14,9,44,9},{19,15,8,42,8}};
struct Stats{U cnode=0,pool=0,single=0,pair=0,cap=0,leaf=0,bnode=0,hit=0,color=0;};Stats st;R r;bool ap;int g;U C,CC,Rs[p],sh[p],adj[p];
int color_bound(U P,const U *adj){int n=0;while(P){++n;U Q=P;while(Q){int x=low(Q);P^=bit(x);Q&=~(adj[x]|bit(x));}}return n;}
bool take(U newbad,U&used,const U *rs){if(!g)return newbad==0;while(newbad){int z=low(newbad);newbad&=newbad-1;if(used&rs[z])return false;used|=rs[z];}return true;}
void bdfs(U B,U S,U used,U P,int need){++st.bnode;if(pc(P)<need||pc(S)>r.s)return;if(!need){if(pc(S)==r.s){assert(S==sum(B,B|C));int t=r.c;for(U q=C;q;q&=q-1)t=min(t,pc(rot(C,low(q))&~S));assert(t>=r.t);++st.hit;cout<<"WIT "<<r.id<<' '<<B<<' '<<C<<' '<<S<<'\n';}return;}if(color_bound(P,adj)<need){++st.color;return;}while(P){int x=low(P);P^=bit(x);U S1=S|sh[x]|bit(2*x%p)|rot(B,x);U used1=used;if(pc(S1)<=r.s&&take((S1^S)&CC,used1,Rs))bdfs(B|bit(x),S1,used1,P&adj[x],need-1);if(pc(P)<need)return;}}
bool graph(U A,U AA,U &pool,bool pairs,bool complete){U rs[p]{},ss[p]{},bs[p]{},uu[p]{},adj0[p]{};U NA=neg(A);for(U q=AA;q;q&=q-1){int z=low(q);rs[z]=A&rot(NA,z);}
 U P=pool;for(U q=P;q;q&=q-1){int x=low(q);ss[x]=rot(A,x)|bit(2*x%p);bs[x]=ss[x]&AA;if(!take(bs[x],uu[x],rs))pool^=bit(x);}
 if(pc(pool)<r.b){++st.single;return false;}if(!pairs)return true;
 for(U q=pool;q;q&=q-1){int x=low(q);for(U w=q&(q-1);w;w&=w-1){int y=low(w);U used=uu[x];U ns=(bs[y]|(bit((x+y)%p)&AA))&~bs[x];if(take(ns,used,rs)){adj0[x]|=bit(y);adj0[y]|=bit(x);}}}
 while(true){U Q=pool;for(U q=Q;q;q&=q-1){int x=low(q);if(pc(adj0[x]&pool)<r.b-1)pool^=bit(x);}if(pc(pool)<r.b){++st.pair;return false;}if(pool==Q)break;}
 if(color_bound(pool,adj0)<r.b){++st.color;return false;}
 if(complete){++st.leaf;C=A;CC=AA;copy(rs,rs+p,Rs);copy(adj0,adj0+p,adj);for(U q=pool;q;q&=q-1){int x=low(q);sh[x]=rot(C,x);}bdfs(0,0,0,pool,r.b);}return true;}
void cdfs(int i,int need,U A,U NA,U D1,U D2,U AA,U forbidden,U pool){++st.cnode;pool&=~(A|forbidden);if(pc(pool)<r.b){++st.pool;return;}
 int forced=pc(AA)-(p-r.s);if(forced>r.c*g){++st.cap;return;}
 if(forced>0){U doubles=0;for(U q=A;q;q&=q-1)doubles|=bit(2*low(q)%p);if(2*forced-pc(doubles)>r.c*g){++st.cap;return;}}
 if(!need||pc(pool)<=r.b+10){if(!graph(A,AA,pool,!need||pc(pool)<=r.b+4,!need))return;}if(!need)return;
 U banned=ap?0:ap_forbidden(A);
 for(int x=i;x<=p-need;++x){if(banned&bit(x))continue;U d=rot(NA,x),e=rot(A,(p-x)%p);U D=D1|d|e,E=D2|(D1&(d|e))|(d&e);U A1=A|bit(x),AA1=AA|rot(A,x)|bit(2*x%p);U old=g?D2:D1,cur=g?E:D;U forbid=forbidden|rot(cur,x)|sum(A,cur&~old);cdfs(x+1,need-1,A1,NA|bit((p-x)%p),D,E,AA1,forbid,pool);}}
int main(int argc,char**argv){for(auto rr:rows){r=rr;if(argc>1&&r.id!=atoi(argv[1]))continue;g=r.c-r.t;assert(g==0||g==1);for(int mode=0;mode<2;++mode){ap=mode==0;U A=ap?7:3,NA=neg(A),D1=sum(A,NA),D2=0;for(U q=D1;q;q&=q-1){int d=low(q);if(d&&pc(A&rot(A,d))>1)D2|=bit(d);}st={};cdfs(ap?3:2,r.c-pc(A),A,NA,D1,D2,sum(A,A),sum(A,g?D2:D1),F);cout<<"ROW "<<r.id<<' '<<r.b<<' '<<r.c<<' '<<r.s<<' '<<r.t<<' '<<(ap?"AP3":"APFREE")<<' '<<st.cnode<<' '<<st.pool<<' '<<st.single<<' '<<st.pair<<' '<<st.cap<<' '<<st.leaf<<' '<<st.bnode<<' '<<st.color<<' '<<st.hit<<endl;}}}
