// Enumerate samples containing distance-seven pair, using a balanced corridor.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std; using ll=long long;
using Sig=array<int,10>;
struct Hash { size_t operator()(const Sig& v) const {uint64_t h=0x9e3779b97f4a7c15ull;for(int x:v)h=(h^(x+0x9e3779b97f4a7c15ull))*0xbf58476d1ce4e5b9ull;return h^(h>>32);}};
int a,b,w[8],off[8],row[12],incoming[8][12],outmask[8][12];
ll leaves,skips,distinct;unordered_set<Sig,Hash> seen;
struct Case{int n,r,s,tr;ll den=1,ww[10]={},best=0;};vector<Case> cases;
int pindex=0,modulo=1,shard=0;
ll choose(int x,int y){if(x<y)return 0;ll z=1;for(int i=1;i<=y;++i)z=z*(x-i+1)/i;return z;}
ll target(int n){int t=n%3,k=(n-(t==0?6:t==1?10:8))/3;ll p=1;for(int i=0;i<k;++i)p*=3;return ((t==0?121:t==1?529:253)*p+66*k+(t==0?-9:t==1?31:11))/4;}
Sig signature(){int col[12]={},c[12][12]={},d[12][12]={},p[12][12]={},q[12][12]={},l[12][12]={};Sig out{};for(int i=0;i<a;++i){out[0]+=__builtin_popcount(row[i]);for(int x=row[i];x;x&=x-1)col[__builtin_ctz(x)]|=1<<i;for(int j=0;j<i;++j)out[1]+=(c[i][j]=c[j][i]=__builtin_popcount(row[i]&row[j]));}for(int i=0;i<b;++i)for(int j=0;j<i;++j)out[2]+=(d[i][j]=d[j][i]=__builtin_popcount(col[i]&col[j]));for(int i=0;i<a;++i)for(int j=0;j<i;++j)if(!c[i][j]){int z=0;for(int k=0;k<a;++k)z+=c[i][k]*c[j][k];out[4]+=p[i][j]=p[j][i]=z;}for(int i=0;i<b;++i)for(int j=0;j<i;++j)if(!d[i][j]){int z=0;for(int k=0;k<b;++k)z+=d[i][k]*d[j][k];out[5]+=q[i][j]=q[j][i]=z;}for(int i=0;i<a;++i)for(int j=0;j<i;++j)if(!c[i][j]&&!p[i][j]){int z=0;for(int k=0;k<a;++k)z+=p[i][k]*c[j][k];out[7]+=l[i][j]=l[j][i]=z;}for(int i=0;i<b;++i)for(int j=0;j<i;++j)if(!d[i][j]&&!q[i][j]){int z=0;for(int k=0;k<b;++k)z+=q[i][k]*d[j][k];out[8]+=z;}for(int i=0;i<a;++i)for(int j=0;j<b;++j)if(!(row[i]>>j&1)){int z=0;for(int x=col[j];x;x&=x-1)z+=c[i][__builtin_ctz(x)];if(z)out[3]+=z;else {for(int x=col[j];x;x&=x-1)z+=p[i][__builtin_ctz(x)];if(z)out[6]+=z;else for(int x=col[j];x;x&=x-1)out[9]+=l[i][__builtin_ctz(x)];}}return out;}
void score(){++leaves;Sig p=signature();assert(p[9]>0);seen.insert(p);}
// All local masks use the most significant bit as first vertex. Row masks
// sorted within incoming-twin groups; columns sorted throughout.
void layer(int i,int reach);
void trans(int i,int k,int lo,int cut,int all,int reach,int nextreach){
 int A=w[i],B=w[i+1],full=(1<<B)-1;
 if(k==A){if((i<=1&&all!=full)||!nextreach){++skips;return;} // exact left BFS and marked path
  for(int j=0;j<B;++j){int v=0;for(int u=0;u<A;++u)v=(v<<1)|((outmask[i][u]>>(B-1-j))&1);incoming[i+1][j]=v;}
  for(int u=0;u<A;++u){int v=0;for(int j=0;j<B;++j)if(outmask[i][u]>>(B-1-j)&1)v|=1<<(off[i+1]+j);if(i%2==0)row[off[i]+u]|=v;else for(int j=0;j<B;++j)if(outmask[i][u]>>(B-1-j)&1)row[off[i+1]+j]|=1<<(off[i]+u);}
  layer(i+1,nextreach);
  for(int u=0;u<A;++u){int v=0;for(int j=0;j<B;++j)if(outmask[i][u]>>(B-1-j)&1)v|=1<<(off[i+1]+j);if(i%2==0)row[off[i]+u]&=~v;else for(int j=0;j<B;++j)if(outmask[i][u]>>(B-1-j)&1)row[off[i+1]+j]&=~(1<<(off[i]+u));}
  return;
 }
 int low=(k&&incoming[i][k]==incoming[i][k-1])?lo:0;
 if(i>=5)low=max(low,1); // right BFS: every row has successor
 for(int m=low;m<=full;++m){int bad=(m>>1)&~m&((1<<(B-1))-1);if(bad&~cut)continue;outmask[i][k]=m;trans(i,k+1,m,cut|((m^(m>>1))&((1<<(B-1))-1)),all|m,reach,nextreach|((reach>>(A-1-k)&1)?m:0));}
}
void layer(int i,int reach){if(i==7){assert(reach==1);score();return;}trans(i,0,0,0,0,reach,0);}
void profile(){int id=pindex++;if(id%modulo!=shard)return;int nA=0,nB=0;for(int i=0;i<8;++i){off[i]=(i%2?nB:nA);(i%2?nB:nA)+=w[i];}assert(nA==a&&nB==b);fill(row,row+a,0);ll old=leaves,os=skips;layer(0,1);for(Case &c:cases)for(const Sig &p:seen){ll z=c.n*c.den;for(int i=0;i<10;++i)z+=c.ww[i]*p[i];c.best=max(c.best,z);}
 distinct+=seen.size();cout<<"profile "<<id;for(int x:w)cout<<" "<<x;cout<<" leaves "<<leaves-old<<" skips "<<skips-os<<" sig "<<seen.size()<<endl;seen.clear();}
