// Enumerate only sample graphs admitting a length-six geodesic, marked on A.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using ll=long long;
using Sig=array<int,9>;
const int XC[9]={1,2,1,2,3,2,3,4,3},YC[9]={1,1,2,2,2,3,3,3,4};
int a,b,row[12],X,Y,Z;ll nodes,good;vector<int> valid;
struct Case{int n,r,s,transpose;ll den=1,ww[9],best=0;};vector<Case> cases;
ll choose(int x,int y){if(x<y)return 0;ll z=1;for(int i=1;i<=y;++i)z=z*(x-i+1)/i;return z;}
ll target(int n){int t=n%3,k=(n-(t==0?6:t==1?10:8))/3;ll p=1;for(int i=0;i<k;++i)p*=3;return ((t==0?121:t==1?529:253)*p+66*k+(t==0?-9:t==1?31:11))/4;}
Sig signature(){int col[12]={},c[12][12]={},d[12][12]={},p[12][12]={},q[12][12]={};Sig out{};
 for(int i=0;i<a;++i){out[0]+=__builtin_popcount(row[i]);for(int x=row[i];x;x&=x-1)col[__builtin_ctz(x)]|=1<<i;for(int j=0;j<i;++j)out[1]+=(c[i][j]=c[j][i]=__builtin_popcount(row[i]&row[j]));}
 for(int i=0;i<b;++i)for(int j=0;j<i;++j)out[2]+=(d[i][j]=d[j][i]=__builtin_popcount(col[i]&col[j]));
 for(int i=0;i<a;++i)for(int j=0;j<i;++j)if(!c[i][j]){int z=0;for(int k=0;k<a;++k)z+=c[i][k]*c[j][k];out[4]+=p[i][j]=p[j][i]=z;}
 for(int i=0;i<b;++i)for(int j=0;j<i;++j)if(!d[i][j]){int z=0;for(int k=0;k<b;++k)z+=d[i][k]*d[j][k];out[5]+=q[i][j]=q[j][i]=z;}
 for(int i=0;i<a;++i)for(int j=0;j<i;++j)if(!c[i][j]&&!p[i][j]){int z=0;for(int k=0;k<a;++k)z+=p[i][k]*c[j][k];out[7]+=z;}
 for(int i=0;i<b;++i)for(int j=0;j<i;++j)if(!d[i][j]&&!q[i][j]){int z=0;for(int k=0;k<b;++k)z+=q[i][k]*d[j][k];out[8]+=z;}
 for(int i=0;i<a;++i)for(int j=0;j<b;++j)if(!(row[i]>>j&1)){int z=0;for(int x=col[j];x;x&=x-1)z+=c[i][__builtin_ctz(x)];if(z)out[3]+=z;else for(int x=col[j];x;x&=x-1)out[6]+=p[i][__builtin_ctz(x)];}
 return out;}
void score(){++nodes;int L=0,R=0;for(int i=2;i<a;++i){if(row[i]&X)L|=row[i]&Z;if(row[i]&Y)R|=row[i]&Z;}if(!(L&R))return;++good;Sig p=signature();assert(p[7]>0);
 for(Case &c:cases){ll v=c.n*c.den;for(int i=0;i<9;++i)v+=c.ww[i]*p[i];c.best=max(c.best,v);}}
void rec(int i,int lo,int cut){if(i==a){score();return;}for(int t=lo;t<(int)valid.size();++t){int v=valid[t];int bad=(v>>1)&~v&((1<<(b-1))-1);if(bad&~cut)continue;row[i]=v;rec(i+1,t,cut|((v^(v>>1))&((1<<(b-1))-1)));}}
void addcase(int n,int r,int s,int tr){Case c{n,r,s,tr};int R=tr?s:r,S=tr?r:s;if(R<a||S<b)return;ll d[9];for(int i=0;i<9;++i){d[i]=choose(a,XC[i])*choose(b,YC[i]);assert(d[i]);c.den=lcm(c.den,d[i]);}for(int i=0;i<9;++i)c.ww[i]=choose(R,XC[i])*choose(S,YC[i])*(c.den/d[i]);cases.push_back(c);}
int main(int argc,char**argv){a=atoi(argv[1]);b=atoi(argv[2]);int low=atoi(argv[3]),high=atoi(argv[4]),xonly=argc>5?atoi(argv[5]):-1,yonly=argc>6?atoi(argv[6]):-1;assert(a>=4&&b>=4&&a<=9&&b<=9);
 for(int n=low;n<=high;++n)for(int r=7;r<=n/2;++r){int s=n-r;if((a+b)>14&&!((n==20&&r>=9)||(n==21&&r==10)))continue;addcase(n,r,s,0);addcase(n,r,s,1);}
 for(int x=1;x<b;++x)for(int y=x;y<b-x;++y){if(xonly>=0&&xonly!=x)continue;if(yonly>=0&&yonly!=y)continue;int z=b-x-y;X=((1<<x)-1)<<(y+z);Y=((1<<y)-1)<<z;Z=(1<<z)-1;row[0]=X;row[1]=Y;valid.clear();for(int mask=0;mask<(1<<b);++mask)if(!(mask&X)||!(mask&Y))valid.push_back(mask);ll old=nodes,g=good;rec(2,0,(1<<(z-1))|(1<<(y+z-1)));cout<<"profile "<<x<<","<<y<<","<<z<<" nodes "<<nodes-old<<" good "<<good-g<<endl;}
 cout<<"TOTAL "<<nodes<<" "<<good<<"\n";for(Case &c:cases)cout<<c.n<<" "<<c.r<<" "<<c.s<<" tr "<<c.transpose<<" U "<<c.best/c.den<<" L "<<target(c.n)<<"\n";
}
