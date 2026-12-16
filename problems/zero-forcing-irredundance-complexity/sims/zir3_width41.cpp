#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using U=uint32_t;
struct G{int n;vector<U>a;G(int n):n(n),a(n){}void edge(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;}U full()const{return (1u<<n)-1;}};
bool elim3(G g,U live){if(!live)return true;U opts=0;for(U b=live;b;b&=b-1){int v=__builtin_ctz(b),d=__builtin_popcount(g.a[v]&live);if(d<=2){U nb=g.a[v]&live;if(d==2)g.edge(__builtin_ctz(nb),__builtin_ctz(nb&(nb-1)));return elim3(g,live^(1u<<v));}if(d==3)opts|=1u<<v;}for(U b=opts;b;b&=b-1){int v=__builtin_ctz(b);U nb=g.a[v]&live;G h=g;for(U x=nb;x;x&=x-1)for(U y=x&(x-1);y;y&=y-1)h.edge(__builtin_ctz(x),__builtin_ctz(y));if(elim3(h,live^(1u<<v)))return true;}return false;}
// All possible first-return relaxations, with roots in bits 0..2.
// A root in R may force into B iff free. A blocked root can return
// once all B neighbors are blue. A B-row forcing any white root also returns.
bool success(const G&g,U x,U R,U F){U blue=x|R;for(;;){U add=0;for(U b=blue;b;b&=b-1){int v=__builtin_ctz(b);U bit=1u<<v;if(v<3){U w=g.a[v]&~blue&~7u;if(F&bit){if(w&&!(w&(w-1)))add|=w;}else if(!w)return true;}else{U w=g.a[v]&~blue;if(w&&!(w&(w-1))){if(w&7)return true;add|=w;}}}if(!add)return false;blue|=add;}}
bool relax(const G&g,U x){for(U R=0;R<7;R++){U allowed=R;if(__builtin_popcount(R)==2){U q=7^R;for(U b=R;b;b&=b-1){U p=b&-b;if(g.a[__builtin_ctz(p)]&q)allowed^=p;}}// For free subset F, mandatory blocked roots may return. Extra blocked roots can only help in relaxation.
 for(U F=allowed;;F=(F-1)&allowed){if(success(g,x,R,F))return true;if(!F)break;}}
 return false;}
void print(const G&g){cout<<"n="<<g.n<<" edges=";for(int i=0;i<g.n;i++)for(int j=i+1;j<g.n;j++)if(g.a[i]>>j&1)cout<<i<<"-"<<j<<",";cout<<"\n";for(int i=3;i<g.n;i++)cout<<i<<":"<<relax(g,1u<<i)<<" ";cout<<"\n";}
void three_low(){long total=0,bad=0,wide=0;for(int k=2;k<=6;k++){vector<U> pairs;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)pairs.push_back((1u<<i)|(1u<<j));for(U a:pairs)if(a==3)for(U b:pairs)for(U c:pairs)if((a|b|c)==((1u<<k)-1)){
 // canonicalize incidence triple up to relabeling X, retaining first root's pair
 vector<int> p(k);for(int i=0;i<k;i++)p[i]=i;array<U,3> sig{a,b,c},best=sig;do{array<U,3> t{};for(int i=0;i<k;i++){if(a>>i&1)t[0]|=1u<<p[i];if(b>>i&1)t[1]|=1u<<p[i];if(c>>i&1)t[2]|=1u<<p[i];}best=min(best,t);}while(next_permutation(p.begin(),p.end()));if(best!=sig)continue;
 
 for(int re=0;re<8;re++)for(int e=0;e<(1<<(k*(k-1)/2));e++){G g(3+k);for(int i=0;i<k;i++){if(a>>i&1)g.edge(0,i+3);if(b>>i&1)g.edge(1,i+3);if(c>>i&1)g.edge(2,i+3);}if(re&1)g.edge(0,1);if(re&2)g.edge(0,2);if(re&4)g.edge(1,2);int bit=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++,bit++)if(e>>bit&1)g.edge(i+3,j+3);total++;if(elim3(g,g.full()))continue;wide++;bool pass=true;for(int i=3;i<g.n;i++)if(!relax(g,1u<<i)){pass=false;break;}if(pass){bad++;if(bad<=20)print(g);}}}
 }cout<<"total="<<total<<" wide="<<wide<<" relaxed tw4="<<bad<<"\n";assert(bad==0);}

void two_low(){long total=0,bad=0,wide=0;for(int k=2;k<=4;k++){total=bad=wide=0;
 U a=3,b=(1u<<(k-2))|(1u<<(k-1)); // first two low roots, union all X
 for(int re=0;re<8;re++)for(int e=0;e<(1<<(k*(k-1)/2));e++)for(int direct=0;direct<(1<<k);direct++)for(int paths=0;paths<(1<<(2*k));paths++)for(int dummy=0;dummy<=2;dummy++){
 int m=paths,count=dummy,deg=__builtin_popcount(direct)+dummy;bool ok=true;for(int i=0;i<k;i++){int t=(m>>(2*i))&3;if(t==3)ok=false;count+=t;deg+=t;}if(!ok||deg<2)continue;
 G g(3+k+count);int next=3+k;for(int i=0;i<k;i++){if(a>>i&1)g.edge(0,i+3);if(b>>i&1)g.edge(1,i+3);if(direct>>i&1)g.edge(2,i+3);for(int t=0;t<((paths>>(2*i))&3);t++){g.edge(2,next);g.edge(i+3,next++);}}for(int t=0;t<dummy;t++)g.edge(2,next++);if(re&1)g.edge(0,1);if(re&2)g.edge(0,2);if(re&4)g.edge(1,2);int bit=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++,bit++)if(e>>bit&1)g.edge(i+3,j+3);total++;if(elim3(g,g.full()))continue;wide++;bool pass=true;for(int i=3;i<3+k;i++)if(!relax(g,1u<<i)){pass=false;break;}if(pass){bad++;if(bad<=20)print(g);}
 }cout<<"k="<<k<<" total="<<total<<" wide="<<wide<<" relaxed tw4="<<bad<<"\n";assert(bad==0);
 }}

int main(){three_low();two_low();}
