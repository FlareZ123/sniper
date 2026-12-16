#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <immintrin.h>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int R=32;
using P=array<int16_t,R+1>;
using V=array<int,7>;
using B=array<int,21>;
int p1=10039,p2=11047;
int powm(int a,int k,int p){long long b=1;for(;k;k>>=1,a=(long long)a*a%p)if(k&1)b=b*a%p;return b;}
int root(int q,int p){assert((p-1)%q==0);for(int a=2;a<p;a++){int w=powm(a,(p-1)/q,p);if(powm(w,q,p)!=1)continue;bool ok=true;for(int k=1;k<q;k++)if(powm(w,k,p)==1){ok=false;break;}if(ok)return w;}abort();}
int cent(long long x,int p){x%=p;if(x<0)x+=p;if(x>p/2)x-=p;return x;}
P one(){P a{};a[0]=1;return a;}
P times(P a,int w,int p,int d){for(int k=min(d,R);k>0;k--)a[k]=cent(a[k]+(long long)w*a[k-1],p);return a;}
P mul(const P&a,const P&b,int p,int da,int db){P c{};for(int k=0;k<=min(R,da+db);k++){long long x=0;for(int i=max(0,k-db);i<=min(da,k);i++)x+=(long long)a[i]*b[k-i];c[k]=cent(x,p);}return c;}
struct PP{P a,b;int d=0;};
PP prod(PP a,PP b,int p,int q){return {mul(a.a,b.a,p,a.d,b.d),mul(a.b,b.b,q,a.d,b.d),a.d+b.d};}
PP factor(int n,int b,int x,int w1,int w2,int p,int q){PP f{one(),one(),0};for(int i=0;i<n;i++){f.d++;f.a=times(f.a,(i<b?-1:1)*powm(w1,x,p),p,f.d);f.b=times(f.b,(i<b?-1:1)*powm(w2,x,q),q,f.d);}return f;}
long long coef(const P&a,const P&b){long long c=0;for(int k=0;k<=R;k++)c+=(long long)a[k]*b[R-k];return c;}
bool exact(const vector<int>&n,const vector<int>&b,int q){long long a[R+1][42]{};a[0][0]=1;int d=0;for(int x=0;x<q;x++)for(int j=0;j<n[x];j++){d++;for(int k=min(d,R);k>0;k--)for(int y=0;y<q;y++)a[k][y]+=(j<b[x]?-1:1)*a[k-1][(y-x+q)%q];}for(int x=0;x<q;x++)if(a[R][x])return false;return true;}
const vector<array<int,3>> targets={{5,3,3},{5,4,4},{5,5,5},{5,6,6},{5,9,9},{5,12,12},{9,12,12},{5,15,15},{5,18,18},{11,0,0},{11,3,3},{11,6,6},{11,9,9},{11,10,10}};
struct H7 {V bs{};PP f;int s;};
vector<V> marg7(const V&n,bool exc){int p=1009,q=1093,w=root(7,p),v=root(7,q);vector<PP> f[7];for(int z=0;z<7;z++)for(int b=0;b<=n[z];b++)f[z].push_back(factor(n[z],b,z,w,v,p,q));vector<H7>A,B;V b{};auto rec=[&](auto&&self,int z,int end,PP x,int s,vector<H7>&out)->void{if(z==end){out.push_back({b,x,s});return;}for(int k=0;k<=n[z];k++){b[z]=k;self(self,z+1,end,prod(x,f[z][k],p,q),s+k,out);}b[z]=0;};rec(rec,0,3,{one(),one(),0},0,A);rec(rec,3,7,{one(),one(),0},0,B);set<int> totals;for(auto t:targets)totals.insert(t[0]+t[1]+t[2]);set<V> out;long long t0=0,t1=0,t2=0,t3=0;for(auto&a:A)for(auto&b:B){if(!totals.count(a.s+b.s))continue;t0++;if(coef(a.f.a,b.f.a)%p)continue;t1++;if(coef(a.f.b,b.f.b)%q)continue;t2++;V bs;for(int i=0;i<7;i++)bs[i]=a.bs[i]+b.bs[i];if(!exact(vector<int>(n.begin(),n.end()),vector<int>(bs.begin(),bs.end()),7))continue;t3++;V c=bs;for(int u:{1,2,3,4,5,6}){if(exc&&u!=1&&u!=2&&u!=4)continue;V v;for(int z=0;z<7;z++)v[(u*z)%7]=bs[z];c=min(c,v);}out.insert(c);}fprintf(stderr,"C14 exc=%d counts %lld %lld %lld %lld orbits %zu\n",exc,t0,t1,t2,t3,out.size());return vector<V>(out.begin(),out.end());}
struct Dist{array<int,3>b;PP f;};
struct H21{int s0,s1;array<array<int,3>,7> b;alignas(32) int16_t a[32],c[32];};
int dot(const int16_t*a,const int16_t*b){__m256i x=_mm256_setzero_si256();for(int k=0;k<32;k+=16){__m256i u=_mm256_load_si256((const __m256i*)(a+k)),v=_mm256_load_si256((const __m256i*)(b+k));x=_mm256_add_epi32(x,_mm256_madd_epi16(u,v));}alignas(32)int d[8];_mm256_store_si256((__m256i*)d,x);int s=0;for(int k:d)s+=k;return s;}
void run(bool exc){int w=root(21,p1),v=root(21,p2);V cn{},n0{};n0.fill(3);n0[0]=exc?7:4;if(exc)n0[1]=n0[2]=n0[4]=2;for(int z=0;z<7;z++)cn[z]=n0[z]+6;auto cols=marg7(cn,exc);vector<Dist> F[7][14];vector<int> n(21);for(int z=0;z<7;z++){PP f[3][8];for(int u=0;u<3;u++){int c=u?3:n0[z],x=(7*u+3*z)%21;n[x]=c;for(int b=0;b<=c;b++)f[u][b]=factor(c,b,x,w,v,p1,p2);}for(int a=0;a<=n0[z];a++)for(int b=0;b<=3;b++)for(int c=0;c<=3;c++)F[z][a+b+c].push_back({{a,b,c},prod(prod(f[0][a],f[1][b],p1,p2),f[2][c],p1,p2)});}
long long total[4]{};int ix=0;for(const V&col:cols){ix++;vector<array<int,3>> tt;int s=0;for(int b:col)s+=b;for(auto t:targets)if(t[0]+t[1]+t[2]==s)tt.push_back(t);if(tt.empty())continue;vector<H21>A[23][22],B;array<array<int,3>,7>bs{};auto rec=[&](auto&&self,int z,int end,PP x,int s0,int s1,bool rev)->void{if(s0>22||s1>21)return;if(z==end){H21 h{};h.s0=s0;h.s1=s1;h.b=bs;for(int k=0;k<32;k++){h.a[k]=x.a[rev?R-k:k];h.c[k]=x.b[rev?R-k:k];}if(rev)B.push_back(h);else A[s0][s1].push_back(h);return;}for(auto&d:F[z][col[z]]){bs[z]=d.b;self(self,z+1,end,prod(x,d.f,p1,p2),s0+d.b[0],s1+d.b[1],rev);}bs[z]={0,0,0};};rec(rec,0,3,{one(),one(),0},0,0,false);rec(rec,3,7,{one(),one(),0},0,0,true);long long cc[4]{};for(auto t:tt)for(auto&b:B){int a0=t[0]-b.s0,a1=t[1]-b.s1;if(a0<0||a0>22||a1<0||a1>21)continue;auto&aa=A[a0][a1];cc[0]+=aa.size();for(auto&a:aa){if(dot(a.a,b.a)%p1)continue;cc[1]++;if(dot(a.c,b.c)%p2)continue;cc[2]++;vector<int> bv(21);for(int z=0;z<7;z++)for(int u=0;u<3;u++)bv[(7*u+3*z)%21]=a.b[z][u]+b.b[z][u];if(!exact(n,bv,21))continue;cc[3]++;printf("%d",exc);for(int k:bv)printf(" %d",k);puts("");}}for(int k=0;k<4;k++)total[k]+=cc[k];if(ix%10==0||ix==(int)cols.size())fprintf(stderr,"exc=%d col %d/%zu tests %lld first %lld second %lld exact %lld\n",exc,ix,cols.size(),total[0],total[1],total[2],total[3]);}
fprintf(stderr,"FINAL exc=%d %lld %lld %lld %lld\n",exc,total[0],total[1],total[2],total[3]);}
int main(int argc,char**argv){if(argc>1)run(atoi(argv[1]));else {run(false);run(true);}}
