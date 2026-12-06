#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <set>
using namespace std;
using A=array<int,8>; using P=array<int,40>;
const int MOD=97;
int root=0, C[79][79], power[16];
P multiply(const P&a, const P&b, int da, int db){P c{};for(int i=0;i<=min(39,da);++i)for(int j=0;j<=min(39-i,db);++j)c[i+j]=(c[i+j]+a[i]*b[j])%MOD;return c;}
vector<P> pairpol(int n,int x){vector<P> out;for(int b=0;b<=n;b++){P p{},q{};int a=n-b;int y=1;for(int j=0;j<=min(39,a);j++){p[j]=C[a][j]*y%MOD;y=y*power[x]%MOD;}y=1;for(int j=0;j<=min(39,b);j++){q[j]=C[b][j]*y%MOD;y=y*power[x+4]%MOD;}out.push_back(multiply(p,q,a,b));}return out;}
int modpow(int x,int a){int r=1;while(a){if(a&1)r=r*x%MOD;x=x*x%MOD;a>>=1;}return r;}
A canon(A a){A b=a;for(int u:{1,3,5,7})for(int v=0;v<8;v++){A c{};for(int i=0;i<8;i++)c[(u*i+v)%8]=a[i];b=min(b,c);}return b;}
int main(){for(int x=2;x<MOD;x++)if(modpow(x,4)==MOD-1){root=x;break;}power[0]=1;for(int i=1;i<16;i++)power[i]=power[i-1]*root%MOD;for(int i=0;i<=78;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=(C[i-1][j-1]+C[i-1][j])%MOD;}
set<A> normalized;long long all=0, pass=0;
for(array<int,4> n:{array<int,4>{32,8,31,7},array<int,4>{24,16,23,15}}){auto p0=pairpol(n[0],0),p1=pairpol(n[1],1),p2=pairpol(n[2],2),p3=pairpol(n[3],3);
vector<P> qs;for(int b2=0;b2<=n[2];b2++)for(int b3=0;b3<=n[3];b3++)qs.push_back(multiply(p2[b2],p3[b3],n[2],n[3]));
for(int b0=0;b0<=n[0];b0++)for(int b1=0;b1<=n[1];b1++){auto p=multiply(p0[b0],p1[b1],n[0],n[1]);for(int b2=0;b2<=n[2];b2++)for(int b3=0;b3<=n[3];b3++){all++;auto &q=qs[b2*(n[3]+1)+b3];long long val=0;for(int j=0;j<=39;j++)val+=p[j]*q[39-j];if(val%MOD)continue;pass++;A a{n[0]-b0,n[1]-b1,n[2]-b2,n[3]-b3,b0,b1,b2,b3};normalized.insert(canon(a));}}}
cerr<<"all="<<all<<" first_pass="<<pass<<" affine="<<normalized.size()<<"\n";for(auto a:normalized){for(int i=0;i<8;i++)cout<<a[i]<<(i==7?'\n':' ');}}
