#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <unordered_map>
#include <chrono>
#include <cassert>
using U=uint32_t;
constexpr int W=4,N=1<<W;
constexpr U ALL=(1u<<N)-1;
U target[N][N];
int lowbit(U x){return __builtin_ctz(x);}
struct S{U l,r,f;bool operator==(const S&o)const{return l==o.l&&r==o.r&&f==o.f;}};
struct Grade {std::array<uint8_t,N> a{},b{};};
struct Stat{uint64_t initial=0,steps=0,term=0,survive=0,unique=0;uint64_t d[33]{};} stats;
struct Key {uint64_t a,b;bool operator==(const Key&o)const{return a==o.a&&b==o.b;}};
struct Hash {size_t operator()(const Key&k)const{return k.a*0x9e3779b97f4a7c15ull+(k.b^(k.a>>17))*0xbf58476d1ce4e5b9ull;}};
std::unordered_map<Key,bool,Hash> cache;
std::array<int,N> shapes;
S first;
U mustFull, mustLine;
U rowsL[N],rowsR[N],rowsPL[N],rowsPR[N];
std::chrono::steady_clock::time_point start;

void makeRows(U B,U* out){for(int a=0;a<N;a++){U y=0;for(U b=B;b;b&=b-1)y|=target[a][lowbit(b)];out[a]=y;}}
inline U sum(U A,const U* row){U out=0;for(;A;A&=A-1)out|=row[lowbit(A)];return out;}
inline U pureL(S s){return s.f|(s.l&~s.r);}
inline U pureR(S s){return s.f|(s.r&~s.l);}
S lower(S s){U l=sum(s.l,rowsL),r=sum(s.r,rowsR);U pl=sum(pureL(s),rowsL)|sum(s.l,rowsPL);U pr=sum(pureR(s),rowsR)|sum(s.r,rowsPR);return {l,r,l&r&(pl|pr)};}

struct DS{std::array<uint8_t,33> p;DS(int d){for(int i=0;i<=d;i++)p[i]=i;}void join(int a,int b,int d){a=p[a];b=p[b];if(a!=b)for(int i=0;i<=d;i++)if(p[i]==b)p[i]=a;}};
inline bool share(Grade const&g,int a,int b){return g.a[a]==g.a[b]||g.a[a]==g.b[b]||g.b[a]==g.a[b]||g.b[a]==g.b[b];}
inline bool pairdiff(Grade const&g,int a,int b){return g.a[a]!=g.a[b]||g.b[a]!=g.b[b];}
inline int red(Grade const&g,DS const&u,int i){int a=u.p[g.a[i]],b=u.p[g.b[i]];return std::min(a,b)*33+std::max(a,b);}
struct PrimeCheck{
 Grade const&g;int d,p;std::array<int,N/2> edges,slab;
 PrimeCheck(Grade const&g_,int d_,int p_):g(g_),d(d_),p(p_){int a=0,b=0;for(int m=0;m<N;m++)if(m&p)slab[a++]=m;else edges[b++]=m;}
 bool nonconstant(DS const&u)const{int r=red(g,u,slab[0]);for(int i=1;i<N/2;i++)if(red(g,u,slab[i])!=r)return true;return false;}
 // Is there a residue matching for which the p-unit slab has more than one reduced pair?
 bool possible(DS const&u,int i)const{if(!nonconstant(u))return false;if(i==N/2)return true;int m=edges[i],n=m|p;DS v=u;v.join(g.a[m],g.a[n],d);v.join(g.b[m],g.b[n],d);if(possible(v,i+1))return true;DS w=u;w.join(g.a[m],g.b[n],d);w.join(g.b[m],g.a[n],d);bool same=true;for(int j=0;j<=d;j++)if(v.p[j]!=w.p[j]){same=false;break;}return !same&&possible(w,i+1);}
 bool bad()const{bool clash=false;for(int a:slab)for(int b:slab)if(pairdiff(g,a,b)&&share(g,a,b))clash=true;if(!clash)return false;return !possible(DS(d),0);}
};

