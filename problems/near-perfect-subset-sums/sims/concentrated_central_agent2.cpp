// A2: central scalar uniformity with t<=6 indices outside a chosen label.
// Exhaustive for ALL r, using an integer polynomial root bound.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;using U=uint64_t;using I=__int128_t;
constexpr int TMAX=6, HMAX=TMAX/2;
using Poly=array<int64_t,HMAX+1>;using Counts=array<array<int,HMAX+1>,64>;
bool prime(int x){if(x<2)return false;for(int d=2;d*d<=x;d++)if(x%d==0)return false;return true;}
int powmod(int x,int n,int p){int a=1;for(;n;n>>=1,x=x*x%p)if(n&1)a=a*x%p;return a;}
U choose(int n,int k){if(k<0||k>n)return 0;U a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
I val(const Poly&p,int deg,int64_t x){I v=0;for(int i=deg;i>=0;i--)v=v*x+p[i];return v;}
struct Search{
 int p,t,h;U mask;array<int,TMAX>a{};array<Poly,HMAX+1> w{};U raw=0,cover=0,canon=0,solutions=0;set<array<int,64>> affine;
 Search(int pp,int tt):p(pp),t(tt),h(t/2),mask((U(1)<<p)-1){for(int k=0;k<=h;k++){Poly q{};q[0]=1;for(int i=0;i<h;i++){int b=i<k?t-1-i:i;Poly v{};for(int z=0;z<=i;z++){v[z]+=q[z]*b;v[z+1]+=q[z];}q=v;}w[k]=q;}a[0]=1;}
 U rot(U x,int d){return ((x<<d)|(x>>(p-d)))&mask;}
 bool canonical(){for(int i=0;i<t;i++){if(a[i]==1||(i&&a[i]==a[i-1]))continue;int u=powmod(a[i],p-2,p);auto b=a;for(int j=0;j<t;j++)b[j]=b[j]*u%p;sort(b.begin(),b.begin()+t);if(lexicographical_compare(b.begin(),b.begin()+t,a.begin(),a.begin()+t))return false;}return true;}
 Counts count(){Counts c{};array<int,1<<TMAX>s{},k{};c[0][0]=1;for(int u=1;u<(1<<t);u++){int v=u&(u-1),i=__builtin_ctz(unsigned(u));s[u]=(s[v]+a[i])%p;k[u]=k[v]+1;c[s[u]][min(k[u],t-k[u])]++;}return c;}
 void record(int r){solutions++;array<int,64> n{};n[0]=2*r-t;for(int i=0;i<t;i++)n[a[i]]++;array<int,64> best=n;for(int u=1;u<p;u++)for(int v=0;v<p;v++){array<int,64>b{};for(int x=0;x<p;x++)b[(u*x+v)%p]=n[x];if(b<best)best=b;}affine.insert(best);cout<<"SOLUTION p "<<p<<" t "<<t<<" r "<<r<<" zero "<<2*r-t<<" labels";for(int i=0;i<t;i++)cout<<' '<<a[i];cout<<endl;}
 bool same(const Counts&c,const array<I,HMAX+1>&ww){I z=0;for(int k=0;k<=h;k++)z+=ww[k]*c[0][k];for(int y=1;y<p;y++){I v=0;for(int k=0;k<=h;k++)v+=ww[k]*c[y][k];if(v!=z)return false;}return z>0;}
 void test(U s){raw++;if(s!=mask)return;cover++;if(!canonical())return;canon++;Counts c=count();for(int r=(t+2)/2;r<t;r++){array<I,HMAX+1>ww{};for(int k=0;k<=h;k++)ww[k]=choose(2*r-t,r-k);if(same(c,ww))record(r);}
  int lo=0,hi=0;array<int,64>un{};for(int y=0;y<p;y++){for(int k=0;k<=h;k++)un[y]+=c[y][k];if(un[y]<un[lo])lo=y;if(un[y]>un[hi])hi=y;}assert(un[hi]>un[lo]);Poly q{};for(int k=0;k<=h;k++)for(int i=0;i<=h;i++)q[i]+=(c[hi][k]-c[lo][k])*w[k][i];assert(q[h]>0);int off=0;while(off<=h&&!q[off])off++;assert(off<=h);if(off==h)return;int64_t C=llabs(q[off]);vector<int64_t> roots;for(int64_t d=1;d*d<=C;d++)if(C%d==0){if(!val(q,h,d))roots.push_back(d);if(d*d!=C&&!val(q,h,C/d))roots.push_back(C/d);}for(int64_t R:roots){assert(R<=1000000000);array<I,HMAX+1>ww{};for(int k=0;k<=h;k++)ww[k]=val(w[k],h,R);if(same(c,ww))record(int(R+t-1));}
 }
 void rec(int i,int lo,U s){if(i==t){test(s);return;}for(int x=lo;x<p;x++){a[i]=x;rec(i+1,x,s|rot(s,x));}}
 void run(){rec(1,1,3);assert(raw==choose(p+t-3,t-1));cout<<"SUMMARY p "<<p<<" t "<<t<<" raw "<<raw<<" cover "<<cover<<" canon "<<canon<<" solutions "<<solutions<<" affine "<<affine.size()<<endl;}
};
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):TMAX;assert(1<=lo&&lo<=hi&&hi<=TMAX);for(int t=lo;t<=hi;t++)for(int p=3;p<=(1<<t);p+=2)if(prime(p))Search(p,t).run();}
