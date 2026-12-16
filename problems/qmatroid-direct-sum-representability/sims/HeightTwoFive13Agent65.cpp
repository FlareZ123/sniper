#include <immintrin.h>
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;const int M=13,Q=1<<M,POLY=0x201b,N=Q-1,W=Q/64;uint16_t mult[Q][Q];int lg[Q],ex[2*N],iv[Q],pkey[Q],lg_inv[Q],lg_inv1[Q],canonical_lg[N];
int mul(int a,int b){return mult[a][b];} int inv(int a){return iv[a];} int rankv(const int* a,int n){int p[M]={},r=0;for(int i=0;i<n;i++){int x=a[i];while(x){int j=31-__builtin_clz(x);if(!p[j]){p[j]=x;r++;break;}x^=p[j];}}return r;}
int key(int a){int ans=Q;for(int i=0;i<3;i++){ans=min({ans,a,a^1});a=inv(a^1);}return ans;}
int spacekey(int a,int b){int ans=Q*Q;int s[7]={1,a,b,a^1,b^1,a^b,a^b^1};for(int d:s){int k=inv(d);int x=Q,y=Q;for(int z:s)if(z!=d)x=min(x,mul(k,z));for(int z:s)if(z!=d){int w=mul(k,z);if(w!=x&&w!=(x^1))y=min(y,w);}ans=min(ans,(x<<M)|y);}return ans;}
int fspacekey(int a,int b){int ans=Q*Q;for(int i=0;i<M;i++){ans=min(ans,spacekey(a,b));a=mul(a,a);b=mul(b,b);}return ans;}
void init(){int x=1;bool seen[Q]={};for(int i=0;i<N;i++){assert(x&&!seen[x]);seen[x]=1;lg[x]=i;ex[i]=ex[i+N]=x;x<<=1;if(x&Q)x^=POLY;}assert(x==1);for(int a=1;a<Q;a++){iv[a]=ex[N-lg[a]];for(int b=1;b<Q;b++)mult[a][b]=ex[lg[a]+lg[b]];}for(int i=2;i<Q;i++){pkey[i]=key(i);lg_inv[i]=lg[inv(i)];lg_inv1[i]=lg[inv(i^1)];if(pkey[i]==i)canonical_lg[lg[i]]=i;}}
struct Space {int a,b,orb,idx;array<int,7> elems,logs;vector<int> colors;};
Space mk(int k){Space s;s.a=k>>M;s.b=k&(Q-1);s.orb=fspacekey(s.a,s.b);s.idx=k;s.elems={1,s.a,s.b,s.a^1,s.b^1,s.a^s.b,s.a^s.b^1};for(int i=0;i<7;i++)s.logs[i]=lg[s.elems[i]];set<int> c;for(int i=0;i<7;i++)for(int j=0;j<i;j++)c.insert(pkey[mul(s.elems[i],inv(s.elems[j]))]);s.colors.assign(c.begin(),c.end());return s;}
inline void setbit(uint64_t* b,int l){b[l>>6]|=1ull<<(l&63);} inline bool bit(const uint64_t* b,int l){return b[l>>6]>>(l&63)&1;}
inline void shifted_or(uint64_t* out,const uint64_t* b,int sh){int j=sh>>6,s=sh&63;if(s){for(int i=0;i<W;i++)out[i]|=(b[j+i]>>s)|(b[j+i+1]<<(64-s));}else for(int i=0;i<W;i++)out[i]|=b[j+i];}
// Returns all local classes with every normalized ratio outside P/(U*V).
// Result 0 means no class; return -1 for product rank<9.
int local(const Space& u,const Space& v,int* out){int p[9]={1,u.a,u.b,v.a,v.b,mul(u.a,v.a),mul(u.a,v.b),mul(u.b,v.a),mul(u.b,v.b)};if(rankv(p,9)!=9)return -1;uint64_t pb[2*W+1]={},vb[2*W+1]={},both[W]={};int el[512]={};for(int i=0;i<9;i++)for(int j=0;j<(1<<i);j++){int z=el[j]^p[i];el[j+(1<<i)]=z;int l=lg[z];setbit(pb,l);setbit(pb,l+N);}for(int sh:v.logs)shifted_or(vb,pb,sh);vb[W-1]&=0x7fffffffffffffffull;uint64_t cp[2*W+1]={};for(int i=0;i<W;i++)cp[i]=vb[i];for(int i=0;i<W;i++){cp[i+W-1]|=vb[i]<<63;cp[i+W]|=vb[i]>>1;}for(int sh:u.logs)shifted_or(both,cp,sh);both[W-1]|=1ull<<63;int cnt=0;for(int i=0;i<W;i++){uint64_t x=~both[i];while(x){int j=__builtin_ctzll(x);x&=x-1;int l=(i<<6)+j;int r=canonical_lg[l];if(r&&!bit(both,lg_inv[r])&&!bit(both,lg_inv1[r]))out[cnt++]=r;}}return cnt;}
int local_ref(const Space& u,const Space& v,int* out){int p[9]={1,u.a,u.b,v.a,v.b,mul(u.a,v.a),mul(u.a,v.b),mul(u.b,v.a),mul(u.b,v.b)};if(rankv(p,9)!=9)return -1;int el[512]={};for(int i=0;i<9;i++)for(int j=0;j<(1<<i);j++)el[j+(1<<i)]=el[j]^p[i];bitset<Q> bad;for(int a:u.elems)for(int b:v.elems){int c=inv(mul(a,b));for(int w:el)bad.set(mul(w,c));}int cnt=0;for(int r=2;r<Q;r++)if(pkey[r]==r&&!bad[r]&&!bad[inv(r)]&&!bad[inv(r^1)])out[cnt++]=r;return cnt;}
using U=uint32_t;using L=uint64_t;
constexpr int T=5,D=1<<T;constexpr U top=1u<<(D-1);
U lows[T],keep;vector<L> table(1ull<<(D-T-1-6));vector<U> terms[D];
int ei[T][T];
U swapvar(U p,int i){int h=1<<i;U m=lows[i];return ((p&m)<<h)|((p&~m)>>h);}
U trans(U p,int i){return p^((p&~lows[i])>>(1<<i));}
U normalize(U p){assert(p);int j=31-__builtin_clz(p);for(int i=0;i<T;i++)if(!(j>>i&1))p=swapvar(p,i);assert(p&top);for(int i=0;i<T;i++)if(p>>(D-1-(1<<i))&1)p=trans(p,i);assert((p&~keep)==top);return p;}
inline U packed(U p){return _pext_u32(p,keep);}inline bool get(U p){U x=packed(p);return table[x>>6]>>(x&63)&1;}
inline bool bad(U p){return p&&get(normalize(p));}
void prepare(){keep=~top;for(int i=0;i<T;i++){keep &= ~(1u<<(D-1-(1<<i)));for(int j=0;j<D;j++)if(!(j>>i&1))lows[i]|=1u<<j;}int e=0;for(int i=0;i<T;i++)for(int j=0;j<T;j++)if(i!=j)ei[i][j]=e++;assert(e==T*(T-1));for(int s=0;s<D;s++){vector<int>a;for(int i=0;i<T;i++)if(s>>i&1)a.push_back(i);vector<int>b=a;do{U x=0;bool ok=true;for(int j=0;j<(int)a.size();j++){if(a[j]==b[j]){ok=false;break;}x|=1u<<ei[a[j]][b[j]];}if(ok)terms[s].push_back(x);}while(next_permutation(b.begin(),b.end()));}int cnt=0;for(U a=0;a<(1u<<e);a++){U p=top;for(int s=1;s<D;s++){int bit=0;for(U t:terms[s])bit^=(a&t)==t;if(bit)p|=1u<<(D-1-s);}assert((p&~keep)==top);U k=packed(p);if(!(table[k>>6]>>(k&63)&1)){table[k>>6]|=1ull<<(k&63);cnt++;}}cerr<<"determinant normalized patterns "<<cnt<<" matrices "<<(1u<<e)<<"\n";}

