#include <bits/stdc++.h>
#include <immintrin.h>
#include <omp.h>
using namespace std;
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
struct Result{bool good;int rank,checks;U obstruction;};
// Check arbitrary degree polynomial coefficient vectors by direct determinant elimination on each principal submatrix.
int det_sub(const array<int,T>&a,int s){int row[T]={},n=0;for(int i=0;i<T;i++)if(s>>i&1)row[n++]=a[i]&s;int rank=0;for(int j=0;j<T;j++)if(s>>j&1){int k=rank;while(k<n&&!(row[k]>>j&1))k++;if(k==n)return 0;swap(row[k],row[rank]);for(int i=rank+1;i<n;i++)if(row[i]>>j&1)row[i]^=row[rank];rank++;}return 1;}
void audit(){mt19937 rng(65);for(int z=0;z<10000;z++){array<int,T>a;for(int&i:a)i=rng()%D;U p=0;for(int s=0;s<D;s++)if(det_sub(a,s))p|=1u<<(D-1-s);assert(bad(p));for(int i=0;i<T;i++){p=(rng()&1)?swapvar(p,i):trans(p,i);assert(bad(p));}}cerr<<"independent principal-minor diagnostic PASS\n";}

inline int deg(U x){return x?31-__builtin_clz(x):-1;}
inline U mod(U a,U b){int d=deg(b);while(a&&deg(a)>=d)a^=b<<(deg(a)-d);return a;}
U gcd(U a,U b){while(b){U c=mod(a,b);a=b;b=c;}return a;}
inline U pmul(U a,U b){return (U)_mm_cvtsi128_si64(_mm_clmulepi64_si128(_mm_cvtsi32_si128(a),_mm_cvtsi32_si128(b),0));}
struct R{U a,b;int d;};
R rat(U a,U b){assert(a&&b&&a!=b);U c=a^b;array<U,3>x{a,b,c};sort(x.begin(),x.end());return {x[0],x[1],deg(x[2])};}
Result ptest(const array<R,T>&r,int s=T,int fieldmod=0){int n=1<<s;U products[D]={1};for(int i=0;i<s;i++)for(int j=0;j<(1<<i);j++){U x=products[j];products[j]=pmul(x,r[i].a);products[j+(1<<i)]=pmul(x,r[i].b);}int piv[32]={};U why[32]={},ker[D]={};int k=0,rank=0,checks=0;for(int i=0;i<n;i++){U x=products[i];if(fieldmod)x=mod(x,fieldmod);U w=1u<<i;while(x){int j=deg(x);if(!piv[j]){piv[j]=x;why[j]=w;rank++;break;}x^=piv[j];w^=why[j];}if(!x){checks++;if(bad(w))return {false,rank,checks,w};ker[k++]=w;}}U p=0;for(L i=1;i<(1ull<<k);i++){p^=ker[__builtin_ctzll(i)];checks++;if(bad(p))return {false,rank,checks,p};}return {true,rank,checks,0};}
void print(const array<R,T>&r){for(auto x:r)cout<<'('<<x.a<<','<<x.b<<") ";}

inline int deg64(L x){return x?63-__builtin_clzll(x):-1;}
inline U mod64(L a,U b){int d=deg(b);while(a&&deg64(a)>=d)a^=(L)b<<(deg64(a)-d);return a;}
inline U squaremod(U a,U b){return mod64((L)_mm_cvtsi128_si64(_mm_clmulepi64_si128(_mm_cvtsi32_si128(a),_mm_cvtsi32_si128(a),0)),b);}
bool irreducible(U f,int m){U a=2;for(int i=1;i<=m;i++){a=squaremod(a,f);if(i<=m/2&&m%i==0&&gcd(a^2,f)!=1)return false;}return a==2;}
// Independently reconstruct zero-diagonal matrices from the pair minors.
// A pair minor 1 fixes both arcs; a 0 allows 00,01,10. At each step,
// every principal minor whose internal pairs have all been assigned is tested.
vector<pair<int,int>> pairs;vector<int> closes[10];
void direct_init(){for(int i=0;i<T;i++)for(int j=i+1;j<T;j++)pairs.push_back({i,j});for(int s=1;s<D;s++)if(__builtin_popcount(s)>=3){int e=-1;for(int j=0;j<10;j++){auto[a,b]=pairs[j];if((s>>a&1)&&(s>>b&1))e=j;}assert(e>=0);closes[e].push_back(s);}}
bool direct_dfs(U p,array<int,T>&a,int e){if(e==10)return true;auto[i,j]=pairs[e];int s=(1<<i)|(1<<j),b=p>>(D-1-s)&1;for(int state=0;state<4;state++){if((state==3)!=b)continue;if(state&1)a[i]|=1<<j;if(state&2)a[j]|=1<<i;bool ok=true;for(int S:closes[e])if(det_sub(a,S)!=int(p>>(D-1-S)&1)){ok=false;break;}if(ok&&direct_dfs(p,a,e+1))return true;a[i]&=~(1<<j);a[j]&=~(1<<i);}return false;}
bool direct_bad(U p){assert(p);array<int,T>a{};return direct_dfs(normalize(p),a,0);}
// Compute every nonzero vector in the exact evaluation kernel, and reject it
// with both the complete table and the direct graph reconstruction.
void verify(const array<R,T>&r,U f){U prod[D]={1};for(int i=0;i<T;i++)for(int j=0;j<(1<<i);j++){U x=prod[j];prod[j]=pmul(x,r[i].a);prod[j+(1<<i)]=pmul(x,r[i].b);}int piv[32]={};U why[32]={},ker[D]={};int k=0,rank=0;for(int i=0;i<D;i++){U x=f?mod(prod[i],f):prod[i],w=1u<<i;while(x){int j=deg(x);if(!piv[j]){piv[j]=x;why[j]=w;rank++;break;}x^=piv[j];w^=why[j];}if(!x)ker[k++]=w;}U p=0;L count=0;for(L i=1;i<(1ull<<k);i++){p^=ker[__builtin_ctzll(i)];assert(p&&!bad(p)&&!direct_bad(p));count++;}cout<<"PASS modulus "<<f<<" rank "<<rank<<" kernel dimension "<<k<<" nonzero vectors "<<count<<'\n';}
int main(int argc,char**argv){prepare();audit();direct_init();array<R,T>r{rat(1,2),rat(1,4),rat(6,11),rat(26,107),rat(251,330)};for(auto a:r)assert(gcd(a.a,a.b)==1);int d=0;for(auto a:r)d+=a.d;assert(d==20);print(r);cout<<"sum degree "<<d<<'\n';verify(r,0);U f=1048677;assert(deg(f)==20&&irreducible(f,20));verify(r,f);if(argc>1&&string(argv[1])=="all-moduli"){for(int m=13;m<=20;m++){L tested=0,good=0;U first=0;for(U f=(1u<<m)+1;f<(2u<<m);f+=2)if(irreducible(f,m)){tested++;auto t=ptest(r,T,f);if(t.good){good++;if(!first)first=f;}}cout<<"MODS "<<m<<" count "<<tested<<" good "<<good<<" first "<<first<<'\n';}}}
