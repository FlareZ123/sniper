// Full scalar-quotient MITM certificate for mass 46; exact modular logs.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using U=uint64_t; using V=array<uint32_t,3>;
const int A=46,K=3630+A,M=1089,n=A-1,L=n/2,R=n-L;
const V p={3677,169097,15174529},root={3677-1026,169097-28525,15174529-12019409};
V mod={p[0]-1,p[1]-1,p[2]-1};
uint32_t powm(U a,U b,uint32_t m){U r=1;for(;b;b>>=1,a=a*a%m)if(b&1)r=r*a%m;return r;}
vector<uint32_t> factors(uint32_t n){vector<uint32_t> f;for(uint32_t i=2;U(i)*i<=n;i++)if(n%i==0){f.push_back(i);while(n%i==0)n/=i;}if(n>1)f.push_back(n);return f;}
uint32_t prim(uint32_t p){auto f=factors(p-1);for(uint32_t g=2;g<p;g++){if(powm(g,p-1,p)!=1)continue;bool ok=true;for(auto q:f)if(powm(g,(p-1)/q,p)==1)ok=false;if(ok)return g;}abort();}
vector<V> lg(K); V lx;
void init(){for(int j=0;j<3;j++){uint32_t P=p[j],X=root[j],g=prim(P);for(uint32_t d=2;U(d)*d<=P;d++)assert(P%d);assert(powm(X,M,P)==2&&powm(X,K,P)==1);for(auto q:factors(K))assert(powm(X,K/q,P)!=1);
 vector<uint32_t> log(P,UINT32_MAX);U z=1;for(uint32_t i=0;i<P-1;i++){assert(log[z]==UINT32_MAX);log[z]=i;z=z*g%P;}assert(z==1);lx[j]=log[X];assert(powm(g,lx[j],P)==X);for(int e=1;e<K;e++){uint32_t v=(P+1-powm(X,e,P))%P;assert(v&&log[v]!=UINT32_MAX);lg[e][j]=log[v];assert(powm(g,lg[e][j],P)==v);}cerr<<"primitive quotient "<<P<<" root "<<X<<" generator "<<g<<'\n';}}
int emod(int x){return (x%K+K)%K;}
V add(V a,const V&b){for(int j=0;j<3;j++){a[j]+=b[j];if(a[j]>=mod[j])a[j]-=mod[j];}return a;}
V neg(V a){for(int j=0;j<3;j++)if(a[j])a[j]=mod[j]-a[j];return a;}
U key(const V&a){return U(a[0])|(U(a[1])<<12)|(U(a[2])<<30);}
U mixkey(U a){a^=a>>27;a*=0x3c79ac492ba7b653ULL;a^=a>>33;a*=0x1c69b3f74ac4ae35ULL;return a^(a>>27);}
int main(int argc,char**argv){init();int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):121;assert(lo>=1&&hi<=121);vector<U> table(U(1)<<(L+1));const U mask=table.size()-1;for(int w=lo;w<=hi;w++){if(w==120)continue;vector<V>a(n),b(n);V t{};for(int j=0;j<3;j++){int64_t v=int64_t(lg[emod(-A)][j])-lg[emod(-A-M-w)][j]-int64_t(M+w)*lx[j];t[j]=(v%int64_t(mod[j])+mod[j])%mod[j];}for(int i=0;i<n;i++){a[i]=add(lg[emod(-i-1-w)],neg(lg[emod(M-i-1)]));b[i]=neg(a[i]);}
 fill(table.begin(),table.end(),UINT64_MAX);V v{};U unique=0;for(U i=0;i<(U(1)<<L);i++){if(i){int k=__builtin_ctzll(i);v=add(v,((i>>(k+1))&1)?b[k]:a[k]);}U h=key(v),j=mixkey(h)&mask;while(table[j]!=UINT64_MAX&&table[j]!=h)j=(j+1)&mask;if(table[j]==UINT64_MAX){table[j]=h;unique++;}}
 // Query complementary values by Gray traversal. The full packed key is exact.
 U hits=0;v=t;for(U i=0;i<(U(1)<<R);i++){if(i){int k=__builtin_ctzll(i);v=add(v,((i>>(k+1))&1)?a[L+k]:b[L+k]);}U h=key(v),j=mixkey(h)&mask;while(table[j]!=UINT64_MAX&&table[j]!=h)j=(j+1)&mask;if(table[j]==h){hits++;cerr<<"HIT "<<w<<' '<<(i^(i>>1))<<' '<<h<<'\n';}}
 cout<<"D "<<w<<' '<<unique<<' '<<hits<<endl;}}