bool bad(Grade const&g,int d){if(d<=2)return true;Key key{0,0};bool use=d<16;if(use)for(int i=0;i<N;i++){uint64_t v=(g.a[i]<<4)|g.b[i];if(i<8)key.a|=v<<(8*i);else key.b|=v<<(8*(i-8));}if(use){auto it=cache.find(key);if(it!=cache.end())return it->second;}bool result=false;for(int p=1;p<N;p*=2)if(PrimeCheck(g,d,p).bad()){result=true;break;}if(use&&cache.size()<3000000)cache.emplace(key,result);stats.unique++;return result;}
void printCase(Grade const&g,int d){printf("SURVIVOR d=%d first=",d);for(int x:shapes)printf("%d",x);printf(" sigma=%d grades=",g.b[0]);for(int i=0;i<N;i++)printf("(%d,%d)",g.a[i],g.b[i]);puts("");fflush(stdout);}
void rec(S s,Grade const&g,int j){stats.steps++;if(s.f==ALL){if(j-1>=3){stats.term++;stats.d[j-1]++;if(!bad(g,j-1)){if(stats.survive<100)printCase(g,j-1);stats.survive++;}}return;}assert(j<=2*N);S lo=lower(s);U both=lo.l&lo.r;U f=lo.f;if(j==2){if((f&mustLine)||((mustFull&both)!=mustFull)||((mustLine&both)!=mustLine))return;f|=mustFull;}U unknown=both&~f;if(j==2)unknown&=~mustLine;U oldocc=s.l|s.r,newocc=lo.l|lo.r;
 for(U extra=unknown;;extra=(extra-1)&unknown){S t{lo.l,lo.r,f|extra};if(!(t==s)){Grade h=g;for(U x=newocc&~oldocc;x;x&=x-1)h.a[lowbit(x)]=j;for(U x=t.f&~s.f;x;x&=x-1)h.b[lowbit(x)]=j;rec(t,h,j+1);}if(!extra)break;}
}
void runInitial(int sigma){first={0,0,0};shapes[0]=sigma==1?3:4;for(int i=0;i<N;i++){U bit=1u<<i;int t=shapes[i];if(t==1||t==3||t==4)first.l|=bit;if(t==2||t==3||t==4)first.r|=bit;if(t==3)first.f|=bit;}
 // each sheet generates every prime
 for(int p=1;p<N;p*=2){U slab=0;for(int m=0;m<N;m++)if(m&p)slab|=1u<<m;if(!(first.l&slab)||!(first.r&slab))return;}
 bool anyMixed=false;for(int i=1;i<N;i++)if(shapes[i]==4)anyMixed=true;if(!anyMixed)return; // globally pure first spaces already excluded
 mustFull=1;mustLine=0;for(int p=1;p<N;p*=2)if(shapes[p])mustFull|=1u<<p;else mustLine|=1u<<p;
 for(int m=1;m<N-1;m++)if(shapes[m])for(int p=1;p<N;p*=2)if((m&p)&&!shapes[p]){
  if(shapes[m]!=4)return;
  int t=m^p;if(t&&shapes[t]){if(shapes[t]!=4)return;mustFull|=(1u<<m)|(1u<<t);}
  if(p!=1)mustFull|=1u<<m; // p=1 is the one possibly-small (3) absent axis
 }
 stats.initial++;makeRows(first.l,rowsL);makeRows(first.r,rowsR);makeRows(pureL(first),rowsPL);makeRows(pureR(first),rowsPR);
 Grade g;g.a[0]=0;if(sigma==1)g.b[0]=1;for(int i=1;i<N;i++)if(shapes[i]){g.a[i]=1;if(shapes[i]==3)g.b[i]=1;}rec(first,g,2);
}

