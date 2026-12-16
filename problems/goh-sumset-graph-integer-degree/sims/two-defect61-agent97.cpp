// F61 weighted minimum >=2c-5: at most two bad partners including self.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;using namespace std;
constexpr int p=61;constexpr U F=(U(1)<<p)-1;
U bit(int x){return U(1)<<x;}int pc(U x){return __builtin_popcountll(x);}int low(U x){return __builtin_ctzll(x);}
U rot(U x,int d){return d?((x<<d)|(x>>(p-d)))&F:x;}
U neg(U a){U r=0;while(a){int x=low(a);a&=a-1;r|=bit((p-x)%p);}return r;}
U sum(U a,U b){U r=0;while(b){int x=low(b);b&=b-1;r|=rot(a,x);}return r;}
U ap_forbidden(U a){U f=0;for(U q=a;q;q&=q-1){int x=low(q);for(U z=q&(q-1);z;z&=z-1){int y=low(z);f|=bit((2*x-y+p)%p)|bit((2*y-x+p)%p)|bit((x+y)*31%p);}}return f;}
struct R{int b,c,s,lo;};
vector<R> make_rows(){vector<R>out;for(int b=2;b<p;++b)for(int c=2;c<=p-b;++c)if(min(b,c)<4||b+2*c<=36)for(int s=2*b+c-1;s<p;++s)if(43*b*(2*c-5)>=234*s){bool ok=true;for(int k=1;k<=c;++k)if(k*(min(p,2*c-k)-(p-s))>2*c)ok=false;int e=s-2*b-c+1;if(e<=2&&min(b,p-s)>=e+3&&c-2>e+1)ok=false;if(ok){if(!out.empty()&&out.back().b==b&&out.back().c==c)out.back().s=s;else out.push_back({b,c,s,s});}}return out;}
vector<R>rows=make_rows();
struct Stats{U cnode=0,pool=0,single=0,pair=0,cap=0,leaf=0,bnode=0,hit=0,color=0;};Stats st;R r;bool ap;U C,CC,Rs[p],sh[p],adj[p];
int color_bound(U P,const U *adj){int n=0;while(P){++n;U Q=P;while(Q){int x=low(Q);P^=bit(x);Q&=~(adj[x]|bit(x));}}return n;}
// Check the supports of bad sums are pairwise disjoint; returns updated used vertices.
struct Load{U one=0,two=0;};
bool take(U newbad,Load&used,const U *rs){while(newbad){int z=low(newbad);newbad&=newbad-1;if(used.two&rs[z])return false;used.two|=used.one&rs[z];used.one|=rs[z];}return true;}
void bdfs(U B,U S,Load used,U P,int need){++st.bnode;if(pc(P)<need||pc(S)>r.s)return;if(!need){if(pc(S)>=r.lo){assert(S==sum(B,B|C));++st.hit;cout<<"WIT "<<B<<' '<<C<<' '<<S<<'\n';}return;}if(color_bound(P,adj)<need){++st.color;return;}while(P){int x=low(P);P^=bit(x);U S1=S|sh[x]|bit(2*x%p)|rot(B,x);Load used1=used;if(pc(S1)<=r.s&&take((S1^S)&CC,used1,Rs))bdfs(B|bit(x),S1,used1,P&adj[x],need-1);if(pc(P)<need)return;}}
// At partial A, exact singleton and pair compatibility for constraints induced by A only.
bool graph(U A,U AA,U &pool,bool pairs,bool complete){U rs[p]{},ss[p]{},bs[p]{},adj0[p]{};Load uu[p]{};U NA=neg(A);for(U q=AA;q;q&=q-1){int z=low(q);rs[z]=A&rot(NA,z);}
 U P=pool;for(U q=P;q;q&=q-1){int x=low(q);ss[x]=rot(A,x)|bit(2*x%p);bs[x]=ss[x]&AA;if(!take(bs[x],uu[x],rs))pool^=bit(x);}
 if(pc(pool)<r.b){++st.single;return false;}
 if(!pairs)return true;
 // Supports of shared bad sums must not be double charged.
 for(U q=pool;q;q&=q-1){int x=low(q);for(U w=q&(q-1);w;w&=w-1){int y=low(w);Load used=uu[x];U ns=(bs[y]|(bit((x+y)%p)&AA))&~bs[x];if(take(ns,used,rs)){adj0[x]|=bit(y);adj0[y]|=bit(x);}}}
 // Iterated minimum degree necessary for a b-clique.
 while(true){U Q=pool;for(U q=Q;q;q&=q-1){int x=low(q);if(pc(adj0[x]&pool)<r.b-1)pool^=bit(x);}if(pc(pool)<r.b){++st.pair;return false;}if(pool==Q)break;}
 if(color_bound(pool,adj0)<r.b){++st.color;return false;}
 if(complete){++st.leaf;C=A;CC=AA;copy(rs,rs+p,Rs);copy(adj0,adj0+p,adj);for(U q=pool;q;q&=q-1){int x=low(q);sh[x]=rot(C,x);}bdfs(0,0,{},pool,r.b);}
 return true;}