uint8_t bad4[1<<16];
bool det_test(const array<int,5>&r,int s=5){int n=1<<s,products[32]={1},piv[M]={};U why[M]={},ker[32]={};int k=0;for(int i=0;i<s;i++)for(int j=0;j<(1<<i);j++)products[j+(1<<i)]=mul(products[j],r[i]);for(int i=0;i<n;i++){int x=products[i];U w=1u<<i;while(x){int j=31-__builtin_clz(x);if(!piv[j]){piv[j]=x;why[j]=w;break;}x^=piv[j];w^=why[j];}if(!x){if(s==4?bad4[w]:bad(w))return false;ker[k++]=w;}}U p=0;for(L i=1;i<(1ull<<k);i++){p^=ker[__builtin_ctzll(i)];if(s==4?bad4[p]:bad(p))return false;}return true;}
vector<int> orient[Q],keys;vector<vector<int>> kc,fc;int cid[Q];
using Pair=pair<int,int>;
struct Item{Space sp;vector<Pair> pairs;};
vector<Item> us,vs;
void initpairs(){for(int r=2;r<Q;r++)if(r<(r^1))orient[pkey[r]].push_back(r);for(int r=2;r<Q;r++)if(pkey[r]==r){cid[r]=keys.size();keys.push_back(r);}int n=keys.size();kc.assign(n,vector<int>(n));fc=kc;for(int i=0;i<n;i++)for(int j=0;j<i;j++){int k=Q*Q;for(int a:orient[keys[i]])for(int b:orient[keys[j]])k=min(k,spacekey(a,b));kc[i][j]=kc[j][i]=k;}
map<int,vector<Pair>> um,vm;for(int i=0;i<n;i++)for(int j=0;j<i;j++){int a=keys[i],b=keys[j],o=Q*Q;for(int l=0;l<M;l++){o=min(o,kc[cid[pkey[a]]][cid[pkey[b]]]);a=mul(a,a);b=mul(b,b);}fc[i][j]=fc[j][i]=o;int k=kc[i][j];vm[k].push_back({j,i});if(k==o)um[o].push_back({j,i});}for(auto&[k,v]:um)us.push_back({mk(k),move(v)});for(auto&[k,v]:vm)vs.push_back({mk(k),move(v)});cerr<<"keys "<<n<<" U "<<us.size()<<" V "<<vs.size()<<'\n';}
bool minpair(int ukey,Pair A,const array<int,5>&c,int s){for(int i=0;i<s;i++)for(int j=i+1;j<s;j++){int x=min(c[i],c[j]),y=max(c[i],c[j]);int z=fc[x][y];if(z<ukey||(z==ukey&&kc[x][y]==ukey&&Pair{x,y}<A))return false;}return true;}

