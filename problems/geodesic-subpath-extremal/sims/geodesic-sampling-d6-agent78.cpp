#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
using namespace std; using ll=long long;
using Sig=array<int,10>;
struct Hash { size_t operator()(const Sig& v) const {uint64_t h=0x9e3779b97f4a7c15ull;for(int x:v)h=(h^(x+0x9e3779b97f4a7c15ull))*0xbf58476d1ce4e5b9ull;return h^(h>>32);}};
int a,b,row[8];ll nodes;unordered_set<Sig,Hash> seen;
ll choose(int x,int y){if(x<y)return 0;ll z=1;for(int i=1;i<=y;++i)z=z*(x-i+1)/i;return z;}
ll target(int n){int t=n%3,k=(n-(t==0?6:t==1?10:8))/3;ll p=1;for(int i=0;i<k;++i)p*=3;return ((t==0?121:t==1?529:253)*p+66*k+(t==0?-9:t==1?31:11))/4;}
Sig signature(){int col[8]={},c[8][8]={},d[8][8]={},p[8][8]={},q[8][8]={},l[8][8]={};Sig out{};for(int i=0;i<a;++i){out[0]+=__builtin_popcount(row[i]);for(int x=row[i];x;x&=x-1)col[__builtin_ctz(x)]|=1<<i;for(int j=0;j<i;++j)out[1]+=(c[i][j]=c[j][i]=__builtin_popcount(row[i]&row[j]));}for(int i=0;i<b;++i)for(int j=0;j<i;++j)out[2]+=(d[i][j]=d[j][i]=__builtin_popcount(col[i]&col[j]));for(int i=0;i<a;++i)for(int j=0;j<i;++j)if(!c[i][j]){int z=0;for(int k=0;k<a;++k)z+=c[i][k]*c[j][k];out[4]+=p[i][j]=p[j][i]=z;}for(int i=0;i<b;++i)for(int j=0;j<i;++j)if(!d[i][j]){int z=0;for(int k=0;k<b;++k)z+=d[i][k]*d[j][k];out[5]+=q[i][j]=q[j][i]=z;}for(int i=0;i<a;++i)for(int j=0;j<i;++j)if(!c[i][j]&&!p[i][j]){int z=0;for(int k=0;k<a;++k)z+=p[i][k]*c[j][k];out[7]+=l[i][j]=l[j][i]=z;}for(int i=0;i<b;++i)for(int j=0;j<i;++j)if(!d[i][j]&&!q[i][j]){int z=0;for(int k=0;k<b;++k)z+=q[i][k]*d[j][k];out[8]+=z;}for(int i=0;i<a;++i)for(int j=0;j<b;++j)if(!(row[i]>>j&1)){int z=0;for(int x=col[j];x;x&=x-1)z+=c[i][__builtin_ctz(x)];if(z)out[3]+=z;else {for(int x=col[j];x;x&=x-1)z+=p[i][__builtin_ctz(x)];if(z)out[6]+=z;else for(int x=col[j];x;x&=x-1)out[9]+=l[i][__builtin_ctz(x)];}}return out;}
void rec(int i,int lo,int cut){if(i==a){++nodes;seen.insert(signature());return;}for(int x=lo;x<(1<<b);++x){int bad=(x>>1)&~x&((1<<(b-1))-1);if(bad&~cut)continue;row[i]=x;rec(i+1,x,cut|((x^(x>>1))&((1<<(b-1))-1)));}}
int main(int argc,char**argv){a=atoi(argv[1]);b=atoi(argv[2]);rec(0,0,0);cerr<<"sample "<<a<<"x"<<b<<" nodes "<<nodes<<" sig "<<seen.size()<<"\n";const int X[10]={1,2,1,2,3,2,3,4,3,4},Y[10]={1,1,2,2,2,3,3,3,4,4};for(int n=16;n<=30;++n){for(int r=1;r<=n/2;++r){int s=n-r;if(min(r,6)!=a||s<b)continue;for(int L=9;L<=9;++L){ll den=1,ww[10]={},dd[10];for(int i=0;i<L;++i){dd[i]=choose(a,X[i])*choose(b,Y[i]);if(dd[i])den=lcm(den,dd[i]);else assert(choose(r,X[i])*choose(s,Y[i])==0);}for(int i=0;i<L;++i)if(dd[i])ww[i]=choose(r,X[i])*choose(s,Y[i])*(den/dd[i]);ll best=0;Sig be;for(auto p:seen){ll z=n*den;for(int i=0;i<L;++i)z+=ww[i]*p[i];if(z>best){best=z;be=p;}}cout<<n<<" "<<r<<"+"<<s<<" D"<<(L==9?6:7)<<" "<<best/den<<" "<<target(n);for(int x:be)cout<<" "<<x;cout<<"\n";}}}
}