void widths(int i,int A,int B){if(i==7){if(A==0&&B==1){w[7]=1;profile();}return;}int left=i%2?B:A;int remain=0;for(int j=i+2;j<=7;j+=2)++remain;for(int x=1;x<=left-remain;++x){w[i]=x;widths(i+1,A-(i%2?0:x),B-(i%2?x:0));}}
int main(int argc,char**argv){a=atoi(argv[1]);b=atoi(argv[2]);int low=atoi(argv[3]),high=atoi(argv[4]);assert(a>=4&&b>=4&&a<=9&&b<=9);if(argc>5)modulo=atoi(argv[5]);if(argc>6)shard=atoi(argv[6]);assert(modulo>0&&shard>=0&&shard<modulo);
 const int X[10]={1,2,1,2,3,2,3,4,3,4},Y[10]={1,1,2,2,2,3,3,3,4,4};
 for(int n=low;n<=high;++n)for(int r=4;r<=n/2;++r){int s=n-r;for(int tr=0;tr<2;++tr){int R=tr?s:r,S=tr?r:s;if(R<a||S<b)continue;ll den=1,ww[10],dd[10];for(int i=0;i<10;++i){dd[i]=choose(a,X[i])*choose(b,Y[i]);assert(dd[i]);den=lcm(den,dd[i]);}for(int i=0;i<10;++i)ww[i]=choose(R,X[i])*choose(S,Y[i])*(den/dd[i]);if(tr==1&&a==b)continue;Case c{n,r,s,tr};c.den=den;copy(ww,ww+10,c.ww);cases.push_back(c);}}
 w[0]=1;widths(1,a-1,b);cout<<"TOTAL "<<leaves<<" "<<skips<<" "<<distinct<<" profiles "<<pindex<<endl;for(Case &c:cases)cout<<c.n<<" "<<c.r<<" "<<c.s<<" tr "<<c.tr<<" U "<<c.best/c.den<<" L "<<target(c.n)<<endl;
}
