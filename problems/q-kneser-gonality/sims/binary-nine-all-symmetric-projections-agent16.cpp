#include <array>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <set>
#include <map>
#include <cstdlib>
using Code=std::array<int,32>;
std::set<Code> liftcodes;
using namespace std;
using U=uint64_t;
struct Bits {array<U,8>b{}; void set(int i){b[i/64]|=1ull<<(i%64);} int count()const{int s=0;for(auto x:b)s+=__builtin_popcountll(x);return s;} bool empty()const{for(auto x:b)if(x)return false;return true;} void intersect(const Bits&x){for(int i=0;i<8;i++)b[i]&=x.b[i];} template<class F> void each(F f)const{for(int j=0;j<8;j++){U x=b[j];while(x){int k=__builtin_ctzll(x);x&=x-1;f(j*64+k);}}}};
struct Pair {int a,b;};
int rk[1024],diag[1024],ev[1024][16];vector<Pair> P[16];
Bits compat[16][480][16]; // fixed first domain 0 has single pair
int occ[16][16]; int chosen[16];
long long nodes=0,sols=0; auto start=chrono::steady_clock::now();
long long additive=0,nonadditive=0,liftadd=0,liftnon=0,constantJ=0;
int krn[1024];
int rank4(array<int,4> r){int i=0;for(int b=0;b<4;b++){int p=i;while(p<4&&!(r[p]>>b&1))p++;if(p==4)continue;swap(r[i],r[p]);for(int j=i+1;j<4;j++)if(r[j]>>b&1)r[j]^=r[i];i++;}return i;}
void prep(){for(int m=0;m<1024;m++){array<int,4> r{};int k=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++,k++)if(m>>k&1){r[i]^=1<<j;if(i!=j)r[j]^=1<<i;else diag[m]^=1<<i;}rk[m]=rank4(r);for(int w=1;w<16;w++){for(int i=0;i<4;i++)ev[m][w]|=(__builtin_parity(r[i]&w)<<i);if(!ev[m][w])krn[m]=w;}}
 const int J=40;assert(rk[J]==4&&diag[J]==0);P[0].push_back({0,J});
 for(int d=1;d<16;d++)for(int a=0;a<1024;a++)if(diag[a]==d&&rk[a]>=3&&rk[a^J]>=3)for(int b=a+1;b<1024;b++)if(diag[b]==d&&rk[b]>=3&&rk[b^J]>=3&&rk[a^b]==4)P[d].push_back({a,b});
 for(int d=0;d<16;d++){assert(d==0||P[d].size()==480);for(int i=0;i<(int)P[d].size();i++)for(int e=0;e<16;e++)if(d!=e)for(int j=0;j<(int)P[e].size();j++){auto [a,b]=P[d][i];auto [c,f]=P[e][j];if(rk[a^c]>=3&&rk[a^f]>=3&&rk[b^c]>=3&&rk[b^f]>=3)compat[d][i][e].set(j);}}
}
bool allowed(Pair p){for(int w=1;w<16;w++){int a=ev[p.a][w],b=ev[p.b][w];if(occ[w][a]>=2||occ[w][b]>=2||(a==b&&occ[w][a]>=1))return false;}return true;}
void mark(Pair p,int sign){for(int w=1;w<16;w++){occ[w][ev[p.a][w]]+=sign;occ[w][ev[p.b][w]]+=sign;}}
bool liftable(const vector<int>&v,int &rank){using I=__uint128_t;I piv[124]{};rank=0;for(int a=0;a<32;a++)for(int b=a+1;b<32;b++)if(rk[v[a]^v[b]]==3){int w=krn[v[a]^v[b]];I row=I(1)<<124;if(a)row^=I(w)<<((a-1)*4);if(b)row^=I(w)<<((b-1)*4);while(row&((I(1)<<124)-1)){int k;if(U(row>>64)&((1ull<<60)-1))k=127-__builtin_clzll(U(row>>64)&((1ull<<60)-1));else k=63-__builtin_clzll(U(row));if(piv[k])row^=piv[k];else{piv[k]=row;rank++;row=0;break;}}if(row)return false;}return true;}
void record(){for(int w=1;w<16;w++)for(int x=0;x<16;x++)assert(occ[w][x]==2);sols++;bool mem[1024]={};vector<int> v;bool con=true;for(int d=0;d<16;d++){auto p=P[d][chosen[d]];mem[p.a]=mem[p.b]=true;v.push_back(p.a);v.push_back(p.b);con&=(p.a^p.b)==40;}constantJ+=con;bool add=true;for(int a:v)for(int b:v)if(!mem[a^b])add=false;if(add)additive++;else nonadditive++;int rank=0;if(!liftable(v,rank))return;if(add)liftadd++;else liftnon++;Code c;copy(v.begin(),v.end(),c.begin());sort(c.begin(),c.end());assert(liftcodes.insert(c).second);}
int trans(int m,const array<int,4>& c){int k=0,t=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++,k++)if(__builtin_parity(ev[m][c[i]]&c[j]))t^=1<<k;return t;}
vector<int> first_reps(){vector<array<int,4>> g;for(int a=1;a<16;a++)for(int b=1;b<16;b++)for(int c=1;c<16;c++)for(int d=1;d<16;d++){array<int,4> v{a,b,c,d};int seen=0;bool ok=true;for(int x=0;x<16;x++){int y=0;for(int k=0;k<4;k++)if(x>>k&1)y^=v[k];if(seen>>y&1){ok=false;break;}seen^=1<<y;}if(!ok)continue;if(trans(40,v)==40&&diag[trans(1,v)]==1)g.push_back(v);}assert(g.size()==48);bool covered[480]{};vector<int> reps;for(int i=0;i<480;i++)if(!covered[i]){reps.push_back(i);int orbit=0;for(auto &v:g){int a=trans(P[1][i].a,v),b=trans(P[1][i].b,v);if(a>b)swap(a,b);int j=0;while(j<480&&(P[1][j].a!=a||P[1][j].b!=b))j++;assert(j<480);if(!covered[j]){covered[j]=1;orbit++;}}printf("REP %d orbit %d\n",i,orbit);}for(bool x:covered)assert(x);assert(reps.size()==19);return reps;}
void project_dfs(int left,array<Bits,16> domains){nodes++;if(!(nodes%1000000)){fprintf(stderr,"nodes=%lld sols=%lld add=%lld non=%lld depth=%d elapsed=%.2f\n",nodes,sols,additive,nonadditive,16-__builtin_popcount(left),chrono::duration<double>(chrono::steady_clock::now()-start).count());}if(!left){record();return;}
 int best=-1,n=481;for(int d=1;d<16;d++)if(left>>d&1){Bits z;domains[d].each([&](int i){if(allowed(P[d][i]))z.set(i);});domains[d]=z;int s=z.count();if(!s)return;if(s<n){n=s;best=d;}}
 int newleft=left^(1<<best);domains[best].each([&](int i){auto p=P[best][i];chosen[best]=i;mark(p,1);auto nd=domains;bool ok=true;for(int e=1;e<16;e++)if(newleft>>e&1){nd[e].intersect(compat[best][i][e]);if(nd[e].empty()){ok=false;break;}}if(ok)project_dfs(newleft,nd);mark(p,-1);});
}

