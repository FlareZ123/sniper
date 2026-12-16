// Independent C-first normalized census for ordinary-clique weighted prime quotient.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t; using namespace std;
constexpr int p=61; constexpr U F=(U(1)<<p)-1;
U bit(int x){return U(1)<<x;}
int pc(U x){return __builtin_popcountll(x);} int low(U x){return __builtin_ctzll(x);}
U rot(U x,int d){return d?((x<<d)|(x>>(p-d)))&F:x;}
U neg(U a){U r=0;while(a){int x=low(a);a&=a-1;r|=bit((p-x)%p);}return r;}
U sum(U a,U b){U r=0;while(b){int x=low(b);b&=b-1;r|=rot(a,x);}return r;}
U halves(U a){U r=0;while(a){int x=low(a);a&=a-1;r|=bit(x*31%p);}return r;}
U ap_forbidden(U a){U f=0;for(U q=a;q;q&=q-1){int x=low(q);for(U z=q&(q-1);z;z&=z-1){int y=low(z);f|=bit((2*x-y+p)%p)|bit((2*y-x+p)%p)|bit((x+y)*31%p);}}return f;}
struct R{int b,c,s;};
vector<R> make_rows(){vector<R> out;for(int b=1;b<p;++b)for(int c=1;c<=p-b;++c)if(b+2*c<=33)for(int s=2*b+c-1;s<=p-2*c+3;++s)if(86*b*(c-1)>=234*s)out.push_back({b,c,s});return out;}
vector<R> rows=make_rows();
struct Stats{uint64_t cnode=0,ccap=0,pool=0,leaf=0,bnode=0,hit=0,color=0;};
Stats st; R r; U C,CC,adj[p],sh[p]; bool ap;
// Any proper coloring of compatibility graph bounds its clique number.
int color_bound(U P){int n=0;while(P){++n;U Q=P;while(Q){int x=low(Q);P^=bit(x);Q&=~(adj[x]|bit(x));}}return n;}
void bdfs(U B,U S,U P,int need){++st.bnode;if(pc(P)<need||pc(S)>r.s)return;
 if(!need){if(pc(S)==r.s){assert(!(S&CC)&&S==sum(B,B|C));++st.hit;cout<<"WIT "<<B<<" "<<C<<" "<<S<<"\n";}return;}
 if(color_bound(P)<need){++st.color;return;}
 while(P){int x=low(P);P^=bit(x);U S1=S|sh[x]|bit(2*x%p)|rot(B,x);if(pc(S1)<=r.s)bdfs(B|bit(x),S1,P&adj[x],need-1);if(pc(P)<need)return;}}
void complete(U A,U AA,U pool){++st.leaf;C=A;CC=AA;for(U q=pool;q;q&=q-1){int x=low(q);adj[x]=pool&~rot(AA,(p-x)%p)&~bit(x);sh[x]=rot(C,x);}bdfs(0,0,pool,r.b);}
void cdfs(int i,int need,U A,U AA,U forbidden){++st.cnode;if(pc(AA)>p-r.s){++st.ccap;return;}
 U pool=F&~(A|forbidden|halves(AA));if(pc(pool)<r.b){++st.pool;return;}
 if(!need){complete(A,AA,pool);return;}
 U banned=ap?0:ap_forbidden(A);
 for(int x=i;x<=p-need;++x){if(banned&bit(x))continue;U A1=A|bit(x),news=rot(A,x)&~AA,AA1=AA|news;
  if(pc(AA1)>p-r.s){++st.ccap;continue;}
  // New triple sums are (A+A)-x, new pair sums minus old/new A.
  U forbidden1=forbidden|rot(AA1,(p-x)%p);for(U q=A;q;q&=q-1)forbidden1|=rot(news,(p-low(q))%p);
  cdfs(x+1,need-1,A1,AA1,forbidden1);}}
int main(int argc,char**argv){int beg=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):rows.size();for(int k=beg;k<end;++k){r=rows[k];for(int mode=0;mode<2;++mode){ap=mode==0;U A=ap?7:3;st={};U AA=0;for(U q=A;q;q&=q-1)AA|=rot(A^bit(low(q)),low(q));cdfs(ap?3:2,r.c-pc(A),A,AA,sum(AA,neg(A)));cout<<"ROW "<<k<<" "<<r.b<<" "<<r.c<<" "<<r.s<<" "<<(ap?"AP3":"APFREE")<<" "<<st.cnode<<" "<<st.ccap<<" "<<st.pool<<" "<<st.leaf<<" "<<st.bnode<<" "<<st.color<<" "<<st.hit<<endl;}}}