int inv[p]; U aff[p][p][p];
// Lexicographically smallest sorted prefix among the normalized affine copies.
// A proper prefix of a lex-minimal final normalized set must pass this test.
bool canonprefix(U A){
 for(U q=A;q;q&=q-1){int x=low(q);for(U z=A^bit(x);z;z&=z-1){int y=low(z),d=(y-x+p)%p;
 if(ap&&!(A&bit((2*y-x+p)%p)))continue;
 if(x==0&&d==1)continue;
 U Z=0;const U *m=aff[x][inv[d]];for(U w=A;w;w&=w-1)Z|=m[low(w)];
 U dif=A^Z;if(dif&&(Z& (dif&(-dif))))return false;
 }}return true;
}
void cdfs(int i,int need,U A,U NA,U D1,U D2,U D3,U AA,U forbidden,U pool){++st.cnode;if(st.cnode%10000000==0)cerr<<"progress "<<st.cnode<<" pool "<<st.pool<<" pair "<<st.pair<<" leaf "<<st.leaf<<" bnode "<<st.bnode<<endl;pool&=~(A|forbidden);if(pc(pool)<r.b){++st.pool;return;}
 // At least |AA|-u supported labels are bad; count their cheapest incidences.
 int forced=pc(AA)-(p-r.lo),n=pc(A);
 if(forced>2*n){++st.cap;return;}
 if(forced>0){if(2*forced-n>2*n){++st.cap;return;}int hist[62]={};for(U q=AA;q;q&=q-1){int z=low(q);hist[pc(A&rot(NA,z))]++;}int mass=0;for(int k=1;forced>0;k++){int h=min(forced,hist[k]);mass+=k*h;forced-=h;}if(mass>2*n){++st.cap;return;}}
 // Descendant pool is monotone. Singletons at moderately constrained nodes,
 // graph at small pools or at complete anchor.
 if(n>=5 && n%2==1 && !canonprefix(A)){++st.color;return;}
 if(!need||pc(pool)<=r.b+18){if(!graph(A,AA,pool,!need||pc(pool)<=r.b+12,!need))return;}
 if(!need)return;
 U banned=ap?0:ap_forbidden(A);
 for(int x=i;x<=p-need;++x){if(banned&bit(x))continue;
  U d=rot(NA,x),e=rot(A,(p-x)%p),de=d|e;
  U D=D1|de,E=D2|(D1&de)|(d&e),G=D3|(D2&de)|(D1&d&e);
  U A1=A|bit(x),NA1=NA|bit((p-x)%p),AA1=AA|rot(A,x)|bit(2*x%p);
  U forbid=forbidden|rot(G,x)|sum(A,G&~D3);
  cdfs(x+1,need-1,A1,NA1,D,E,G,AA1,forbid,pool);}}

int main(int argc,char**argv){for(int d=1;d<p;++d)for(int e=1;e<p;++e)if(d*e%p==1)inv[d]=e;for(int a=0;a<p;++a)for(int d=1;d<p;++d)for(int x=0;x<p;++x)aff[a][d][x]=bit((x-a+p)*d%p);int beg=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):rows.size();for(int k=beg;k<end;++k){r=rows[k];for(int mode=0;mode<2;++mode){ap=mode==0;U A=ap?7:3,NA=neg(A),D1=sum(A,NA),D2=0,D3=0,AA=0,forbid=0;
 for(U q=A;q;q&=q-1){int x=low(q);AA|=rot(A,x);}
 for(U q=D1&~1ull;q;q&=q-1){int v=low(q),n=pc(A&rot(A,v));if(n>=2)D2|=bit(v);if(n>=3)D3|=bit(v);if(n>=3)forbid|=rot(A,v);}
 st={};cdfs(ap?3:2,r.c-pc(A),A,NA,D1,D2,D3,AA,forbid,F);cout<<"ROW "<<k<<' '<<r.b<<' '<<r.c<<' '<<r.lo<<' '<<r.s<<' '<<(ap?"AP3":"APFREE")<<' '<<st.cnode<<' '<<st.pool<<' '<<st.single<<' '<<st.pair<<' '<<st.cap<<' '<<st.leaf<<' '<<st.bnode<<' '<<st.color<<' '<<st.hit<<endl;}}}