void enumerate_codes(){
  prep(); mark(P[0][0],1); array<Bits,16>d{};
  for(int e=1;e<16;e++)for(int i=0;i<480;i++)d[e].set(i);
  for(int i:first_reps()){
    chosen[1]=i;mark(P[1][i],1);auto dd=d;
    for(int e=2;e<16;e++)dd[e].intersect(compat[1][i][e]);
    project_dfs(0xfffc,dd);mark(P[1][i],-1);
    fprintf(stderr,"done first %d nodes=%lld sols=%lld add=%lld non=%lld liftadd=%lld liftnon=%lld\n",i,nodes,sols,additive,nonadditive,liftadd,liftnon);
  }
  printf("PROJECTED nodes=%lld sols=%lld add=%lld non=%lld liftadd=%lld liftnon=%lld const=%lld\n",nodes,sols,additive,nonadditive,liftadd,liftnon,constantJ);
  assert(liftcodes.size()==5760 && liftadd==288 && liftnon==5472);
}
struct G{array<int,4> v;array<int,1024> t;};
vector<G> allg;vector<int> sp;
void initg(){for(int a=1;a<16;a++)for(int b=1;b<16;b++)for(int c=1;c<16;c++)for(int d=1;d<16;d++){array<int,4> v{a,b,c,d};int seen=0;bool ok=true;for(int x=0;x<16;x++){int y=0;for(int k=0;k<4;k++)if(x>>k&1)y^=v[k];if(seen>>y&1){ok=false;break;}seen^=1<<y;}if(!ok)continue;G g;g.v=v;for(int m=0;m<1024;m++)g.t[m]=trans(m,v);if(g.t[40]==40)sp.push_back(allg.size());allg.push_back(g);}assert(allg.size()==20160&&sp.size()==720);}
Code transform(const Code& c,const G& g,int shift=0){Code d;for(int i=0;i<32;i++)d[i]=g.t[c[i]^shift];sort(d.begin(),d.end());return d;}

