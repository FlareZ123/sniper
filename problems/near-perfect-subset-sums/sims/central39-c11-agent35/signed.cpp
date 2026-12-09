#include "common.hpp"
#include <immintrin.h>
#include <fstream>
using U=uint32_t;
constexpr int P=8053,W=2180, P2=999999353,W2=247920456;
using Bvec=array<int,11>;
struct Half {alignas(32) uint16_t pol[48]{}; U code;};
int powmod(int x,int a,int p){long long v=1;for(;a;a>>=1,x=(long long)x*x%p)if(a&1)v=v*x%p;return v;}
vector<vector<int>> factors(int p,int w){vector<vector<int>>F(11*9,vector<int>(9));for(int x=0;x<11;x++){int n=x?7:8,a=powmod(w,x,p);for(int b=0;b<=n;b++){auto&f=F[x*9+b];f[0]=1;for(int t=0;t<n;t++){int aa=t<b?p-a:a;for(int k=t+1;k>0;k--)f[k]=(f[k]+(long long)aa*f[k-1])%p;}}}return F;}
using Pol=array<int,40>;
Pol mul(const Pol&f,const vector<int>&g,int d,int n,int p){Pol out{};for(int j=0;j<=min(d,39);j++)for(int k=0;k<=n&&j+k<=39;k++)out[j+k]=(out[j+k]+(long long)f[j]*g[k])%p;return out;}
void gen(int x,int end,int sum,U code,Pol f,vector<vector<Half>>&out,const vector<vector<int>>&F,bool rev){if(sum>31)return;if(x==end){Half h;h.code=code;for(int i=0;i<40;i++)h.pol[i]=f[rev?39-i:i];out[sum].push_back(h);return;}int n=x?7:8,d=x*7+(x&& !rev?1:0);if(rev)d=(x-5)*7;for(int b=0;b<=n;b++)gen(x+1,end,sum+b,code|((U)b<<((x-(rev?5:0))*4)),mul(f,F[x*9+b],d,n,P),out,F,rev);}
int dot(const Half&a,const Half&b){auto c=_mm256_setzero_si256();for(int k=0;k<48;k+=16)c=_mm256_add_epi32(c,_mm256_madd_epi16(_mm256_load_si256((const __m256i*)(a.pol+k)),_mm256_load_si256((const __m256i*)(b.pol+k))));alignas(32) U v[8];_mm256_store_si256((__m256i*)v,c);U s=0;for(U x:v)s+=x;return s%P;}
Bvec decode(U a,U b){Bvec z;for(int x=0;x<5;x++)z[x]=(a>>(4*x))&15;for(int x=5;x<11;x++)z[x]=(b>>(4*(x-5)))&15;return z;}
bool canon(const Bvec&b){for(int a=2;a<11;a++){Bvec c;for(int x=0;x<11;x++)c[x]=b[x*a%11];if(c<b)return false;}return true;}
bool exact(const Bvec&b){array<array<I,11>,40>p{};p[0][0]=1;int d=0;for(int x=0;x<11;x++)for(int j=0;j<(x?7:8);j++){d++;int s=j<b[x]?-1:1;for(int k=min(d,39);k>0;k--)for(int y=0;y<11;y++)p[k][(x+y)%11]+=s*p[k-1][y];}for(I x:p[39])if(x)return false;return true;}
int main(){assert(powmod(W,11,P)==1&&W!=1&&powmod(W2,11,P2)==1&&W2!=1);auto F=factors(P,W),F2=factors(P2,W2);Pol f{};f[0]=1;vector<vector<Half>>A(32),B(32);gen(0,5,0,0,f,A,F,false);gen(5,11,0,0,f,B,F,true);for(int T:{15,31}){long long count=0,s1=0,s2=0,nexact=0,reflect=0,first=0;for(int a=0;a<=T;a++)for(auto&h:A[a])for(auto&k:B[T-a]){count++;if(dot(h,k))continue;s1++;auto b=decode(h.code,k.code);if(!canon(b))continue;Pol f{};f[0]=1;int d=0;for(int x=0;x<11;x++){f=mul(f,F2[x*9+b[x]],d,x?7:8,P2);d+=x?7:8;}if(f[39])continue;s2++;if(!exact(b))continue;nexact++;bool sym=true;for(int x=1;x<11;x++)if(b[x]!=b[11-x])sym=false;reflect+=sym;array<int,Q>n;for(int x=0;x<11;x++){n[idx(x,0)]=(x?7:8)-b[x];n[idx(x,1)]=b[x];}auto D=incidence(n);vector<int>occ;for(int i=0;i<Q;i++)if(n[i])occ.push_back(i);Matrix A(Q,vector<int>(occ.size()));vector<int>h(Q);bool ok=true;for(int y=0;y<Q;y++){I z=y%2?0:8;for(int j=0;j<(int)occ.size();j++){int i=occ[j];A[y][j]=mod(D[y][i],8);z-=D[y][i]*(i%2)*n[i];}if(z%2)ok=false;h[y]=mod(z/2,8);}if(ok)ok=solve(A,h,2,8,occ.size()).ok;first+=ok;cout<<T<<' '<<sym<<' '<<ok;for(int a:b)cout<<' '<<a;cout<<'\n';}cerr<<"T "<<T<<" pairs "<<count<<" prime1 "<<s1<<" canonical prime2 "<<s2<<" exact "<<nexact<<" reflected "<<reflect<<" first-compatible "<<first<<'\n';}}
