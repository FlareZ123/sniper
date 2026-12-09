#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <map>
#include <set>
#include <vector>
#include <immintrin.h>
using namespace std;
constexpr int R=32;
using Poly=array<int16_t,R+1>;
struct Pair { Poly a{},b{};int d=0; };
int p=10039,q=11047;
int powm(int a,int k,int m){int z=1;for(;k;k>>=1,a=(long long)a*a%m)if(k&1)z=(long long)z*a%m;return z;}
int root(int d,int m){for(int w=2;w<m;w++){if(powm(w,d,m)!=1)continue;bool ok=1;for(int j=1;j<d;j++)if(powm(w,j,m)==1){ok=0;break;}if(ok){int s=0;for(int j=0;j<d;j++)s=(s+powm(w,j,m))%m;assert(!s);return w;}}abort();}
int center(long long a,int m){a%=m;if(a<0)a+=m;if(a>m/2)a-=m;return a;}
Pair one(){Pair x;x.a[0]=x.b[0]=1;return x;}
Pair factor(int n,int b,int x,int w,int v){Pair f=one();int a=powm(w,x,p),c=powm(v,x,q);for(int j=0;j<n;j++){int s=j<b?-1:1;f.d++;for(int k=min(f.d,R);k>0;k--){f.a[k]=center(f.a[k]+s*a*f.a[k-1],p);f.b[k]=center(f.b[k]+s*c*f.b[k-1],q);}}return f;}
Pair mul(const Pair&a,const Pair&b){Pair c;c.d=a.d+b.d;for(int k=0;k<=min(R,c.d);k++){long long x=0,y=0;for(int j=max(0,k-b.d);j<=min(k,a.d);j++){x+=(long long)a.a[j]*b.a[k-j];y+=(long long)a.b[j]*b.b[k-j];}c.a[k]=center(x,p);c.b[k]=center(y,q);}return c;}
long long coef(const Poly&a,const Poly&b){long long c=0;for(int k=0;k<=R;k++)c+=(long long)a[k]*b[R-k];return c;}
bool exact(const vector<int>&n,const vector<int>&b,int d){long long a[R+1][63]{};a[0][0]=1;int s=0;for(int x=0;x<d;x++)for(int j=0;j<n[x];j++){s++;for(int k=min(s,R);k>0;k--)for(int y=0;y<d;y++)a[k][y]+=(j<b[x]?-1:1)*a[k-1][(y-x+d)%d];}for(int x=0;x<d;x++)if(a[R][x])return false;return true;}
using V7=array<int,7>;using V3=array<int,3>;using B21=array<V3,7>;
struct Half7{V7 b;Pair f;int s;};
struct Dist{V3 b;Pair f;};
struct alignas(32) Half21{int s0,s1;B21 b;alignas(32) int16_t a[32],c[32];};
int dot(const int16_t*a,const int16_t*b){__m256i x=_mm256_setzero_si256();for(int k=0;k<32;k+=16){__m256i u=_mm256_load_si256((const __m256i*)(a+k)),v=_mm256_load_si256((const __m256i*)(b+k));x=_mm256_add_epi32(x,_mm256_madd_epi16(u,v));}alignas(32)int d[8];_mm256_store_si256((__m256i*)d,x);int s=0;for(int k:d)s+=k;return s;}
int main(){
 vector<V3>T[32];vector<int> n3={22,21,21};int nt=0;
 for(int a=0;a<=22;a++)for(int b=0;b<=21;b++)for(int c=0;c<=21;c++){int s=a+b+c;if(s>=32||s%2==0)continue;if(exact(n3,{a,b,c},3)){T[s].push_back({a,b,c});nt++;}}fprintf(stderr,"C6 targets %d\n",nt);
 V7 n0={7,2,2,3,2,3,3},n7;for(int z=0;z<7;z++)n7[z]=n0[z]+6;
 p=1009;q=1093;int w=root(7,p),v=root(7,q);vector<Pair> F[7];for(int z=0;z<7;z++)for(int b=0;b<=n7[z];b++)F[z].push_back(factor(n7[z],b,z,w,v));
 vector<Half7>A,B;V7 b{};auto rec=[&](auto&&self,int z,int end,Pair f,int s,vector<Half7>&out)->void{if(z==end){out.push_back({b,f,s});return;}for(int k=0;k<=n7[z];k++){b[z]=k;self(self,z+1,end,mul(f,F[z][k]),s+k,out);}b[z]=0;};rec(rec,0,3,one(),0,A);rec(rec,3,7,one(),0,B);
 set<V7> cols;long long t0=0,t1=0,t2=0,t3=0;for(auto&a:A)for(auto&b:B){int s=a.s+b.s;if(s>=32||T[s].empty())continue;t0++;if(coef(a.f.a,b.f.a)%p)continue;t1++;if(coef(a.f.b,b.f.b)%q)continue;t2++;V7 x;for(int z=0;z<7;z++)x[z]=a.b[z]+b.b[z];if(!exact(vector<int>(n7.begin(),n7.end()),vector<int>(x.begin(),x.end()),7))continue;t3++;V7 c=x;for(int u:{2,4}){V7 z;for(int j=0;j<7;j++)z[u*j%7]=x[j];c=min(c,z);}cols.insert(c);}fprintf(stderr,"C14 %lld %lld %lld %lld orbits %zu\n",t0,t1,t2,t3,cols.size());
 p=10039;q=11047;w=root(21,p);v=root(21,q);vector<Dist> G[7][14];vector<int> n21(21);for(int z=0;z<7;z++){Pair f[3][8];for(int u=0;u<3;u++){int c=u?3:n0[z],x=(7*u+3*z)%21;n21[x]=c;for(int b=0;b<=c;b++)f[u][b]=factor(c,b,x,w,v);}for(int a=0;a<=n0[z];a++)for(int b=0;b<=3;b++)for(int c=0;c<=3;c++)G[z][a+b+c].push_back({{a,b,c},mul(mul(f[0][a],f[1][b]),f[2][c])});}
 long long total[4]{};int ix=0;for(const V7&col:cols){ix++;int s=0;for(int b:col)s+=b;vector<Half21> A[23][22],B;B21 bs{};auto go=[&](auto&&self,int z,int end,Pair f,int s0,int s1,bool rev)->void{if(z==end){Half21 h{};h.s0=s0;h.s1=s1;h.b=bs;for(int k=0;k<32;k++){h.a[k]=f.a[rev?R-k:k];h.c[k]=f.b[rev?R-k:k];}if(rev)B.push_back(h);else A[s0][s1].push_back(h);return;}for(auto&d:G[z][col[z]]){bs[z]=d.b;self(self,z+1,end,mul(f,d.f),s0+d.b[0],s1+d.b[1],rev);}bs[z]={0,0,0};};go(go,0,3,one(),0,0,false);go(go,3,7,one(),0,0,true);long long cc[4]{};for(auto t:T[s])for(auto&b:B){int a0=t[0]-b.s0,a1=t[1]-b.s1;if(a0<0||a0>22||a1<0||a1>21)continue;auto&aa=A[a0][a1];cc[0]+=aa.size();for(auto&a:aa){if(dot(a.a,b.a)%p)continue;cc[1]++;if(dot(a.c,b.c)%q)continue;cc[2]++;vector<int> bv(21);for(int z=0;z<7;z++)for(int u=0;u<3;u++)bv[(7*u+3*z)%21]=a.b[z][u]+b.b[z][u];if(!exact(n21,bv,21))continue;cc[3]++;for(int z=0;z<7;z++)for(int u=0;u<3;u++)printf("%d ",bv[(7*u+3*z)%21]);puts("");}}for(int k=0;k<4;k++)total[k]+=cc[k];if(ix%10==0||ix==(int)cols.size())fprintf(stderr,"col %d/%zu tests %lld first %lld second %lld exact %lld\n",ix,cols.size(),total[0],total[1],total[2],total[3]);}
 fprintf(stderr,"FINAL %lld %lld %lld %lld\n",total[0],total[1],total[2],total[3]);
}