// We put the possibly-small prime 3 on one absent axis. If no absent axis
// is 3 this is still a valid overapproximation. Sort the other three axes.
std::array<int,3> ax;
std::vector<int> nonsingle;
struct Sym {std::array<int,N> map; bool swap;};
std::vector<Sym> syms;
bool canon(){for(auto const&sym:syms){for(int m:nonsingle){int x=shapes[sym.map[m]];if(sym.swap&&(x==1||x==2))x=3-x;if(x<shapes[m])return false;if(x>shapes[m])break;}}return true;}
U Bmask;
void build(int i){if(i==(int)nonsingle.size()){if(Bmask==0&&!canon())return;runInitial(1);runInitial(2);return;}int m=nonsingle[i];if(m&Bmask){for(int t:{0,4}){shapes[m]=t;build(i+1);}}else for(int t=0;t<=4;t++){shapes[m]=t;build(i+1);}}
int main(int argc,char** argv){for(int a=0;a<N;a++)for(int b=0;b<N;b++)for(int t=0;t<N;t++)if(((a^b)&t)==(a^b)&&(t&~(a|b))==0)target[a][b]|=1u<<t;for(int m=1;m<N-1;m++)if((m&(m-1))!=0)nonsingle.push_back(m);start=std::chrono::steady_clock::now();shapes.fill(0);
 if(argc>1){
 for(int a:{1,2,4})for(int b:{1,2,4})for(int c:{1,2,4})for(int d:{1,2,4})if(a<=b&&b<=c&&c<=d){
  int cnt1=(a==1)+(b==1)+(c==1)+(d==1),cnt2=(a==2)+(b==2)+(c==2)+(d==2);if(cnt1<cnt2)continue;
  shapes[1]=a;shapes[2]=b;shapes[4]=c;shapes[8]=d;Bmask=0;syms.clear();
  std::array<int,4> perm{0,1,2,3};do{for(bool sw:{false,true}){bool ok=true;for(int j=0;j<4;j++){int x=shapes[1<<perm[j]];if(sw&&(x==1||x==2))x=3-x;if(x!=shapes[1<<j])ok=false;}if(ok){Sym s{};s.swap=sw;for(int m=0;m<N;m++)for(int j=0;j<4;j++)if(m&(1<<j))s.map[m]|=1<<perm[j];bool id=!sw;for(int j=0;j<N;j++)if(s.map[j]!=j)id=false;if(!id)syms.push_back(s);}}}while(std::next_permutation(perm.begin(),perm.end()));
  build(0);double elapsed=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();printf("axes %d,%d,%d,%d initial=%llu steps=%llu terminal=%llu survivors=%llu unique=%llu cache=%zu elapsed=%.3fs\n",a,b,c,d,(unsigned long long)stats.initial,(unsigned long long)stats.steps,(unsigned long long)stats.term,(unsigned long long)stats.survive,(unsigned long long)stats.unique,cache.size(),elapsed);fflush(stdout);
 }
 }else for(int a:{0,1,2,4})for(int b:{0,1,2,4})for(int c:{0,1,2,4})if(a<=b&&b<=c){shapes[1]=0;shapes[2]=a;shapes[4]=b;shapes[8]=c;Bmask=1;for(int p=2;p<N;p*=2)if(!shapes[p])Bmask|=p;build(0);double elapsed=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();printf("axes 0,%d,%d,%d initial=%llu steps=%llu terminal=%llu survivors=%llu unique=%llu cache=%zu elapsed=%.3fs\n",a,b,c,(unsigned long long)stats.initial,(unsigned long long)stats.steps,(unsigned long long)stats.term,(unsigned long long)stats.survive,(unsigned long long)stats.unique,cache.size(),elapsed);fflush(stdout);}
 printf("FINAL\n");for(int d=3;d<33;d++)if(stats.d[d])printf("d=%d count=%llu\n",d,(unsigned long long)stats.d[d]);
}
