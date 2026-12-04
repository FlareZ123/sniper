// Exact enumeration of Yoshiara wrapping 2-cycles.
// g++ -O3 -std=c++17 yoshiara_wrapping_agent6.cpp -o check && ./check 20
// Skips r=1 and m=h, handled analytically for every field.
#include <iostream>
#include <vector>
#include <numeric>
#include <cstdint>
#include <cstdlib>
using namespace std;
long long eg(long long a,long long b,long long &x,long long &y){if(!b){x=1;y=0;return a;}long long u,v,d=eg(b,a%b,u,v);x=v;y=u-a/b*v;return d;}
int inv(int a,int p){long long x,y; if(eg(a,p,x,y)!=1)abort();return (x%p+p)%p;}
int main(int argc,char**argv){int maxe=argc>1?atoi(argv[1]):18;if(maxe<2||maxe>24)return 3;for(int e=2;e<=maxe;e++){int q=1<<e,n=q-1;vector<int> ex(n),lg(q,-1); int pol=0; for(int p=q|1;p<2*q;p+=2){int a=1,i=0;for(;i<n;i++){if(lg[a]>=0)break;lg[a]=i;ex[i]=a;a<<=1;if(a&q)a^=p;}if(i==n&&a==1){pol=p;break;}for(int j=0;j<i;j++)lg[ex[j]]=-1;}if(!pol){cerr<<"no poly\n";return 1;}vector<int> f(q),fi(q),g(q);int npar=0;long long total=0;for(int m=1;m<e;m++)if(gcd(m,e)==1)for(int h=1;h<e;h++)if(gcd(h,e)==1){int r=gcd(abs(m-h),e);if(r==1||m==h)continue;int k=(1LL*((1<<h)-1)*inv((1<<m)-1,n))%n;if(gcd(k,n)!=1)abort();for(int x=1;x<q;x++){f[x]=ex[1LL*lg[x]*k%n];fi[f[x]]=x;}for(int t=0;t<q;t++)g[t]=1^fi[1^f[t]];int cnt=0,fix=0;for(int t=2;t<q;t++){bool inK=(1LL*lg[t]*((1<<r)-1)%n==0);if((g[t]==t)!=inK)abort();if(g[t]==t)fix++;if(g[g[t]]==t){cnt++;if(g[t]!=t){cout<<"COUNTER e="<<e<<" m="<<m<<" h="<<h<<" t="<<t<<" s="<<g[t]<<" pol="<<pol<<endl;return 2;}}}if(fix!=(1<<r)-2||cnt!=fix)abort();npar++;total+=q-2;}cout<<"e="<<e<<" poly="<<pol<<" pairs="<<npar<<" checked="<<total<<endl;}}