bool isadd(const Code& c){bool mem[1024]={};for(int a:c)mem[a]=true;for(int a:c)for(int b:c)if(!mem[a^b])return false;return true;}
vector<Code> classify_codes(){
  initg();set<Code> s=liftcodes;vector<Code> pointed;
  while(!s.empty()){Code c=*s.begin();pointed.push_back(c);int cnt=0;for(int i:sp)cnt+=s.erase(transform(c,allg[i]));assert(cnt>0);}
  assert(pointed.size()==204);printf("POINTED %zu\n",pointed.size());
  set<Code> q(pointed.begin(),pointed.end());vector<Code> unpointed;
  while(!q.empty()){
    Code c=*q.begin();unpointed.push_back(c);int cnt=0;
    for(int a:c){int j=-1;for(int b:c)if(a!=b&&diag[a]==diag[b]){assert(j<0);j=a^b;}assert(j>=0);int i=0;while(i<(int)allg.size()&&allg[i].t[j]!=40)i++;assert(i<(int)allg.size());Code cs=transform(c,allg[i],a);for(int g:sp)cnt+=q.erase(transform(cs,allg[g]));}
    printf("CLASS %zu pointed-orbits=%d additive=%d\n",unpointed.size()-1,cnt,isadd(c));assert(cnt>0);
  }
  assert(unpointed.size()==14);for(int i=0;i<14;i++)assert(isadd(unpointed[i])==(i>=10));return unpointed;
}
using V=uint32_t;
struct Graph{array<V,32>a{};};
vector<Graph> graphs;
vector<Code> codes;
int p[32];
V used=0,assigned=0,matched=0;
long long pnodes=0,psols=0;

int ia,ib;
const Graph *A,*B;
V dom(int i){V need1=0,need0=0,unmatched=0;V t=assigned;while(t){int a=__builtin_ctz(t);t&=t-1;V b=1u<<p[a];if(A->a[i]>>a&1)need0|=b;else if(matched>>a&1)need1|=b;else unmatched|=b;}V cand=~used;V ans=0;while(cand){int j=__builtin_ctz(cand);cand&=cand-1;V n=B->a[j];if((n&need0)||((n&need1)!=need1)||__builtin_popcount(unmatched&~n)>1)continue;ans|=1u<<j;}return ans;}
void pair_dfs(){pnodes++;if(assigned==~0u){psols++;assert(matched==~0u);for(int i=0;i<32;i++)for(int j=i+1;j<32;j++)assert(!((A->a[i]>>j&1)&&(B->a[p[i]]>>p[j]&1)));return;}
 int best=-1,n=33;V choices=0;V t=~assigned;while(t){int i=__builtin_ctz(t);t&=t-1;V cand=dom(i);int k=__builtin_popcount(cand);if(!k)return;if(k<n){best=i;n=k;choices=cand;if(k==1)break;}}
 while(choices){int j=__builtin_ctz(choices);choices&=choices-1;int partner=-1;V t=assigned;while(t){int i=__builtin_ctz(t);t&=t-1;if(!(A->a[best]>>i&1)&&!(B->a[j]>>p[i]&1)){assert(partner<0&&!(matched>>i&1));partner=i;}}V old=matched;if(partner>=0)matched|=(1u<<best)|(1u<<partner);p[best]=j;assigned|=1u<<best;used|=1u<<j;pair_dfs();assigned^=1u<<best;used^=1u<<j;matched=old;}
}

void pair_all(const vector<Code>& codes){
  for(auto &c:codes){Graph g;for(int i=0;i<32;i++)for(int j=0;j<32;j++)if(rk[c[i]^c[j]]==3)g.a[i]|=1u<<j;for(auto a:g.a)assert(__builtin_popcount(a)==15);graphs.push_back(g);}
  long long totalnodes=0,totalsols=0;
  for(ia=0;ia<14;ia++)for(ib=ia;ib<14;ib++){
    A=&graphs[ia];B=&graphs[ib];pnodes=psols=0;pair_dfs();assert(!assigned&&!used&&!matched);
    totalnodes+=pnodes;totalsols+=psols;
    if(psols)printf("PAIR %d %d nodes=%lld bijections=%lld\n",ia,ib,pnodes,psols);
    long long expected=ia==10&&ib==10?64:ia==10&&ib==11?32:0;assert(psols==expected);
    if(psols)assert(isadd(codes[ia])&&isadd(codes[ib]));
  }
  printf("PAIRS 105 nodes=%lld bijections=%lld\n",totalnodes,totalsols);assert(totalsols==96);
}
int main(){enumerate_codes();auto c=classify_codes();pair_all(c);puts("PASS: no compatible pair has a nonadditive projection");return 0;}