int main(int argc,char**argv){init();prepare();for(U p=1;p<(1u<<16);p++)bad4[p]=bad(p);initpairs();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):us.size();assert(0<=lo&&lo<=hi&&hi<=(int)us.size());mt19937 rng(65);for(int i=0;i<1000;i++){int a[Q],b[Q];const auto&u=us[rng()%us.size()].sp;const auto&v=vs[rng()%vs.size()].sp;int x=local(u,v,a),y=local_ref(u,v,b);assert(x==y);if(x>0){sort(a,a+x);assert(equal(a,a+x,b));}}cerr<<"literal local-reference diagnostic PASS\n";atomic<L> visits{0},rank9{0},localpairs{0},localclasses{0},quads{0},combos{0},survivors{0},classvisits{0};
#pragma omp parallel for schedule(dynamic,1)
for(int i=lo;i<hi;i++){auto&u=us[i];L vl=0,rl=0,ll=0,cl=0,qu=0,co=0,su=0,cv=0;for(auto&v:vs){if(v.sp.orb<u.sp.idx)continue;vl++;int rr[Q],cnt=local(u.sp,v.sp,rr);if(cnt<0)continue;rl++;if(!cnt)continue;ll++;cl+=cnt;for(Pair A:u.pairs)for(Pair C:v.pairs){auto[a,b]=A;auto[c,d]=C;if(a==c||a==d||b==c||b==d||fc[c][d]<u.sp.idx)continue;array<int,5>s{a,b,c,d,0};if(!minpair(u.sp.idx,A,s,4))continue;int ee[Q],n=0;for(int h=0;h<cnt;h++){int e=cid[rr[h]];if(e<=d||e==a||e==b)continue;s[4]=e;if(!minpair(u.sp.idx,A,s,5))continue;ee[n++]=e;}if(!n)continue;cv+=n;array<int,5>r{keys[a],keys[b],keys[c],keys[d],0};qu++;if(!det_test(r,4))continue;for(int h=0;h<n;h++){r[4]=keys[ee[h]];co++;if(det_test(r)){su++;
#pragma omp critical
{cout<<"WITNESS ";for(int x:r)cout<<x<<' ';cout<<" U "<<u.sp.idx<<" V "<<v.sp.idx<<'\n'<<flush;}}}}}
visits+=vl;rank9+=rl;localpairs+=ll;localclasses+=cl;quads+=qu;combos+=co;survivors+=su;classvisits+=cv;if((i-lo)%50==0){
#pragma omp critical
cerr<<"U "<<i<<" visits "<<visits<<" rank9 "<<rank9<<" local "<<localpairs<<" quads "<<quads<<" classes tested "<<classvisits<<" combos "<<combos<<" survivors "<<survivors<<'\n';}}
cout<<"DONE "<<lo<<' '<<hi<<" visits "<<visits<<" rank9 "<<rank9<<" local "<<localpairs<<" classes "<<localclasses<<" quads "<<quads<<" classvisits "<<classvisits<<" combos "<<combos<<" survives "<<survivors<<'\n';}
