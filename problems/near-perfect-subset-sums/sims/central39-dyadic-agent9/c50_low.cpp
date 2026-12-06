#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <set>
#include <cstdint>
#include <immintrin.h>
using namespace std;
using P=array<int16_t,48>; using A=array<int,25>;
const array<int,4> primes{101,151,251,401};
int C[4][79][79], power[4][25];
int powmod(int x,int a,int p){int r=1;while(a){if(a&1)r=r*x%p;x=x*x%p;a>>=1;}return r;}
P multiply(const P&a, const P&b, int da, int db,int p){array<int,40> tmp{};for(int i=0;i<=min(39,da);++i)for(int j=0;j<=min(39-i,db);++j)tmp[i+j]+=a[i]*b[j];P c{};for(int i=0;i<=39;i++)c[i]=tmp[i]%p;return c;}
P cellpol(int n,int b,int x,int k){int m=primes[k];P p{},q{};int a=n-b;int y=1;for(int j=0;j<=min(39,a);j++){p[j]=C[k][a][j]*y%m;y=y*power[k][x]%m;}y=1;for(int j=0;j<=min(39,b);j++){q[j]=C[k][b][j]*y%m;y=y*(m-power[k][x])%m;}return multiply(p,q,a,b,m);}
struct Half {A b; array<P,4> ps;int deg;};
vector<Half> row(int a){vector<Half> out;for(int c0=0;c0<=3;c0++)for(int c1=0;c1<=3-c0;c1++)for(int c2=0;c2<=3-c0-c1;c2++)for(int c3=0;c3<=3-c0-c1-c2;c3++){int c4=3-c0-c1-c2-c3;Half h{};int cs[]={c0,c1,c2,c3,c4};for(int i=0;i<5;i++)h.b[a+5*i]=cs[i];h.deg=15+(a==0?2:a==1?1:0);for(int k=0;k<4;k++){h.ps[k][0]=1;int d=0;for(int i=0;i<5;i++){int x=a+5*i,n=3+(x==0?2:x==1?1:0);h.ps[k]=multiply(h.ps[k],cellpol(n,cs[i],x,k),d,n,primes[k]);d+=n;}}out.push_back(h);}return out;}
vector<Half> join(const vector<Half>&l,const vector<Half>&r,bool rev=false){vector<Half> out;for(auto&a:l)for(auto&b:r){Half h{};for(int i=0;i<25;i++)h.b[i]=a.b[i]+b.b[i];h.deg=a.deg+b.deg;for(int k=0;k<4;k++){h.ps[k]=multiply(a.ps[k],b.ps[k],a.deg,b.deg,primes[k]);if(rev)reverse(h.ps[k].begin(),h.ps[k].begin()+40);}out.push_back(h);}return out;}
inline int dot(const P&a,const P&b){
#if defined(__AVX2__)
    __m256i r=_mm256_setzero_si256();
    for(int k=0;k<48;k+=16)r=_mm256_add_epi32(r,_mm256_madd_epi16(_mm256_loadu_si256((const __m256i*)&a[k]),_mm256_loadu_si256((const __m256i*)&b[k])));
    __m128i s=_mm_add_epi32(_mm256_castsi256_si128(r),_mm256_extracti128_si256(r,1));
    s=_mm_hadd_epi32(s,s);s=_mm_hadd_epi32(s,s);return _mm_cvtsi128_si32(s);
#else
    int r=0;for(int j=0;j<40;j++)r+=int(a[j])*int(b[j]);return r;
#endif
}
bool exact(A b){using I=__int128;array<array<I,25>,40> a{};a[0][0]=1;int j=0;for(int x=0;x<25;x++){int n=3+(x==0?2:x==1?1:0);for(int u=0;u<n;u++){j++;int sign=u<b[x]?-1:1;for(int s=min(39,j);s>=1;s--)for(int y=0;y<25;y++)a[s][y]+=sign*a[s-1][(y-x+25)%25];}}for(int i=0;i<25;i++)if(a[39][i]!=0)return false;return true;}
int main(){for(int k=0;k<4;k++){int p=primes[k],rt=0;for(int x=2;x<p;x++)if(powmod(x,25,p)==1&&powmod(x,5,p)!=1){rt=x;break;}if(!rt)return 2;power[k][0]=1;for(int i=1;i<25;i++)power[k][i]=power[k][i-1]*rt%p;for(int i=0;i<=78;i++){C[k][i][0]=C[k][i][i]=1;for(int j=1;j<i;j++)C[k][i][j]=(C[k][i-1][j-1]+C[k][i-1][j])%p;}}
auto l=join(row(0),row(1)),r=join(join(row(2),row(3)),row(4),true);array<long long,5> cnt{};for(const auto&a:l)for(const auto&b:r){if(dot(a.ps[0],b.ps[0])%101)continue;cnt[0]++;if(dot(a.ps[1],b.ps[1])%151)continue;cnt[1]++;if(dot(a.ps[2],b.ps[2])%251)continue;cnt[2]++;if(dot(a.ps[3],b.ps[3])%401)continue;cnt[3]++;A s{};for(int i=0;i<25;i++)s[i]=a.b[i]+b.b[i];if(!exact(s))continue;cnt[4]++;for(int i=0;i<25;i++)cout<<s[i]<<(i==24?'\n':' ');}
cerr<<"all="<<1LL*l.size()*r.size()<<" filters=";for(auto x:cnt)cerr<<x<<",";cerr<<"\n";
}
