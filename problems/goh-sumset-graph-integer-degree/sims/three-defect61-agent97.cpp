// Exploratory exact-search prototype for the F61 T >= 2c-7 layer.
// It is not an exhaustive certificate until every row completes and the
// branch-and-bound invariants receive independent review.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t; using namespace std;
constexpr int p=61; constexpr U F=(U(1)<<p)-1;
U bit(int x){return U(1)<<x;}
int pc(U x){return __builtin_popcountll(x);}
int low(U x){return __builtin_ctzll(x);}
U rot(U x,int d){return d?((x<<d)|(x>>(p-d)))&F:x;}
U neg(U a){U r=0;while(a){int x=low(a);a&=a-1;r|=bit((p-x)%p);}return r;}
U sum(U a,U b){U r=0;while(b){int x=low(b);b&=b-1;r|=rot(a,x);}return r;}
U ap_forbidden(U a){U f=0;for(U q=a;q;q&=q-1){int x=low(q);for(U z=q&(q-1);z;z&=z-1){int y=low(z);f|=bit((2*x-y+p)%p)|bit((2*y-x+p)%p)|bit((x+y)*31%p);}}return f;}
struct R{int b,c,s,lo;}; vector<R> rows;
struct Stats{U cnode=0,pool=0,single=0,pair=0,cap=0,leaf=0,bnode=0,hit=0,color=0;};
Stats st; R r; bool ap; int forcedMass=0; U C,CC,Rs[p],sh[p],adj[p],Cond[p];
int color_bound(U P,const U *adj){int n=0;while(P){++n;U Q=P;while(Q){int x=low(Q);P^=bit(x);Q&=~(adj[x]|bit(x));}}return n;}
// A vertex may have at most three bad distinct partners, but if its diagonal
// 2x is already in S, only two distinct bad partners remain permissible.
struct Load{U one=0,two=0,three=0,diag=0,cond=0;};
bool take(U newbad,Load&used,const U *rs){
 while(newbad){int z=low(newbad);newbad&=newbad-1;U supp=rs[z];
  if(used.three&supp)return false;
  if(used.diag&used.two&supp)return false;
  used.three|=used.two&supp;used.two|=used.one&supp;used.one|=supp;
  if(used.diag&used.three)return false;
 }
 return true;
}
bool adddiag(U d,Load&used){used.diag|=d;return !(used.diag&(used.three|used.cond));}
bool addcond(U c,Load&used){used.cond|=c;return !(used.diag&(used.three|used.cond));}
// forcedMass is the sum of the q smallest restricted-support sizes; each
// diagonal-bad vertex has capacity 2, each other vertex capacity 3.
bool mass_ok(const Load&used,int n){return forcedMass<=3*n-pc(used.diag);}
U diag_vertices(U sums,U A){U d=0;for(U q=A;q;q&=q-1){int x=low(q);if(sums&bit(2*x%p))d|=bit(x);}return d;}
void bdfs(U B,U S,Load used,U P,int need){
 ++st.bnode;if(pc(P)<need||pc(S)>r.s)return;
 if(!need){if(pc(S)>=r.lo){assert(S==sum(B,B|C));++st.hit;cout<<"WIT "<<B<<' '<<C<<' '<<S<<'\n';}return;}
 if(color_bound(P,adj)<need){++st.color;return;}
 while(P){int x=low(P);P^=bit(x);U S1=S|sh[x]|bit(2*x%p)|rot(B,x);Load used1=used;
  U delta=S1^S;
  if(pc(S1)<=r.s&&take(delta&CC,used1,Rs)&&adddiag(diag_vertices(delta,C),used1)&&addcond(Cond[x],used1)&&mass_ok(used1,pc(C)))
   bdfs(B|bit(x),S1,used1,P&adj[x],need-1);
  if(pc(P)<need)return;
 }
}
// Exact singleton and pair compatibility for constraints induced by A only.
bool graph(U A,U AA,U &pool,bool pairs,bool complete){
 U rs[p]{},ss[p]{},bs[p]{},diag[p]{},adj0[p]{};Load uu[p]{};U NA=neg(A);
 for(U q=AA;q;q&=q-1){int z=low(q);rs[z]=A&rot(NA,z)&~bit((z*31)%p);}
 U P=pool;
 for(U q=P;q;q&=q-1){int x=low(q);ss[x]=rot(A,x)|bit(2*x%p);bs[x]=ss[x]&AA;diag[x]=diag_vertices(ss[x],A);
  if(!take(bs[x],uu[x],rs)||!adddiag(diag[x],uu[x])||!addcond(Cond[x],uu[x])||!mass_ok(uu[x],pc(A)))pool^=bit(x);
 }
 if(pc(pool)<r.b){++st.single;return false;}
 if(!pairs)return true;
 for(U q=pool;q;q&=q-1){int x=low(q);for(U w=q&(q-1);w;w&=w-1){int y=low(w);Load used=uu[x];
   U pair=bit((x+y)%p),ns=(bs[y]|(pair&AA))&~bs[x];
   U pairdiag=diag[y];int mid=((x+y)*31)%p;if(A&bit(mid))pairdiag|=bit(mid);
   if(take(ns,used,rs)&&adddiag(pairdiag,used)&&addcond(Cond[y],used)&&mass_ok(used,pc(A))){adj0[x]|=bit(y);adj0[y]|=bit(x);}
  }}
 while(true){U Q=pool;for(U q=Q;q;q&=q-1){int x=low(q);if(pc(adj0[x]&pool)<r.b-1)pool^=bit(x);}
  if(pc(pool)<r.b){++st.pair;return false;}if(pool==Q)break;
 }
 if(color_bound(pool,adj0)<r.b){++st.color;return false;}
 if(complete){++st.leaf;C=A;CC=AA;copy(rs,rs+p,Rs);copy(adj0,adj0+p,adj);for(U q=pool;q;q&=q-1){int x=low(q);sh[x]=rot(C,x);}bdfs(0,0,{},pool,r.b);}
 return true;
}
int inv[p]; U aff[p][p][p];
// Lexicographically smallest sorted prefix among normalized affine copies.
// A proper prefix of a lex-minimal final normalized set must pass this test.
bool canonprefix(U A){
 for(U q=A;q;q&=q-1){int x=low(q);for(U z=A^bit(x);z;z&=z-1){int y=low(z),d=(y-x+p)%p;
  if(ap&&!(A&bit((2*y-x+p)%p)))continue;
  if(x==0&&d==1)continue;
  U Z=0;const U *m=aff[x][inv[d]];for(U w=A;w;w&=w-1)Z|=m[low(w)];
  U dif=A^Z;if(dif&&(Z&(dif&(-dif))))return false;
 }}return true;
}
void cdfs(int i,int need,U A,U NA,U D1,U D2,U D3,U D4,U AA,U forbidden,U pool,U banned,array<int,p> supp,array<int,p+1> hist){
 ++st.cnode;if(st.cnode%10000000==0)cerr<<"progress "<<st.cnode<<" pool "<<st.pool<<" pair "<<st.pair<<" leaf "<<st.leaf<<" bnode "<<st.bnode<<endl;
 pool&=~(A|forbidden);if(pc(pool)<r.b){++st.pool;return;}
 // For T=2c-7, t=c-3 and a=max(1,2t-u)=max(1,2c+lo-67).
 // The lower endpoint lo gives the weakest safe autocorrelation bound.
 int aa=max(1,2*r.c+r.lo-67); int lim=min(61,1+r.c*(r.c-1)/aa);
 if(pc(D1)>lim){++st.cap;return;}
 if(need<=2){int mn=61;for(U q=D1&~1ull;q;q&=q-1){int v=low(q);mn=min(mn,pc(A&rot(A,v)));}if(mn+2*need<aa){++st.cap;return;}}
 // Conditional D3 rule: if r_A(v)=3 and x-v cannot enter the final C,
 // then b=x+v is impossible whenever 2x is already in S.
 fill(Cond,Cond+p,0);
 for(U q=D3&~D4;q;q&=q-1){int v=low(q);for(U z=A;z;z&=z-1){int x=low(z),prev=(x-v+p)%p;
  if(!(A&bit(prev))&&(need==0||prev<i||(banned&bit(prev))))Cond[(x+v)%p]|=bit(x);
 }}
 // At least |AA|-u restricted labels are bad; total bad incidences <=3|A|.
 // At least |AA|-u labels are forced into S; their smallest support
 // mass is a lower bound on off-diagonal bad incidences from A.
 int forced=pc(AA)-(p-r.lo),n=pc(A);forcedMass=0;
 if(forced>0){if(2*forced>3*n){++st.cap;return;}int remain=forced,mass=0;
  for(int k=1;k<=n&&remain>0;k++){int h=min(remain,hist[k]);mass+=k*h;remain-=h;}
  if(remain>0||mass>3*n){++st.cap;return;}forcedMass=mass;
 }
 if(n>=5&&n%2==1&&!canonprefix(A)){++st.color;return;}
 if(!need||pc(pool)<=r.b+18){if(!graph(A,AA,pool,!need||pc(pool)<=r.b+12,!need))return;}
 if(!need)return;
 for(int x=i;x<=p-need;++x){if(banned&bit(x))continue;
  U d=rot(NA,x),e=rot(A,(p-x)%p),de=d|e;
  U D=D1|de,E=D2|(D1&de)|(d&e),G=D3|(D2&de)|(D1&d&e),H=D4|(D3&de)|(D2&d&e);
  U A1=A|bit(x),NA1=NA|bit((p-x)%p),AA1=AA|rot(A,x);
  // If r_A(v)>=4, every b in A+v is impossible: it gives four bad
  // partners (including a possible diagonal) to one C vertex.
  U forbid=forbidden|rot(H,x)|sum(A,H&~D4);
  U banned1=banned;if(!ap){for(U q=A;q;q&=q-1){int y=low(q);banned1|=bit((2*x-y+p)%p)|bit((2*y-x+p)%p)|bit(((x+y)*31)%p);}}
  array<int,p> supp1=supp;array<int,p+1> hist1=hist;
  for(U q=A;q;q&=q-1){int y=low(q),z=(x+y)%p,old=supp1[z];if(old)hist1[old]--;supp1[z]=old+2;hist1[old+2]++;}
  cdfs(x+1,need-1,A1,NA1,D,E,G,H,AA1,forbid,pool,banned1,supp1,hist1);
 }
}
int main(int argc,char**argv){
 for(int d=1;d<p;++d)for(int e=1;e<p;++e)if(d*e%p==1)inv[d]=e;
 for(int a=0;a<p;++a)for(int d=1;d<p;++d)for(int x=0;x<p;++x)aff[a][d][x]=bit((x-a+p)*d%p);
 int b,c,lo,hi;while(cin>>b>>c>>lo>>hi)rows.push_back({b,c,hi,lo});
 int beg=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):rows.size();
 for(int k=beg;k<end;++k){r=rows[k];for(int mode=0;mode<2;++mode){ap=mode==0;
  U A=ap?7:3,NA=neg(A),D1=sum(A,NA),D2=0,D3=0,D4=0,AA=0,forbid=0;
  for(U q=A;q;q&=q-1){int x=low(q);AA|=rot(A^bit(x),x);}
  for(U q=D1&~1ull;q;q&=q-1){int v=low(q),n=pc(A&rot(A,v));if(n>=2)D2|=bit(v);if(n>=3)D3|=bit(v);if(n>=4){D4|=bit(v);forbid|=rot(A,v);}}
  array<int,p> supp{};array<int,p+1> hist{};
  for(U q=A;q;q&=q-1){int x=low(q);for(U z=q&(q-1);z;z&=z-1){int y=low(z);supp[(x+y)%p]+=2;}}
  for(U q=AA;q;q&=q-1){int z=low(q);hist[supp[z]]++;}
  st={};U banned=ap?0:ap_forbidden(A);cdfs(ap?3:2,r.c-pc(A),A,NA,D1,D2,D3,D4,AA,forbid,F,banned,supp,hist);
  cout<<"ROW "<<k<<' '<<r.b<<' '<<r.c<<' '<<r.lo<<' '<<r.s<<' '<<(ap?"AP3":"APFREE")<<' '
      <<st.cnode<<' '<<st.pool<<' '<<st.single<<' '<<st.pair<<' '<<st.cap<<' '
      <<st.leaf<<' '<<st.bnode<<' '<<st.color<<' '<<st.hit<<endl;
 }}
}
